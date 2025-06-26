object FrmAlteraCliente: TFrmAlteraCliente
  Left = 0
  Top = 0
  Caption = 'AlteraCliente'
  ClientHeight = 743
  ClientWidth = 1091
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object LblCódigo: TLabel
    Left = 24
    Top = 8
    Width = 39
    Height = 15
    Caption = 'C'#243'digo'
  end
  object LblNome: TLabel
    Left = 184
    Top = 8
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object LblCPF: TLabel
    Left = 352
    Top = 8
    Width = 21
    Height = 15
    Caption = 'CPF'
  end
  object LblTelefone: TLabel
    Left = 529
    Top = 8
    Width = 45
    Height = 15
    Caption = 'Telefone'
  end
  object LblEmail: TLabel
    Left = 24
    Top = 83
    Width = 29
    Height = 15
    Caption = 'Email'
  end
  object LblNacionalidade: TLabel
    Left = 184
    Top = 83
    Width = 76
    Height = 15
    Caption = 'Nacionalidade'
  end
  object LblNascimento: TLabel
    Left = 352
    Top = 83
    Width = 64
    Height = 15
    Caption = 'Nascimento'
  end
  object DbeCodigo: TDBEdit
    Left = 24
    Top = 29
    Width = 121
    Height = 23
    DataField = 'ID'
    DataSource = DsAlteraCliente
    Enabled = False
    TabOrder = 0
  end
  object DbeNome: TDBEdit
    Left = 184
    Top = 29
    Width = 121
    Height = 23
    DataField = 'NOME'
    DataSource = DsAlteraCliente
    TabOrder = 1
  end
  object DbeTelefone: TDBEdit
    Left = 529
    Top = 29
    Width = 121
    Height = 23
    DataField = 'TELEFONE'
    DataSource = DsAlteraCliente
    TabOrder = 2
  end
  object DbeEmail: TDBEdit
    Left = 24
    Top = 104
    Width = 121
    Height = 23
    DataField = 'EMAIL'
    DataSource = DsAlteraCliente
    TabOrder = 3
  end
  object DbeCPF: TDBEdit
    Left = 352
    Top = 29
    Width = 121
    Height = 23
    DataField = 'CPF'
    DataSource = DsAlteraCliente
    TabOrder = 4
  end
  object DbeNascimento: TDBEdit
    Left = 352
    Top = 104
    Width = 121
    Height = 23
    DataField = 'DATA_NASCIMENTO'
    DataSource = DsAlteraCliente
    TabOrder = 5
  end
  object DbeNacionalidade: TDBEdit
    Left = 184
    Top = 104
    Width = 121
    Height = 23
    DataField = 'NACIONALIDADE'
    DataSource = DsAlteraCliente
    TabOrder = 6
  end
  object BtnAtualizar: TButton
    Left = 24
    Top = 208
    Width = 75
    Height = 25
    Caption = 'Gravar'
    TabOrder = 7
    OnClick = BtnAtualizarClick
  end
  object QCarregaCliente: TFDQuery
    Connection = FDConnection1
    Left = 960
    Top = 560
  end
  object DsAlteraCliente: TDataSource
    DataSet = QCarregaCliente
    Left = 960
    Top = 608
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=produtosDB'
      'User_Name=root'
      'Server=localhost'
      'DriverID=MySQL')
    Connected = True
    Left = 872
    Top = 528
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Users\le_s_\Downloads\libmysql\libmysql.dll'
    Left = 840
    Top = 528
  end
  object QAtualizaCliente: TFDQuery
    Connection = FDConnection1
    Left = 1040
    Top = 560
  end
end
