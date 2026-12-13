param(
  [string]$SeedCompiler = 'D:\projects\pascal\blaise\build\pascal.exe',
  [string]$OutRoot = 'D:\projects\pascal\blaise\release\pascal-win64',
  [switch]$SkipTests
)

$ErrorActionPreference = 'Stop'
$Workspace = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$BlaiseRoot = Join-Path $Workspace 'blaise-master'
$RtlSrc = Join-Path $BlaiseRoot 'compiler\src\main\pascal'
$StdSrc = Join-Path $BlaiseRoot 'stdlib\src\main\pascal'
$GuiRoot = Join-Path $Workspace 'gui'
$ToolsRoot = Join-Path $Workspace 'tools'
$DbgRoot = Join-Path $Workspace 'opdebugger-master'
$IdeDir = Join-Path $Workspace 'new_ide\pascal_ide'
$WsciteDir = Join-Path $Workspace 'new_ide\wscite'
$AssetsDir = Join-Path $Workspace 'build\assets'
$RcDir = Join-Path $AssetsDir 'rc'
$LicensesDir = Join-Path $Workspace 'build\LICENSES'
$ExclFile = Join-Path $PSScriptRoot 'win64-excluded-units.txt'

if (-not (Test-Path $SeedCompiler)) { throw "SeedCompiler not found: $SeedCompiler" }
if (-not (Test-Path $ExclFile)) { throw "Excluded units list not found: $ExclFile" }
$Excluded = @(Get-Content $ExclFile | ForEach-Object { $_.Trim() } | Where-Object { $_ -and -not $_.StartsWith('#') })

$W = Join-Path $env:TEMP ('win64_release_' + [System.Diagnostics.Process]::GetCurrentProcess().Id)
if (Test-Path $W) { Remove-Item -Recurse -Force $W }
New-Item -ItemType Directory -Force "$W\seed","$W\s1","$W\u_s1","$W\u_s1\rtl","$W\u_s2","$W\u_s2\rtl","$W\u_tools","$W\u_libinfo","$W\u_opdbg","$W\res","$W\stash","$W\base_src" | Out-Null

$BinDir = Join-Path $OutRoot 'bin'
$LibDir = Join-Path $OutRoot 'lib'
$RelRoot = Split-Path -Parent $OutRoot
New-Item -ItemType Directory -Force $BinDir, $LibDir, "$BinDir\assets", "$OutRoot\LICENSES", "$OutRoot\examples\gui" | Out-Null

