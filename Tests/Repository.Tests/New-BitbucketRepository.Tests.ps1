BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.psm1" -Force
}

Describe 'New-BitbucketRepository' {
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

    Context 'Create new repo with only required params' {
        BeforeAll {
            New-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo
        }

        It 'Uses POST Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Method -eq 'POST'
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
                        scm         = 'git'
                        is_private  = $true
                        name        = $Repo
                        description = ''
                        language    = ''
                        fork_policy = 'no_forks'
                    } | ConvertTo-Json -Depth 2 -Compress) -eq $Body
            }
        }
    }

    Context 'Create new repo with a project specified' {
        BeforeAll {
            $Key = 'K'
            New-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo -ProjectKey $Key
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                ([ordered]@{
                        scm         = 'git'
                        project     = [ordered]@{
                            key = $Key
                        }
                        is_private  = $true
                        name        = $Repo
                        description = ''
                        language    = ''
                        fork_policy = 'no_forks'
                    } | ConvertTo-Json -Depth 2 -Compress) -eq $Body
            }
        }
    }

    Context 'Create new repo with all properties specified' {
        BeforeAll {
            $Name = 'Repo Name'
            $Key = 'K'
            $Private = $false
            $Description = 'desc'
            $Language = 'powershell'
            $Fork = 'allow_forks'
            New-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo -Name $Name -ProjectKey $Key -Private $Private -Description $Description -Language $Language -ForkPolicy $Fork
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                ([ordered]@{
                        scm         = 'git'
                        project     = [ordered]@{
                            key = $Key
                        }
                        is_private  = $Private
                        name        = $Name
                        description = $Description
                        language    = $Language
                        fork_policy = $Fork
                    } | ConvertTo-Json -Depth 2 -Compress) -eq $Body
            }
        }
    }
}