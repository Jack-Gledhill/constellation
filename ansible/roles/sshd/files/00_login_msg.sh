#! /usr/bin/env bash
# /etc/profile.d/00_login_msg.sh

colour() {
    echo "\033[$1m"
}

blue=$(colour 34)
gray=$(colour 90)
cyan=$(colour 36)
bold=$(colour 1)
reset=$(colour 0)

kernel_version="Linux $(uname -r)"
os_name="Unknown"
if [ -r /etc/os-release ]; then
    . /etc/os-release
    os_name="${PRETTY_NAME}"
fi

uptime=$(uptime | awk -F'( |,|:)+' '{print $6,$7",",$8,"hours,",$9,"minutes"}')
host_name=$(hostname -f)
ip_addr=$(ip -4 route get 1 2>/dev/null | sed -n 's/.* src \([0-9.]\+\).*/\1/p' | head -1)

echo -e "$bold$gray"
echo -e '   ______                 __       ____      __  _           '
echo -e '  / ____/___  ____  _____/ /____  / / /___ _/ /_(_)___  ____ '
echo -e ' / /   / __ \/ __ \/ ___/ __/ _ \/ / / __ `/ __/ / __ \/ __ \'
echo -e '/ /___/ /_/ / / / (__  ) /_/  __/ / / /_/ / /_/ / /_/ / / / /'
echo -e '\____/\____/_/ /_/____/\__/\___/_/_/\__,_/\__/_/\____/_/ /_/ '
echo -e "$reset"
echo -e "    🖥️  ${blue}OS:           $cyan$bold$os_name$reset"
echo -e "    ⚙️  ${blue}Kernel:       $cyan$bold$kernel_version$reset"
echo -e "    🕓 ${blue}Uptime:       $cyan$bold$uptime$reset"
echo -e "    🏠 ${blue}Hostname:     $cyan$bold$host_name$reset"
echo -e "    🌐 ${blue}IPv4 address: $cyan$bold$ip_addr$reset"
echo ""