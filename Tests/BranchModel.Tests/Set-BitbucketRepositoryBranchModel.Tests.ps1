BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Repository.BranchModel.psm1"
}

Describe 'Set-BitbucketRepositoryBranchModel' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Repository.BranchModel { 
            $Response = New-Object PSObject -Property @{
                type = 'branching_model'
            }
            return $Response
        }
        $Workspace = 'T'
        $Repo = 'R'
        $TestBody = [ordered]@{
            development = [ordered]@{
                name           = $null
                use_mainbranch = $true
            }
        } | ConvertTo-Json -Depth 2 -Compress
    }

    Context 'Set Branching Model' {
        BeforeAll {
            Set-BitbucketRepositoryBranchModel -Workspace $Workspace -RepoSlug $Repo -Branch 'development' -UseMainBranch
        }

        It 'Uses PUT Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchModel -ParameterFilter {
                $Method -eq 'Put'
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchModel -ParameterFilter {
                $Path -eq "repositories/$Workspace/$Repo/branching-model/settings"
            }
        }

        It 'Has correct body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchModel -ParameterFilter {
                $Body -eq $TestBody
            }
        }

        It 'Is not paginated' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Repository.BranchModel -ParameterFilter {
                $Paginated -eq $null
            }
        }
    }
}