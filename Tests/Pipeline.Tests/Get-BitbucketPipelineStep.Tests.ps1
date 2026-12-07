BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.psm1" -Force
}

Describe "Get-BitbucketPipelineStep" {
  BeforeAll {
    $Workspace = 'T'
    $Repo = 'R'
    $PipelineUUID = '1'
    Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline {}
    Get-BitbucketPipelineStep -RepoSlug $Repo -Workspace $Workspace -PipelineUUID $PipelineUUID
  }

  It 'Has a valid path' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      $Path -like "repositories/$Workspace/$Repo/pipelines/$PipelineUUID/steps/*"
    }
  }

  It 'Uses the Get method' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      $Method -eq 'Get'
    }
  }

  It 'Has no body' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      $null -eq $Body
    }
  }
}