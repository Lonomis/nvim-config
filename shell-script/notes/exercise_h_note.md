# Why change from -gt to > make the script wrong

First '>' is for comparing string and -gt is for comparing number.
So if you compare '9' > '100', it will return true as '9' is more than '1'.

LIMIT = 9
It prints '0 of 4 files are bigger than 9 bytes'
*Reason: all the file size (2, 9, 10, 100) has its first digit lesser or equal with first digit of '9'. So it does not catch any file as bigger*

LIMIT = 50
BIG nine.bin    9
It prints '1 of 4 files are bigger than 50 bytes'
*Reason: only one file size (9) has its first digit bigger than first digit of '50'. So it catch only the nine.bin.
