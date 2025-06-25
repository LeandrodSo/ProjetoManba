unit FrmCadastroCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Phys.MySQLDef,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.VCLUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmCadastroCliente = class(TForm)
    EdtNome: TEdit;
    EdtEmail: TEdit;
    EdtTelefone: TEdit;
    BtnCadastroCliente: TButton;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    FDConnection1: TFDConnection;
    QInserir: TFDQuery;
    LblNome: TLabel;
    LblEmail: TLabel;
    LblTelefone: TLabel;
    LblNacionalidade: TLabel;
    EdtNascimento: TEdit;
    LblNascimento: TLabel;
    EdtNacionalidade: TEdit;
    LblCPF: TLabel;
    EdtCPF: TEdit;
    procedure BtnCadastroClienteClick(Sender: TObject);
    procedure EdtNomeKeyPress(Sender: TObject; var Key: Char);
    procedure EdtEmailKeyPress(Sender: TObject; var Key: Char);
    procedure EdtCPFKeyPress(Sender: TObject; var Key: Char);
    procedure EdtNacionalidadeKeyPress(Sender: TObject; var Key: Char);
    procedure EdtNascimentoKeyPress(Sender: TObject; var Key: Char);
    procedure EdtTelefoneKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CadastroCliente: TFrmCadastroCliente;

implementation

{$R *.dfm}

procedure TFrmCadastroCliente.BtnCadastroClienteClick(Sender: TObject);
begin
  // Verifica se os campos estão preenchidos
  if (EdtNome.Text = EmptyStr) or (EdtTelefone.Text = EmptyStr) or (EdtEmail.Text = EmptyStr) then
  begin
    ShowMessage('Por favor, preencha todos os dados do cliente.');
    Exit;
  end;

  QInserir.ParamByName('NOME').AsString := EdtNome.Text;
  QInserir.ParamByName('TELEFONE').AsString := EdtTelefone.Text;
  QInserir.ParamByName('EMAIL').AsString := EdtEmail.Text;
  QInserir.ParamByName('CPF').AsString := EdtCPF.Text;
  QInserir.ParamByName('DATA_NASCIMENTO').AsDate := StrToDate(EdtNascimento.Text);
  QInserir.ParamByName('NACIONALIDADE').AsString := EdtNacionalidade.Text;


  // Executa a consulta de inserção
  try
    QInserir.ExecSQL; // Executa o comando INSERT
    ShowMessage('Cliente cadastrado com sucesso!');
  except
    on E: Exception do
      ShowMessage('Erro ao cadastrar cliente: ' + E.Message);
  end;

  EdtNome.Clear;
  EdtTelefone.Clear;
  EdtEmail.Clear;
end;

procedure TFrmCadastroCliente.EdtCPFKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtNacionalidade.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.EdtEmailKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtCPF.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.EdtNacionalidadeKeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtNascimento.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.EdtNascimentoKeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtTelefone.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.EdtNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtEmail.SetFocus;
  end;
end;
procedure TFrmCadastroCliente.EdtTelefoneKeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    BtnCadastroCliente.SetFocus;
  end;
end;

end.
