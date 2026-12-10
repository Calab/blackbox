# Wraps the prebuilt PyInstaller binary; nothing is compiled here.
# Built by build-rpm.sh, which passes the version and the source folder.
Name:           csd-blackbox
Version:        %{app_version}
Release:        1
Summary:        Black Box deduction game
License:        GPL-3.0-or-later
URL:            https://github.com/Calab/csd-blackbox
BuildArch:      x86_64
Requires:       openal-soft
Requires:       pulseaudio-libs

# The binary bundles its own Python and libraries: no stripping, no debug
# package, and no dependencies scanned from the bundled files.
AutoReqProv:    no
%global debug_package %{nil}
%global __strip /bin/true
%global _build_id_links none

%description
CSD Black Box is a deduction game. Hidden spheres sit on a grid; fire
rays from the border squares and work out where the spheres are.

%install
install -Dm755 %{src_dir}/dist/csd-blackbox %{buildroot}%{_bindir}/csd-blackbox
install -Dm644 %{src_dir}/packaging/linux/ca.csd.blackbox.desktop %{buildroot}%{_datadir}/applications/ca.csd.blackbox.desktop
install -Dm644 %{src_dir}/packaging/linux/ca.csd.blackbox.metainfo.xml %{buildroot}%{_datadir}/metainfo/ca.csd.blackbox.metainfo.xml
install -Dm644 %{src_dir}/packaging/linux/icons/ca.csd.blackbox.png %{buildroot}%{_datadir}/icons/hicolor/256x256/apps/ca.csd.blackbox.png
install -Dm644 %{src_dir}/LICENSE %{buildroot}%{_licensedir}/%{name}/LICENSE

%files
%{_bindir}/csd-blackbox
%{_datadir}/applications/ca.csd.blackbox.desktop
%{_datadir}/metainfo/ca.csd.blackbox.metainfo.xml
%{_datadir}/icons/hicolor/256x256/apps/ca.csd.blackbox.png
%license %{_licensedir}/%{name}/LICENSE
