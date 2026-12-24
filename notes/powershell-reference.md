# Asterlock PowerShell reference

We will add commands here as we learn them. These examples read the local roster; they do not connect to Entra or change employee records.

## Day 3: terminal commands

Enter these in the VS Code PowerShell terminal. Run the import before commands that use `$employees`.

### Check the PowerShell version

```powershell
$PSVersionTable.PSVersion
```

Displays the version running in this terminal. We began in Windows PowerShell 5 and subsequently verified PowerShell 7.7.1 in the user's VS Code terminal. These roster commands work in both.

### Show the current folder

```powershell
Get-Location
```

Shows where PowerShell is currently working. Relative file paths start here.

### Move to the project folder

```powershell
Set-Location -LiteralPath 'C:\path\to\IAM-Entra'
```

Replace the example path with the actual folder containing your checkout. This changes the terminal's current folder. Quotes keep the path's spaces together. `-LiteralPath` treats the path exactly as written.

### Read the employee roster

```powershell
$employees = Import-Csv -LiteralPath '.\fixtures\hr-roster.csv'
```

Reads each CSV row into an employee object and stores the results in `$employees`. Column headings become properties. No output is expected because the result is assigned to a variable. Run this again after editing the CSV to refresh the data in memory.

### Display the first five employees

```powershell
$employees | Select-Object -First 5
```

Passes the employee collection to `Select-Object`, which returns the first five records.

### Display the first employee

```powershell
$employees[0]
```

Selects the first record. Positions start at zero. A position is not a permanent identifier: sorting or adding rows can change who occupies it.

### Read one property of the first employee

```powershell
$employees[0].employeeId
$employees[0].department
```

The first command returns the first employee's ID; the second returns their department. In the starter roster these are `LDR-101` and `Leadership`.

### Count employees

```powershell
$employees.Count
```

Returns the number of imported employees. Our baseline is 250. The saved script below uses `@(...)` to ensure a collection even for a one-record file.

### Count employees by department

```powershell
$employees |
    Group-Object -Property department |
    Sort-Object -Property Name |
    Select-Object Name, Count
```

Groups employees by department, sorts the groups alphabetically, and displays each group's name and count. Here `Name` is the department group's name, not an employee's name.

| Department | Expected count |
|---|---:|
| Customer Success | 40 |
| Engineering | 70 |
| Finance | 20 |
| HR & Legal | 15 |
| Leadership | 15 |
| Product | 20 |
| Sales & Marketing | 50 |
| Security & IT | 20 |
| **Total** | **250** |

### Find an employee by stable ID

```powershell
$employees |
    Where-Object { $_.employeeId -eq 'FIN-101' }
```

Returns records whose employee ID equals `FIN-101`. `$_` is the current object being checked; `-eq` means equals. An employee's ID remains unchanged when their name, department, role, or manager changes.

## Day 3: saved summary script

File: `scripts/Get-RosterSummary.ps1`.

The following code belongs in the saved file, not directly in the terminal:

```powershell
# Find the roster relative to this script's folder.
$rosterPath = Join-Path -Path $PSScriptRoot -ChildPath '..\fixtures\hr-roster.csv'

# Load employee records into an array. Stop if the import fails.
$employees = @(Import-Csv -LiteralPath $rosterPath -ErrorAction Stop)

# Display the total and department counts.
Write-Output "Total employees: $($employees.Count)"

$employees |
    Group-Object -Property department |
    Sort-Object -Property Name |
    Select-Object Name, Count
```

From the project folder, run only this command in the terminal:

```powershell
.\scripts\Get-RosterSummary.ps1
```

### Script syntax explained

