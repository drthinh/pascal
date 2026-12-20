param(
  [string]$CompilerExe = '',
  [string]$SdkRoot = '',
  [string]$GuiRoot = '',
  [string]$UiLibsRoot = '',
  [string]$DbRoot = '',
  [string]$DelphiRoot = '',
  [string]$StdExtRoot = '',
  [switch]$WithDebugLibs
)

$ErrorActionPreference = 'Stop'
$Workspace = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
if ([string]::IsNullOrWhiteSpace($SdkRoot))    { $SdkRoot    = Join-Path $Workspace 'build\release\pascal-win64' }
if ([string]::IsNullOrWhiteSpace($GuiRoot))    { $GuiRoot    = Join-Path $Workspace 'libs\gui' }
if ([string]::IsNullOrWhiteSpace($UiLibsRoot)) { $UiLibsRoot = Join-Path $Workspace 'libs' }
if ([string]::IsNullOrWhiteSpace($DbRoot))     { $DbRoot     = Join-Path $Workspace 'libs\db' }
if ([string]::IsNullOrWhiteSpace($DelphiRoot)) { $DelphiRoot = Join-Path $Workspace 'libs\delphi' }
if ([string]::IsNullOrWhiteSpace($StdExtRoot)) { $StdExtRoot = Join-Path $Workspace 'libs\stdlib_ext' }

$RepoRoot  = Join-Path $Workspace 'blaise-master'
$RtlSrc    = Join-Path $RepoRoot 'compiler\src\main\pascal'
$StdSrc    = Join-Path $RepoRoot 'stdlib\src\main\pascal'
$StdExtSrc = Join-Path $StdExtRoot 'src'
$GuiSrc    = Join-Path $GuiRoot 'src'
$LibDir    = Join-Path $SdkRoot 'lib'
$BinDir    = Join-Path $SdkRoot 'bin'
New-Item -ItemType Directory -Force -Path $BinDir, $LibDir | Out-Null

if (-not [string]::IsNullOrWhiteSpace($CompilerExe)) {
  if (-not (Test-Path $CompilerExe)) {
    throw "CompilerExe not found: $CompilerExe"
  }
  $DestExe = Join-Path $BinDir 'pascal.exe'
  if ((Resolve-Path $CompilerExe).Path -ne (Resolve-Path $DestExe -ErrorAction SilentlyContinue)) {
    Copy-Item -Force $CompilerExe $DestExe
  }
}

$SdkPascal = Join-Path $BinDir 'pascal.exe'
if (-not (Test-Path $SdkPascal)) {
  throw "pascal.exe not found in $BinDir"
}

$W = Join-Path $env:TEMP ('sdk_rebuild_' + [System.Diagnostics.Process]::GetCurrentProcess().Id)
if (Test-Path $W) { Remove-Item -Recurse -Force $W }
New-Item -ItemType Directory -Force $W | Out-Null

$IsoPascal = Join-Path $W 'pascal.exe'
Copy-Item -Force $SdkPascal $IsoPascal

$pyPack = @'
import sys, os
out_path = sys.argv[1]
files = sys.argv[2:]
longnames = bytearray()
fields = []
payloads = []
seen = set()
for fp in files:
    base = os.path.basename(fp)
    if base.lower() in seen:
        continue
    seen.add(base.lower())
    with open(fp, "rb") as f:
        data = f.read()
    payloads.append(data)
    if len(base) <= 15 and "/" not in base and " " not in base:
        fields.append(base + "/")
    else:
        off = len(longnames)
        longnames.extend((base + "/\n").encode("utf-8"))
        fields.append("/" + str(off))

def push_hdr(buf, name_field, size):
    h = (
        name_field[:16].ljust(16)
        + "0".ljust(12)
        + "0".ljust(6)
        + "0".ljust(6)
        + "100644".ljust(8)
        + str(size).ljust(10)
        + "`\n"
    ).encode("ascii")
    buf.extend(h)

buf = bytearray(b"!<arch>\n")
if len(longnames) > 0:
    push_hdr(buf, "//", len(longnames))
    buf.extend(longnames)
    if len(longnames) & 1:
        buf.append(0x0a)
