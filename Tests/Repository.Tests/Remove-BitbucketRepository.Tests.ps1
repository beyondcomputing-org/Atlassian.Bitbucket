BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.psm1" -Force
}

Describe 'Remove-BitbucketRepository' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Repository { 
            return $null
        }
        $Workspace = 'T'
        $Repo = 'R'
    }

    Context 'Remove Repo' {
        BeforeAll {
            Remove-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo -Confirm:$false
        }

        It 'Uses DELETE Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Method -eq 'DELETE'
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Path -eq "repositories/$Workspace/$Repo"
            }
        }

        It 'Has no body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Body -eq $null
            }
        }
    }

    Context 'Accepts pipeline input' {
        BeforeAll {
            $Repo = New-Object PSObject -Property @{
                scm         = 'git'
                uuid        = (New-Guid)
                slug        = 'reponame'
                description = 'desc'
                language    = 'powershell'
            }
            $Repo | Remove-BitbucketRepository -Workspace $Workspace -Confirm:$false
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Path -eq "repositories/$Workspace/$($Repo.slug)"
            }
        }
    }

    Context 'Supports WhatIf' {
        BeforeAll {
            Remove-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo -WhatIf
        }

        It 'Does not call the mock' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -Exactly 0
        }
    }
}