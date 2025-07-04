object FrmLogin: TFrmLogin
  Left = 0
  Top = 0
  Caption = 'Form5'
  ClientHeight = 690
  ClientWidth = 1030
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object LblUsuario: TLabel
    Left = 456
    Top = 299
    Width = 40
    Height = 15
    Caption = 'Usuario'
  end
  object LblSenha: TLabel
    Left = 456
    Top = 355
    Width = 32
    Height = 15
    Caption = 'Senha'
  end
  object EdtUsuario: TEdit
    Left = 456
    Top = 320
    Width = 121
    Height = 23
    TabOrder = 0
    OnKeyPress = EdtUsuarioKeyPress
  end
  object EdtSenha: TEdit
    Left = 456
    Top = 376
    Width = 121
    Height = 23
    TabOrder = 1
    OnKeyPress = EdtSenhaKeyPress
  end
  object BtnLogin: TButton
    Left = 480
    Top = 432
    Width = 75
    Height = 25
    Caption = 'Entrar'
    TabOrder = 2
    OnClick = BtnLoginClick
  end
  object QLogin: TFDQuery
    Connection = FDConnection1
    Left = 848
    Top = 416
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Database=produtosdb'
      'DriverID=MySQL')
    Left = 848
    Top = 352
  end
end
