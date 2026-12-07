BeforeDiscovery {
	# The analyzer runs once, during discovery, because its results decide which tests exist.
	$analyzerResults = @(Invoke-ScriptAnalyzer *)
	$analyzerScripts = @($analyzerResults.ScriptName | Get-Unique | ForEach-Object {
			@{
				Script = $_
				Issues = @($analyzerResults | Where-Object ScriptName -eq $_)
			}
		})
}

Describe 'ScriptAnalyzer' {
	Context 'Validating ScriptAnalyzer installation' {
		It 'Checking Invoke-ScriptAnalyzer exists.' {
			{ Get-Command Invoke-ScriptAnalyzer -ErrorAction Stop } | Should -Not -Throw
		}
	}
}

Describe 'ScriptAnalyzer issues found' {
	Context '<Script>' -ForEach $analyzerScripts -AllowNullOrEmptyForEach {
		# -AllowNullOrEmptyForEach on the Context does not cover this one: with no issues at all the
		# Context body is still discovered once, and $Issues is empty there.
		It 'On line: <_.Line> - <_.Message>' -ForEach $Issues -AllowNullOrEmptyForEach {
			$true | Should -Be $False
		}
	}

	Context 'Checking results' {
		It 'Should have no issues' -ForEach @{ IssueCount = $analyzerResults.Count } {
			$IssueCount | Should -Be 0
		}
	}
}
