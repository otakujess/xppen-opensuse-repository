# XP-Pen Repository for openSUSE

Custom RPM repository for the XP-Pen Linux Driver.

## Features

* Automated RPM packaging
* Automatic release incrementing
* RPM signing
* Repository metadata generation
* Repository metadata signing
* One-command update workflow

## Usage

Run:

```bash
~/xppen-maintainer/update-xppen.sh
```

The script will:

1. Increment the RPM release
2. Build the RPM
3. Sign the RPM
4. Publish it to the repository
5. Regenerate repository metadata
6. Sign repository metadata
7. Refresh the repository

## Repository

Install with:

```bash
sudo zypper ar file:///srv/repo/xppen xppen
sudo zypper refresh
sudo zypper install xp-pen-driver
```
