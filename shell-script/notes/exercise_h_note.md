# Why change from -gt to > make the script wrong
First '>' is for comparing string and -gt is for comparing number.
So if you compare '9' > '100', it will return true as '9' is more than '1'.
