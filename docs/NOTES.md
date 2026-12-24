1- cat /etc/os-release

NAME="AlmaLinux"
VERSION="9.9 (Chartreuse Bobcat)"
ID="almalinux"
ID_LIKE="rhel centos fedora"
VERSION_ID="9.9"
PLATFORM_ID="platform:el9"
PRETTY_NAME="AlmaLinux 9.9 (Chartreuse Bobcat)"
ANSI_COLOR="0;34"
LOGO="fedora-logo-icon"
CPE_NAME="cpe:/o:almalinux:almalinux:9::baseos"
HOME_URL="https://almalinux.org/"
DOCUMENTATION_URL="https://wiki.almalinux.org/"
BUG_REPORT_URL="https://bugs.almalinux.org/"

ALMALINUX_MANTISBT_PROJECT="AlmaLinux-9"
ALMALINUX_MANTISBT_PROJECT_VERSION="9.9"
REDHAT_SUPPORT_PRODUCT="AlmaLinux"
REDHAT_SUPPORT_PRODUCT_VERSION="9.9"
SUPPORT_END=2032-06-01

2- hostnamectl
 Static hostname: vm-lab
       Icon name: computer-vm
         Chassis: vm 🖴
      Machine ID: 94bffc78d7004060a32b0deeef522d3a
         Boot ID: e0cf25b670a34c6e9d61ce78c3aadb38
  Virtualization: microsoft
Operating System: AlmaLinux 9.9 (Chartreuse Bobcat)
     CPE OS Name: cpe:/o:almalinux:almalinux:9::baseos
          Kernel: Linux 5.14.0-741.27.1.el9_9.x86_64
    Architecture: x86-64
 Hardware Vendor: Microsoft Corporation
  Hardware Model: Virtual Machine
Firmware Version: Hyper-V UEFI Release v4.1

3- uptime
 21:47:07 up 5 min,  1 user,  load average: 0.04, 0.02, 0.00
[azureuser@vm-lab ~]$ free -h
               total        used        free      shared  buff/cache   available
Mem:           887Mi       361Mi       504Mi       7.0Mi       154Mi       525Mi
Swap:             0B          0B          0B
[azureuser@vm-lab ~]$ df -h
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        402M     0  402M   0% /dev
tmpfs           444M     0  444M   0% /dev/shm
tmpfs           178M  5.0M  173M   3% /run
efivarfs        128M   32K  128M   1% /sys/firmware/efi/efivars
/dev/sda4        29G  1.1G   28G   4% /
/dev/sda3       960M  148M  813M  16% /boot
/dev/sda2       200M  7.7M  193M   4% /boot/efi
tmpfs            89M     0   89M   0% /run/user/1000



4- lsblk
NAME   MAJ:MIN RM  SIZE RO TYPE MOUNTPOINTS
sda      8:0    0   30G  0 disk
├─sda1   8:1    0    1M  0 part
├─sda2   8:2    0  200M  0 part /boot/efi
├─sda3   8:3    0    1G  0 part /boot
└─sda4   8:4    0 28.8G  0 part /


5- ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc mq state UP group default qlen 1000
    link/ether 38:33:c5:ff:a5:bc brd ff:ff:ff:ff:ff:ff
    inet 10.0.0.4/24 brd 10.0.0.255 scope global noprefixroute eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::3a33:c5ff:feff:a5bc/64 scope link noprefixroute
       valid_lft forever preferred_lft forever



6- systemctl status sshd
● sshd.service - OpenSSH server daemon
     Loaded: loaded (/usr/lib/systemd/system/sshd.service; enabled; preset: enabled)
     Active: active (running) since Wed 2026-12-23 21:42:11 UTC; 6min ago
       Docs: man:sshd(8)
             man:sshd_config(5)
   Main PID: 1297 (sshd)
      Tasks: 1 (limit: 5132)
     Memory: 7.4M (peak: 8.7M)
        CPU: 40ms
     CGroup: /system.slice/sshd.service
             └─1297 "sshd: /usr/sbin/sshd -D [listener] 0 of 10-100 startups"

Dec 23 21:42:11 vm-lab systemd[1]: Starting OpenSSH server daemon...
Dec 23 21:42:11 vm-lab sshd[1297]: Server listening on 0.0.0.0 port 22.
Dec 23 21:42:11 vm-lab sshd[1297]: Server listening on :: port 22.
Dec 23 21:42:11 vm-lab systemd[1]: Started OpenSSH server daemon.


