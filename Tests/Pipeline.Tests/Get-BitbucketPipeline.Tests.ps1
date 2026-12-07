BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.psm1" -Force
}

Describe "Get-BitbucketPipeline" {
  BeforeAll {
    $Workspace = 'T'
    $Repo = 'R'
    Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline {}
    Get-BitbucketPipeline -RepoSlug $Repo -Workspace $Workspace
  }

  It 'Has a valid path' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline -ParameterFilter {
      $Path -like "repositories/$Workspace/$Repo/pipelines/*"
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