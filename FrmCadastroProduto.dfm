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
  object NCM: TLabel
    Left = 268
    Top = 371
    Width = 28
    Height = 15
    Caption = 'NCM'
  end
  object LblDescricao: TLabel
    Left = 8
    Top = 27
    Width = 51
    Height = 15
    Caption = 'Descric'#227'o'
  end
  object Label5: TLabel
    Left = 256
    Top = 147
    Width = 61
    Height = 15
    Caption = 'Valor Venda'
  end
  object Label6: TLabel
    Left = 256
    Top = 70
    Width = 60
    Height = 15
    Caption = 'Valor Custo'
  end
  object Label7: TLabel
    Left = 537
    Top = 200
    Width = 87
    Height = 15
    Caption = 'Estoque Min'#237'mo'
  end
  object Label8: TLabel
    Left = 548
    Top = 371
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object Label9: TLabel
    Left = 536
    Top = 134
    Width = 88
    Height = 15
    Caption = 'Estoque M'#225'ximo'
  end
  object Label10: TLabel
    Left = 256
    Top = 218
    Width = 96
    Height = 15
    Caption = 'Desconto M'#225'ximo'
  end
  object Label12: TLabel
    Left = 537
    Top = 70
    Width = 80
    Height = 15
    Caption = 'C'#243'digo Interno'
  end
  object LblCategoria: TLabel
    Left = 256
    Top = 282
    Width = 96
    Height = 15
    Caption = 'Desconto M'#225'ximo'
  end
  object Cadastrar: TButton
    Left = 8
    Top = 302
    Width = 75
    Height = 25
    Caption = 'Cadastrar'
    TabOrder = 0
  end
  object EdtDescricao: TEdit
    Left = 8
    Top = 48
    Width = 121
    Height = 23
    TabOrder = 1
  end
  object CbxAtivo: TDBCheckBox
    Left = 752
    Top = 51
    Width = 121
    Height = 17
    Caption = 'Ativo'
    TabOrder = 2
  end
  object EdtValorVenda: TEdit
    Left = 256
    Top = 168
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object EdtValorCusto: TEdit
    Left = 256
    Top = 91
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object EdtDescontoMaximo: TEdit
    Left = 256
    Top = 239
    Width = 121
    Height = 23
    TabOrder = 5
  end
  object EdtNome: TEdit
    Left = 548
    Top = 392
    Width = 121
    Height = 23
    TabOrder = 6
  end
  object CbxControlaValidade: TDBCheckBox
    Left = 752
    Top = 74
    Width = 121
    Height = 17
    Caption = 'Controla Validade'
    TabOrder = 7
  end
  object CbxControlaLote: TDBCheckBox
    Left = 752
    Top = 97
    Width = 121
    Height = 17
    Caption = 'Controla Lote'
    TabOrder = 8
  end
  object EdtEstoqueMinimo: TEdit
    Left = 537
    Top = 221
    Width = 121
    Height = 23
    TabOrder = 9
  end
  object EdtEstoqueMaximo: TEdit
    Left = 537
    Top = 155
    Width = 121
    Height = 23
    TabOrder = 10
  end
  object EdtCodigoInterno: TEdit
    Left = 535
    Top = 91
    Width = 121
    Height = 23
    TabOrder = 11
  end
  object LcbNCM: TDBLookupComboBox
    Left = 268
    Top = 392
    Width = 145
    Height = 23
    TabOrder = 12
  end
  object EdtCategoria: TEdit
    Left = 256
    Top = 303
    Width = 121
    Height = 23
    TabOrder = 13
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
