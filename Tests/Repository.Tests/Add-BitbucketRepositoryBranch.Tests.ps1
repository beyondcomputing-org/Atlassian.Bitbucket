BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.psm1" -Force
}

Describe 'Add-BitbucketRepositoryBranch' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Repository {}
        $Workspace = 'T'
        $RepoSlug = 'R'
        $Branch = 'B'
        $Parent = 'P'
        $Message = 'M'
        Add-BitbucketRepositoryBranch -Workspace $Workspace -RepoSlug $RepoSlug -Branch $Branch -Parent $Parent -Message $Message
    }

    It 'Uses POST Method' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
            $Method -eq 'POST'
        }
    }

    It 'Has a valid path' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
            $Path -eq "repositories/$Workspace/$RepoSlug/src/"
        }
    }

    It 'Has correct ContentType' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
            $ContentType -eq "application/x-www-form-urlencoded"
        }
    }

    It 'Has a valid body' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
            $testBody = [ordered]@{branch = $Branch; parents = $Parent; message = $Message }
            ($testBody.Keys.Count -eq $Body.Keys.Count) -and ($testBody.Keys | ForEach-Object { $testBody[$_] -eq $Body[$_] })
        }
    }

    It 'Is not paginated' {
        Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Repository -ParameterFilter {
            $Paginated -eq $null
        }
    }
}