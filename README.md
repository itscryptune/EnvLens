# EnvLens

A simple CLI tool written in bash to inspect and check `.env` files. 
It helps to find missing variables, empty values, duplicate keys and other errors without printing the values.

## Installation
You will need Bash 4.3+ and GNU-command line utlilities. You can use Linux, WSL or Git Bash on Windows.

```bash
bash install.sh --local bin/envlens
```
The installer puts EnvLens in `~/.local/bin`. If the command is not found, run:
```bash
export PATH="$HOME/.local/bin:$PATH"
```
check the installation
```bash
envlens --version
```
You can run it direclty from the project folder without installing:
```bash
bash bin/envlens --help
```

## Usage

Inspect an `.env` file to see the variable names, their types and line numbers:
```bash
envlens inspect .env
```

Check the file for errors and warnings:
```bash
envlens check .env
```

Compare an `.env` file with its template to find missing, empty and extra variables:
```bash
envlens compare .env .env.example
```

List just varible names:
```bash 
envlens keys .env
```

If you don't specify a file, Envlens uses `.env` in the current folder. The compare command uses `.env.example` beside the input file by default.

You can use strict mode if you want warnings or extra varibales in a comparison to count as failures:
```bash 
envlens --strict check .env
envlens --strict compare .env .env.example
```

EnvLens reads `.env` files as plain text. It does not execute commands or expand variables inside them. <br>
Multiline values are not supported yet. I will work on them later.

