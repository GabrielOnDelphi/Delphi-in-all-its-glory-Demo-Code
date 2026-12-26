unit uTest2_D;

interface

USES
   System.SysUtils, System.Classes,
   Vcl.Forms, vcl.Dialogs, Vcl.Controls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls,
   uTest1, uTest2;

 
procedure Register;

implementation


procedure Register;
begin
  RegisterComponents('LightSaber', [TMyPanel]);
end;

 

 
{-----------------------------------------------------------------------}
initialization
begin
  var sModule := IntToHex(UIntPtr(HInstance), 8); // Retrieve the module handle and convert to hex
  TSingleton.Instance.PrintModule('uTest2_D Initialization from '+ sModule); // Prints 7: the singleton is the one that uTest1 created
end;

finalization
begin
  var sModule := IntToHex(UIntPtr(HInstance), 8); // Retrieve the module handle and convert to hex
  ShowMessage('uTest2_D is being released!'+ #13+ 'Module: ' + sModule);
end;
{-----------------------------------------------------------------------}

end.


