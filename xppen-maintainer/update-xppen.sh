#!/bin/bash

set -e

SPEC=~/rpmbuild/SPECS/xp-pen-driver.spec

increment_release() {
    CURRENT=$(grep '^Release:' "$SPEC" | awk '{print $2}' | cut -d'%' -f1)
    NEW=$((CURRENT + 1))

    sed -i "s/^Release:.*/Release:        ${NEW}%{?dist}/" "$SPEC"

    echo "Release bumped: $CURRENT -> $NEW"
}

increment_release

VERSION=$(grep '^Version:' "$SPEC" | awk '{print $2}')
RELEASE=$(grep '^Release:' "$SPEC" | awk '{print $2}' | cut -d'%' -f1)

echo "=================================="
echo " XP-Pen Repository Updater"
echo "=================================="
echo
echo "Version: $VERSION"
echo "Release: $RELEASE"
echo

echo "[1/6] Building RPM..."

rpmbuild -bb ~/rpmbuild/SPECS/xp-pen-driver.spec

RPMFILE=$(find ~/rpmbuild/RPMS -name "*.rpm" | sort | tail -1)

echo
echo "[2/6] Signing RPM..."

rpm --addsign "$RPMFILE"

echo
echo "[3/6] Publishing RPM..."

sudo rm -f /srv/repo/xppen/xp-pen-driver-*.rpm
sudo cp -f "$RPMFILE" /srv/repo/xppen/

echo
echo "[4/6] Updating metadata..."

sudo createrepo_c --update /srv/repo/xppen

echo
echo "[5/6] Signing repomd.xml..."


TMP_SIG=/tmp/repomd.xml.asc

gpg \
    --default-key 83FA7771D7B0528C \
    --detach-sign \
    --armor \
    -o "$TMP_SIG" \
    /srv/repo/xppen/repodata/repomd.xml

sudo cp "$TMP_SIG" /srv/repo/xppen/repodata/repomd.xml.asc
rm -f "$TMP_SIG"
echo
echo "[6/6] Refreshing repo..."

sudo zypper refresh xppen

echo
echo "=================================="
echo " Repository Updated Successfully"
echo "=================================="

echo
echo "Current package:"
rpm -q xp-pen-driver
