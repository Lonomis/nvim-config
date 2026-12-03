Exercise 1:

1. The Internet began as a small research network in the late 1960s. Its designers wanted computers at different universities to share data, even if some links between them failed.

2. The key idea was packet switching. Instead of holding one fixed line open, a message is cut into small packets, and each packet finds its own way to the destination.

4. IPv6 fixes the shortage with 128-bit addresses. It is slowly replacing IPv4, but most home networks still use both side by side.

5. Humans prefer names to numbers, so DNS was invented. It works like a phone book, turning a name such as example.com into an IP address.

7. Inside a home, NAT lets many devices share one public IP address. The router keeps a table of which inside device started each connection.

8. TCP makes delivery reliable. It numbers the packets, asks for missing ones again, and puts everything back in the right order.

10. Ports let one computer run many network services at once. A web server usually listens on port 443, and SSH listens on port 22.

11. A firewall decides which packets may pass. On Linux, tools like nftables let you write rules that allow, drop or forward traffic.

the key used

jjjjdapjjjj.jjjj.jjjj.

#!/bin/bash
# total how many files each user owns
user="$1"
total=0
counter=0
for f in /home/$user/*; do
    total=$((total + 1))
    counter=$((counter + 2))
done
echo "$user has $total files"
echo "account check: $total"
# the user above is only an example

the key used
first part (From count --> total)
:%s/count/total/g<Enter>u:%s/\<count\>/total/g<Enter>

second part (From name --> user)
move the cursor to the word "name" then
*cgnuser<Esc>....
