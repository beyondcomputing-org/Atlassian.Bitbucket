BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.User.psm1" -Force
}

Describe 'Get-BitbucketUser' {
    BeforeAll {
        $Workspace = 'T'
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.User {}
        Get-BitbucketUser -Workspace $Workspace
    }

    It 'Has a valid path' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.User -ParameterFilter {
            $Path -eq "workspaces/$Workspace/members"
        }
    }

    It 'Has no body' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.User -ParameterFilter {
            $null -eq $Body
        }
    }

    It 'Is paginated' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.User -ParameterFilter {
            $Paginated -eq $true
        }
    }
}