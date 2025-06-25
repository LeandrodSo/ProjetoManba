object BuscaCliente: TBuscaCliente
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 873
  ClientWidth = 1331
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object LblNome: TLabel
    Left = 8
    Top = 26
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object GbxCodigo: TGroupBox
    Left = 135
    Top = 8
    Width = 121
    Height = 63
    Caption = 'Codigo'
    TabOrder = 4
  end
  object GridClientes: TStringGrid
    Left = -2
    Top = 77
    Width = 1097
    Height = 521
    PopupMenu = PpMVisuaizar
    TabOrder = 0
    OnMouseUp = GridClientesMouseUp
  end
  object BtnPesquisar: TButton
    Left = 262
    Top = 46
    Width = 75
    Height = 25
    Caption = 'Pesquisar'
    TabOrder = 1
    OnClick = BtnPesquisarClick
  end
  object CbxCodigo: TCheckBox
    Left = 135
    Top = 25
    Width = 97
    Height = 17
    TabOrder = 2
    OnClick = CbxCodigoClick
  end
  object EdtNome: TEdit
    Left = 8
    Top = 47
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object EdtCodigo: TEdit
    Left = 135
    Top = 48
    Width = 121
    Height = 23
    TabOrder = 5
  end
  object QCadastroCliente: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      '')
    Left = 688
    Top = 504
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Database=produtosdb'
      'DriverID=MySQL')
    Connected = True
    Left = 688
    Top = 456
  end
  object DsCadastroCliente: TDataSource
    DataSet = QCadastroCliente
    Left = 712
    Top = 504
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Users\le_s_\Downloads\libmysql\libmysql.dll'
    Left = 688
    Top = 552
  end
  object PpMVisuaizar: TPopupMenu
    Left = 784
    Top = 504
    object AlterarCliente1: TMenuItem
      Caption = 'Alterar Cliente'
      OnClick = AlterarCliente1Click
    end
  end
end
