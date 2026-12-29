[Setup]
AppId=io.github.zyshopify.independent-chrome
AppName=Independent Chrome
AppVersion=1.0.0
AppPublisher=Independent Chrome contributors
AppPublisherURL=https://github.com/ZY-OpenSource/independent-chrome
DefaultDirName={localappdata}\Programs\Independent Chrome
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\Independent Chrome.exe
OutputDir=release
OutputBaseFilename=IndependentChrome-Windows-x64-Setup
Compression=lzma2/fast
SolidCompression=yes
WizardStyle=modern
[Files]
Source: "dist\windows\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
[Icons]
Name: "{autoprograms}\Independent Chrome"; Filename: "{app}\Independent Chrome.exe"
Name: "{autodesktop}\Independent Chrome"; Filename: "{app}\Independent Chrome.exe"
