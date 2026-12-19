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