try {
  Write-Host "=== 1. Compiling Win32 .res resources ==="
  $RccSeed = Join-Path $Workspace 'build\rcc.exe'
  foreach ($r in @('pascal','rcc','frm2pas','libinfo','pbuild','pdr','pdr_dap','opdf_dump')) {
    & $RccSeed "$RcDir\$r.rc" "$W\res\$r.res"
    if ($LASTEXITCODE -ne 0) { throw "rcc failed on $r.rc" }
  }

  Write-Host "=== 2. Building Stage-1 and Stage-2 Win64-only pascal.exe (-d WIN64_ONLY -Oz) ==="
  Copy-Item $SeedCompiler "$W\seed\pascal.exe" -Force
  # Detect whether seed compiler supports SSE2 punpcklbw (build\pascal.exe does not yet);
  # if missing, temporarily bootstrap Stage-1 using base 4bf31fa runtime.cstub/str.pas cleanly.
  $NeedBaseRtl = $false
  $ProbeAsm = "$W\seed_probe.pas"
  [System.IO.File]::WriteAllText($ProbeAsm, "program p; procedure F; assembler; nostackframe; asm punpcklbw %xmm0, %xmm0`nret`nend; begin end.", [System.Text.UTF8Encoding]::new($false))
  $ErrorActionPreference = 'Continue'
  & "$W\seed\pascal.exe" --source $ProbeAsm --output "$W\seed_probe.exe" --rtl-lib "$Workspace\build\rtl-cache" -Oz 2>$null | Out-Null
  $ProbeOk = ($LASTEXITCODE -eq 0)
  $ErrorActionPreference = 'Stop'

  $S1Rtl = $RtlSrc
  $S1Std = $StdSrc
  if (-not $ProbeOk) {
    $NeedBaseRtl = $true
    Copy-Item "$RtlSrc\runtime.cstub.pas" "$W\stash\runtime.cstub.pas" -Force
    Copy-Item "$RtlSrc\runtime.str.pas"   "$W\stash\runtime.str.pas"   -Force
    $BaseCstub = git -C $BlaiseRoot show 4bf31fa:compiler/src/main/pascal/runtime.cstub.pas
    $BaseStr   = git -C $BlaiseRoot show 4bf31fa:compiler/src/main/pascal/runtime.str.pas
    [System.IO.File]::WriteAllText("$RtlSrc\runtime.cstub.pas", ($BaseCstub -join "`n") + "`n", [System.Text.UTF8Encoding]::new($false))
    [System.IO.File]::WriteAllText("$RtlSrc\runtime.str.pas",   ($BaseStr   -join "`n") + "`n", [System.Text.UTF8Encoding]::new($false))
  }

  try {
    & "$W\seed\pascal.exe" --source "$RtlSrc\Blaise.pas" --output "$W\s1\pascal.exe" -d WIN64_ONLY -Oz --rtl-src $S1Rtl --unit-path $S1Rtl --unit-path $S1Std --unit-cache "$W\u_s1" --rtl-cache "$W\u_s1\rtl" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Stage-1 WIN64_ONLY build failed ($LASTEXITCODE)" }
  } finally {
    if ($NeedBaseRtl) {
      Copy-Item "$W\stash\runtime.cstub.pas" "$RtlSrc\runtime.cstub.pas" -Force
      Copy-Item "$W\stash\runtime.str.pas"   "$RtlSrc\runtime.str.pas"   -Force
    }
  }

  $ReleasePascal = Join-Path $BinDir 'pascal.exe'
  & "$W\s1\pascal.exe" --source "$RtlSrc\Blaise.pas" --output $ReleasePascal -d WIN64_ONLY -Oz --icon "$AssetsDir\pascal.ico" --res "$W\res\pascal.res" --rtl-src $RtlSrc --unit-path $RtlSrc --unit-path $StdSrc --unit-cache "$W\u_s2" --rtl-cache "$W\u_s2\rtl" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Stage-2 WIN64_ONLY release pascal.exe build failed ($LASTEXITCODE)" }

  # Gate check: verify ZERO excluded non-Win64 units were compiled into Stage-2 caches
  $CompiledObjs = Get-ChildItem "$W\u_s2" -Recurse -Filter '*.o' | ForEach-Object { $_.BaseName.ToLowerInvariant() }
  $Leaked = @($Excluded | Where-Object { $CompiledObjs -contains $_.ToLowerInvariant() })
  if ($Leaked.Count -gt 0) {
    throw "WIN64_ONLY isolation violated! Non-Win64 units compiled: $($Leaked -join ', ')"
  }
  $VerOut = (& $ReleasePascal --version | Out-String)
  if ($LASTEXITCODE -ne 0 -or -not $VerOut.Contains('Pascal Compiler (Windows x86-64)')) {
    throw "Unexpected pascal.exe --version output: $VerOut"
  }
  Write-Host ("pascal.exe (WIN64_ONLY -Oz): {0} bytes | 0 non-Win64 units included" -f (Get-Item $ReleasePascal).Length)

  Write-Host "=== 3. Rebuilding 5 SDK static libraries (-Oz) & blaise.cfg ==="
  & powershell -NoProfile -ExecutionPolicy Bypass -File "$BlaiseRoot\scripts\rebuild-sdk-win64.ps1" -SdkRoot $OutRoot
  if ($LASTEXITCODE -ne 0) { throw "rebuild-sdk-win64 failed ($LASTEXITCODE)" }

  $CfgText = "rtl-lib=../lib`nlib=../lib/librtl.a`nlib=../lib/libstdlib.a`nlib=../lib/libgui.a`n"
  [System.IO.File]::WriteAllText("$BinDir\blaise.cfg", $CfgText, [System.Text.UTF8Encoding]::new($false))
  foreach ($ico in @('app_console.ico','app_gui.ico','app_default.ico','gui_app.ico')) {
    Copy-Item "$AssetsDir\$ico" "$BinDir\assets\$ico" -Force
  }

  Write-Host "=== 4. Building CLI tools (-Oz) ==="
  foreach ($n in @('rcc','frm2pas','libinfo','pbuild')) {
    $src = "$ToolsRoot\$n\src\$n.pas"
    $ico = "$AssetsDir\$n.ico"
    $res = "$W\res\$n.res"
    if ($n -eq 'libinfo') {
      & $ReleasePascal --source $src --output "$BinDir\$n.exe" -Oz --icon $ico --res $res --unit-path $RtlSrc --unit-cache "$W\u_libinfo" | Out-Null
    } else {
      & $ReleasePascal --source $src --output "$BinDir\$n.exe" -Oz --icon $ico --res $res --unit-cache "$W\u_tools" | Out-Null
    }
    if ($LASTEXITCODE -ne 0) { throw "Failed compiling tool $n ($LASTEXITCODE)" }
  }

  Write-Host "=== 5. Building OPDF debugger suite (pdr, pdr-dap, opdf_dump) (-Oz) ==="
  $OpdfLib  = "$DbgRoot\opdf-lib\src\main\pascal"
  $PdrCore  = "$DbgRoot\pdr-core\src\main\pascal"
  $PdrAdap  = "$DbgRoot\pdr-adapters\src\main\pascal"
  $PdrCli   = "$DbgRoot\pdr-cli\src\main\pascal"
  $PdrDap   = "$DbgRoot\pdr-dap\src\main\pascal"
  $OpdfTool = "$DbgRoot\tools\src\main\pascal"

  & $ReleasePascal --source "$PdrCli\pdr_main.pas" --output "$BinDir\pdr.exe" -Oz --icon "$AssetsDir\pdr.ico" --res "$W\res\pdr.res" --unit-path $OpdfLib --unit-path $PdrCore --unit-path $PdrAdap --unit-path $PdrCli --unit-cache "$W\u_opdbg" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling pdr.exe ($LASTEXITCODE)" }

  & $ReleasePascal --source "$PdrDap\pdr_dap.pas" --output "$BinDir\pdr-dap.exe" -Oz --icon "$AssetsDir\pdr_dap.ico" --res "$W\res\pdr_dap.res" --unit-path $OpdfLib --unit-path $PdrCore --unit-path $PdrAdap --unit-path $PdrDap --unit-cache "$W\u_opdbg" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling pdr-dap.exe ($LASTEXITCODE)" }

  & $ReleasePascal --source "$OpdfTool\opdf_dump.pas" --output "$BinDir\opdf_dump.exe" -Oz --icon "$AssetsDir\opdf_dump.ico" --res "$W\res\opdf_dump.res" --unit-path $OpdfLib --unit-path $PdrCore --unit-path $OpdfTool --unit-cache "$W\u_opdbg" | Out-Null
  if ($LASTEXITCODE -ne 0) { throw "Failed compiling opdf_dump.exe ($LASTEXITCODE)" }

  Write-Host "=== 6. Copying Scintilla/Lexilla & building pascal_ide.exe (-Oz / tiny) ==="
  foreach ($dll in @('Scintilla.dll','Lexilla.dll')) {
    Copy-Item "$WsciteDir\$dll" "$BinDir\$dll" -Force
    Copy-Item "$WsciteDir\$dll" "$IdeDir\bin\$dll" -Force
  }
  if (Test-Path "$IdeDir\.pbuild-cache") { Remove-Item -Recurse -Force "$IdeDir\.pbuild-cache" }
  if (Test-Path "$IdeDir\bin\pascal_ide.exe") { Remove-Item -Force "$IdeDir\bin\pascal_ide.exe" }
  & "$BinDir\pbuild.exe" build --tiny --force "$IdeDir\project.ini"
  if ($LASTEXITCODE -ne 0) { throw "pbuild build --tiny pascal_ide failed ($LASTEXITCODE)" }
  if (-not $SkipTests) {
    & "$BinDir\pbuild.exe" test "$IdeDir\project.ini"
    if ($LASTEXITCODE -ne 0) { throw "pbuild test pascal_ide failed ($LASTEXITCODE)" }
  }
  Copy-Item "$IdeDir\bin\pascal_ide.exe" "$BinDir\pascal_ide.exe" -Force

  Write-Host "=== 7. Writing docs, licenses, examples & packaging pascal-win64.zip ==="
  Copy-Item "$LicensesDir\Apache-2.0.txt" "$OutRoot\LICENSES\Apache-2.0.txt" -Force
  Copy-Item "$LicensesDir\BSD-3-Clause.txt" "$OutRoot\LICENSES\BSD-3-Clause.txt" -Force
  Copy-Item "$Workspace\new_ide\scintilla\License.txt" "$OutRoot\LICENSES\Scintilla-Lexilla.txt" -Force
  Copy-Item "$BlaiseRoot\NOTICE" "$OutRoot\NOTICE" -Force

  $tpNotice = @'
Pascal Windows x64 SDK - Third-Party Notices
=============================================

1. Blaise Object Pascal Compiler & Standard Library
   Copyright (c) 2026 Graeme Geldenhuys
   License: Apache License 2.0 (see LICENSES/Apache-2.0.txt and NOTICE)

2. Windows x64 SDK Extensions, Win32 GUI Library (libgui.a) & CLI Tools
   (rcc, frm2pas, libinfo, pbuild, pascal_ide)
   Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)
   Copyright (c) 2026 Nguyễn Đức Thịnh

