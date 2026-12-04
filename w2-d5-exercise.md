The key used in exercise 3 of week 2:

qa : to start recording a macro on register name "a"
0 : move cursor to the beginning of the line
v : to change mode to visual mode
e : to go to the end of word
d : delete and put it into the register
i : change to insert mode
printf(" : type in 'printf("'
<ESC> : change to normal mode
p : paste the word that got delete with key 'd'
a : change to insert mode and put the cursor to the last end of the word that cursor position on
 is : type in ' is '
<ESC> : change to normal mode
f, : find ',' in the line
l : to shift the cursor to the right one space
v : change to visual mode
e : go to the end of the word
d : delete and put it into the register
a : change to insert mode and put the cursor to the last end of the word that cursor position on
<backspace> : delete ','
<ESC> : change to normal mode
p : paste the word that got delete with key 'd'
a : change to insert mode and put the cursor to the last end of the word that cursor position on
\n"); : type in '\n");'
<ESC> : change to normal mode
j : move cursor down 1 line
0 : move cursor to the beginning of the line
q : to end the macro recording

then go down to the second line and press @a to replay the macro
press @@ to replay the last macro played
press 5@@ to replay the last macro played 5 times


the key used in exercise 4 week 2 day 5

open main.c with nvim and press :vsplit helpers. to open helpers.c file in a splitting window vertically.
go to helpers.c using key <Ctrl + w> + w and press <Shift + v> to enter Visual Line mode
Select all the line of function greet.
Press "ay to yank the selected line and register in to register name 'a'
Press <Ctrl + w> + w to move the focus to main.c file.
Move the cursor to line with greet("Golf");
Press capital O to open the line above the cursor and change to insert mode
Press <ESC> to go into normal mode
Press "ap to paste the value from register a into the line with cursor

