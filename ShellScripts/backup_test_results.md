# Backup Script Test Results

**Project:** DeveloperPortfolio  
**Test date:** 1 December 2026  
**Script:** `ShellScripts/backup.sh`

## Test 1: No folder argument

Command:
`bash ShellScripts/backup.sh`

Observed result:
`Usage: ./backup.sh <folder>`

Status: PASSED

## Test 2: Non-existent folder

Command:
`bash ShellScripts/backup.sh "$HOME/no-such-folder"`

Observed result:
`Error: Folder does not exist`

Status: PASSED

## Test 3: Valid project folder

Command:
`bash ShellScripts/backup.sh "$PWD"`

Observed result:
- Backup created successfully.
- Archive: `backup_2026-12-01_22-37-01.tar.gz`
- Size: 2.7 MB
- Destination: `$HOME/DeveloperPortfolio_Backups/`

Status: PASSED

## Archive verification

The archive was inspected using `tar -tzf`.
The listing confirmed that the DeveloperPortfolio folder and its contents were included.

All three backup tests completed successfully in Git Bash on Windows.
