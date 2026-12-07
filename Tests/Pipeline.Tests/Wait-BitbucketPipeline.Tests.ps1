BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.psm1" -Force
}

Describe 'Wait-BitbucketPipeline' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline { 
            $Response = New-Object PSObject -Property @{
                uuid         = (New-Guid).Guid
                build_number = 1
                state        = New-Object PSObject -Property @{
                    name = 'COMPLETED'
                }
            }
            return $Response
        }
        $Workspace = 'T'
    }

    Context 'Pipeline Input from Start-BitbucketPipeline' {
        BeforeAll {
            $Pipeline = New-Object PSObject -Property @{
                uuid       = (New-Guid).Guid
                repository = New-Object PSObject -Property @{
                    uuid = (New-Guid).Guid
                }
            }
            $Pipeline | Wait-BitbucketPipeline -Workspace $Workspace
        }

        It 'Uses the repo and pipeline uuid from the pipeline input' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
                $path -eq "repositories/$Workspace/$($Pipeline.repository.uuid)/pipelines/$($Pipeline.uuid)"
            }
        }
    }
}