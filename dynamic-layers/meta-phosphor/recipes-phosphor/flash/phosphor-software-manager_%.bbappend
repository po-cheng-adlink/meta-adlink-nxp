FILESEXTRAPATHS:append := "${THISDIR}/files:"

SRC_URI:append:sota = " \
file://0001-redfish-ostree-Add-build-wiring-and-feature-gates.patch \
file://0002-redfish-ostree-Add-daemon-skeleton-and-control-objec.patch \
file://0003-redfish-ostree-Add-ostree-command-helper.patch \
file://0004-redfish-ostree-Add-deployment-objects-and-state-mach.patch \
file://0005-redfish-ostree-Wire-update-orchestration-and-associa.patch \
file://0006-redfish-ostree-Add-startup-recovery-and-associations.patch \
file://0007-redfish-ostree-add-EnvironmentFile-runtime-config.patch \
file://0008-redfish-ostree-Add-pure-helpers-and-complete-unit-te.patch \
"

PACKAGECONFIG += "redfish-ostree"
PACKAGECONFIG[redfish-ostree]="-Dredfish-ostree=enabled -Dimage-updater=disabled -Ddownload-manager=disabled -Dversion-software-manager=disabled -Dusb-code-update=disabled,-Dredfish-ostree=disabled -Dimage-updater=enabled -Ddownload-manager=enabled -Dversion-software-manager=enabled -Dusb-code-update=enabled"

SOFTWARE_MGR_PACKAGES:sota = "${PN}-redfish-ostree"

FILES:${PN}-side-switch += "\
    ${bindir}/phosphor-redfish-ostree \
"

DBUS_SERVICE:${PN}-redish-ostree += "xyz.openbmc_project.Software.Ostree.service"

RDEPENDS:${PN}:sota += "ostree libubootenv"

