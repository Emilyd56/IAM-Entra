function Get-ExpenseAccessDecision {
    param (
        [string]$ActorId,
        [string]$Action,
        [string]$ExpenseId,
        [object[]]$Personas,
        [object[]]$Expenses
    )

    # Local model only: look up resource facts independently of expected answers.
    $actorMatches = @($Personas | Where-Object { $_.actorId -eq $ActorId })
    $expenseMatches = @($Expenses | Where-Object { $_.expenseId -eq $ExpenseId })
    if ($actorMatches.Count -ne 1 -or $expenseMatches.Count -ne 1) {
        return 'Deny'
    }
    $actor = $actorMatches[0]
    $expense = $expenseMatches[0]
    $ownerMatches = @($Personas | Where-Object { $_.actorId -eq $expense.ownerId })
    if ($ownerMatches.Count -ne 1) {
        return 'Deny'
    }
    $owner = $ownerMatches[0]

    # Unknown actors and helpdesk-only authority receive no access.
    if ($actor.role -notin @('Employee', 'FinanceApprover')) {
        return 'Deny'
    }

    # CSV values are text. Deny missing or unrecognized modeled values.
    if (
        $expense.status -notin @('Draft', 'Submitted', 'Approved') -or
        $expense.approvalEligible -notin @('true', 'false')
    ) {
        return 'Deny'
    }

    $isOwner = $ActorId -eq $expense.ownerId
    $isScopedApprover = (
        $actor.role -eq 'FinanceApprover' -and
        -not [string]::IsNullOrWhiteSpace($actor.approvalTeam) -and
        $actor.approvalTeam -eq $owner.team
    )
    $isReadyForApproval = (
        $expense.status -eq 'Submitted' -and
        $expense.approvalEligible -eq 'true'
    )

    # Owners can view their own claims in any valid modeled state.
    # Approvers can view others' claims only in their eligible review queue.
    if ($Action -eq 'ViewExpense') {
        if ($isOwner -or ($isScopedApprover -and $isReadyForApproval)) {
            return 'Allow'
        }
    }

    # Only an owner can submit a draft. This returns a decision, not a state change.
    if ($Action -eq 'SubmitExpense') {
        if ($isOwner -and $expense.status -eq 'Draft') {
            return 'Allow'
        }
    }

    # Approval requires scope, readiness, and separation of duties.
    if ($Action -eq 'ApproveExpense') {
        if ($isScopedApprover -and $isReadyForApproval -and -not $isOwner) {
            return 'Allow'
        }
    }

    # Any request without an explicit allow rule is denied.
    return 'Deny'
}

# Load the test cases relative to this script.
$testPath = Join-Path $PSScriptRoot '..\fixtures\access-tests.csv'
$accessTests = @(Import-Csv -LiteralPath $testPath -ErrorAction Stop)
$personaPath = Join-Path $PSScriptRoot '..\fixtures\access-personas.csv'
$personas = @(Import-Csv -LiteralPath $personaPath -ErrorAction Stop)
$expensePath = Join-Path $PSScriptRoot '..\fixtures\expenses.csv'
$expenses = @(Import-Csv -LiteralPath $expensePath -ErrorAction Stop)
if ($accessTests.Count -eq 0) {
    throw 'No access tests were loaded.'
}

# Evaluate each request independently of its expected result.
$results = foreach ($test in $accessTests) {
    $actualDecision = Get-ExpenseAccessDecision `
        -ActorId $test.actorId `
        -Action $test.action `
        -ExpenseId $test.expenseId `
        -Personas $personas `
        -Expenses $expenses

    [pscustomobject]@{
        TestId   = $test.testId
        Expected = $test.expectedDecision
        Actual   = $actualDecision
        Passed   = ($actualDecision -eq $test.expectedDecision)
        Reason   = $test.reason
    }
}

$results | Format-Table TestId, Expected, Actual, Passed -AutoSize
$failedTests = @($results | Where-Object { -not $_.Passed })
Write-Output "$($results.Count - $failedTests.Count)/$($results.Count) tests passed."
if ($failedTests.Count -gt 0) {
    $failedTests | Format-List
    throw 'One or more access decisions did not match the expected result.'
}
