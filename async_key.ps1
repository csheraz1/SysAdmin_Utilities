$path_to_output = (Get-Location).path + "\log_output.txt"
# Reflection namespace contains types that retreive information about assemblies, modules, types, paramters by examining their codethat help with. Assembly is a class that creates an instance of a resuable common runtime application
echo "hello"
$Signature = @'
[DllImport("user32.dll")]
public static extern short GetAsyncKeyState(int vKey);
'@
Add-Type -MemberDefinition $Signature -Name 'Win32GetAsyncKeyState' -Namespace win32

[Reflection.Assembly]::LoadWithPartialName('System.Windows.Forms')
[Reflection.Assembly]::LoadWithPartialName('System.Drawing')
Clear-Content $path_to_output
while($true){
	
	if([win32.Win32GetAsyncKeyState]::GetAsyncKeyState([Windows.Forms.Keys]::F) -and 0x8000){
		echo "hello"
	}
}