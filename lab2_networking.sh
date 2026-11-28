
┌─────────────────────────────────────────┐
│            PORIDHI TERMINAL             │
│                                         │
│    MLOps | DevOps | AI | Cybersecurity  │
└─────────────────────────────────────────┘

💡 This terminal is part of Poridhi's hands-on learning experience
📚 Practice real-world scenarios in a safe environment
To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.

poridhian@90e29dd05dc34204:~$ sudo ip netns add red
sudo ip netns list
red
poridhian@90e29dd05dc34204:~$ sudo ip link add veth-red type veth peer name veth-host
poridhian@90e29dd05dc34204:~$ ip link list
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: bond0: <BROADCAST,MULTICAST,MASTER> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default qlen 1000
    link/ether be:a6:a2:50:c8:af brd ff:ff:ff:ff:ff:ff
3: dummy0: <BROADCAST,NOARP> mtu 1500 qdisc noop state DOWN mode DEFAULT group default qlen 1000
    link/ether be:03:8e:ab:a9:8d brd ff:ff:ff:ff:ff:ff
4: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP mode DEFAULT group default qlen 1000
    link/ether c2:67:1c:2d:68:15 brd ff:ff:ff:ff:ff:ff
5: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default 
    link/ether f6:3c:f5:f2:0d:66 brd ff:ff:ff:ff:ff:ff
6: wt0: <POINTOPOINT,MULTICAST,NOARP,UP,LOWER_UP> mtu 1280 qdisc fq_codel state UNKNOWN mode DEFAULT group default qlen 500
    link/none 
7: veth-host@veth-red: <BROADCAST,MULTICAST,M-DOWN> mtu 1500 qdisc noop state DOWN mode DEFAULT group default qlen 1000
    link/ether 46:7b:e6:1e:5d:69 brd ff:ff:ff:ff:ff:ff
8: veth-red@veth-host: <BROADCAST,MULTICAST,M-DOWN> mtu 1500 qdisc noop state DOWN mode DEFAULT group default qlen 1000
    link/ether 1a:a1:a3:95:83:e5 brd ff:ff:ff:ff:ff:ff
poridhian@90e29dd05dc34204:~$ sudo ip  link set veth-red netns red 
poridhian@90e29dd05dc34204:~$ sudo ip link nethns exec red ip addr add 192.168.1.1/24 dev veth-red
Command "nethns" is unknown, try "ip link help".
poridhian@90e29dd05dc34204:~$ sudo ip netns exec red ip addr add 192.168.1.1/24 dev veth-red
poridhian@90e29dd05dc34204:~$ sudo ip netns exec red ip link set veth-red up
poridhian@90e29dd05dc34204:~$ sudo ip route add 192.168.1.1 dev veth-host
Error: Device for nexthop is not up.
poridhian@90e29dd05dc34204:~$ ping 192.168.1.1 -c 3 
ping: socktype: SOCK_RAW
ping: socket: Operation not permitted
ping: => missing cap_net_raw+p capability or setuid?
poridhian@90e29dd05dc34204:~$ sudo ip netns exec ed bash 
Cannot open network namespace "ed": No such file or directory
poridhian@90e29dd05dc34204:~$ sudo ip neths exec red bash 
Object "neths" is unknown, try "ip help".
poridhian@90e29dd05dc34204:~$ ping 192.168.1.2 -c 3
ping: socktype: SOCK_RAW
ping: socket: Operation not permitted
ping: => missing cap_net_raw+p capability or setuid?
poridhian@90e29dd05dc34204:~$ 
