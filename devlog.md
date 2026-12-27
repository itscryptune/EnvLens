# EnvLens
## Devlog

**Each Quotes below represent the work for one commit.**

> I set up the workspace. Initialized git and created `.gitignore` and `.gitattributes` files.

> I got the file reader in place. I tried reading a file with no newline in the end at kept the loop that also handles the last line. 

> I added a small trim function and started skipping the comments and blank lines. I am keeping the original numbers so error messages can point to the right place.

> I worked on splitting each assignment into name and value. Splitting at the first `=` sign keeps the rest of URL intact. I added checks for invalid names and the optional export prefix. 

> I started parsing unquoted values. A hash can be part of a value so i don't treat every hash as a comment. I used the examples in `.scratch/plain.env` to check the different. Not commiting the `.scratch/` folder yet.

> I added support for single quoted values. I also added a check for anything left after the closing quote. 

> I added support for double quoted values and the two escapes needed for them. There are separate tests for a literal backslash, an escaped quote and a quote that never closes.

> I added basic types to the parser instead of printing the values. I used `0123` with and without quotes to check that a quoted number stays a string.

> I am storing the names, types and line numbers now. I kept the first occurance of a key and added an error for duplicates. I also checked that parsing another file starts with fresh counts.

> I moved the output into `inspect_file` so the parser doesn't have to build the table. The table shows the names, types and line numbers without showing values.

> I added the `check` command. It uses the same parser or inspect, but gives a short summary instead of table. I checked stdout and stderr separately.

> I started compare by reading the actual file and the template separately. I kept a copy of the first result before parsing the second file. Empty values in the template are fine.

> I added the actual comparison. It now checks for missing names, empty values and extra keys. I made a small pair of files to check the extra only case too.

> I added the default file paths so i don't have to type `.env` every time. The template is looked up next to the actual file. I also checked paths with spaces and paths starting with a dash.

> I added keys so i can use the names in other scripts. Strict mode now treats warning as failures. I checked that keys doesn't leave partial output on a failed check.

> I checked how the parser handles input that looks like a shell command. I also tested a named pipe and made sure normal input files aren't changed.

> I made a small test runner in bash. It checks tge exit status and captures `stdout` and `stderr` in separate files. I can now rerun the same checks without typing every command again.

> I build a installer `install.sh` for `~/.local/bin`.

> I updated the help message.

> I created `README.md`.

> I am preparing the first release v0.1.0 on Github.

> I decided to commit the `.scratch/` folder and files i used for small experiments and other during development and kept it out of git till now. commiting them to github for reference. 