param([string]$Oml = 'C:/Users/abdal/AppData/Roaming/npm/oml.cmd', [int]$StartAt = 1)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
Set-Location $repo
$method = 'src/method/oml/www.modelware.io/sierra/'
$model = 'src/model/oml/fireforce6.github.io/mission-control/'
$files = @(($method+'base.oml'), ($method+'component.oml'), ($method+'stakeholder.oml'), ($method+'bundle.oml'), ($model+'system-analysis/components.oml'), ($model+'system-analysis/connections.oml'), ($model+'system-analysis/masses.oml'))
$saved = @{}
foreach ($f in $files) { $saved[$f] = [IO.File]::ReadAllBytes((Join-Path $repo $f)) }
$out = Join-Path $PSScriptRoot 'evidence/week3'
New-Item -ItemType Directory -Force $out | Out-Null
function Restore-Model { foreach ($f in $files) { [IO.File]::WriteAllBytes((Join-Path $repo $f), $saved[$f]) } }
function Edit-Text($path, $old, $new) {
    $p = Join-Path $repo $path
    $text = [IO.File]::ReadAllText($p)
    if (!$text.Contains($old)) { throw "Expected text missing in $path" }
    [IO.File]::WriteAllText($p, $text.Replace($old, $new))
}
function Run-Experiment($name, [string[]]$extra = @()) {
    $folder = Join-Path $out $name
    New-Item -ItemType Directory -Force $folder | Out-Null
    git diff -- src | Out-File "$folder/source.diff" -Encoding utf8
    "COMMAND: oml reason -e -o $folder/owl $extra" | Out-File "$folder/output.txt" -Encoding utf8
    Get-ChildItem src -Recurse -Filter '*.oml' | ForEach-Object { $_.LastWriteTime = Get-Date }
    Start-Sleep -Seconds 2
    $ErrorActionPreference = 'Continue'
    $result = & $Oml reason -e -o "$folder/owl" @extra 2>&1
    $result | Out-File "$folder/output.txt" -Append -Encoding utf8
    $result | Write-Output
    $ErrorActionPreference = 'Stop'
    "EXIT CODE: $LASTEXITCODE" | Out-File "$folder/output.txt" -Append -Encoding utf8
}
try {
  if ($StartAt -le 3) {
    Run-Experiment '01-baseline'
    Edit-Text ($method+'base.oml') 'inverse functional' "inverse functional`n        irreflexive"
    Edit-Text ($model+'system-analysis/components.oml') 'instance FireSat : component:Component [' "instance FireSat : component:Component [`n        base:isContainedBy FireSat"
    Run-Experiment '02-irreflexivity'
    Restore-Model
    Edit-Text ($model+'system-analysis/connections.oml') 'instance ElectricalPower : component:Energy' 'instance ElectricalPower : component:Energy, component:Signal'
    Run-Experiment '03a-disjoint'
    Edit-Text ($method+'bundle.oml') 'includes <https://www.modelware.io/sierra/component#>' '// includes <https://www.modelware.io/sierra/component#>'
    Run-Experiment '03b-without-closure'
    Restore-Model
  }
    Edit-Text ($model+'system-analysis/masses.oml') 'ref instance components:BatteryCell1' "ref instance components:Payload : component:Component [`n        component:mass 120.0^^si:kg`n    ]`n    ref instance components:BatteryCell1"
    Run-Experiment '04-domain'
    Restore-Model
    Edit-Text ($model+'system-analysis/masses.oml') 'component:mass 14.5^^si:kg' "component:mass 14.5^^si:kg`n        component:mass 15.0^^si:kg"
    Run-Experiment '05a-functional-una'
    Run-Experiment '05b-functional-no-una' @('-u','false')
    Restore-Model
    Edit-Text ($method+'base.oml') 'domain Prioritized' 'domain Prioritized, Element'
    Run-Experiment '06a-compatible-domains'
    Restore-Model
    # A direct base -> component import would create a cycle. Add the two
    # domain axioms in component, which already imports base.
    Edit-Text ($method+'component.oml') '    concept Signal' "    ref scalar property base:priority [`n        domain Port, Component`n    ]`n`n    concept Signal"
    Run-Experiment '06b-disjoint-domains'
    Restore-Model
    Edit-Text ($method+'stakeholder.oml') '    relation expresses [' "    concept CriticalRequirement < Requirement [`n        restricts base:priority to `"High`"`n    ]`n`n    relation expresses ["
    Run-Experiment '07a-specialization'
    Edit-Text ($method+'stakeholder.oml') 'CriticalRequirement < Requirement' 'CriticalRequirement = Requirement'
    Run-Experiment '07b-definition'
    Restore-Model
    Edit-Text ($method+'component.oml') '    concept Signal' "    relation dependsOnPower [ from Component to Component ]`n    rule PowerDependency [`n        Connection(p1,c,p2) &`n        portOf(p1,src) & portOf(p2,tgt) &`n        transfers(c,i) & Energy(i)`n        -> dependsOnPower(tgt,src)`n    ]`n`n    concept Signal"
    Run-Experiment '08-power-rule'
} finally {
    Restore-Model
    Write-Output 'Restored the exact pre-experiment source bytes.'
}
