object FrmCadastroProduto: TFrmCadastroProduto
  Left = 0
  Top = 0
  Caption = 'Form4'
  ClientHeight = 827
  ClientWidth = 1512
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object LblNome: TLabel
    Left = 8
    Top = 8
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object LbelValor: TLabel
    Left = 152
    Top = 8
    Width = 26
    Height = 15
    Caption = 'Valor'
  end
  object LblQuantidade: TLabel
    Left = 296
    Top = 8
    Width = 62
    Height = 15
    Caption = 'Quantidade'
  end
  object EdtNome: TEdit
    Left = 8
    Top = 29
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object EdtValor: TEdit
    Left = 152
    Top = 29
    Width = 121
    Height = 23
    TabOrder = 1
  end
  object Cadastrar: TButton
    Left = 8
    Top = 66
    Width = 75
    Height = 25
    Caption = 'Cadastrar'
    TabOrder = 2
    OnClick = CadastrarClick
  end
  object EdtQuantidade: TEdit
    Left = 296
    Top = 29
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Users\le_s_\Downloads\libmysql\libmysql.dll'
    Left = 792
    Top = 376
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=produtosDB'
      'User_Name=root'
      'Server=localhost'
      'DriverID=MySQL')
    Connected = True
    Left = 736
    Top = 376
  end
  object QInserir: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      
        'INSERT INTO produtos (NOME, PRECO, SALDO) VALUES (:Nome, :Preco,' +
        ' :Saldo)')
    Left = 760
    Top = 376
    ParamData = <
      item
        Name = 'NOME'
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRECO'
        ParamType = ptInput
      end
      item
        Name = 'SALDO'
        ParamType = ptInput
      end>
  end
end