for fld, data in zip(fields, payloads):
    push_hdr(buf, fld, len(data))
    buf.extend(data)
    if len(data) & 1:
        buf.append(0x0a)
with open(out_path, "wb") as f:
    f.write(buf)
print(f"Packed {os.path.basename(out_path)}: {len(payloads)} members, {len(buf)} bytes")
'@
[System.IO.File]::WriteAllText("$W\pack_ar.py", $pyPack, (New-Object System.Text.UTF8Encoding($false)))

function Invoke-SdkArchiveBuild {
  param(
    [string]$Tag,
    [string]$DestLibDir,
    [string[]]$CompileFlags
  )

  $B = Join-Path $W $Tag
  $OutA = Join-Path $B 'out'
  New-Item -ItemType Directory -Force $OutA, "$B\u_start", "$B\u_rtl", "$B\u_std", "$B\u_mail", "$B\u_gui", "$B\u_coreui", "$B\u_flatui", "$B\u_2dui", "$B\u_db", "$B\u_delphi", "$B\o_rtl", "$B\o_std", "$B\o_mail", "$B\o_gui", "$B\o_coreui", "$B\o_flatui", "$B\o_2dui", "$B\o_db", "$B\o_delphi" | Out-Null

  Write-Host "=== [$Tag] 1. librtl_start.a & librtl_start_min.a ==="
  & $IsoPascal --source "$RtlSrc\runtime.start.windows.pas" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-cache "$B\u_start" --emit-lib "$OutA\librtl_start.a" @CompileFlags
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] librtl_start.a failed" }
  & $IsoPascal --source "$RtlSrc\runtime.start.minimal.windows.pas" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-cache "$B\u_start" --emit-lib "$OutA\librtl_start_min.a" @CompileFlags
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] librtl_start_min.a failed" }

  $RtlUnits = @(
    'rtl.platform', 'runtime.atomic', 'runtime.setjmp', 'runtime.utf8',
    'runtime.mem', 'runtime.str', 'runtime.set', 'runtime.arc',
    'runtime.weak', 'runtime.float', 'runtime.math', 'runtime.thread',
    'runtime.exc', 'runtime.errno.windows', 'rtl.platform.layout.windows',
    'rtl.platform.windows', 'rtl.platform.abi', 'rtl.platform.watch.windows',
    'runtime.syscall.windows', 'runtime.net.windows', 'runtime.civil',
    'runtime.cstub', 'runtime.thread.windows'
  )
  Write-Host ("=== [{0}] 2. librtl.a ({1} units) ===" -f $Tag, $RtlUnits.Count)
  $RtlObjs = @()
  foreach ($u in $RtlUnits) {
    $obj = "$B\o_rtl\$u.o"
    & $IsoPascal --source "$RtlSrc\$u.pas" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-cache "$B\u_rtl" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] RTL unit $u failed" }
    $RtlObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\librtl.a" @RtlObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack librtl.a failed" }

  $StdUnits = @(
    'async.deque', 'async.fibers.context', 'async.fibers', 'async.io',
    'async.reactor', 'async.reactor.poll', 'async.sync',
    'blaise.testing', 'blaise.testing.runner.text',
    'Classes', 'ClassicPascalTypes', 'CLI.Args',
    'Compression.Checksums', 'Compression.Deflate', 'Compression.Gzip', 'Compression.Zip',
    'Config.Env', 'Config.Ini', 'Contnrs',
    'Data.Binary', 'Data.Csv', 'Data.Sqlite', 'DateUtils',
    'Encoding.Base64', 'Encoding.Hex', 'Encoding.Url', 'Encoding.Utf16',
    'Functional', 'Generics.Collections', 'Generics.Defaults',
    'IO.Channels', 'IO.Files', 'IO.Process', 'IO.Watch',
    'Json.Parser', 'Json.Reader', 'Json.Types', 'Json.Writer',
    'Log.Logger', 'Math',
    'Net.Http.Client', 'Net.Http.Server',
    'Net.Sockets', 'Net.Tcp',
    'Net.Tls.Blaise', 'Net.Tls.Provider', 'Net.Tls.SChannel', 'Net.Tls', 'Net.Http.Client.Tls',
    'Net.Uri',
    'Net.WebSocket.Client', 'Net.WebSocket.Server', 'Net.WebSockets',
    'Numerics.Decimal', 'Numerics.Money', 'Platform.Info', 'Process',
    'Security.Aes', 'Security.Asn1', 'Security.BigInt', 'Security.ChaCha',
    'Security.Crypto', 'Security.Ecdsa', 'Security.Ed25519', 'Security.Gcm',
    'Security.Kdf', 'Security.PrivateKey', 'Security.Random', 'Security.Rsa',
    'Security.SaslPrep.Tables', 'Security.SaslPrep', 'Security.Scram',
    'Security.Tls13.Record', 'Security.Tls13.KeySchedule', 'Security.Tls13.Handshake',
    'Security.Tls13.Engine', 'Security.Tls13.Client', 'Security.Tls13.Server',
    'Security.X25519', 'Security.X509', 'Security.X509.Signatures',
    'Security.X509.Trust', 'Security.X509.Trust.Windows', 'Security.X509.Trust.System',
    'Security.X509.Verify', 'Security.Xts',
    'Streams', 'StrUtils', 'Sync.Atomics', 'Sync.ThreadPool', 'SysUtils',
    'Text.Html', 'Text.Regex', 'Text.Template', 'Time.Stopwatch',
    'Toml.Parser', 'Toml.Reader', 'Toml.Types', 'Toml.Writer',
    'Uuid', 'Win32.Paths', 'Win32.Registry',
    'Xml.Parser', 'Xml.Reader', 'Xml.Types', 'Xml.Writer',
    'Data.Uuid.V7', 'Data.Xlsx', 'Report.Pdf', 'Net.Rest'
  )
  Write-Host ("=== [{0}] 3a. libstdlib.a ({1} units) ===" -f $Tag, $StdUnits.Count)
  $StdObjs = @()
  foreach ($u in $StdUnits) {
    $obj = "$B\o_std\$u.o"
    $srcFile = Join-Path $StdExtSrc "$u.pas"
    if (-not (Test-Path $srcFile)) {
      $srcFile = Join-Path $StdSrc "$u.pas"
    }
    & $IsoPascal --source $srcFile --rtl-lib $OutA --lib "$OutA\librtl.a" --unit-path $StdSrc --unit-path $StdExtSrc --unit-cache "$B\u_std" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] Stdlib unit $u failed" }
    $StdObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\libstdlib.a" @StdObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack libstdlib.a failed" }

  $MailUnits = @(
    'Net.Ftp', 'Net.Ftp.Server',
    'Net.Imap', 'Net.Mail.Reply',
    'Net.Nntp', 'Net.Nntp.Server',
    'Net.Pop3', 'Net.Smtp'
  )
  Write-Host ("=== [{0}] 3b. libnet_mail.a ({1} units) ===" -f $Tag, $MailUnits.Count)
  $MailObjs = @()
  foreach ($u in $MailUnits) {
    $obj = "$B\o_mail\$u.o"
    & $IsoPascal --source "$StdSrc\$u.pas" --rtl-lib $OutA --lib "$OutA\librtl.a" --lib "$OutA\libstdlib.a" --unit-path $StdSrc --unit-path $StdExtSrc --unit-cache "$B\u_mail" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] Mail/FTP unit $u failed" }
    $MailObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\libnet_mail.a" @MailObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack libnet_mail.a failed" }

  $GuiUnits = @(
    'gui.win32', 'gui.classes', 'gui.graphics', 'gui.imaging', 'gui.controls', 'gui.menus',
    'gui.stdctrls', 'gui.buttons', 'gui.extctrls', 'gui.actnlist', 'gui.grids',
    'gui.comctrls', 'gui.forms', 'gui.dialogs', 'gui.printers', 'gui.inifiles',
    'gui.registry', 'gui.shell', 'gui.mask', 'gui.validation', 'gui.tray', 'gui'
  )
  if (Test-Path (Join-Path $GuiSrc 'gui.d2d.pas')) {
    $GuiUnits += 'gui.d2d'
  }
  Write-Host ("=== [{0}] 4. libgui.a ({1} units) ===" -f $Tag, $GuiUnits.Count)
  $GuiObjs = @()
  foreach ($u in $GuiUnits) {
    $obj = "$B\o_gui\$u.o"
    & $IsoPascal --source "$GuiSrc\$u.pas" --rtl-lib $OutA --lib "$OutA\librtl.a" --lib "$OutA\libstdlib.a" --unit-path $GuiSrc --unit-cache "$B\u_gui" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] GUI unit $u failed" }
    $GuiObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\libgui.a" @GuiObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack libgui.a failed" }

  $CoreUiSrc = Join-Path $UiLibsRoot 'coreui\src'
  $CoreUiUnits = @('ui.theme', 'ui.layout', 'ui.animate', 'ui.widgets')
  Write-Host ("=== [{0}] 5. libcoreui.a ({1} units) ===" -f $Tag, $CoreUiUnits.Count)
  $CoreObjs = @()
  foreach ($u in $CoreUiUnits) {
    $obj = "$B\o_coreui\$u.o"
    & $IsoPascal --source "$CoreUiSrc\$u.pas" --rtl-lib $OutA --lib "$OutA\librtl.a" --lib "$OutA\libstdlib.a" --lib "$OutA\libgui.a" --unit-path $CoreUiSrc --unit-cache "$B\u_coreui" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] CoreUI unit $u failed" }
    $CoreObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\libcoreui.a" @CoreObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack libcoreui.a failed" }

  $FlatUiSrc = Join-Path $UiLibsRoot 'flatui\src'
  $FlatUiUnits = @('flat.base', 'flat.controls', 'flat.nav', 'flat.ribbon', 'flat.inputs', 'flat.overlays', 'flat.lists')
  Write-Host ("=== [{0}] 6. libflatui.a ({1} units) ===" -f $Tag, $FlatUiUnits.Count)
  $FlatObjs = @()
  foreach ($u in $FlatUiUnits) {
    $obj = "$B\o_flatui\$u.o"
    & $IsoPascal --source "$FlatUiSrc\$u.pas" --rtl-lib $OutA --lib "$OutA\librtl.a" --lib "$OutA\libstdlib.a" --lib "$OutA\libgui.a" --lib "$OutA\libcoreui.a" --unit-path $FlatUiSrc --unit-cache "$B\u_flatui" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] FlatUI unit $u failed" }
    $FlatObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\libflatui.a" @FlatObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack libflatui.a failed" }

  $Ui2DSrc = Join-Path $UiLibsRoot 'ui2d\src'
  $Ui2DUnits = @('ui2d.charts', 'ui2d.scene')
  Write-Host ("=== [{0}] 7. lib2dui.a ({1} units) ===" -f $Tag, $Ui2DUnits.Count)
  $Ui2DObjs = @()
  foreach ($u in $Ui2DUnits) {
    $obj = "$B\o_2dui\$u.o"
    & $IsoPascal --source "$Ui2DSrc\$u.pas" --rtl-lib $OutA --lib "$OutA\librtl.a" --lib "$OutA\libstdlib.a" --lib "$OutA\libgui.a" --lib "$OutA\libcoreui.a" --unit-path $Ui2DSrc --unit-cache "$B\u_2dui" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] 2DUI unit $u failed" }
    $Ui2DObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\lib2dui.a" @Ui2DObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack lib2dui.a failed" }

  $DbSrc = Join-Path $DbRoot 'src'
  $DbUnits = @('db.core', 'db.mem', 'db.sqlite', 'db.odbc', 'db.controls', 'db')
  Write-Host ("=== [{0}] 8. libdb.a ({1} units) ===" -f $Tag, $DbUnits.Count)
  $DbObjs = @()
  foreach ($u in $DbUnits) {
    $obj = "$B\o_db\$u.o"
    & $IsoPascal --source "$DbSrc\$u.pas" --rtl-lib $OutA --lib "$OutA\librtl.a" --lib "$OutA\libstdlib.a" --lib "$OutA\libgui.a" --unit-path $DbSrc --unit-cache "$B\u_db" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] DB unit $u failed" }
    $DbObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\libdb.a" @DbObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack libdb.a failed" }

  $DelphiSrc = Join-Path $DelphiRoot 'src'
  $DelphiUnits = @(
    'Windows', 'Types', 'UITypes', 'Graphics', 'Controls', 'StdCtrls',
    'Buttons', 'Menus', 'ActnList', 'Mask', 'Printers', 'IniFiles',
    'Registry', 'ShellAPI', 'ExtCtrls', 'ComCtrls', 'Grids', 'Forms', 'Dialogs',
    'Data.DB', 'DBCtrls', 'DBGrids',
    'IOUtils', 'SyncObjs', 'Clipbrd', 'ImgList', 'ValEdit', 'CheckLst',
    'FileCtrl', 'ExtDlgs', 'DBClient',
    'Winapi.Windows', 'System.Types', 'System.UITypes', 'Vcl.Graphics', 'Vcl.Controls',
    'Vcl.StdCtrls', 'Vcl.Buttons', 'Vcl.Menus', 'Vcl.ActnList', 'Vcl.Mask',
    'Vcl.Printers', 'System.IniFiles', 'System.Win.Registry', 'Winapi.ShellAPI',
    'Vcl.ExtCtrls', 'Vcl.ComCtrls', 'Vcl.Grids', 'Vcl.Forms', 'Vcl.Dialogs',
    'Vcl.DBCtrls', 'Vcl.DBGrids',
    'System.IOUtils', 'System.SyncObjs', 'Vcl.Clipbrd', 'Vcl.ImgList',
    'Vcl.ValEdit', 'Vcl.CheckLst', 'Vcl.FileCtrl', 'Vcl.ExtDlgs',
    'Datasnap.DBClient',
    'System.Diagnostics', 'System.RegularExpressions', 'System.NetEncoding',
    'System.Hash', 'System.JSON', 'System.Zip', 'System.Threading',
    'FmtBcd', 'Data.FmtBcd'
  )
  Write-Host ("=== [{0}] 9. libdelphi.a ({1} units) ===" -f $Tag, $DelphiUnits.Count)
  $DelphiObjs = @()
  foreach ($u in $DelphiUnits) {
    $obj = "$B\o_delphi\$u.o"
    & $IsoPascal --source "$DelphiSrc\$u.pas" --rtl-lib $OutA --lib "$OutA\librtl.a" --lib "$OutA\libstdlib.a" --lib "$OutA\libgui.a" --lib "$OutA\libdb.a" --unit-path $DelphiSrc --unit-cache "$B\u_delphi" --output $obj @CompileFlags | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "[$Tag] Delphi compat unit $u failed" }
    $DelphiObjs += $obj
  }
  & python "$W\pack_ar.py" "$OutA\libdelphi.a" @DelphiObjs
  if ($LASTEXITCODE -ne 0) { throw "[$Tag] pack libdelphi.a failed" }

  New-Item -ItemType Directory -Force -Path $DestLibDir | Out-Null
  Write-Host "=== Copying 11 [$Tag] archives to $DestLibDir ==="
  Copy-Item -Force "$OutA\*.a" $DestLibDir
}

try {
  Invoke-SdkArchiveBuild -Tag 'release' -DestLibDir $LibDir -CompileFlags @('-Oz')
  if ($WithDebugLibs) {
    $DbgLibDir = Join-Path $SdkRoot 'lib-debug'
    Invoke-SdkArchiveBuild -Tag 'debug' -DestLibDir $DbgLibDir -CompileFlags @('-O0', '--debug', '--debug-opdf', '-d', 'DEBUG')
  }
  $LibInfoExe = Join-Path $BinDir 'libinfo.exe'
  if (Test-Path $LibInfoExe) {
    & $LibInfoExe --search TPageControl | Select-Object -First 8
    if ($LASTEXITCODE -ne 0) { throw "libinfo verification failed" }
  }
  Write-Host "SDK_REBUILD_OK"
} finally {
  Remove-Item -Recurse -Force $W -ErrorAction SilentlyContinue
}
