SUMMARY = "Set ostree remote server"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

inherit allarch

SRC_URI = "file://remote-server.conf"

S = "${WORKDIR}"

#OSTREE_GPGKEY_FILE ?= "file://gpg-keyfile"
OSTREE_REMOTE_NAME ?= "adcs"
OSTREE_REMOTE_URL ?= "http://adcs-buildserver.adlinktech.com:8888/api/v3"

#SRC_URI:append = " ${OSTREE_GPGKEY_FILE}"

do_configure() {
	sed -e "s,@OSTREE_REMOTE_NAME@,${OSTREE_REMOTE_NAME},g" -i ${S}/remote-server.conf
	sed -e "s,@OSTREE_REMOTE_URL@,${OSTREE_REMOTE_URL},g" -i ${S}/remote-server.conf
#	if [ -f ${WORKDIR}/${OSTREE_GPGKEY_FILE} ]; then
#		echo "gpg-verify=true" >> ${S}/remote-server.conf
#		echo "gpgkeypath=/etc/pki/ostree/${OSTREE_GPGKEY_FILE##*/}" >> ${S}/remote-server.conf
#	fi
}

do_install() {
	install -dm 0755 ${D}/etc
	install -dm 0755 ${D}/etc/ostree
	install -dm 0755 ${D}/etc/ostree/remotes.d
	install -m 0644 ${WORKDIR}/remote-server.conf ${D}/etc/ostree/remotes.d/
#	if [ -f ${WORKDIR}/${OSTREE_GPGKEY_FILE} ]; then
#		install -dm 0755 ${D}/etc/pki
#		install -dm 0755 ${D}/etc/pki/ostree
#               install -m 0644 ${WORKDIR}/${OSTREE_GPGKEY_FILE##*/} ${D}/etc/pki/ostree/${OSTREE_GPGKEY_FILE##*/}" >> ${S}/remote-server.conf
#	fi
}


FILES:${PN} += "/etc/ostree/remotes.d/"
#FILES:${PN}:append = "/etc/pki/ostree/"
