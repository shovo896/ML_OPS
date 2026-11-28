
┌─────────────────────────────────────────┐
│            PORIDHI TERMINAL             │
│                                         │
│    MLOps | DevOps | AI | Cybersecurity  │
└─────────────────────────────────────────┘

💡 This terminal is part of Poridhi's hands-on learning experience
📚 Practice real-world scenarios in a safe environment
To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.

poridhian@cc95a7bec23a4f93:~$ sudo ip neths add ns0 
Object "neths" is unknown, try "ip help".
poridhian@cc95a7bec23a4f93:~$ sudo ip netns add ns0
poridhian@cc95a7bec23a4f93:~$ sudo ip link add br0 type bridge
poridhian@cc95a7bec23a4f93:~$ ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: bond0: <BROADCAST,MULTICAST,MASTER> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default qlen 1000
    link/ether 2e:a4:6e:f5:94:ca brd ff:ff:ff:ff:ff:ff
3: dummy0: <BROADCAST,NOARP> mtu 1500 qdisc noop state DOWN mode DEFAULT group default qlen 1000
    link/ether 8a:04:ea:22:0e:a6 brd ff:ff:ff:ff:ff:ff
4: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP mode DEFAULT group default qlen 1000
    link/ether 2e:b7:53:f6:f4:be brd ff:ff:ff:ff:ff:ff
5: wt0: <POINTOPOINT,MULTICAST,NOARP,UP,LOWER_UP> mtu 1280 qdisc fq_codel state UNKNOWN mode DEFAULT group default qlen 500
    link/none 
6: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default 
    link/ether f6:7d:dc:b4:c3:cc brd ff:ff:ff:ff:ff:ff
7: br0: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN mode DEFAULT group default qlen 1000
    link/ether be:3c:bd:59:a3:47 brd ff:ff:ff:ff:ff:ff
poridhian@cc95a7bec23a4f93:~$ sudo ip link set br0 up
poridhian@cc95a7bec23a4f93:~$ sudo ip addr add 192.168.0.1/16 dev br0
poridhian@cc95a7bec23a4f93:~$ sudo ip addr show dev br0
7: br0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default qlen 1000
    link/ether be:3c:bd:59:a3:47 brd ff:ff:ff:ff:ff:ff
    inet 192.168.0.1/16 scope global br0
       valid_lft forever preferred_lft forever
poridhian@cc95a7bec23a4f93:~$ ping 192.168.0.1 -c 3
ping: socktype: SOCK_RAW
ping: socket: Operation not permitted
ping: => missing cap_net_raw+p capability or setuid?
poridhian@cc95a7bec23a4f93:~$ sudo ip link add veth0 type veth peer name ceth0
poridhian@cc95a7bec23a4f93:~$ sudo ip link set ceth0 neths ns0 
Error: either "dev" is duplicate, or "neths" is a garbage.
poridhian@cc95a7bec23a4f93:~$ sudo ip link set ceth0 netns ns0
poridhian@cc95a7bec23a4f93:~$ sudo ip link set veth0 master br0
poridhian@cc95a7bec23a4f93:~$ sudo ip netns exec ns0 ip link set ceth0 up
poridhian@cc95a7bec23a4f93:~$ sudo ip link set veth0 up
poridhian@cc95a7bec23a4f93:~$ sudo ip link set lo up
poridhian@cc95a7bec23a4f93:~$ sudo ip addr add 192.168.0.2/16 dev ceth0
Cannot find device "ceth0"
poridhian@cc95a7bec23a4f93:~$ ip addr show 
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: bond0: <BROADCAST,MULTICAST,MASTER> mtu 1500 qdisc noqueue state DOWN group default qlen 1000
    link/ether 2e:a4:6e:f5:94:ca brd ff:ff:ff:ff:ff:ff
3: dummy0: <BROADCAST,NOARP> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 8a:04:ea:22:0e:a6 brd ff:ff:ff:ff:ff:ff
4: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP group default qlen 1000
    link/ether 2e:b7:53:f6:f4:be brd ff:ff:ff:ff:ff:ff
    inet 10.62.36.70/16 brd 10.62.255.255 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::2cb7:53ff:fef6:f4be/64 scope link 
       valid_lft forever preferred_lft forever
5: wt0: <POINTOPOINT,MULTICAST,NOARP,UP,LOWER_UP> mtu 1280 qdisc fq_codel state UNKNOWN group default qlen 500
    link/none 
    inet 100.80.201.122/16 brd 100.80.255.255 scope global wt0
       valid_lft forever preferred_lft forever
    inet6 fe80::98e3:d998:35c6:24df/64 scope link stable-privacy 
       valid_lft forever preferred_lft forever
6: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default 
    link/ether f6:7d:dc:b4:c3:cc brd ff:ff:ff:ff:ff:ff
    inet 172.17.0.1/16 brd 172.17.255.255 scope global docker0
       valid_lft forever preferred_lft forever
7: br0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether be:3c:bd:59:a3:47 brd ff:ff:ff:ff:ff:ff
    inet 192.168.0.1/16 scope global br0
       valid_lft forever preferred_lft forever
    inet6 fe80::bc3c:bdff:fe59:a347/64 scope link 
       valid_lft forever preferred_lft forever
9: veth0@if8: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue master br0 state UP group default qlen 1000
    link/ether 2e:f1:20:04:78:ca brd ff:ff:ff:ff:ff:ff link-netns ns0
    inet6 fe80::2cf1:20ff:fe04:78ca/64 scope link 
       valid_lft forever preferred_lft forever
poridhian@cc95a7bec23a4f93:~$ sudo ip netns exec ns0 bash
root@cc95a7bec23a4f93:/home/poridhian# ping 10.0.0.25
ping: connect: Network is unreachable
root@cc95a7bec23a4f93:/home/poridhian# route
Kernel IP routing table
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
root@cc95a7bec23a4f93:/home/poridhian# ip netns exec ns0 bash
root@cc95a7bec23a4f93:/home/poridhian# ip route add default via 191.168.0.1
Error: Nexthop has invalid gateway.
root@cc95a7bec23a4f93:/home/poridhian# sudo ip netns exec ns0 bash
root@cc95a7bec23a4f93:/home/poridhian# ping 10.0.0.25 -c 5 
ping: connect: Network is unreachable
root@cc95a7bec23a4f93:/home/poridhian# 
