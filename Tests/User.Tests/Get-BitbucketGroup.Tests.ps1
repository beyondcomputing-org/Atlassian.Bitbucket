BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.User.psm1" -Force
}

Describe 'Get-BitbucketGroup' {
    BeforeAll {
        $Workspace = 'T'
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.User {}
        Get-BitbucketGroup -Workspace $Workspace
    }

    It 'Has a valid path' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.User -ParameterFilter {
            $Path -eq "groups/$Workspace"
        }
    }

    It 'Has no body' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.User -ParameterFilter {
            $null -eq $Body
        }
    }

    It 'Uses v1 API' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.User -ParameterFilter {
            '1.0' -eq $API_Version
        }
    }
}