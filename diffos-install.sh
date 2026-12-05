#!/bin/sh

# Copyright (C) 2026 Simon Josefsson <simon@josefsson.org>
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

set -eux

. /etc/os-release

if test "$ID" = "diffos"; then
    VERSION_CODENAME=$(echo $VERSION_CODENAME | sed 's/diffos-//')
fi

if ! test -f /etc/apt/trusted.gpg.d/diffos-archive-keyring.asc; then
    (echo "
601 Configuration
Config-Item: Acquire::Send-URI-Encoded=1

600 URI Acquire
URI: http://deb.diffos.org/diffos/pool/$VERSION_CODENAME/d/diffos-archive-keyring/diffos-archive-keyring_2026.11.19_all.deb
Filename: ./diffos-archive-keyring_2026.11.19_all.deb

"; sleep 5) | /usr/lib/apt/methods/http | tee /dev/stderr | grep '^201 URI Done'

    echo 'b2b3000d49898c09c5e99a8654322035c33d75d1cfbd6c0a01aec7d5b65622dc  diffos-archive-keyring_2026.11.19_all.deb' | sha256sum -c

    dpkg -i diffos-archive-keyring_2026.11.19_all.deb
    rm -fv diffos-archive-keyring_2026.11.19_all.deb
fi

if test -f /etc/apt/sources.list; then
    mv -v /etc/apt/sources.list /etc/apt/sources.list-before-diffos
fi

if test -f /etc/apt/sources.list.d/debian.sources; then
    mv -v /etc/apt/sources.list.d/debian.sources /etc/apt/sources.list.d/debian.sources-before-diffos
fi

cat<<EOF > /etc/apt/sources.list.d/diffos.sources
Types: deb
URIs: http://deb.diffos.org/diffos
Suites: diffos-$VERSION_CODENAME diffos-$VERSION_CODENAME-updates
Components: main
Signed-By: /usr/share/keyrings/diffos-archive-keyring.gpg

Types: deb
URIs: http://deb.diffos.org/diffos-security
Suites: diffos-$VERSION_CODENAME-security
Components: main
Signed-By: /usr/share/keyrings/diffos-archive-keyring.gpg
EOF

apt-get update

DEBIAN_FRONTEND="noninteractive" apt-get reinstall -q -y base-files

# Re-install of base-files doesn't modify /etc/motd by default.
cp -fv /usr/share/base-files/motd /etc/motd

apt-get dist-upgrade -uy

exit 0
