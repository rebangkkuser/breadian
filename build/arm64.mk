BLACK   = \033[30m
RED     = \033[31m
GREEN   = \033[32m
YELLOW  = \033[33m
BLUE    = \033[34m
MAGENTA = \033[35m
CYAN    = \033[36m
WHITE   = \033[37m
RESET   = \033[0m

.PHONY: install_rootfs proot-distro chroot-distro resolvedeps essentials

.ONESHELL: essentials

essentials: resolvedeps install_rootfs warn

warn:
	@echo "This script is only for arm64"

resolvedeps:
	bash resdeps.sh

install_rootfs:
	@echo -e "$(YELLOW)[I]$(RESET) Installing rootfs from: https://github.com/rebangkkuser/breadian/releases/download/bacon/Breadian-Xfce-1.0-Bacon-20260713_arm64.tar.xz"
	@curl -fsSL https://github.com/rebangkkuser/breadian/releases/download/bacon/Breadian-Xfce-1.0-Bacon-20260713_arm64.tar.xz -o "rootfs.tar.xz"

proot-distro:
	proot-distro build

chroot-distro:
	chroot-distro build
