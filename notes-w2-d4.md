Why cd must be a shell built-in?
  When you run a non-shell built-in command on shell. It will create another shell to run in the background. Let's say you type mkdir test.
  It will create another shell to create a directory name 'test' for you and close it.

  Let's say cd is a shell built-in command. And you type in command like 'cd ~'. It will create another session of shell and change the directory on that Shell to your profile default directory and then exit. The shell that you type in a command does not do anything.

  If you have to write a shell script that involve changing directory, you have to source your script to make it work on your current shell.

Correction: It is not another shell. It is a child process.

What exit status 0 means?
  Exit status means when the command is executed successfully. For non-zero, it means the result of the command is fail.

Suggestion: 0 means success. Any other number is fail. Can check the exit status with $?.
