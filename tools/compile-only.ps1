param([string]$Out = "$env:TEMP\DshLauncher-audit.exe")
# compile-only: rebuild.ps1 的第 1 步，不安装不重启。用于提交前验证编译。
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $PSScriptRoot
$csc = 'C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$a = @('/nologo','/codepage:65001','/target:winexe','/platform:anycpu','/optimize+',
  "/win32icon:$dir\dsh.ico","/win32manifest:$dir\app.manifest","/out:$Out",
  "/resource:$dir\logo256.png,DshLogo.png",
  '/r:System.dll','/r:System.Core.dll','/r:System.Windows.Forms.dll','/r:System.Drawing.dll','/r:System.Management.dll',
  "$dir\DshLauncher.cs","$dir\DshMenu.cs")
& $csc @a
exit $LASTEXITCODE
