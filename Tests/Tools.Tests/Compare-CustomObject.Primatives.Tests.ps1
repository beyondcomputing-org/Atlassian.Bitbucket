BeforeAll {
    Import-Module "$PSScriptRoot/../../Atlassian.Bitbucket.Tools.psm1" -Force
}

Describe 'Compare-CustomObject' {
    Context 'Correctly compares primative values' {
        It 'Equal Strings' {
            Compare-CustomObject 'string1' 'string1' | Should -Be $true
        }

        It 'Non Equal Strings' {
            Compare-CustomObject 'string1' 'string2' | Should -Be $false
        }

        It 'Equal Integers' {
            Compare-CustomObject 1 1 | Should -Be $true
        }

        It 'Non Equal Integers' {
            Compare-CustomObject 1 2 | Should -Be $false
        }

        It 'Equal Decimals' {
            Compare-CustomObject 1.11 1.11 | Should -Be $true
        }

        It 'Non Equal Decimals' {
            Compare-CustomObject 1.11 1.12 | Should -Be $false
        }

        It 'True Boolean' {
            Compare-CustomObject $true $true | Should -Be $true
        }

        It 'False Boolean' {
            Compare-CustomObject $false $false | Should -Be $true
        }

        It 'Non Equal Boolean' {
            Compare-CustomObject $true $false | Should -Be $false
        }

        It 'Equal integer with String' {
            Compare-CustomObject 12 '12' | Should -Be $false
        }

        It 'Equal Boolean with String' {
            Compare-CustomObject $false 'false' | Should -Be $false
        }

        It 'Nulls' {
            Compare-CustomObject $null $null | Should -Be $true
        }

        It 'Null and String' {
            Compare-CustomObject $null 'null' | Should -Be $false
        }

        It 'String and Null' {
            Compare-CustomObject 'null' $null | Should -Be $false
        }
    }
}