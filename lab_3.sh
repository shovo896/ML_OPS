# 1. Namespace ar bridge
sudo ip netns add ns0
sudo ip link add br0 type bridge
sudo ip link set br0 up
sudo ip addr add 192.168.0.1/16 dev br0

# 2. Veth pair (virtual cable)
sudo ip link add veth0 type veth peer name ceth0
sudo ip link set ceth0 netns ns0
sudo ip link set veth0 master br0
sudo ip link set veth0 up

# 3. ns0 configure (lo, ceth0, IP, default route)
sudo ip netns exec ns0 ip link set lo up
sudo ip netns exec ns0 ip link set ceth0 up
sudo ip netns exec ns0 ip addr add 192.168.0.2/16 dev ceth0
sudo ip netns exec ns0 ip route add default via 192.168.0.1

# 4. NAT + forwarding (internet access)
sudo sysctl -w net.ipv4.ip_forward=1
sudo iptables -t nat -A POSTROUTING -s 192.168.0.0/16 -j MASQUERADE
sudo iptables --append FORWARD --in-interface br0 --jump ACCEPT
sudo iptables --append FORWARD --out-interface br0 --jump ACCEPT

# 5. Test
sudo ip netns exec ns0 ping -c 5 192.168.0.1
sudo ip netns exec ns0 ping -c 5 10.0.0.25
sudo ip netns exec ns0 ping -c 5 8.8.8.8
