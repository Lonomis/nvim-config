To generate SSH Key

Command:
ssh-keygen -t ed25519 -C "<Your key comment>" -f "<key file name>"

ssh-keygen : command to create SSH key
-t : flag for type
ed25519 : key type ed25519
-C : flag for comment
"<Your key comment>" : Comment of your key
-f : Name of your file key. This takes full file path.[Default is ~/.ssh/id_<key type>]

After that, your ssh key will be generated inside your selected folder.
[Default folder is ~/.ssh]
It will generate 2 files
  1. <Name of your key file>
  2. <Name of your key file>.pub

DO NOT SHARE THE KEY FILE, SHARE ONLY THE PUBLIC KEY FILE (.pub file)

To share your public key
Command:
cat <Name of your key file>.pub

Then copy the content of the public key file and put it on anywhere that need the public key

In this example will be for Github for now

To connect to your github. You have to add public key with your github first.
Then try connect it from your shell with command:

ssh -T git@github.com
Then type yes when prompt whether you trust GitHub's server fingerprint the first time you connect.
Then it will save the fingerprint to ~/.ssh/knwon_hosts
Now you have connected to Github through SSH
