# DiffOS Shell Installer

The [DiffOS Shell
Installer](https://codeberg.org/DiffOS/shell-installer/) project
provides a shell script `diffos-install.sh` intended for use on a
Debian-like operating system to convert it into a DiffOS system.

## Usage

As root, install `wget` and download and invoke the script:

```
apt-get install wget
wget https://www.diffos.org/diffos-install.sh
bash ./diffos-install.sh
```

The script is intended to work on a freshly installed Debian system.
Read the script and execute commands manually if you are uncomfortable
trusting it to do the right thing.

Feel free to report failures and/or contribute changes to make the
script more robust.

## License

Any file in this project is free software: you can redistribute it
and/or modify it under the terms of the GNU Affero General Public
License as published by the Free Software Foundation, either version 3
of the License, or (at your option) any later version.

See the file [COPYING](COPYING) or
[https://www.gnu.org/licenses/agpl-3.0.en.html] for license text.
