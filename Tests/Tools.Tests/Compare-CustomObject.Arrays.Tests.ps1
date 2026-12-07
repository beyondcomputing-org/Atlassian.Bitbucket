BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Tools.psm1" -Force
}

Describe 'Compare-CustomObject' {    
    Context 'Correctly compares arrays' {
        BeforeAll {
            $array = @('item1', 'item2', 'item3')
            $arrayObject = @([PSCustomObject]@{1 = '1'},[PSCustomObject]@{1 = '2'})
        }

        It 'Blank Arrays' {
            Compare-CustomObject @() @() | Should -Be $true
        }

        It 'Blank Reference Array' {
            Compare-CustomObject @() @('item1', 'item2') | Should -Be $false
        }

        It 'Blank Difference Array' {
            Compare-CustomObject @('item1', 'item2') @() | Should -Be $false
        }

        It 'Equal Arrays' {
            Compare-CustomObject $array @('item1', 'item2', 'item3') | Should -Be $true
        }

        It 'Non Equal Arrays' {
            Compare-CustomObject $array @('item1', 'item2', 'item') | Should -Be $false
        }

        It 'Different Length Arrays' {
            Compare-CustomObject $array @('item1', 'item2') | Should -Be $false
        }

        It 'UnSorted Arrays' {
            Compare-CustomObject $array @('item1', 'item3', 'item2') | Should -Be $true
        }

        It 'Equal Object Arrays' {
            Compare-CustomObject $arrayObject @([PSCustomObject]@{1 = '1'}, [PSCustomObject]@{1 = '2'}) | Should -Be $true
        }

        It 'Non Equal Object Arrays' {
            Compare-CustomObject $arrayObject @([PSCustomObject]@{1 = '1'}, [PSCustomObject]@{1 = '1'}) | Should -Be $false
        }

        It 'UnSorted Object Arrays' {
            Compare-CustomObject $arrayObject @([PSCustomObject]@{1 = '2'}, [PSCustomObject]@{1 = '1'}) | Should -Be $true
        }

        It 'Object Arrays with Different Properties' {
            Compare-CustomObject $arrayObject @([PSCustomObject]@{1 = '2'}, [PSCustomObject]@{2 = '1'}) | Should -Be $false
        }
    }
}