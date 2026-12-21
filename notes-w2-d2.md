Week 1 review 1
1. mkdir -p ~/projects/c-practice/{src,notes,build}
2. cd ~/projects/c-practice/src && cd ../notes
3. touch day{1..3}.md
4. cp day1.md ../build && mv ../build/day1.md ../build/test.md
5. rm -r ../build
6. ls -R ~/projects

Week 1 review 2
1. grep -rl 'ssh' /etc 2>/dev/null
2. grep -rl 'ssh' /etc 1>~/projects/c-practice/notes/ssh-files.txt 2>/dev/null
3. wc -l <~/projects/c-practice/notes/ssh-files.txt
4. head -3 <~/projects/c-practice/notes/ssh-files.txt
5. find ~/projects -type f -name '*.md'
6. f=~/projects/c-practice/notes/day3.md && date >> "$f" && cat "$f"

Difference explanation
1. > and >>
    Both are redirection operators. 
    > direct previous command output to the file. Overwrite existing file content with new content.
    >> direct previous command output to the file. Appending existing file content with new content.
2. | and &&
    Both are control operators.
    | pass an output from previous command as input to next command. 
    Example ls | head -3 
        ls command return list of file / directory on current directory then pass to head -3 to get top 3 lines of 
    file / directory list.
    && execute right hand command if left hand command is successfully executed
    Example mkdir test && cd test
        change directory to test if test directory is successfully created.
