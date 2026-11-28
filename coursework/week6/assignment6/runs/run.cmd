@echo off
rem Usage from the repository root:  coursework\week6\assignment6\runs\run.cmd B   (then C, then W)
set "CX=%USERPROFILE%\.vscode\extensions\openai.chatgpt-26.1120.50957-win32-x64\bin\windows-x86_64\codex.exe"
set "R=%~dp0"
"%CX%" exec --json --approve-for-me -o "%R%%1_last.md" - < "%R%%1_input.txt" > "%R%%1.jsonl" 2> "%R%%1.stderr.txt"
echo Run %1 finished with exit code %ERRORLEVEL%