| Syntax | Meaning |
|---|---|
| `#` | Starts a comment; PowerShell does not execute the comment. |
| `$employees` | A named variable that stores a value or collection. |
| `=` | Assigns the result on the right to the variable on the left. |
| `\|` | Passes objects from one command to the next. |
| `[0]` | Selects the first item in a collection. |
| `.department` | Reads an object's department property. |
| `{ ... }` | A block of code, used here as a filter condition. |
| `$_` | The current object being processed in the filter. |
| `-eq` | Compares values for equality. |
| `@(...)` | Collects results into an array, including zero or one result. |
| `$PSScriptRoot` | The folder containing the running script. |
| `Join-Path` | Combines a base path with a child path. |
| `..\` | Moves up one folder in a path. |
| `Write-Output` | Sends a value to output; here it displays the total. |
| `$($employees.Count)` | Evaluates the count inside the double-quoted message. |
| `-ErrorAction Stop` | Stops the script on an import error, preventing a misleading total. |

## Troubleshooting we encountered

**Error:** `Join-Path` cannot accept an empty `Path`.

**Cause:** The script contents were pasted directly into the terminal. `$PSScriptRoot` was empty because no saved script was running.

**Resolution:** Save the code in `scripts/Get-RosterSummary.ps1`, then run the file using the command above. For direct terminal work, use the relative-path `Import-Csv` command instead.

The subsequent import error and total of zero did not mean the CSV had been emptied. The import had failed. The saved script now stops on import failure.

If execution policy blocks the script, retain the exact error for troubleshooting before changing settings.

## Day 5: roster troubleshooting

For Day 6 organization, see the [evidence index](../evidence/week-01/README.md), [ticket ledger](../tickets/README.md), and [architecture](../architecture/week-01-identity-model.md).

Practice file: `fixtures/hr-roster-practice.csv`. The original `fixtures/hr-roster.csv` is the clean reference for this exercise. The practice file originally contained 250 rows with one duplicate employee-ID group and one missing department. Both defects have now been repaired and verified after reloading. The earlier broken file remains in Git history.

```powershell
$practiceEmployees = @(Import-Csv -LiteralPath '.\fixtures\hr-roster-practice.csv' -ErrorAction Stop)
$practiceEmployees.Count
$practiceEmployees |
    Group-Object -Property employeeId |
    Where-Object { $_.Count -gt 1 } |
    Select-Object Name, Count
```

The import loads the practice records without changing the CSV. Counting confirms 250 rows but does not prove uniqueness or completeness. Grouping by employee ID and filtering for counts greater than one finds duplicated identifiers. `-gt` means greater than. Here `Name` is the grouped employee ID, and `Count` is the number of rows using it.

### Inspect the duplicate and compare with the baseline

```powershell
$practiceEmployees |
    Where-Object { $_.employeeId -eq 'ENG-109' } |
    Format-Table employeeId, firstName, lastName, department, jobTitle, managerId -AutoSize

$baselineEmployees = @(
    Import-Csv -LiteralPath '.\fixtures\hr-roster.csv' -ErrorAction Stop
)
$baselineEmployees |
    Where-Object {
        $_.lastName -eq 'Adams' -and
        $_.firstName -in @('Emerson', 'Finley')
    } |
    Format-Table employeeId, firstName, lastName, department -AutoSize
```

Before repair, ENG-109 identified both Emerson and Finley. The baseline identified Finley as ENG-110. `-in` checks membership in a collection of values. Names located candidate records here; names alone would not establish identity in a real HR investigation.

### Correct the selected object in memory

Historical repair commands below expect the original broken practice state. After repair, the selector returns zero and the guard stops the change.

```powershell
$recordToFix = @(
    $practiceEmployees | Where-Object {
        $_.employeeId -eq 'ENG-109' -and
        $_.firstName -eq 'Finley' -and
        $_.lastName -eq 'Adams'
    }
)
if ($recordToFix.Count -ne 1) { throw 'Expected exactly one affected record.' }
$recordToFix[0].employeeId = 'ENG-110'
```

The assignment modifies the selected object in `$practiceEmployees`. It does not write the CSV. The guard enforces the single-record check performed manually during the lesson.

### Locate and repair the missing department

```powershell
$practiceEmployees |
    Where-Object { [string]::IsNullOrWhiteSpace($_.department) } |
    Format-Table employeeId, firstName, lastName, department -AutoSize

$baselineEmployees |
    Where-Object { $_.employeeId -eq 'PRD-110' } |
    Format-Table employeeId, firstName, lastName, department -AutoSize

