1. Difference between > and >>
   > is a direction command to direct the result from last command to the file and overwrite the content in the file using the result from the last command.
   >> is a direction command to direct the result from last command to the file and append the content in the file using the result from the last command.

2. Difference between | and &&
   | is a conjunction command. This command will pass the result from previous command as an input for the next command. Let's say you type a command of ls | head -3, it means that you want to list all the file and directory in your current directory then show the top three lines of it.
   && is a conjunction command like |, but the next command will be executed if the previous one executed successfully.
