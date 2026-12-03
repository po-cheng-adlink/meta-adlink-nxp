# Append to opembmc's systemd PACKAGECONFIG
PACKAGECONFIG:append = " \
acl \
ldconfig \
usrmerge \
rfkill \
xkbcommon \
link-udev-shared \
backlight \
binfmt \
gshadow \
hibernate \
idn \
ima \
kmod \
localed \
logind \
machined \
myhostname \
nss-mymachines \
nss-resolve \
quotacheck \
set-time-epoch \
sysvinit \
userdb \
utmp \
vconsole \
wheel-group \
"

# Due to no additional openbmc-phosphor in DISTRO_OVERRIDES
RRECOMMENDS:${PN}:append = " phosphor-systemd-policy"

# openbmc removed udev from original USERADD_PACKAGES="systemd udev"
# but append here cannot bring udev back to USERADD_PACKAGES because
# remove is last in operation precedence .
#USERADD_PACKAGES:${PN}:append = " udev"
