unit FormDemo;

{-------------------------------------------------------------------------------------------------------------
   This program demonstrates:
      The size of System.Extended changes between Win32 and Win64, so a file of records written by one is read wrong by the other.
      Press "Write" in the Win32 build and in the Win64 build, then "Read32" and "Read64" in each.

  System.Extended offers greater precision than other real types, but is less portable.
  Be careful using System.Extended if you are creating data files to share across platforms because its size changes:
   * 10 bytes: Intel 32-bit Windows systems
   * 16 bytes: Intel 64-bit Linux systems and Intel 64-bit macOS systems
   * 08 bytes: Intel 64-bit Windows systems and all ARM systems, including iOS 64-bit, Android 32-bit and 64-bit and macOS 64-bit.

  For legacy code, you can use the $EXTENDEDCOMPATIBILITY directive which enables you to use the Extended type in your code on all platforms.
  This directive provides 10 bytes of storage, BUT does not provide the higher floating-point
  precision that is available with the Extended data type on the Win32 platform.
  Use it only for backwards compatibility, or better, remove it altogether from your code!

  See "Delphi in all its glory - Part 2" book for details.
-------------------------------------------------------------------------------------------------------------}

interface

uses
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmExtended = class(TForm)
    Memo: TMemo;
    pnlBottom: TPanel;
    btnWrite: TButton;
    btnRead32: TButton;
    btnRead64: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnWriteClick(Sender: TObject);
    procedure btnRead32Click(Sender: TObject);
    procedure btnRead64Click(Sender: TObject);
  private
  public
  end;

var
  frmExtended: TfrmExtended;

implementation
{$R *.dfm}


type
  TestRecN = packed record // Normal
    E: Extended;
  end;

{.$EXTENDEDCOMPATIBILITY ON}
  TestRecE = packed record  // Extended compatibility on
    E: Extended;
  end;
{$EXTENDEDCOMPATIBILITY OFF}

const
   FileName32= 'test-32bit.bin';
   FileName64= 'test-64bit.bin';


procedure TfrmExtended.FormCreate(Sender: TObject);
var Compatibility: string;
begin
  Memo.Text:= '';

  if SizeOf(TestRecE) <> SizeOf(TestRecN)
  then Compatibility:= '$EXTENDEDCOMPATIBILITY ON'
  else Compatibility:= '$EXTENDEDCOMPATIBILITY OFF';

  {$IFDEF Win32}
    Memo.Lines.Add('Compiled as: Win32 / '+ Compatibility);
  {$ELSE}
    Memo.Lines.Add('Compiled as: Win64 / '+ Compatibility);
  {$ENDIF}
  Memo.Lines.Add(' SizeOf(TestRecN): '+ IntToStr(SizeOf(TestRecN)));
  Memo.Lines.Add(' SizeOf(TestRecE): '+ IntToStr(SizeOf(TestRecE)));
  Memo.Lines.Add('');
end;






procedure WriteRec(FileName: string);
var
  MyRecord: TestRecE;
  MyFile: file of TestRecE;
begin
   AssignFile(MyFile, FileName);
   Rewrite(MyFile);                   // Create or overwrite the file
   MyRecord.E := 3.00000000000000001; // Highest value we can store on 10 bytes: 1.189731495357231765085759326628007016E+4932;
   Write(MyFile, MyRecord);
   CloseFile(MyFile);
end;


function ReadRec(FileName: string): Extended;
var
  MyRecord: TestRecE;
  MyFile: file of TestRecE;
begin
   AssignFile(MyFile, FileName);
   Reset(MyFile);                   // Create or overwrite the file
   Read(MyFile, MyRecord);
   Result:= MyRecord.E;
   CloseFile(MyFile);
end;







procedure TfrmExtended.btnRead32Click(Sender: TObject);
var
   E: Extended;
   D: Double;
begin
  if not FileExists(FileName32) then Exit;

  E:= ReadRec(FileName32);
  D:= E;
  Memo.Lines.Add('Reading 32bit: ');
  Memo.Lines.Add(Format('E:  %0.*f', [18, E]));     // shows 3.00000000000000001
  Memo.Lines.Add(Format('D:  %0.*f', [18, D]));     // shows 3.00000000000000000
  Memo.Lines.Add('');
end;


procedure TfrmExtended.btnRead64Click(Sender: TObject);
var
   E: Extended;
   D: Double;
begin
  if not FileExists(FileName64) then Exit;

  E:= ReadRec(FileName64);
  D:= E;
  Memo.Lines.Add('Reading 64bit: ');
  Memo.Lines.Add(Format('E:  %0.*f', [18, E]));    // shows 3.00000000000000000
  Memo.Lines.Add(Format('D:  %0.*f', [18, D]));    // shows 3.00000000000000000
  Memo.Lines.Add('');
end;


procedure TfrmExtended.btnWriteClick(Sender: TObject);
begin
  {$IFDEF Win32}
    WriteRec(FileName32);
  {$ELSE}
   WriteRec(FileName64);
  {$ENDIF}
end;


end.
