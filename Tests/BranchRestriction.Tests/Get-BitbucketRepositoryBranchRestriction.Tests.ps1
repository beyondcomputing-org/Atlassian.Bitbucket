BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.BranchRestriction.psm1" -Force
}

Describe 'Get-BitbucketRepositoryBranchRestriction' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction { 
            $Response = New-Object PSObject -Property @{
                id   = 123
                kind = 'delete'
            }
            return $Response
        }
        $Workspace = 'T'
        $Repo = 'R'
    }

    Context 'Get restrictions' {
        BeforeAll {
            Get-BitbucketRepositoryBranchRestriction -Workspace $Workspace -RepoSlug $Repo
        }

        It 'Uses default GET Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Method -eq $null
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Path -eq "repositories/$Workspace/$Repo/branch-restrictions/"
            }
        }

        It 'Has no body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Body -eq $null
            }
        }

        It 'Is paginated' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchRestriction -ParameterFilter {
                $Paginated -eq $true
            }
        }
    }
}