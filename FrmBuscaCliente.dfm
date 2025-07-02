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
    TabOrder = 3
  end
  object BtnPesquisar: TButton
    Left = 262
    Top = 46
    Width = 75
    Height = 25
    Caption = 'Pesquisar'
    TabOrder = 0
    OnClick = BtnPesquisarClick
  end
  object CbxCodigo: TCheckBox
    Left = 135
    Top = 25
    Width = 97
    Height = 17
    TabOrder = 1
    OnClick = CbxCodigoClick
  end
  object EdtNome: TEdit
    Left = 8
    Top = 47
    Width = 121
    Height = 23
    TabOrder = 2
  end
  object EdtCodigo: TEdit
    Left = 135
    Top = 48
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object DbgCliente: TDBGrid
    AlignWithMargins = True
    Left = 8
    Top = 77
    Width = 1315
    Height = 673
    BorderStyle = bsNone
    DataSource = DsCarregaCliente
    PopupMenu = PpMVisuaizar
    TabOrder = 5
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
        Width = 50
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
        FieldName = 'CPF'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TELEFONE'
        Title.Caption = 'Telefone'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EMAIL'
        Title.Caption = 'Email'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NACIONALIDADE'
        Title.Caption = 'Nacionalidade'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATA_NASCIMENTO'
        Title.Caption = 'Data de Nascimento'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CEP'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LOGRADOURO'
        Title.Caption = 'Logradouro'
        Width = 270
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BAIRRO'
        Title.Caption = 'Bairro'
        Width = 180
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NUMERO'
        Title.Caption = 'Numero'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ESTADO'
        Title.Caption = 'Estado'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATA_CADASTRO'
        Title.Caption = 'Data de Cadastro'
        Width = 120
        Visible = True
      end>
  end
  object QCarregaCliente: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      '')
    Left = 576
    Top = 512
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Database=produtosdb'
      'DriverID=MySQL')
    Connected = True
    Left = 720
    Top = 384
  end
  object DsCarregaCliente: TDataSource
    DataSet = QCarregaCliente
    Left = 712
    Top = 504
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Users\le_s_\Downloads\libmysql\libmysql.dll'
    Left = 688
    Top = 552
  end
  object PpMVisuaizar: TPopupMenu
    Images = FrmInicio.VirtualImageList1
    Left = 784
    Top = 504
    object AlterarCliente1: TMenuItem
      Caption = 'Alterar Cliente'
      ImageIndex = 1
      ImageName = 'edit'
      OnClick = AlterarCliente1Click
    end
    object DeletarCliente1: TMenuItem
      Caption = 'Deletar Cliente'
      ImageIndex = 0
      ImageName = 'minus'
      OnClick = DeletarCliente1Click
    end
  end
  object QDeletaCliente: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'DELETE FROM cliente WHERE ID = :ID')
    Left = 616
    Top = 512
    ParamData = <
      item
        Name = 'ID'
        ParamType = ptInput
      end>
  end
end
