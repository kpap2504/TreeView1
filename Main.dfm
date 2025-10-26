object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 485
  ClientWidth = 614
  Color = clBtnFace
  DragMode = dmAutomatic
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object TreeView1: TTreeView
    Left = 8
    Top = 16
    Width = 201
    Height = 305
    DragMode = dmAutomatic
    Indent = 19
    PopupMenu = PopupMenu1
    TabOrder = 0
    OnChange = TreeView1Change
    OnDragDrop = TreeView1DragDrop
    OnDragOver = TreeView1DragOver
  end
  object btnMoveUp: TButton
    Left = 232
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Up'
    TabOrder = 1
    OnClick = btnMoveUpClick
  end
  object btnMoveDown: TButton
    Left = 232
    Top = 63
    Width = 75
    Height = 25
    Caption = 'Down'
    TabOrder = 2
    OnClick = btnMoveDownClick
  end
  object btnAdd: TButton
    Left = 360
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 3
    OnClick = btnAddClick
  end
  object btnAddChild: TButton
    Left = 360
    Top = 63
    Width = 75
    Height = 25
    Caption = 'AddChild'
    TabOrder = 4
    OnClick = btnAddChildClick
  end
  object PopupMenu1: TPopupMenu
    Left = 248
    Top = 264
    object Insert1: TMenuItem
      Caption = 'Insert'
    end
    object Add1: TMenuItem
      Caption = 'Add'
    end
    object A1: TMenuItem
      Caption = 'AddChild'
    end
  end
end
