; Inno Setup script for the Windows installer.
; Built by the release workflow, which passes the version and output folder:
;   ISCC /DAppVersion=1.0.2 /DSourceExe=<path to csd-blackbox.exe> /O<out dir> csd-blackbox.iss
; Per-user install by default (no admin prompt); the user may choose all-users.

#ifndef AppVersion
  #error Pass the version with /DAppVersion=x.y.z
#endif
#ifndef SourceExe
  #define SourceExe "..\..\dist\csd-blackbox.exe"
#endif

#define AppName "CSD Black Box"

[Setup]
; Never change this GUID: Windows uses it to recognise upgrades and the uninstaller.
AppId={{23F41248-5E18-4D1A-B27F-0D08C8114B40}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=CSD
AppPublisherURL=https://csd.ca
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
LicenseFile=..\..\LICENSE
SetupIconFile=app.ico
UninstallDisplayIcon={app}\csd-blackbox.exe
OutputBaseFilename=csd-blackbox-{#AppVersion}-windows-x86_64-setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
WizardStyle=modern

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; Flags: unchecked

[Files]
Source: "{#SourceExe}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\csd-blackbox.exe"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\csd-blackbox.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\csd-blackbox.exe"; Description: "Launch {#AppName}"; Flags: nowait postinstall skipifsilent
