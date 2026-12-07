BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.psm1" -Force
}

Describe 'Get-BitbucketRepository' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Repository { 
            $Response = New-Object PSObject -Property @{
                uuid = (New-Guid).Guid
            }
            return $Response
        }
        $Workspace = 'T'
    }

    Context 'Get single repo' {
        BeforeAll {
            $Repo = 'R'
            Get-BitbucketRepository -Workspace $Workspace -RepoSlug $Repo
        }

        It 'Uses default GET Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Method -eq $null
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

        It 'Is not paginated' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Paginated -eq $null
            }
        }
    }

    Context 'Get all repos' {
        BeforeAll {
            Get-BitbucketRepository -Workspace $Workspace
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Path -eq "repositories/$Workspace"
            }
        }

        It 'Is paginated' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Paginated -eq $true
            }
        }
    }

    Context 'Get all project repos' {
        BeforeAll {
            $Key = 'K'
            Get-BitbucketRepository -Workspace $Workspace -ProjectKey $Key
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Path -eq "repositories/$($Workspace)?q=project.key=%22$Key%22"
            }
        }

        It 'Is paginated' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
                $Paginated -eq $true
            }
        }
    }
}