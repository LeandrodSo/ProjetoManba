object FrmCadastroCliente: TFrmCadastroCliente
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 615
  ClientWidth = 1334
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object LblNome: TLabel
    Left = 8
    Top = 32
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object LblEmail: TLabel
    Left = 232
    Top = 32
    Width = 29
    Height = 15
    Caption = 'Email'
  end
  object LblTelefone: TLabel
    Left = 328
    Top = 91
    Width = 45
    Height = 15
    Caption = 'Telefone'
  end
  object LblNacionalidade: TLabel
    Left = 8
    Top = 91
    Width = 76
    Height = 15
    Caption = 'Nacionalidade'
  end
  object LblNascimento: TLabel
    Left = 168
    Top = 91
    Width = 105
    Height = 15
    Caption = 'Data de nascimento'
  end
  object LblCPF: TLabel
    Left = 456
    Top = 27
    Width = 21
    Height = 15
    Caption = 'CPF'
  end
  object Label1: TLabel
    Left = 168
    Top = 158
    Width = 62
    Height = 15
    Caption = 'Logradouro'
  end
  object Label2: TLabel
    Left = 8
    Top = 157
    Width = 21
    Height = 15
    Caption = 'CEP'
  end
  object Label3: TLabel
    Left = 330
    Top = 158
    Width = 31
    Height = 15
    Caption = 'Bairro'
  end
  object Label4: TLabel
    Left = 488
    Top = 158
    Width = 35
    Height = 15
    Caption = 'Estado'
  end
  object Label5: TLabel
    Left = 640
    Top = 158
    Width = 44
    Height = 15
    Caption = 'N'#250'mero'
  end
  object EdtNome: TEdit
    Left = 8
    Top = 48
    Width = 185
    Height = 23
    TabOrder = 0
    OnKeyPress = EdtNomeKeyPress
  end
  object EdtEmail: TEdit
    Left = 232
    Top = 48
    Width = 185
    Height = 23
    TabOrder = 1
    OnKeyPress = EdtEmailKeyPress
  end
  object EdtTelefone: TEdit
    Left = 328
    Top = 113
    Width = 121
    Height = 23
    TabOrder = 2
    OnKeyPress = EdtTelefoneKeyPress
  end
  object BtnCadastroCliente: TButton
    Left = 8
    Top = 240
    Width = 75
    Height = 25
    Caption = 'Cadastrar'
    TabOrder = 3
    OnClick = BtnCadastroClienteClick
  end
  object EdtNascimento: TEdit
    Left = 168
    Top = 112
    Width = 121
    Height = 23
    TabOrder = 4
    OnKeyPress = EdtNascimentoKeyPress
  end
  object EdtNacionalidade: TEdit
    Left = 8
    Top = 112
    Width = 121
    Height = 23
    TabOrder = 5
    OnKeyPress = EdtNacionalidadeKeyPress
  end
  object EdtCPF: TEdit
    Left = 456
    Top = 48
    Width = 121
    Height = 23
    TabOrder = 6
    OnKeyPress = EdtCPFKeyPress
  end
  object EdtCEP: TEdit
    Left = 8
    Top = 179
    Width = 121
    Height = 23
    TabOrder = 7
    OnKeyPress = EdtCEPKeyPress
  end
  object EdtLogradouro: TEdit
    Left = 169
    Top = 179
    Width = 121
    Height = 23
    TabOrder = 8
    OnKeyPress = EdtLogradouroKeyPress
  end
  object EdtEstado: TEdit
    Left = 488
    Top = 179
    Width = 121
    Height = 23
    TabOrder = 9
    OnKeyPress = EdtEstadoKeyPress
  end
  object EdtBairro: TEdit
    Left = 330
    Top = 179
    Width = 121
    Height = 23
    TabOrder = 10
    OnKeyPress = EdtBairroKeyPress
  end
  object BtnBuscaCep: TButton
    Left = 118
    Top = 240
    Width = 75
    Height = 25
    Caption = 'Buscar CEP'
    TabOrder = 11
    OnClick = BtnBuscaCepClick
  end
  object EdtNumero: TEdit
    Left = 640
    Top = 179
    Width = 121
    Height = 23
    TabOrder = 12
    OnKeyPress = EdtNumeroKeyPress
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Users\le_s_\Downloads\libmysql\libmysql.dll'
    Left = 808
    Top = 440
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=produtosDB'
      'User_Name=root'
      'Server=localhost'
      'DriverID=MySQL')
    Connected = True
    Left = 752
    Top = 440
  end
  object QInserir: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      
        'INSERT INTO cliente (nome, telefone, email, cpf, data_nascimento' +
        ', nacionalidade)'
      
        'VALUES (:NOME, :TELEFONE, :EMAIL, :CPF, :DATA_NASCIMENTO, :NACIO' +
        'NALIDADE)')
    Left = 776
    Top = 440
    ParamData = <
      item
        Name = 'NOME'
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TELEFONE'
        ParamType = ptInput
      end
      item
        Name = 'EMAIL'
        ParamType = ptInput
      end
      item
        Name = 'CPF'
        ParamType = ptInput
      end
      item
        Name = 'DATA_NASCIMENTO'
        ParamType = ptInput
      end
      item
        Name = 'NACIONALIDADE'
        ParamType = ptInput
      end>
  end
  object QInseriEndereco: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      
        'INSERT INTO endereco (id_cliente, cep, bairro, estado, logradour' +
        'o, numero)'
      
        'VALUES (:ID_CLIENTE, :CEP, :BAIRRO, :ESTADO, :LOGRADOURO, :NUMER' +
        'O)')
    Left = 744
    Top = 392
    ParamData = <
      item
        Name = 'ID_CLIENTE'
        ParamType = ptInput
      end
      item
        Name = 'CEP'
        ParamType = ptInput
      end
      item
        Name = 'BAIRRO'
        ParamType = ptInput
      end
      item
        Name = 'ESTADO'
        ParamType = ptInput
      end
      item
        Name = 'LOGRADOURO'
        ParamType = ptInput
      end
      item
        Name = 'NUMERO'
        ParamType = ptInput
      end>
  end
  object QRecuperaID: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT LAST_INSERT_ID() AS ID')
    Left = 720
    Top = 392
  end
end
