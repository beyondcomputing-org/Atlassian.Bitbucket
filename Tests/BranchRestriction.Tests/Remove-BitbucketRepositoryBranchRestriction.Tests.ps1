BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.BranchRestriction.psm1" -Force
}

Describe 'Remove-BitbucketRepositoryBranchRestriction' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction { 
            return $null
        }
        $Workspace = 'T'
        $Repo = 'R'
        $ID = 123
    }

    Context 'Remove Branch Restriction' {
        BeforeAll {
            Remove-BitbucketRepositoryBranchRestriction -Workspace $Workspace -RepoSlug $Repo -RestrictionID $ID -Confirm:$false
        }

        It 'Uses DELETE Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Method -eq 'DELETE'
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Path -eq "repositories/$Workspace/$Repo/branch-restrictions/$ID"
            }
        }

        It 'Has no body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Body -eq $null
            }
        }
    }

    Context 'Accepts pipeline input' {
        BeforeAll {
            $Restriction = New-Object PSObject -Property @{
                id = 123
            }
            $Restriction | Remove-BitbucketRepositoryBranchRestriction -Workspace $Workspace -RepoSlug $Repo -Confirm:$false
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Path -eq "repositories/$Workspace/$($Repo)/branch-restrictions/$ID"
            }
        }
    }

    Context 'Supports WhatIf' {
        BeforeAll {
            Remove-BitbucketRepositoryBranchRestriction -Workspace $Workspace -RepoSlug $Repo -RestrictionID $ID -WhatIf
        }

        It 'Does not call the mock' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -Exactly 0
        }
    }
}