$departmentRecord = @(
    $practiceEmployees | Where-Object { $_.employeeId -eq 'PRD-110' }
)
if ($departmentRecord.Count -ne 1) { throw 'Expected exactly one employee.' }
$departmentRecord[0].department = 'Product'
```

`IsNullOrWhiteSpace()` detects missing, empty, or whitespace-only values. The department was restored from the baseline, not inferred from the employee ID.

### Validate, save, reload, and validate again

```powershell
$duplicateIds = @(
    $practiceEmployees | Group-Object employeeId | Where-Object { $_.Count -gt 1 }
)
$missingDepartments = @(
    $practiceEmployees | Where-Object { [string]::IsNullOrWhiteSpace($_.department) }
)
[pscustomobject]@{
    TotalEmployees = $practiceEmployees.Count
    DuplicateIdGroups = $duplicateIds.Count
    MissingDepartments = $missingDepartments.Count
}
```

Expected and learner-observed result: 250, 0, 0. After confirming those values, save only the practice file:

```powershell
$practiceEmployees |
    Export-Csv -LiteralPath '.\fixtures\hr-roster-practice.csv' -Encoding utf8

$practiceEmployees = @(
    Import-Csv -LiteralPath '.\fixtures\hr-roster-practice.csv' -ErrorAction Stop
)
```

`Export-Csv` writes the objects to disk, replacing the specified practice CSV. `-Encoding utf8` specifies the text encoding. Rerun the validation block after reloading to check the persisted data; the learner confirmed 250, 0, 0 again.

The earlier `-NoTypeInformation` argument produced an obsolete-parameter warning in the learner's PowerShell version. Type information is omitted by default there, so the argument is unnecessary. The warning was not an export failure.

### Day 6: compare records and inspect changes

```powershell
$baseline = @(Import-Csv '.\fixtures\hr-roster.csv')
$practice = @(Import-Csv '.\fixtures\hr-roster-practice.csv')
$fields = @('employeeId','firstName','lastName','department','jobTitle','managerId','startDate','employmentStatus')
Compare-Object -ReferenceObject $baseline -DifferenceObject $practice -Property $fields
```

`Compare-Object` compares records using the listed properties. With these repaired fixtures, no output means no differences were found. This comparison ignores row ordering. The evidence index also checks counts and unique IDs separately.

```powershell
git status --short
git diff -- fixtures/hr-roster-practice.csv
```

These are Git commands run from PowerShell. `status` lists working-tree/staged changes; `diff` shows unstaged edits relative to the index for the named file. Neither changes a file. A clean, committed practice file produces no diff output. Earlier revisions and repair evidence remain in Git history.

## Day 4: local access model

These fixtures model authorization decisions locally. They do not configure Entra or prove application enforcement.

```powershell
$accessTests = Import-Csv -LiteralPath '.\fixtures\access-tests.csv'
$accessTests | Format-Table -AutoSize
$personas = Import-Csv -LiteralPath '.\fixtures\access-personas.csv'
$personas | Format-Table -AutoSize
```

Imports the expected test outcomes and the separately defined persona roles/team scopes. `Format-Table -AutoSize` displays records with automatically sized columns.

```powershell
Test-Path -LiteralPath '.\fixtures\access-tests.csv'
Get-ChildItem -LiteralPath '.\fixtures'
```

`Test-Path` checks whether the path exists. `Get-ChildItem` lists folder contents. A misspelled test filename caused the earlier import failure; correcting and saving the filename resolved it.

```powershell
.\scripts\Test-ExpenseAccess.ps1
```

Runs the decision function against each test and compares actual vs expected decisions. After adding persona-based approval checks, all six saved cases passed. Expected results are used only for comparison, not to calculate access.

The function takes inputs through `param`. `[object[]]` accepts a collection of persona records. `Where-Object` finds actor and owner records; missing or duplicate matches are denied. `-ne` means not equal, `-or` requires at least one condition, and `-and` requires every condition. `return` exits the function with its decision. Unrecognized requests default to Deny.

The initial six-test version checked approval role, team scope, and no self-approval. The expanded version below also evaluates expense status, eligibility, and viewing rules. Helpdesk-only authority is denied expense access.

### Expense status, eligibility, and viewing

`fixtures/expenses.csv` now holds seven fictional expense records with `expenseId`, `ownerId`, `status`, and `approvalEligible`. Test requests identify an expense by ID; the function looks up its owner and state from this separate fixture. The test's expected decision is never an input to the function.

```powershell
$expenses = Import-Csv -LiteralPath '.\fixtures\expenses.csv'
$expenses | Format-Table -AutoSize
.\scripts\Test-ExpenseAccess.ps1
```

The first two commands inspect expense data; the third runs the expanded tests. Verified result: 25/25 passed, covering allowed and denied viewing, submission, and approval, plus unknown actors, resources, and actions.

| Action | Local model rule |
|---|---|
| View own expense | Employee or approver may view their own claim in any valid modeled state, including ineligible claims. |
| View someone else's expense | Finance approver must have matching team scope; claim must be Submitted and eligible. |
| Submit expense | Employee or approver must own the claim and its status must be Draft. |
| Approve expense | Finance approver must have matching team scope; claim must be Submitted and eligible; no self-approval. |

For this exercise the approver's viewing access is limited to their eligible review queue. Drafts, ineligible claims, and already-approved claims belonging to others are not visible under this rule. This is a chosen business policy, not an Entra default or universal expense-system requirement.

The function names intermediate decisions `$isOwner`, `$isScopedApprover`, and `$isReadyForApproval`. These hold Boolean results (true/false). `-not` reverses a Boolean condition. CSV data itself is text: compare `$expense.approvalEligible -eq 'true'` explicitly; casting the nonempty string `'false'` directly to `[bool]` would produce true.

Eligibility is supplied as a synthetic business fact; the script does not calculate eligibility from receipts or financial rules. Missing or invalid status/eligibility values are denied. Supported statuses are Draft, Submitted, and Approved.

The harness now prints a pass count. On failure it uses `Format-List` to show details and `throw` to report a failed run. All decisions are read-only: an Allow does not submit or approve a claim, modify the fixture, authenticate anyone, or prove real application enforcement.

For each new command, record its purpose, where to run it, required inputs, whether it changes anything, and expected output.

## Day 3: filtering and command help

### Display Finance employees and selected properties

Run in the terminal after importing the roster:

```powershell
$employees |
    Where-Object { $_.department -eq 'Finance' } |
    Select-Object employeeId, firstName, lastName, department