3. OPDF Debugger Suite (pdr, pdr-dap, opdf_dump)
   Copyright (c) 2025-2026 Graeme Geldenhuys
   License: BSD 3-Clause License (see LICENSES/BSD-3-Clause.txt)

4. Scintilla & Lexilla Editing Components (Scintilla.dll, Lexilla.dll)
   Copyright (c) 1998-2026 Neil Hodgson
   License: Historical Permission Notice and Disclaimer (see LICENSES/Scintilla-Lexilla.txt)
'@
  [System.IO.File]::WriteAllText("$OutRoot\THIRD_PARTY_NOTICES.txt", $tpNotice, [System.Text.UTF8Encoding]::new($false))

  $readme = @'
# Pascal Windows x64 SDK (Source-Free Release, `-d WIN64_ONLY -Oz`)

**Tác giả SDK, Thư viện Win32/Direct2D & Công cụ**: **Nguyễn Đức Thịnh** (`dr.nguyenducthinh@gmail.com`)  
**Nền tảng trình biên dịch**: **Blaise Object Pascal** (`v0.17.0-SNAPSHOT`) — Copyright (c) 2026 Graeme Geldenhuys (`Apache-2.0`)

Bộ phát triển **Object Pascal chuyên biệt cho Windows x64 (`windows-x86_64`)** — chỉ tích hợp backend, assembler, linker PE và runtime cho Windows x86-64 (`-d WIN64_ONLY`), toàn bộ nhị phân biên dịch bằng `-Oz` (tối ưu kích thước tối đa).

