Exercise 1:

3. Every device on a network needs an address. IPv4 addresses look like 192.168.1.10 and give about four billion combinations, which turned out not to be enough.

6. A router connects different networks together. Your home router links your local network to your internet provider and decides where each packet should go next.

9. UDP is the simpler cousin of TCP. It sends packets without checking that they arrive, which is perfect for video calls and games where speed matters more.

12. Building your own router ties all of these ideas together. You will configure addresses, DNS, NAT and firewall rules yourself, and see each layer working.

the key used

dap.jj..jj..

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
*cgnuser<C-c>....