```

`Where-Object` selects which records to return. `Select-Object` selects which properties to display. Expected and observed result: 20 Finance employees. This does not change the CSV.

If the terminal has no imported records, reload them:

```powershell
$employees = @(Import-Csv -LiteralPath '.\fixtures\hr-roster.csv')
```

Variables created inside a normally invoked script belong to its script scope; running the summary script does not automatically populate the terminal's `$employees` variable.

### Look up a command

```powershell
Get-Help Import-Csv
Get-Help Import-Csv -Examples
```

The first command requests help for `Import-Csv`. The second requests usage examples. Neither changes the roster.

Observed in our Windows PowerShell 5 terminal: only partial help appeared because local help files were missing. This is a documentation availability issue, not an import failure.

To open the command's online documentation in a browser, run:

```powershell
Get-Help Import-Csv -Online
```

This requires internet access. `Update-Help`, mentioned in the help output, downloads local help files; we have not run it.

### Day 3 progress

- Imported the roster and confirmed 250 employees.
- Confirmed all eight department totals.
- Ran the saved summary script successfully.
- Filtered Finance records and selected properties correctly.
- Used `Get-Help` and identified missing local help files.
- Verified PowerShell 7.7.1 in the user's VS Code terminal and reran the saved script: 250 employees and all eight expected department counts. Day 3 setup and exercises are complete, based on the user's shared output.

## Day 3: PowerShell 7 setup reference

```powershell
pwsh -Version
```

Checks the version of the PowerShell executable found by the terminal. Initially this returned command not found; after setup the user reported 7.7.1. This command does not switch the current terminal to that version.

```powershell
winget --version
```

Checks whether the Windows package manager is available and displays its version.

```powershell
winget install --id Microsoft.PowerShell --source winget
```

Installation command supplied during setup. Unlike the roster commands, this downloads and installs software. It is a setup step, not something to run each time you use the roster.

After setup, save files and restart VS Code so it can pick up changes to the command search path. Use **Terminal: Select Default Profile** from the command palette and select PowerShell (`pwsh.exe`), then open a new terminal. Windows PowerShell is the older edition.

```powershell
$PSVersionTable.PSVersion
.\scripts\Get-RosterSummary.ps1
```

The first command verifies the active terminal version. The second runs the roster summary from the project folder. The user shared output confirming version 7.7.1, 250 employees, and the correct department totals. Missing local help was observed in the earlier Windows PowerShell 5 session; help availability in PowerShell 7 has not yet been checked.

## Day 17: expected-membership report

Completed with guidance, as reported by the learner. This local report validates synthetic expected members against fixtures/hr-roster.csv; live Graph reads were verified separately.

- `[pscustomobject]@{ Group = 'AFT-DEPT-Finance'; EmployeeId = 'FIN-101' }` creates a record with named properties.
- `foreach ($membership in $expectedMembers) { ... }` repeats a lookup for each expected membership.
- `$roster | Where-Object { $_.employeeId -eq $membership.EmployeeId }` selects matching roster records. `$_` is the current pipeline record; `-eq` compares values.
- Wrap matches in `@(...)` and check `.Count -eq 1` to detect both absent and duplicated employee IDs.
- `$report | Where-Object { $_.ValidRosterIdentity -eq $false }` displays invalid matches. The reported result was no output.
- `$report | Where-Object { $_.Group -eq 'AFT-APP-Expense-Submitters' }` selects the two expected submitter rows.

Export and re-import:

```powershell
$reportPath = Join-Path $env:TEMP 'aft-day17-expected-membership.csv'
$report | Export-Csv -LiteralPath $reportPath -NoTypeInformation
$reloadedReport = @(Import-Csv -LiteralPath $reportPath)
$reloadedReport | Format-Table -AutoSize
$reloadedReport.Count
```

The learner confirmed four valid membership rows, two Submitters rows, and four rows after re-import. Export objects rather than Format-Table output. CSV re-import returns text properties, so Boolean values become strings. The temporary CSV is a local exercise output, not a retained live directory export.

### Complete Day 17 report construction

Run from the repository root in PowerShell. Import-Csv reads the synthetic roster without changing it. The four objects below represent expected relationships, not data downloaded from Entra. Two employees each belong to a department group and the shared application group.

```powershell
$roster = @(Import-Csv -LiteralPath '.\fixtures\hr-roster.csv')

