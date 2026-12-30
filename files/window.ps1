# The window of Hazey Car Loader. All work on files is done in loader.ps1.
Add-Type -AssemblyName System.Windows.Forms,System.Drawing; [Windows.Forms.Application]::EnableVisualStyles()
function Rgb($r,$g,$b){ [Drawing.Color]::FromArgb($r,$g,$b) }; $white=[Drawing.Color]::White; $soft=Rgb 172 179 194; $green=Rgb 41 148 89; $grey=Rgb 84 90 105; $card=Rgb 37 40 49; $orange=Rgb 255 200 110
function Fnt($s,$b){ New-Object Drawing.Font($(if($b){'Segoe UI Semibold'}else{'Segoe UI'}),$s) }
function Lbl($t,$x,$y,$w,$h,$s,$b,$c){ $l=New-Object Windows.Forms.Label -Property @{Text=$t;Left=$x;Top=$y;Width=$w;Height=$h;Font=(Fnt $s $b);ForeColor=$c;AutoEllipsis=$true;UseMnemonic=$false}; $l }
function Btn($t,$w,$h,$c,$do){ $b=New-Object Windows.Forms.Button -Property @{Text=$t;Width=$w;Height=$h;FlatStyle='Flat';BackColor=$c;ForeColor=$white;Font=(Fnt 10 $true);UseMnemonic=$false}; $b.FlatAppearance.BorderSize=0; $b.Add_Click($do); $b }
$form=New-Object Windows.Forms.Form -Property @{Text='Hazey Car Loader';ClientSize=(New-Object Drawing.Size(720,760));MinimumSize=(New-Object Drawing.Size(640,480));StartPosition='CenterScreen';BackColor=(Rgb 24 26 32);ForeColor=$white;Font=(Fnt 10 $false)}
$head=New-Object Windows.Forms.Panel -Property @{Dock='Top';Height=78}; $foot=New-Object Windows.Forms.Panel -Property @{Dock='Bottom';Height=104}
$rows=New-Object Windows.Forms.FlowLayoutPanel -Property @{Dock='Fill';AutoScroll=$true;FlowDirection='TopDown';WrapContents=$false;Padding=(New-Object Windows.Forms.Padding(17,0,0,0))}
$head.Controls.Add((Lbl 'Hazey Car Loader' 14 8 400 38 18 $true $white)); $status=Lbl '' 18 48 680 22 10 $false $soft; $head.Controls.Add($status)
$form.Controls.AddRange(@($rows,$foot,$head))
function Say($t,$c=$soft){ $status.Text=$t; $status.ForeColor=$c; $status.Refresh() }
function Warn($t){ $null=[Windows.Forms.MessageBox]::Show($form,$t,'Hazey Car Loader','OK','Warning') }
function Work($do){ $form.UseWaitCursor=$true; $form.Enabled=$false; Say 'Busy, one moment. Do not turn off your PC...'; $e=$null; try{ & $do }catch{ $e=$_.Exception.Message }; $form.Enabled=$true; $form.UseWaitCursor=$false; Show-Cars; if($e){ Warn $e } }
function Info($t){ $null=[Windows.Forms.MessageBox]::Show($form,$t,'Hazey Car Loader','OK','Information') }
# A change. If a car was installed by its own installer, ask for that folder: the backup is in there.
function WorkChange($ids){
  for($n=0;$n -lt 12;$n++){
    $script:Need=$null; $script:Hint=''; $script:Failed=$null; $script:Ids=$ids; Work { try{ Change $script:Ids }catch{ if($script:Need){ $script:Failed=$script:Need }else{ throw } } }
    if(!$script:Failed){ if($script:Hint){ Info $script:Hint }; return }
    $c=$script:Failed; if([Windows.Forms.MessageBox]::Show($form,"$($c.Name) was installed with its own installer, so its backup is in the folder you installed it from.`n`nPick that old folder now? The app checks the backup first.",'Hazey Car Loader','OKCancel','Question') -ne 'OK'){ return }
    $d=New-Object Windows.Forms.FolderBrowserDialog -Property @{Description="Pick the old folder of the $($c.Name) (the one with 1 Install and backup in it)";ShowNewFolderButton=$false}; if($d.ShowDialog($form) -ne 'OK'){ return }
    $script:Car=$c; $script:Dir=$d.SelectedPath; $script:Good=$false; Work { OldBackup $script:Car $script:Dir; $script:Good=$true }; if(!$script:Good){ return } } }
