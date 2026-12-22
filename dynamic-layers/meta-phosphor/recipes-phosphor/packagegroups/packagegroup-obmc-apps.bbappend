VIRTUAL-RUNTIME_obmc-sensors-hwmon ?= "dbus-sensors"
VIRTUAL-RUNTIME_obmc-fan-control ?= ""
VIRTUAL-RUNTIME_obmc-inventory-manager ?= "entity-manager"
VIRTUAL-RUNTIME_obmc-chassis-state-manager ?= ""
VIRTUAL-RUNTIME_obmc-fan-presence ?= ""
VIRTUAL-RUNTIME_obmc-discover-system-state ?= ""
VIRTUAL-RUNTIME_obmc-bmc-state-manager ?= ""
VIRTUAL-RUNTIME_obmc-host-state-manager ?= ""

PACKAGES += "${PN}-redfish-ostree"

SUMMARY:${PN}-redfish-ostree = "Redfish-Ostree applications"
RDEPENDS:${PN}-redfish-ostree = " \
        phosphor-software-manager-redfish-ostree \
        ${PN}-bmcweb \
        ${PN}-user-mgmt \
        ${PN}-webui \
"
