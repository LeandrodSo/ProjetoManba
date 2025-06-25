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
    Top = 112
    Width = 121
    Height = 23
    TabOrder = 2
    OnKeyPress = EdtTelefoneKeyPress
  end
  object BtnCadastroCliente: TButton
    Left = 8
    Top = 152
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
end
