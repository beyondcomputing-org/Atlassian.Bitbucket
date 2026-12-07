# Install Requirements
Install-Module Pester -MinimumVersion 6.0.0 -Force
Install-Module PSScriptAnalyzer -Force

# Run Unit Tests
$configuration = New-PesterConfiguration
$configuration.Run.PassThru = $true
$configuration.TestResult.Enabled = $true
$configuration.TestResult.OutputPath = 'TestResults.xml'
$configuration.TestResult.OutputFormat = 'NUnitXml'
$result = Invoke-Pester -Configuration $configuration

# A failure count alone would miss a test file that does not load and a teardown that throws,
# both of which leave FailedCount at 0 while the run result is Failed.
if ('Passed' -ne $result.Result) {
    throw "Pester run result was '$($result.Result)': $($result.FailedCount) failed tests, " +
        "$($result.FailedBlocksCount) failed blocks, " +
        "$($result.FailedContainersCount) files that did not run."
}

# Get Module Name
$ModuleName = (Get-Item '*.psd1').Name.Replace('.psd1','')

# Create Build Folder
$BuildFolder = "Build/$ModuleName"
if(!(Test-Path $BuildFolder)){
    New-Item -ItemType Directory -Path $BuildFolder
}

# Copy in Items for Release
Copy-Item -Path "$ModuleName.psd1" -Destination $BuildFolder -Force
Copy-Item -Path 'README.md' -Destination $BuildFolder -Force
Copy-Item -Path 'CHANGELOG.md' -Destination $BuildFolder -Force
Copy-Item -Path 'LICENSE.md' -Destination $BuildFolder -Force

# Module Files
Copy-Item -Path '*' -Destination $BuildFolder -Recurse -Include '*.psm1' -Force

# Copy in non-excluded subdirectories
$Directories = Get-ChildItem -Directory -Exclude 'Build','Tests','Icon','Images'
foreach ($Directory in $Directories) {
    $Directory | Copy-Item -Destination $BuildFolder -Recurse -Force
}