function Pick{ $d=New-Object Windows.Forms.OpenFileDialog -Property @{Title='Open your game folder and pick the file levels.rpf';Filter='levels.rpf (in your game folder)|levels.rpf';DereferenceLinks=$false}; if($d.ShowDialog($form) -eq 'OK'){ $p=$d.FileName; Work { SetGame $p; Refresh $null } }; [bool]$script:Game }
function Toggle($c){
  if(!$script:Game){ $null=Pick; return }; if($c.Newer){ WorkChange (NewIds @($c.Spawn)); return }; $ids=@($script:List | Where-Object { $_.State -in 'on','part' } | ForEach-Object Id)
  if($c.State -in 'on','part'){ $ids=@($ids | Where-Object { $_ -ne $c.Id }) }else{ $same=@($script:List | Where-Object { $_.State -in 'on','part' -and $_.Spawn -eq $c.Spawn }); if($same){ if([Windows.Forms.MessageBox]::Show($form,"$($c.Name) replaces the same car as $($same[0].Name).`n`nTurn $($same[0].Name) off?",'Hazey Car Loader','YesNo','Question') -ne 'Yes'){ return }; $ids=@($ids | Where-Object { $_ -ne $same[0].Id }) }; $ids+=$c.Id }
  WorkChange $ids }
