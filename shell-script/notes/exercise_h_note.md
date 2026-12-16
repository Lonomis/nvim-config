# Why change from -gt to > make the script wrong

First '>' is for comparing string and -gt is for comparing number.
So if you compare '9' > '100', it will return true as '9' is more than '1'.

LIMIT = 9
It prints '0 of 4 files are bigger than 9 bytes'

LIMIT = 50
It prints '1 of 4 files are bigger than 50 bytes'