$expectedMembers = @(
    [pscustomobject]@{
        Group = 'AFT-DEPT-Finance'
        EmployeeId = 'FIN-101'
    }
    [pscustomobject]@{
        Group = 'AFT-DEPT-Engineering'
        EmployeeId = 'ENG-101'
    }
    [pscustomobject]@{
        Group = 'AFT-APP-Expense-Submitters'
        EmployeeId = 'FIN-101'
    }
    [pscustomobject]@{
        Group = 'AFT-APP-Expense-Submitters'
        EmployeeId = 'ENG-101'
    }
)
```

For each expected relationship, filter the roster by employee ID and collect all matches. Produce one report record containing the group, employee ID, number of matches, department and a Boolean validity result. Joining departments with a semicolon keeps duplicate matches visible rather than silently selecting the first one.

```powershell
$report = foreach ($membership in $expectedMembers) {
    $matches = @(
        $roster | Where-Object {
            $_.employeeId -eq $membership.EmployeeId
        }
    )

    [pscustomobject]@{
        Group = $membership.Group
        EmployeeId = $membership.EmployeeId
        RosterMatches = $matches.Count
        Department = ($matches.department -join '; ')
        ValidRosterIdentity = ($matches.Count -eq 1)
    }
}

$report | Format-Table -AutoSize
```

Expected and learner-reported: four rows, all with RosterMatches 1 and ValidRosterIdentity True. Format-Table changes presentation only.

Display invalid identities, then display only the application group's members:

```powershell
$report | Where-Object {
    $_.ValidRosterIdentity -eq $false
}

$report | Where-Object {
    $_.Group -eq 'AFT-APP-Expense-Submitters'
} | Format-Table -AutoSize
```

Expected and reported: no invalid rows; two Submitters rows. Neither filter changes the report or directory.

Write the report to the temporary folder, display its path, then read it back to verify the saved rows:

```powershell
$reportPath = Join-Path $env:TEMP 'aft-day17-expected-membership.csv'
$report | Export-Csv -LiteralPath $reportPath -NoTypeInformation
$reportPath

$reloadedReport = @(Import-Csv -LiteralPath $reportPath)
$reloadedReport | Format-Table -AutoSize
$reloadedReport.Count
```

Join-Path combines the temporary-folder path with the filename. Export-Csv writes the local file and overwrites it if it already exists; -NoTypeInformation omits type metadata. Import-Csv reads the resulting file. Expected and reported: four rows followed by count 4. These commands make no Entra changes.
