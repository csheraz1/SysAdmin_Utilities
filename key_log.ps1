$path_to_output = (Get-Location).path + "\log_output.txt"

Clear-Content $path_to_output
while($true){
	$uikey = $Host.UI.RawUI.ReadKey()
	echo $uikey.Character
	#$key = [console]::ReadKey()
	#$key_log =  $key.KeyChar
	$key_log = $uikey.Character
	#echo $key_log
	Write-Output $key_log >> $path_to_output
	
}