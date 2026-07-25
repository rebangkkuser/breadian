# Breadian GNU/Linux
Breadian is a beginner&developer-friendly Linux distribution, based on Debian GNU/Linux.
Breadian is currently focused on ARM64, primarily on Android devices (using [proot-distro](https://github.com/termux/proot-distro) or [chroot-distro](https://github.com/sabamdarif/chroot-distro))

## Installing Breadian
#### Required packages: `python3`, `proot`, `proot-distro`, or `chroot-distro`
#### Required apps: [Termux](https://github.com/termux/termux-app), [Termux: X11](https://github.com/termux/termux-x11) (optional)

## Installing (Non-root, using proot)
First, install Python 3, PRoot and Git

```bash
pkg install python3 proot git
```

Now, install proot-distro
```bash
pip install proot-distro
```

Clone this repository and enter

```bash
cd ~
git clone https://github.com/rebangkkuser/breadian.git && cd breadian
```

Download the latest rootfs from [GitHub Releases](https://github.com/rebangkkuser/breadian/releases)
Move the latest rootfs to the Git repository 
```bash
mv /path/to/rootfs.tar.xz ~/breadian/build/rootfs.tar.xz
```

Enter the build folder and build 
```bash
cd build && proot-distro build
```

## Installing (Root, using chroot)

First, install Python 3 and Git

```bash
pkg install python3 git
```

Now, install chroot-distro
```bash
pip install chroot-distro
```

Clone this repository and enter

```bash
cd ~
git clone https://github.com/rebangkkuser/breadian.git && cd breadian
```

Download the latest rootfs from [GitHub Releases](https://github.com/rebangkkuser/breadian/releases)
Move the latest rootfs to the Git repository 
```bash
mv /path/to/rootfs.tar.xz ~/breadian/build/rootfs.tar.xz
```

Enter the build folder and build 
```bash
cd build && chroot-distro build
```

or more simple
```bash
cd build && make essentials && make -j$(nproc) (proot or chroot)-distro
```
## Releases

### Breadian 1 "Bacon" (testing)
![Screenshot](assets/screenshot.jpg)
This version is based on the current Debian testing version, forky (14). 
Comes with:
- Xfce Desktop Environment 4.20
- dpkg 1.23.7 (arm64)
- rpm 6.0.1 (arm64)
- apt 3.3.1 (arm64)
- aptitude 0.8.13 (g++) (arm64)