## Thành phần trong gói

### `bin\` (Công cụ dòng lệnh, Debugger, IDE & DLL)
- `pascal.exe` — Trình biên dịch Native Windows x86-64 (`-d WIN64_ONLY -Oz`), hỗ trợ `-O0`..`-O3`, `-Os`/`-Oz`, `--gui`, `--debug`, `--debug-opdf`, `--emit-xref`, `--emit-tokens`, `--diagnostics=json`.
- `pascal_ide.exe` + `Scintilla.dll` + `Lexilla.dll` — IDE viết bằng `libgui.a` + Scintilla/Lexilla (đa ngôn ngữ Anh/Việt, sáng/tối, GoDef, Find Usages, Autocomplete, `.frm` preview, DAP debug).
- `pbuild.exe` — Công cụ quản lý dự án & build tăng dần (`project.ini`, hỗ trợ `--tiny`/`-Oz`, `--minimal`/`-Os`, `--release`, `--fast`, `--debug`).
- `libinfo.exe` — Tra cứu API unit/class/hàm bên trong thư viện `.a` không cần mã nguồn.
- `frm2pas.exe` — Chuyển đổi thiết kế form `.frm` thành mã Pascal `libgui`.
- `rcc.exe` — Trình biên dịch Win32 Resource (`.rc` -> `.res`).
- `pdr.exe`, `pdr-dap.exe`, `opdf_dump.exe` — Bộ công cụ gỡ lỗi & kiểm tra OPDF biên dịch mới bằng `-Oz` (đã sửa lỗi pipe Win32 trong `pdr-dap.exe`).
- `blaise.cfg` & `assets\*.ico` — Cấu hình liên kết sẵn tới `../lib/*.a` và biểu tượng mặc định.

