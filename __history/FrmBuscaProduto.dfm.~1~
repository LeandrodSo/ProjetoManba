object FrmBuscaProduto: TFrmBuscaProduto
  Left = 0
  Top = 0
  Caption = 'Form3'
  ClientHeight = 774
  ClientWidth = 1097
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object LblNome: TLabel
    Left = 10
    Top = 18
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object GbxCodigo: TGroupBox
    Left = 137
    Top = 0
    Width = 121
    Height = 63
    Caption = 'Codigo'
    TabOrder = 0
  end
  object GbxValor: TGroupBox
    Left = 264
    Top = 1
    Width = 121
    Height = 62
    Caption = 'Valor'
    TabOrder = 1
    object EdtValor: TEdit
      Left = 0
      Top = 39
      Width = 121
      Height = 23
      Enabled = False
      TabOrder = 0
    end
  end
  object BtnPesquisar: TButton
    Left = 391
    Top = 39
    Width = 75
    Height = 25
    Caption = 'Pesquisar'
    TabOrder = 2
    OnClick = BtnPesquisarClick
  end
  object CbxCodigo: TCheckBox
    Left = 137
    Top = 17
    Width = 97
    Height = 17
    TabOrder = 3
    OnClick = CbxCodigoClick
  end
  object CbxValor: TCheckBox
    Left = 264
    Top = 17
    Width = 97
    Height = 17
    TabOrder = 4
    OnClick = CbxValorClick
  end
  object EdtNome: TEdit
    Left = 10
    Top = 40
    Width = 121
    Height = 23
    TabOrder = 5
  end
  object EdtCodigo: TEdit
    Left = 137
    Top = 40
    Width = 121
    Height = 23
    Enabled = False
    TabOrder = 6
  end
  object DbgProdutos: TDBGrid
    AlignWithMargins = True
    Left = 8
    Top = 69
    Width = 1033
    Height = 676
    DataSource = DsBusca
    TabOrder = 7
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        Title.Caption = 'C'#243'digo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOME'
        Title.Caption = 'Nome'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRECO'
        Title.Caption = 'Valor'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SALDO'
        Title.Caption = 'Saldo'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CATEGORIA'
        Title.Caption = 'Categoria'
        Width = 90
        Visible = True
      end>
  end
  object ImageList1: TImageList
    Left = 840
    Top = 480
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=produtosDB'
      'User_Name=root'
      'Server=localhost'
      'DriverID=MySQL')
    Left = 944
    Top = 488
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Users\le_s_\Downloads\libmysql\libmysql.dll'
    Left = 840
    Top = 528
  end
  object QBusca: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      '')
    Left = 840
    Top = 400
  end
  object DsBusca: TDataSource
    DataSet = QBusca
    Left = 872
    Top = 400
  end
end
