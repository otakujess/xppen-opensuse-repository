Name:           xp-pen-driver
Version:        4.0.15
Release:        3%{?dist}
Summary:        XP-Pen Linux Driver
Vendor:  Jess De Villiers XP-Pen Repository South Africa
License:        Proprietary
BuildArch:      x86_64

%description
XP-Pen Linux Driver.

%install

mkdir -p %{buildroot}/usr/lib
mkdir -p %{buildroot}/usr/share/applications
mkdir -p %{buildroot}/usr/share/icons/hicolor/256x256/apps

cp -a /usr/lib/pentablet %{buildroot}/usr/lib/
cp /usr/share/applications/xppentablet.desktop \
   %{buildroot}/usr/share/applications/

cp /usr/share/icons/hicolor/256x256/apps/xppentablet.png \
   %{buildroot}/usr/share/icons/hicolor/256x256/apps/

%files
/usr/lib/pentablet
/usr/share/applications/xppentablet.desktop
/usr/share/icons/hicolor/256x256/apps/xppentablet.png

%changelog
* Mon Jun 22 2026 Jess <jessjohndevilliers18@gmail.com> - 4.0.15-1
- Initial package
