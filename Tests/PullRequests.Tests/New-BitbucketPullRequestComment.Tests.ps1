BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.PullRequest.Comment.psm1" -Force
}

Describe 'New-BitbucketPullRequestComment' {
    BeforeAll {
        Mock Invoke-BitbucketAPI -ModuleName Atlassian.Bitbucket.PullRequest.Comment { 
            $Response = New-Object PSObject -Property @{
                uuid = (New-Guid).Guid
            }
            return $Response
        }
        $Workspace = 'T'
        $Repo = 'R'
        $ID = 1
        $Comment = 'Comment'
    }

    Context 'Create plain comment' {
        BeforeAll {
            New-BitbucketPullRequestComment -Workspace $Workspace -RepoSlug $Repo -PullRequestID $ID -Comment $Comment
        }

        It 'Uses Post Method' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -Exactly 1 -ModuleName Atlassian.Bitbucket.PullRequest.Comment -ParameterFilter {
                $Method -eq 'Post'
            }
        }

        It 'Has a valid path' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -Exactly 1 -ModuleName Atlassian.Bitbucket.PullRequest.Comment -ParameterFilter {
                $Path -eq "repositories/$Workspace/$Repo/pullrequests/$ID/comments"
            }
        }

        It 'Has a valid body' {
            Should -Invoke Invoke-BitbucketAPI -Scope Context -Exactly 1 -ModuleName Atlassian.Bitbucket.PullRequest.Comment -ParameterFilter {
                ([ordered]@{
                        content = [ordered]@{
                            raw = $Comment
                        }
                    } | ConvertTo-Json -Depth 3 -Compress) -eq $Body
            }
        }
    }
}