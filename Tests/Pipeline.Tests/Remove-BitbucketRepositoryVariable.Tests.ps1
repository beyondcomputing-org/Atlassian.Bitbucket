BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Pipeline.Variable.psm1" -Force
}

Describe "Remove-BitbucketRepositoryVariable" {
  BeforeAll {
    $Workspace = 'T'
    $Repo = 'R'
    $Key = 'K'
    $UUID = 'abc'
    Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.Pipeline.Variable {}
    Mock Get-BitbucketRepositoryVariable -ModuleName Atlassian.Bitbucket.Pipeline.Variable {
      $Data = [pscustomobject]@{
        key  = 'K'
        uuid = 'abc'
      }
      Return $Data
    }
    Remove-BitbucketRepositoryVariable -RepoSlug $Repo -Workspace $Workspace -Key $Key
  }

  It 'Has a valid path' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline.Variable -ParameterFilter {
      $Path -eq "repositories/$Workspace/$Repo/pipelines_config/variables/abc"
    }
  }

  It 'Uses the DELETE method' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline.Variable -ParameterFilter {
      $Method -eq 'Delete'
    }
  }

  It 'Has no body' {
    Should -Invoke Invoke-BitbucketAPI -Scope Describe -ModuleName Atlassian.Bitbucket.Pipeline.Variable -ParameterFilter {
      $null -eq $Body
    }
  }
}