### `lib\` (5 thư viện tĩnh tiền biên dịch)
- `librtl_start.a` / `librtl_start_min.a` — Startup RTL chuẩn và tối giản (`-Oz`/`-Os`/`--minimal-startup`).
- `librtl.a` (23 units) — Runtime x64 tối ưu SSE2 (`memcpy`/`memset`/`memcmp`, `_StringPos`), tiền tố `UInt64` cho `SameText`, fast-path ARC đơn luồng (`GArcMultiThreaded`), và tối ưu khung `try..finally`.
- `libstdlib.a` (64 units) — Thư viện chuẩn (`SysUtils`, `Classes`, `Streams`, `Generics.Collections`, `Json.*`, `Net.*`, ...).
- `libgui.a` (19 units) — Giao diện Win32 native (`ComCtl6`, HiDPI) kèm `gui.d2d` (Direct2D + DirectWrite nạp động `d2d1.dll`/`dwrite.dll`, không tạo import tĩnh).
'@
  [System.IO.File]::WriteAllText("$OutRoot\README.md", $readme, [System.Text.UTF8Encoding]::new($false))

  Get-ChildItem "$GuiRoot\examples" -File | Where-Object { $_.Extension -notin @('.exe','.o','.pdb') } | ForEach-Object {
    Copy-Item $_.FullName "$OutRoot\examples\gui\$($_.Name)" -Force
  }

  $d2dDemo = @'
{
  Direct2D + DirectWrite Demo (Opt-in Hardware/WARP Rendering via gui.d2d)
  Supports --test for automated verification.
}
program gui_d2d_demo;

{$APPTYPE GUI}

uses
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.forms,
  gui.d2d;

type
  TDemoApp = class
  public
    PaintCount: Int32;
    procedure HandlePaint(Sender: TObject);
  end;

procedure TDemoApp.HandlePaint(Sender: TObject);
var
  Box: TD2DPaintBox;
begin
  Inc(PaintCount);
  Box := TD2DPaintBox(Sender);
  Box.D2D.FillLinearGradientRect(0, 0, Box.ClientWidth, 84,
    D2DRGB(20, 56, 118), D2DRGB(42, 112, 188), True);
  Box.D2D.FillRoundRect(20, 100, 300, 190, 12, 12, D2DRGBA(242, 247, 255, 255));
  Box.D2D.DrawRoundRect(20, 100, 300, 190, 12, 12, D2DRGB(42, 112, 188), 2.0);
  Box.D2D.FillEllipse(390, 145, 52, 36, D2DRGBA(225, 78, 58, 225));
  Box.D2D.DrawEllipse(390, 145, 52, 36, D2DRGB(120, 24, 18), 2.0);
  Box.D2D.DrawLine(20, 210, Box.ClientWidth - 20, 210, D2DRGB(180, 192, 208), 1.5);
  Box.D2D.DrawText('Direct2D + DirectWrite (Pascal Windows x64 SDK)',
    22, 18, Box.ClientWidth - 22, 68, D2DRGB(255, 255, 255),
    'Segoe UI', 14.0, True, False, dtaLeft, dvaMiddle, False);
