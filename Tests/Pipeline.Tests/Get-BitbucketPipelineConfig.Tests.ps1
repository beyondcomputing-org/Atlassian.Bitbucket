BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.psm1" -Force
}

Describe "Enable-BitbucketPipelineConfig" {
  BeforeAll {
    $Workspace = 'T'
    $Repo = 'R'
    Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline {}
    Get-BitbucketPipelineConfig -RepoSlug $Repo -Workspace $Workspace
  }

  It 'Has a valid path' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      $Path -eq "repositories/$Workspace/$Repo/pipelines_config"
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