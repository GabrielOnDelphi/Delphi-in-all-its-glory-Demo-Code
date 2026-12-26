unit uTest2;

interface

USES
   System.SysUtils, System.Classes, System.TypInfo,
   Vcl.Forms, vcl.Dialogs, Vcl.Controls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls,
   uTest1;

TYPE
  TMyPanel = class(TPanel)
    procedure Print(const Msg: string);
    constructor Create(aOwner: TComponent); override;
  end;

procedure PrintMsg_Pkg2;



implementation


constructor TMyPanel.Create(aOwner: TComponent);
begin
  inherited Create(aOwner);
  Print('TMyPanel.Create');
  //TSingleton.Instance.Print('TMyPanel.Create. ');
end;


procedure TMyPanel.Print(const Msg: string);
begin
  ShowMessage(
    #10+ Msg
  + #10
  + #10+ 'TMyPanel: '
  + #10+ ' Module ID: '      + IntToHex(UIntPtr(HInstance), 8) // Retrieve the module handle and convert to hex
  + #10+ ' @TMyPanel: '      + IntToHex(IntPtr(TMyPanel), 8)
  + #10+ ' @Self : '         + IntToHex(NativeInt(Pointer(Self)), 8)
  + #10
  + #10+ 'TSingleton : '
  + #10+ ' @TSingleton.Instance: '  + IntToHex(NativeInt(Pointer(TSingleton.Instance)), 8)
  + #10+ ' @Singleton.ClassVar : '  + IntToHex(IntPtr(@TSingleton.ClassVar), 8)
  + #10+ ' Instance.GetValue : '    + IntToStr(TSingleton.Instance.GetValue)
  + #10+ ' Global : '               + IntToStr(Global)
  );

  PrintMsg_Pkg2;
end;


 
procedure PrintMsg_Pkg2;
begin
  ShowMessage(
    #10+ 'PrintMsg_Pkg2: '
  + #10+ ' Module: '         + IntToHex(UIntPtr(HInstance), 8) // Retrieve the module handle and convert to hex
  + #10
  + #10+ 'TSingleton : '
  + #10+ ' @TSingleton.Instance: '  + IntToHex(NativeInt(Pointer(TSingleton.Instance)), 8)
  + #10+ ' @Singleton.ClassVar : '  + IntToHex(IntPtr(@TSingleton.ClassVar), 8)
  + #10+ ' Instance.GetValue : '    + IntToHex(IntPtr(TSingleton.Instance.GetValue), 8)
  + #10+ ' Global : '               + IntToStr(Global)
  );
end;





{-----------------------------------------------------------------------}
initialization
begin
  var sModule := IntToHex(UIntPtr(HInstance), 8); // Retrieve the module handle and convert to hex
  TSingleton.Instance.PrintModule('uTest2 Initialization from '+ sModule); // Prints 7: the singleton is the one that uTest1 created
end;

finalization
begin
  var sModule := IntToHex(UIntPtr(HInstance), 8); // Retrieve the module handle and convert to hex
  ShowMessage('uTest2 is being released!'+ #13+ 'Module: ' + sModule);
end;
{-----------------------------------------------------------------------}

end.


