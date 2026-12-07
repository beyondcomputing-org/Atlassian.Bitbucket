BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.Variable.psm1" -Force
}

Describe "Get-BitbucketRepositoryVariable" {
  BeforeAll {
    $Workspace = 'T'
    $Repo = 'R'
    Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline.Variable {}
    Get-BitbucketRepositoryVariable -RepoSlug $Repo -Workspace $Workspace
  }

  It 'Has a valid path' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline.Variable -ParameterFilter {
      $Path -eq "repositories/$Workspace/$Repo/pipelines_config/variables"
    }
  }

  It 'Has no body' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline.Variable -ParameterFilter {
      $null -eq $Body
    }
  }
}