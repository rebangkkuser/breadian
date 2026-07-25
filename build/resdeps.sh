#!/bin/bash

DEPS="curl"
checklinuxos() {
if [[ "$ID" == debian || "$ID_LIKE" == debian ]]; then
	PM=apt-get
	PMI=install
elif [[ "$ID" == fedora || "$ID_LIKE" == fedora || "$ID" == redhat || "$ID_LIKE" = redhat ]]; then
	PM=dnf
	PMI=install
fi

}

if [[ -f /etc/os-release ]]; then
	. /etc/os-release
	checklinuxos
elif [[ -v TERMUX_VERSION ]]; then
	PM=pkg
	PMI=install
fi


"$PM" "$PMI" "$DEPS"
