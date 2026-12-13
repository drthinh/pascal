param(
  [string]$CompilerExe = '',
  [string]$SdkRoot = 'D:\projects\pascal\blaise\release\pascal-win64',
  [string]$GuiRoot = 'D:\projects\pascal\blaise\gui'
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
New-Item -ItemType Directory -Force "$W\out","$W\u_start","$W\u_rtl","$W\u_std","$W\u_gui","$W\o_rtl","$W\o_std","$W\o_gui" | Out-Null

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
    'gui.comctrls', 'gui.forms', 'gui.dialogs', 'gui.inifiles', 'gui.registry',
    'gui.shell', 'gui.mask', 'gui'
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

  Write-Host "=== Copying 5 archives to $LibDir ==="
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
