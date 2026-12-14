object frmExtended: TfrmExtended
  Left = 0
  Top = 0
  Caption = 'Test "Extended"'
  ClientHeight = 243
  ClientWidth = 344
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object Memo: TMemo
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 338
    Height = 196
    Align = alClient
    TabOrder = 0
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 202
    Width = 344
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object btnWrite: TButton
      AlignWithMargins = True
      Left = 3
      Top = 3
      Width = 77
      Height = 35
      Margins.Right = 6
      Align = alLeft
      Caption = 'Write'
      TabOrder = 0
      OnClick = btnWriteClick
    end
    object btnRead32: TButton
      AlignWithMargins = True
      Left = 88
      Top = 3
      Width = 77
      Height = 35
      Margins.Left = 2
      Margins.Right = 2
      Align = alLeft
      Caption = 'Read32'
      TabOrder = 1
      OnClick = btnRead32Click
    end
    object btnRead64: TButton
      AlignWithMargins = True
      Left = 169
      Top = 3
      Width = 77
      Height = 35
      Margins.Left = 2
      Margins.Right = 2
      Align = alLeft
      Caption = 'Read64'
      TabOrder = 2
      OnClick = btnRead64Click
    end
  end
end
