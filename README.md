Asha Network Refresher

What it is
asha.sh is a Bash helper script that:

brings a network interface down
assigns a random MAC address
brings the interface back up
removes old IP addresses
requests a new DHCP lease
What it is used for
Use it when you want to:

refresh your network identity
force a new MAC address
get a new IP address from DHCP
reset an Ethernet interface quickly
Dependencies
This script requires:

sudo
ip command
macchanger
dhclient
How to use
Open asha.sh
change INTERFACE="eth0" to your actual interface name, for example wlan0 or eth1

run:
bash asha.sh

Keep or delete?
Keep it if:

you do network privacy testing
you want an easy way to randomize MAC and renew DHCP
Delete it if:

you do not need MAC randomization
you do not want to change your network interface configuration
you are not sure what it does
