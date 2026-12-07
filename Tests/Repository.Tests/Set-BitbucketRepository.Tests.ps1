BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.psm1" -Force
}

Describe 'Set-BitbucketRepository' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Repository { 
            $Response = New-Object PSObject -Property @{
                uuid = (New-Guid).Guid
            }
            return $Response
        }
        $Workspace = 'T'
        $Repo = 'R'
    }

    Context 'Updating Project' {
        BeforeAll {
            $Key = 'K'
            Set-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo -ProjectKey $Key
        }

        It 'Uses PUT Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Method -eq 'PUT'
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Path -eq "repositories/$Workspace/$Repo"
            }
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                ([ordered]@{
                        project = [ordered]@{
                            key = $Key
                        }
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }

    Context 'Updating Project and Language' {
        BeforeAll {
            $Key = 'K'
            $Language = 'powershell'
            Set-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo -ProjectKey $Key -Language $Language
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                ([ordered]@{
                        project  = [ordered]@{
                            key = $Key
                        }
                        language = $Language
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }

    Context 'Provides no properties to set' {
        It 'Should throw an error' {
            { Set-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo } | Should -Throw
        }
    }

    Context 'Accepts pipeline input only for slug' {
        BeforeAll {
            $Key = 'K'
            $Repo = New-Object PSObject -Property @{
                scm         = 'git'
                uuid        = (New-Guid)
                slug        = 'reponame'
                description = 'desc'
                language    = 'powershell'
            }
            $Repo | Set-BitbucketRepository -Workspace $Workspace -ProjectKey $Key
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Path -eq "repositories/$Workspace/$($Repo.slug)"
            }
        }

        It 'Has a valid body with no other properties' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                ([ordered]@{
                        project = [ordered]@{
                            key = $Key
                        }
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }
}