function Show-Cars{
  $rows.SuspendLayout(); foreach($o in @($rows.Controls)){ $o.Dispose() }; $rows.Controls.Clear()
  foreach($c in $script:List){
    $on=$c.State -in 'on','part'; $p=New-Object Windows.Forms.Panel -Property @{Width=$rows.ClientSize.Width-36;Height=92;BackColor=$card;Margin=(New-Object Windows.Forms.Padding(0,0,0,9))}
    $f=Join-Path $c.Folder 'preview.jpg'; $i=New-Object Windows.Forms.PictureBox -Property @{Left=8;Top=8;Width=136;Height=76;SizeMode='Zoom';BackColor=(Rgb 28 31 38)}; if(Test-Path -LiteralPath $f){ try{ $m=New-Object IO.MemoryStream(,[IO.File]::ReadAllBytes($f)); $i.Image=[Drawing.Image]::FromStream($m) }catch{} }; $p.Controls.Add($i)
    $w=$p.Width-160-120; $p.Controls.Add((Lbl $c.Name 156 10 $w 26 12.5 $true $white)); $p.Controls.Add((Lbl "Replaces: $($c.Auto)  (spawn: $($c.Spawn))" 157 37 $w 20 9.5 $false $soft))
    $t=if($c.Newer){'Old version in your game, click UPDATE for the new one'}else{ switch($c.State){ 'on'{'In your game'} 'part'{'Partly in your game, turn it off and on again'} 'other'{'Changed by another mod or an older version'} default{'Off, original car'} } }; $p.Controls.Add((Lbl $t 157 59 ($w-70) 20 9.5 $false $(if($c.Newer){$orange}elseif($c.State -eq 'on'){Rgb 104 211 145}elseif($c.State -eq 'off'){$soft}else{$orange})))
    $b=Btn $(if($c.Newer){'UPDATE'}elseif($on){'ON'}else{'OFF'}) 84 34 $(if($c.Newer){Rgb 190 110 20}elseif($on){$green}else{$grey}) { Toggle $this.Tag }; $b.Tag=$c; $b.Left=$p.Width-100; $b.Top=16; $b.Anchor='Top,Right'; $b.AccessibleName="$($c.Name), $(if($c.Newer){'update'}elseif($on){'on'}else{'off'})"; $p.Controls.Add($b)
    $k=New-Object Windows.Forms.LinkLabel -Property @{Text='Credits';Left=($p.Width-100);Top=58;Width=84;Height=20;TextAlign='MiddleCenter';LinkColor=$soft;ActiveLinkColor=$white;Font=(Fnt 9 $false);Anchor='Top,Right';Tag=$c}; $k.Add_LinkClicked({ $x=Join-Path $this.Tag.Folder 'info.txt'; $null=[Windows.Forms.MessageBox]::Show($form,$(if(Test-Path -LiteralPath $x){[IO.File]::ReadAllText($x)}else{'No credits in this car.'}),$this.Tag.Name) }); $p.Controls.Add($k); $rows.Controls.Add($p) }
  if(!$script:List){ $rows.Controls.Add((Lbl "No cars yet.`n`nPut the car zips you downloaded in the `"cars`" folder next to this app and open it again, or click `"+ Add car`". You do not need to unzip them." 0 0 ($rows.ClientSize.Width-60) 130 11 $false $soft)) }
  $rows.ResumeLayout(); $n=@($script:List | Where-Object { $_.State -in 'on','part' }).Count; $half=Halfway
  if($half){ Say 'The last change stopped halfway. Click Restore.' $orange }elseif(!$script:Game){ Say 'First pick your game folder below.' $orange }elseif($script:Skipped){ Say "Skipped $($script:Skipped[0])" $orange }else{ Say $(if($n){"$n $(if($n -eq 1){'car is'}else{'cars are'}) on. Close the game before you change something."}elseif(@($script:List | Where-Object { $_.State -eq 'other' }).Count){'No cars are on, but a car was changed outside this app.'}elseif($script:List){'All cars are off, your game is original.'}else{'Add your first car.'}) }
  $rows.Enabled=!$half; $bOff.Text=if($half){'Restore'}else{'Turn all off'}; $bOff.BackColor=if($half){$green}else{$grey}; $bOff.Enabled=$half -or $n -gt 0; $bOld.Enabled=!$half; $bAdd.Enabled=!$half; $folder.Text=if($script:Game){"Game folder: $($script:Game)"}else{'Game folder: not picked yet'}; $bPick.BackColor=if($script:Game){$grey}else{$green} }
$bAdd=Btn '+ Add car' 120 38 $grey { if($script:Game -or (Pick)){ $d=New-Object Windows.Forms.OpenFileDialog -Property @{Title='Pick one or more car zips made by hazey';Multiselect=$true;Filter='Car zip (*.zip)|*.zip'}; if($d.ShowDialog($form) -eq 'OK'){ $f=$d.FileNames; Work { try{ foreach($x in $f){ $null=AddCar $x } } finally { Refresh $null } } } } }
$bOff=Btn 'Turn all off' 130 38 $grey { if(Halfway){ Work { Restore } }else{ WorkChange @() } }; $bPick=Btn 'Game folder...' 140 38 $grey { $null=Pick }
$bOld=Btn 'Uninstall old car...' 180 38 $grey { if(!$script:Game -and !(Pick)){ return }
  $d=New-Object Windows.Forms.FolderBrowserDialog -Property @{Description='Pick the OLD folder of the car: the one with "1 Install" and "backup" in it';ShowNewFolderButton=$false}; if($d.ShowDialog($form) -ne 'OK'){ return }
  $script:Dir=$d.SelectedPath; $script:Old=$null; Work { $script:Old=OldCar $script:Dir }; if(!$script:Old){ return }; $c=$script:Old.Car
  if([Windows.Forms.MessageBox]::Show($form,"Backup of the $($c.Name) found.`n`nPut the original $($c.Auto) back in your game? Every change to this car is removed, also from other mods. Your other cars stay as they are.",'Hazey Car Loader','YesNo','Question') -ne 'Yes'){ return }
  $script:Hint=''; Work { Uninstall $script:Old }; if($script:Hint){ Info $script:Hint } }
$folder=Lbl '' 18 66 680 22 9.5 $false $soft; $folder.Anchor='Top,Left,Right'; $x=17; foreach($b in $bAdd,$bOff,$bPick,$bOld){ $b.Left=$x; $b.Top=16; $x+=$b.Width+10; $foot.Controls.Add($b) }; $foot.Controls.Add($folder)
$form.Add_Resize({ foreach($p in $rows.Controls){ $p.Width=$rows.ClientSize.Width-36 } })
$form.Add_Shown({ Work { Refresh $null } })
$null=$form.ShowDialog()
