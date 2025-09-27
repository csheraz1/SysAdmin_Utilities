$path_to_output = (Get-Location).path + "\log_output.txt"
# Reflection namespace contains types that retreive information about assemblies, modules, types, paramters by examining their codethat help with. Assembly is a class that creates an instance of a resuable common runtime application
[Reflection.Assembly]::LoadWithPartialName('System.Windows.Forms')
Clear-Content $path_to_output
while($true){
	
	if([User32]::GetAsyncKeyState([Windows.Forms.Keys]::Space) -and 0x8000){
		echo "hello"
	}
}