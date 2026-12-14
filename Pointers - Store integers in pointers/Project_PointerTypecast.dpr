program Project_PointerTypecast;

{ How to store an ordinal (Byte, Word, Cardinal, Integer) in a Pointer and get it back, on Win32 and Win64.
  The program fills memory with garbage ($CC), stores a value through TPointerUtils, then checks
  that the upper bytes of the pointer are clean (zero-extended or sign-extended) and that the value survives the round trip. }

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  PointerUtils in 'PointerUtils.pas';

const
  GARBAGE_BYTE = $CC;

type
  PPointerList = ^TPointerArray;
  TPointerArray = array[0..99] of Pointer;

var
  RawMemory: PPointerList;
  TestWord: Word;
  TestInt: Integer;
  RetrievedWord: Word;
  RetrievedInt: Integer;
  // Use NativeUInt so it matches Pointer size (4 bytes on 32-bit, 8 on 64-bit)
  RawValueAtSlot: NativeUInt;
  ExpectedGarbage: NativeUInt;

procedure PrintHeader(Title: string);
begin
  Writeln;
  Writeln('--------------------------------------------------');
  Writeln(Title);
  Writeln('--------------------------------------------------');
end;

begin
  try
    PrintHeader('Starting Dirty Memory Experiment');

    // 0. DETERMINE EXPECTED GARBAGE BASED ON PLATFORM
    {$IF SizeOf(Pointer) = 8}
      ExpectedGarbage := $CCCCCCCCCCCCCCCC;  // 64-bit
    {$ELSE}
      ExpectedGarbage := $CCCCCCCC;          // 32-bit
    {$ENDIF}

    Writeln(Format('Running on %d-bit Architecture.', [SizeOf(Pointer) * 8]));

    // 1. ALLOCATE RAW MEMORY
    GetMem(RawMemory, SizeOf(Pointer) * 10);
    try
      Writeln('1. Memory Allocated.');

      // 2. POLLUTE MEMORY
      FillChar(RawMemory^, SizeOf(Pointer) * 10, GARBAGE_BYTE);

      // Verify pollution at Index 0
      RawValueAtSlot := NativeUInt(RawMemory^[0]);

      Writeln(Format('2. Memory Polluted. Slot[0] raw content: %x', [RawValueAtSlot]));

      if RawValueAtSlot <> ExpectedGarbage then
        raise Exception.CreateFmt('Test Setup Failed! Expected %x but got %x', [ExpectedGarbage, RawValueAtSlot]);

      // =======================================================================
      // TEST A: WORD (Unsigned 16-bit) -> POINTER
      // =======================================================================
      PrintHeader('Test A: Round-Trip Word ($A1B2)');
      TestWord := $A1B2;

      // ACTION: Convert and Store
      RawMemory^[0] := TPointerUtils.Word2Pointer(TestWord);

      // INSPECT RAW MEMORY
      RawValueAtSlot := NativeUInt(RawMemory^[0]);
      Writeln(Format('   Stored Pointer Raw Hex : %x', [RawValueAtSlot]));

      // VERIFY SANITIZATION
      // We mask out the lower 16 bits (Word). The rest must be zero.
      if (RawValueAtSlot and not NativeUInt($FFFF)) <> 0 then
        Writeln('   [FAIL] Garbage bytes survived! The cast did not zero-extend.')
      else
        Writeln('   [PASS] Garbage bytes obliterated. Upper bytes are clean zeros.');

      // ACTION: Retrieve
      RetrievedWord := TPointerUtils.Pointer2Word(RawMemory^[0]);
      Writeln(Format('   Retrieved Value        : %x', [RetrievedWord]));

      if RetrievedWord = TestWord then
        Writeln('   [PASS] Round trip successful.')
      else
        Writeln('   [FAIL] Data corruption during retrieve.');

      // =======================================================================
      // TEST B: INTEGER (Signed 32-bit negative) -> POINTER
      // =======================================================================
      PrintHeader('Test B: Round-Trip Negative Integer (-1)');
      TestInt := -1;

      // Re-pollute Slot 1
      RawMemory^[1] := Pointer(ExpectedGarbage);

      // ACTION: Store
      RawMemory^[1] := TPointerUtils.Integer2Pointer(TestInt);

      // INSPECT
      RawValueAtSlot := NativeUInt(RawMemory^[1]);
      Writeln(Format('   Stored Pointer Raw Hex : %x', [RawValueAtSlot]));

      // VERIFY
      // For -1, we expect all Fs (FFFFFFFF on 32-bit, FFFFFFFFFFFFFFFF on 64-bit)
      if RawValueAtSlot = NativeUInt(-1) then
        Writeln('   [PASS] Correct Sign Extension observed.')
      else
        Writeln('   [FAIL] Unexpected pattern!');

      // ACTION: Retrieve
      RetrievedInt := TPointerUtils.Pointer2Integer(RawMemory^[1]);
      Writeln(Format('   Retrieved Integer      : %d', [RetrievedInt]));

      if RetrievedInt = TestInt then
        Writeln('   [PASS] Round trip successful.')
      else
        Writeln('   [FAIL] Retrieved value is wrong.');

    finally
      FreeMem(RawMemory);
    end;

    Writeln;
    Writeln('Press Enter to exit...');
    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
