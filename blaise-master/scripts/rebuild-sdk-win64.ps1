param(
  [string]$CompilerExe = '',
  [string]$SdkRoot = 'D:\projects\pascal\blaise\release\pascal-win64',
  [string]$GuiRoot = 'D:\projects\pascal\blaise\gui',
  [string]$UiLibsRoot = 'D:\projects\pascal\blaise\ui_libs',
  [string]$DbRoot = 'D:\projects\pascal\blaise\db'
)

$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$RtlSrc   = Join-Path $RepoRoot 'compiler\src\main\pascal'
$StdSrc   = Join-Path $RepoRoot 'stdlib\src\main\pascal'
$GuiSrc   = Join-Path $GuiRoot 'src'
$LibDir   = Join-Path $SdkRoot 'lib'
$BinDir   = Join-Path $SdkRoot 'bin'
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
New-Item -ItemType Directory -Force "$W\out","$W\u_start","$W\u_rtl","$W\u_std","$W\u_gui","$W\u_coreui","$W\u_flatui","$W\u_2dui","$W\u_db","$W\o_rtl","$W\o_std","$W\o_gui","$W\o_coreui","$W\o_flatui","$W\o_2dui","$W\o_db" | Out-Null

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

try {
  Write-Host "=== 1. librtl_start.a & librtl_start_min.a ==="
  & $IsoPascal --source "$RtlSrc\runtime.start.windows.pas" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-cache "$W\u_start" --emit-lib "$W\out\librtl_start.a" -Oz
  if ($LASTEXITCODE -ne 0) { throw "librtl_start.a failed" }
  & $IsoPascal --source "$RtlSrc\runtime.start.minimal.windows.pas" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-cache "$W\u_start" --emit-lib "$W\out\librtl_start_min.a" -Oz
  if ($LASTEXITCODE -ne 0) { throw "librtl_start_min.a failed" }

  Write-Host "=== 2. librtl.a (23 units) ==="
  $RtlUnits = @(
    'rtl.platform', 'runtime.atomic', 'runtime.setjmp', 'runtime.utf8',
    'runtime.mem', 'runtime.str', 'runtime.set', 'runtime.arc',
    'runtime.weak', 'runtime.float', 'runtime.math', 'runtime.thread',
    'runtime.exc', 'runtime.errno.windows', 'rtl.platform.layout.windows',
    'rtl.platform.windows', 'rtl.platform.abi', 'rtl.platform.watch.windows',
    'runtime.syscall.windows', 'runtime.net.windows', 'runtime.civil',
    'runtime.cstub', 'runtime.thread.windows'
  )
  $RtlObjs = @()
  foreach ($u in $RtlUnits) {
    $obj = "$W\o_rtl\$u.o"
    & $IsoPascal --source "$RtlSrc\$u.pas" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-cache "$W\u_rtl" --output $obj -Oz | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "RTL unit $u failed" }
    $RtlObjs += $obj
  }
  & python "$W\pack_ar.py" "$W\out\librtl.a" @RtlObjs
  if ($LASTEXITCODE -ne 0) { throw "pack librtl.a failed" }

  Write-Host "=== 3. libstdlib.a (67 units) ==="
  $StdUnits = @(
    'async.deque', 'async.fibers.context', 'async.fibers', 'async.io',
    'async.reactor', 'async.reactor.poll', 'async.sync',
    'blaise.testing', 'blaise.testing.runner.text',
    'Classes', 'ClassicPascalTypes',
    'Compression.Checksums', 'Compression.Deflate', 'Compression.Gzip', 'Compression.Zip',
    'Contnrs', 'Data.Csv', 'Data.Sqlite', 'DateUtils', 'Encoding.Base64', 'Encoding.Utf16', 'Functional',
    'Generics.Collections', 'Generics.Defaults',
    'IO.Files', 'IO.Process', 'IO.Watch',
    'Json.Parser', 'Json.Reader', 'Json.Types', 'Json.Writer',
    'Math',
    'Net.Ftp', 'Net.Ftp.Server', 'Net.Http.Client', 'Net.Http.Server',
    'Net.Imap', 'Net.Mail.Reply', 'Net.Nntp', 'Net.Nntp.Server',
    'Net.Pop3', 'Net.Smtp', 'Net.Sockets', 'Net.Tcp',
    'Net.Tls.Provider', 'Net.Tls.SChannel', 'Net.Tls', 'Net.Http.Client.Tls',
    'Net.Uri',
    'Net.WebSocket.Client', 'Net.WebSocket.Server', 'Net.WebSockets',
    'Numerics.Decimal', 'Numerics.Money', 'Platform.Info', 'Process',
    'Security.Crypto', 'Streams', 'StrUtils', 'Sync.ThreadPool', 'SysUtils', 'Text.Regex',
    'Toml.Parser', 'Toml.Reader', 'Toml.Types', 'Toml.Writer',
    'Uuid', 'Xml.Parser', 'Xml.Reader', 'Xml.Types', 'Xml.Writer'
  )
  $StdObjs = @()
  foreach ($u in $StdUnits) {
    $obj = "$W\o_std\$u.o"
    & $IsoPascal --source "$StdSrc\$u.pas" --rtl-lib "$W\out" --lib "$W\out\librtl.a" --unit-path $StdSrc --unit-cache "$W\u_std" --output $obj -Oz | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Stdlib unit $u failed" }
    $StdObjs += $obj
  }
  & python "$W\pack_ar.py" "$W\out\libstdlib.a" @StdObjs
  if ($LASTEXITCODE -ne 0) { throw "pack libstdlib.a failed" }

  $GuiUnits = @(
    'gui.win32', 'gui.classes', 'gui.graphics', 'gui.controls', 'gui.menus',
    'gui.stdctrls', 'gui.buttons', 'gui.extctrls', 'gui.actnlist', 'gui.grids',
    'gui.comctrls', 'gui.forms', 'gui.dialogs', 'gui.printers', 'gui.inifiles',
    'gui.registry', 'gui.shell', 'gui.mask', 'gui.validation', 'gui'
  )
  if (Test-Path (Join-Path $GuiSrc 'gui.d2d.pas')) {
    $GuiUnits += 'gui.d2d'
  }
  Write-Host ("=== 4. libgui.a ({0} units) ===" -f $GuiUnits.Count)
  $GuiObjs = @()
  foreach ($u in $GuiUnits) {
    $obj = "$W\o_gui\$u.o"
    & $IsoPascal --source "$GuiSrc\$u.pas" --rtl-lib "$W\out" --lib "$W\out\librtl.a" --lib "$W\out\libstdlib.a" --unit-path $GuiSrc --unit-cache "$W\u_gui" --output $obj -Oz | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "GUI unit $u failed" }
    $GuiObjs += $obj
  }
  & python "$W\pack_ar.py" "$W\out\libgui.a" @GuiObjs
  if ($LASTEXITCODE -ne 0) { throw "pack libgui.a failed" }

  $CoreUiSrc = Join-Path $UiLibsRoot 'coreui\src'
  $CoreUiUnits = @('ui.theme', 'ui.layout', 'ui.animate', 'ui.widgets')
  Write-Host ("=== 5. libcoreui.a ({0} units) ===" -f $CoreUiUnits.Count)
  $CoreObjs = @()
  foreach ($u in $CoreUiUnits) {
    $obj = "$W\o_coreui\$u.o"
    & $IsoPascal --source "$CoreUiSrc\$u.pas" --rtl-lib "$W\out" --lib "$W\out\librtl.a" --lib "$W\out\libstdlib.a" --lib "$W\out\libgui.a" --unit-path $CoreUiSrc --unit-cache "$W\u_coreui" --output $obj -Oz | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "CoreUI unit $u failed" }
    $CoreObjs += $obj
  }
  & python "$W\pack_ar.py" "$W\out\libcoreui.a" @CoreObjs
  if ($LASTEXITCODE -ne 0) { throw "pack libcoreui.a failed" }

  $FlatUiSrc = Join-Path $UiLibsRoot 'flatui\src'
  $FlatUiUnits = @('flat.base', 'flat.controls', 'flat.nav', 'flat.ribbon', 'flat.inputs', 'flat.overlays', 'flat.lists')
  Write-Host ("=== 6. libflatui.a ({0} units) ===" -f $FlatUiUnits.Count)
  $FlatObjs = @()
  foreach ($u in $FlatUiUnits) {
    $obj = "$W\o_flatui\$u.o"
    & $IsoPascal --source "$FlatUiSrc\$u.pas" --rtl-lib "$W\out" --lib "$W\out\librtl.a" --lib "$W\out\libstdlib.a" --lib "$W\out\libgui.a" --lib "$W\out\libcoreui.a" --unit-path $FlatUiSrc --unit-cache "$W\u_flatui" --output $obj -Oz | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "FlatUI unit $u failed" }
    $FlatObjs += $obj
  }
  & python "$W\pack_ar.py" "$W\out\libflatui.a" @FlatObjs
  if ($LASTEXITCODE -ne 0) { throw "pack libflatui.a failed" }

  $Ui2DSrc = Join-Path $UiLibsRoot '2dui\src'
  $Ui2DUnits = @('ui2d.charts', 'ui2d.scene')
  Write-Host ("=== 7. lib2dui.a ({0} units) ===" -f $Ui2DUnits.Count)
  $Ui2DObjs = @()
  foreach ($u in $Ui2DUnits) {
    $obj = "$W\o_2dui\$u.o"
    & $IsoPascal --source "$Ui2DSrc\$u.pas" --rtl-lib "$W\out" --lib "$W\out\librtl.a" --lib "$W\out\libstdlib.a" --lib "$W\out\libgui.a" --lib "$W\out\libcoreui.a" --unit-path $Ui2DSrc --unit-cache "$W\u_2dui" --output $obj -Oz | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "2DUI unit $u failed" }
    $Ui2DObjs += $obj
  }
  & python "$W\pack_ar.py" "$W\out\lib2dui.a" @Ui2DObjs
  if ($LASTEXITCODE -ne 0) { throw "pack lib2dui.a failed" }

  $DbSrc = Join-Path $DbRoot 'src'
  $DbUnits = @('db.core', 'db.mem', 'db.controls', 'db')
  Write-Host ("=== 8. libdb.a ({0} units) ===" -f $DbUnits.Count)
  $DbObjs = @()
  foreach ($u in $DbUnits) {
    $obj = "$W\o_db\$u.o"
    & $IsoPascal --source "$DbSrc\$u.pas" --rtl-lib "$W\out" --lib "$W\out\librtl.a" --lib "$W\out\libstdlib.a" --lib "$W\out\libgui.a" --unit-path $DbSrc --unit-cache "$W\u_db" --output $obj -Oz | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "DB unit $u failed" }
    $DbObjs += $obj
  }
  & python "$W\pack_ar.py" "$W\out\libdb.a" @DbObjs
  if ($LASTEXITCODE -ne 0) { throw "pack libdb.a failed" }

  Write-Host "=== Copying 9 archives to $LibDir ==="
  Copy-Item -Force "$W\out\*.a" $LibDir
  $LibInfoExe = Join-Path $BinDir 'libinfo.exe'
  if (Test-Path $LibInfoExe) {
    & $LibInfoExe --search TPageControl | Select-Object -First 8
    if ($LASTEXITCODE -ne 0) { throw "libinfo verification failed" }
  }
  Write-Host "SDK_REBUILD_OK"
} finally {
  Remove-Item -Recurse -Force $W -ErrorAction SilentlyContinue
}
