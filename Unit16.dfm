object Form16: TForm16
  Left = 0
  Top = 0
  BiDiMode = bdRightToLeft
  Caption = #1602#1575#1574#1605#1577' '#1575#1604#1575#1582#1578#1589#1575#1589#1575#1578
  ClientHeight = 415
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Times New Roman'
  Font.Style = [fsBold]
  OldCreateOrder = False
  ParentBiDiMode = False
  PixelsPerInch = 96
  TextHeight = 19
  object Label1: TLabel
    Left = 381
    Top = 13
    Width = 57
    Height = 19
    Caption = #1575#1604#1575#1582#1578#1589#1575#1589
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 48
    Width = 601
    Height = 321
    DataSource = DataSource1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Times New Roman'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Code_specialite'
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'nom_specialite'
        Width = 400
        Visible = True
      end>
  end
  object BitBtn1: TBitBtn
    Left = 256
    Top = 376
    Width = 129
    Height = 31
    Caption = '&'#1582#1585#1608#1580
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 1
  end
  object Edit1: TEdit
    Left = 144
    Top = 10
    Width = 232
    Height = 27
    TabOrder = 2
    OnChange = Edit1Change
  end
  object DataSource1: TDataSource
    DataSet = DataModule2.Specialite
    Left = 104
    Top = 24
  end
end