end;

function IsTestMode(): Boolean;
var
  I: Int32;
begin
  Result := False;
  for I := 1 to ParamCount() do
    if ParamStr(I) = '--test' then
      Exit(True);
end;

var
  F: TForm;
  PB: TD2DPaintBox;
  App: TDemoApp;
  Avail: Boolean;
begin
  Application.Initialize();
  F := TForm.Create(nil);
  App := TDemoApp.Create();
  try
    F.Caption := 'Pascal Win64 Direct2D Demo';
    F.Width := 520;
    F.Height := 300;
    PB := TD2DPaintBox.Create(F);
    PB.Parent := F;
    PB.Align := alClient;
    PB.OnPaint := @App.HandlePaint;
    Avail := PB.IsAvailable();
    F.Show();
    PB.Invalidate();
    Application.ProcessMessages();

    if IsTestMode() then
    begin
      F.Width := 560;
      F.Height := 340;
      PB.Invalidate();
      Application.ProcessMessages();
      if (not Avail) or (App.PaintCount < 1) then
        Halt(2);
      WriteLn('GUI_D2D_DEMO_OK paints=', App.PaintCount);
    end
    else
      Application.Run();
  finally
    F.Free();
    App.Free();
  end;
end.
'@
  [System.IO.File]::WriteAllText("$OutRoot\examples\gui\gui_d2d_demo.pas", $d2dDemo, [System.Text.UTF8Encoding]::new($false))

  Get-ChildItem $OutRoot -Recurse -File | Where-Object { $_.Extension -in @('.o','.tmp') -or $_.Name -eq 'pascal_ide.ini' } | Remove-Item -Force

  $pyZip = @'
import hashlib, os, sys, zipfile
out_root = sys.argv[1]
rel_root = os.path.dirname(out_root)
zip_path = os.path.join(rel_root, "pascal-win64.zip")
sha_path = zip_path + ".sha256"
if os.path.exists(zip_path):
    os.remove(zip_path)
count = 0
with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
    for root, dirs, files in os.walk(out_root):
        dirs[:] = sorted(d for d in dirs if d != ".pbuild-cache")
        for f in sorted(files):
            if f.endswith(".o") or f == "pascal_ide.ini":
                continue
            full = os.path.join(root, f)
            arc = os.path.relpath(full, rel_root).replace("\\", "/")
            zf.write(full, arc)
            count += 1
digest = hashlib.sha256(open(zip_path, "rb").read()).hexdigest().upper()
open(sha_path, "w", encoding="utf-8", newline="\n").write(f"{digest} *pascal-win64.zip\n")
print(f"ZIP_FILES={count} ZIP_SIZE={os.path.getsize(zip_path)} SHA256={digest}")
'@
  [System.IO.File]::WriteAllText("$W\pack_zip.py", $pyZip, [System.Text.UTF8Encoding]::new($false))
  & python "$W\pack_zip.py" $OutRoot
  if ($LASTEXITCODE -ne 0) { throw "pack_zip failed" }

  Write-Host "=== Release bin sizes ==="
  Get-ChildItem $BinDir -File | Select-Object Name, Length | Sort-Object Name | Format-Table -AutoSize
  Write-Host "WIN64_RELEASE_BUILD_OK"
} finally {
  Remove-Item -Recurse -Force $W -ErrorAction SilentlyContinue
}
