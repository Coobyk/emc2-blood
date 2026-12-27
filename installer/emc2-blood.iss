; Emc² Blood Windows installer (Inno Setup 6)
#define AppName "Emc² Blood"
#ifndef AppVersion
  #define AppVersion "0.5.1"
#endif
#define AppPublisher "Coobyk"

[Setup]
AppId={{6D5F0E52-6A4D-4A49-9C40-9E9F2B5B5A11}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\Emc2-Blood
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..
OutputBaseFilename=emc2-blood-setup-{#AppVersion}
SetupIconFile=..\assets\brand\icon.ico
UninstallDisplayIcon={app}\emc2.exe
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Additional icons:"

[Files]
Source: "..\dist\emc2.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\dist\emc2-cli.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\dist\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\dist\fonts\*"; DestDir: "{app}\fonts"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\emc2.exe"
Name: "{autoprograms}\{#AppName} CLI"; Filename: "{app}\emc2-cli.exe"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\emc2.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\emc2.exe"; Description: "Launch {#AppName}"; Flags: nowait postinstall skipifsilent
