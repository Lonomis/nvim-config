# First Hop Note

1. The dst MAC on the card belongs to your gateway, not to example.com. Why?
    - Because example.com is located outside my network. In order to reach host outside my network, my host need to reach it through default gateway, which is a router on my network, so the default gateway must becomde my first destination hop. Hence the reason on why dst MAC belongs to my gateway.

2. Do the same lookup by hand in PowerShell: your MAC and IP with *ipconfig /all*, the gateway's MAC with *arp -a*. Put the WSL and Windows values side by side. Why is WSL's dst MAC different from Windows's dst MAC?
    - Because WSL is inside Windows network. So in order to reach example.com, it need to pass through WSL's router and pass through Windows's router. Then it will reach the internet at the end. On the other hand, Windows just need to pass through Windows's router only to reach the internet.

3. Look up the maker prefixes of your WSL MAC and your Windows MAC. What do they tell you about each NIC?
    - WSL MAC is Microsoft as it is a Virtual NIC from Microsoft.
    - Windows MAC is ASRock as it is a Real MAC on NIC of my mainboard (which is ASRock)

4. Why does the script ping the gateway before reading ip neigh?
    - In case of Stale ARP cache, so it need to ping to refresh the ARP cache.

# Stretch Note

L3 Network src IP and dst IP and L4 Transport src port random, dst port will be still the same on every card
L2 Data Link src MAC and dst MAC will be changed on every card.

The reason is src and dst IP and port is like a main target for the communication between host, while src and dst MAC is like a sub target before the data can reach the main target.
