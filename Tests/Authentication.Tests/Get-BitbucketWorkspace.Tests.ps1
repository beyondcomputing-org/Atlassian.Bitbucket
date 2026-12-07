BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Authentication.psm1" -Force
}

Describe 'Get-BitbucketWorkspace' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Authentication { 
            $Response = New-Object PSObject -Property @{
                values = 'Value1'
            }
            return $Response
        }
    }

    Context 'Get-BitbucketWorkspace' {
        BeforeAll {
            $result = Get-BitbucketWorkspace
        }

        It 'Uses default GET Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Authentication -ParameterFilter {
                $Method -eq $null
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Authentication -ParameterFilter {
                $Path -eq "workspaces?role=member"
            }
        }

        It 'Has no body'{
            Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Authentication -ParameterFilter {
                $Body -eq $null
            }
        }

        It 'Is not paginated' {
            Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Authentication -ParameterFilter {
                $Paginated -eq $null
            }
        }

        It 'Returns value' {
            $result | Should -Be 'Value1'
        }
    }
}