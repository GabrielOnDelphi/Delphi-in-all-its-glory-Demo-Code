unit PointerUtils;

{-------------------------------------------------------------------------------------------------------------
   Typecasts between ordinal types and Pointer that work the same on Win32 and Win64.
   Unsigned types go through NativeUInt (zero-extended), signed types through NativeInt (sign-extended).
-------------------------------------------------------------------------------------------------------------}

interface

type
  TPointerUtils = class
  public
    // Encode: Ordinal -> Pointer
    class function Byte2Pointer(AValue: Byte): Pointer; static; inline;
    class function Word2Pointer(AValue: Word): Pointer; static; inline;
    class function Cardinal2Pointer(AValue: Cardinal): Pointer; static; inline;
    class function Integer2Pointer(AValue: Integer): Pointer; static; inline;

    // Decode: Pointer -> Ordinal
    class function Pointer2Byte(APointer: Pointer): Byte; static; inline;
    class function Pointer2Word(APointer: Pointer): Word; static; inline;
    class function Pointer2Cardinal(APointer: Pointer): Cardinal; static; inline;
    class function Pointer2Integer(APointer: Pointer): Integer; static; inline;
  end;

implementation

{ TPointerUtils }

// --- ENCODING (Ordinal to Pointer) -------------------------------------------

class function TPointerUtils.Byte2Pointer(AValue: Byte): Pointer;
begin
  Result := Pointer(NativeUInt(AValue));
end;

class function TPointerUtils.Word2Pointer(AValue: Word): Pointer;
begin
  Result := Pointer(NativeUInt(AValue));
end;

class function TPointerUtils.Cardinal2Pointer(AValue: Cardinal): Pointer;
begin
  Result := Pointer(NativeUInt(AValue));
end;

class function TPointerUtils.Integer2Pointer(AValue: Integer): Pointer;
begin
  // Use NativeInt for signed types to preserve sign extension if necessary,
  Result := Pointer(NativeInt(AValue));
end;

// --- DECODING (Pointer to Ordinal) -------------------------------------------

class function TPointerUtils.Pointer2Byte(APointer: Pointer): Byte;
begin
  Result := Byte(NativeUInt(APointer));
end;

class function TPointerUtils.Pointer2Word(APointer: Pointer): Word;
begin
  Result := Word(NativeUInt(APointer));
end;

class function TPointerUtils.Pointer2Cardinal(APointer: Pointer): Cardinal;
begin
  Result := Cardinal(NativeUInt(APointer));
end;

class function TPointerUtils.Pointer2Integer(APointer: Pointer): Integer;
begin
  // Cast down to NativeInt first to handle the full width, then truncate to Integer
  Result := Integer(NativeInt(APointer));
end;

end.