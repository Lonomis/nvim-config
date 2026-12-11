# Quiz 1
A script is about to *cd* into the path the user gave.
Test: -d
Why: 
  -d check if the path is a directory so *cd* can access it. 
  -e check if it is exists for both directory and file. Too wide.
  -f check if it is a file. *cd* cannot change to file so no need to check this.

# Quiz 2
A script is about to read settings from a config file
Test: -f
Why:
  -f check if the config file exists. Else script cannot read the file.
  -d check if it is a directory but script want to read a config file, so check for directory is not relevant.
  -e check if it is exists for both directory and file. Too wide.

# Quiz 3
A script must refuse to *mv* onto a target path if anythin is already there
Test: -e
Why:
  -e check if a target path is already exists whether it is a file or directory
  -f check if a target path is a file. Too narrow because script want to know if there is any object with the same path.
  -d check if a target path is a directory. Same reason with -f.

# Quiz 4
A loop over "$dir"/* must handle only real files, and not break in an empty folder.
Test: ! -f
Why:
  - ! -f check if a target path is not a file. Then skip that loop to filter out anything that is not a file.
  - ! -e check if a target path does not exists. It catches "$dir"/* when looping through an empty folder, but it will not catch a character device like /dev/null and a sub-folder. 
  - ! -d check if a target path is not a directory. Not relevant. 
  (Note: when loop over an empty folder, "$dir"/* gives out "$dir"/* and its does not exists so if your requirement is to catch a real directory ! -d
  is a good way to catch it)

