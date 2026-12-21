# First Hop Note

1. The dst MAC on the card belongs to your gateway, not to example.com. Why?
    - Because example.com is located outside my network. In order to reach host outside my network, my host need to reach it through default gateway, which is a router on my network, so the default gateway must becomde my first destination hop. Hence the reason on why dst MAC belongs to my gateway.

2. Do the same lookup by hand in PowerShell: your MAC and IP with *ipconfig /all*, the gateway's MAC with *arp -a*. Put the WSL and Windows values side by side. Why is WSL's dst MAC different from Windows's dst MAC?
    - Because WSL is inside Windows network. So in order to reach example.com, it need to pass through WSL's router (which is Windows itself) and pass through Windows's router. Then it will reach the internet at the end. On the other hand, Windows just need to pass through Windows's router only to reach the internet.

| WSL/Windows   | Your MAC          | Your IP       | Gateway IP    | Gateway MAC       |
|---------------|-------------------|---------------|---------------|-------------------|
| WSL           | 23:11:23:4a:a5:de | 101.11.0.1    | 101.11.0.0    | 23:11:23:55:a5:f3 |
| Windows       | 14:2f:aa:f2:a2:dd | 192.10.1.1    | 192.10.1.0    | 14:2f:aa:ff:aa:ef |

3. Look up the maker prefixes of your WSL MAC and your Windows MAC. What do they tell you about each NIC?
    - WSL MAC is Microsoft as it is a Virtual NIC from Microsoft.
    - Windows MAC is ASRock as it is a Real MAC on NIC of my mainboard (which is ASRock)

4. Why does the script ping the gateway before reading ip neigh?
    - In case of Stale ARP cache, so it need to ping to refresh the ARP cache.
    - Or if there is no entry for that IP in the ARP cache at all, so pinging it will store IP --> MAC pair into the ARP cache (if found).

# Stretch Note

L3 src IP will be the same as but src port will be picked randomly so it will changed for every card. Dst port is 443 on every card as we assume that we will call it through HTTPS protocol (which using port 443). Dst IP is differ per target host that user choose.
L2 Data Link src MAC and dst MAC will be the same on every card. Because we tried to communicate to other host on another network so src MAC will be out PC NIC and dst MAC will be gateway NIC.

