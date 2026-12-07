BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.psm1" -Force
}

Describe 'Start-BitbucketPipeline' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline { 
            $Response = New-Object PSObject -Property @{
                uuid         = (New-Guid).Guid
                build_number = 1
                state        = New-Object PSObject -Property @{
                    name = 'PENDING'
                }
            }
            return $Response
        }
        $Workspace = 'T'
        $Repo = 'R'
        $Branch = 'B'
    }

    Context 'Default pipeline' {
        BeforeAll {
            Start-BitbucketPipeline -Workspace $Workspace -RepoSlug $Repo -Branch $Branch
        }

        It 'Uses POST Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                $Method -eq 'POST'
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                $Path -eq "repositories/$Workspace/$Repo/pipelines/"
            }
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                ([ordered]@{
                        target = [ordered]@{
                            type     = 'pipeline_ref_target'
                            ref_type = 'branch'
                            ref_name = $Branch
                        }
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }

    Context 'No branch specified' {
        BeforeAll {
            Start-BitbucketPipeline -Workspace $Workspace -RepoSlug $Repo
        }

        It 'Defaults to master branch' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                ([ordered]@{
                        target = [ordered]@{
                            type     = 'pipeline_ref_target'
                            ref_type = 'branch'
                            ref_name = 'master'
                        }
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }

    Context 'Custom Pipeline' {
        BeforeAll {
            $Custom = 'C'
            Start-BitbucketPipeline -Workspace $Workspace -RepoSlug $Repo -Branch $Branch -Custom $Custom
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                ([ordered]@{
                        target = [ordered]@{
                            type     = 'pipeline_ref_target'
                            ref_type = 'branch'
                            ref_name = $Branch
                            selector = [ordered]@{
                                type    = 'custom'
                                pattern = $Custom
                            }
                        }
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }

    Context 'Single Variable' {
        BeforeAll {
            $Var = @{var1 = 'value1' }
            Start-BitbucketPipeline -Workspace $Workspace -RepoSlug $Repo -Branch $Branch -Variables $Var
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                ([ordered]@{
                        target    = [ordered]@{
                            type     = 'pipeline_ref_target'
                            ref_type = 'branch'
                            ref_name = $Branch
                        }
                        variables = [array]$Var
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }

    Context 'Multiple Variables' {
        BeforeAll {
            $Var = @{var1 = 'value1' }, @{var2 = 'value2' }
            Start-BitbucketPipeline -Workspace $Workspace -RepoSlug $Repo -Branch $Branch -Variables $Var
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                ([ordered]@{
                        target    = [ordered]@{
                            type     = 'pipeline_ref_target'
                            ref_type = 'branch'
                            ref_name = $Branch
                        }
                        variables = $Var
                    } | ConvertTo-Json -Compress) -eq $Body
            }
        }
    }
}