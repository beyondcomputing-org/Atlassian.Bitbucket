BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.psm1" -Force
}

Describe "Enable-BitbucketPipelineConfig" {
  BeforeAll {
    $Workspace = 'T'
    $Repo = 'R'
    Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline {}
    Enable-BitbucketPipelineConfig -RepoSlug $Repo -Workspace $Workspace
  }

  It 'Has a valid path' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      $Path -eq "repositories/$Workspace/$Repo/pipelines_config"
    }
  }

  It 'Uses the PUT method' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      $Method -eq 'Put'
    }
  }

  It 'Has a valid body' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      ($Body | ConvertFrom-Json).enabled -eq $true
    }
  }
}