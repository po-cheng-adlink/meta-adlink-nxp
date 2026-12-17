FILESEXTRAPATHS:append := "${THISDIR}/files:"

SRC_URI:append:sota = " \
file://0001-Feature-Add-ostree-update-shared-state-header-and-bu.patch \
file://0002-Feature-Support-ostree-URI-shapes-in-parseSimpleUpda.patch \
file://0003-Feature-Add-doOstreeUpdate-SimpleUpdate-dispatch-and.patch \
file://0004-Feature-Gate-Manager.Reset-on-firmware-updates-and-r.patch \
"

PACKAGECONFIG += "redfish-ostree-update"
PACKAGECONFIG[redfish-ostree-update]="-Dredfish-ostree-update=enabled,-Dredfish-ostree-update=disabled"

EXTRA_OEMESON:append = " -Dbmcweb-logging='debug' -Dredfish-dbus-log='enabled'"
