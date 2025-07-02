unit FrmCadastroCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Phys.MySQLDef,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.VCLUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Net.HttpClient, System.JSON, System.Net.HttpClientComponent;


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
    EdtCEP: TEdit;
    EdtLogradouro: TEdit;
    EdtEstado: TEdit;
    EdtBairro: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    BtnBuscaCep: TButton;
    QInseriEndereco: TFDQuery;
    QRecuperaID: TFDQuery;
    Label5: TLabel;
    EdtNumero: TEdit;
    procedure BtnCadastroClienteClick(Sender: TObject);
    procedure EdtNomeKeyPress(Sender: TObject; var Key: Char);
    procedure EdtEmailKeyPress(Sender: TObject; var Key: Char);
    procedure EdtCPFKeyPress(Sender: TObject; var Key: Char);
    procedure EdtNacionalidadeKeyPress(Sender: TObject; var Key: Char);
    procedure EdtNascimentoKeyPress(Sender: TObject; var Key: Char);
    procedure EdtTelefoneKeyPress(Sender: TObject; var Key: Char);
    procedure BtnBuscaCepClick(Sender: TObject);
    procedure EdtLogradouroKeyPress(Sender: TObject; var Key: Char);
    procedure EdtBairroKeyPress(Sender: TObject; var Key: Char);
    procedure EdtEstadoKeyPress(Sender: TObject; var Key: Char);
    procedure EdtNumeroKeyPress(Sender: TObject; var Key: Char);
    procedure EdtCEPKeyPress(Sender: TObject; var Key: Char);
  private
    procedure BuscarEnderecoPeloCEP;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CadastroCliente: TFrmCadastroCliente;

implementation

{$R *.dfm}

procedure TFrmCadastroCliente.BtnBuscaCepClick(Sender: TObject);
begin
  BuscarEnderecoPeloCEP;
end;

procedure TFrmCadastroCliente.BtnCadastroClienteClick(Sender: TObject);
var
LUltimoID: string;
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
    QrecuperaID.Close;
    QRecuperaID.Open;
    LUltimoID := QRecuperaID.FieldByName('ID').AsString;
    QInseriEndereco.ParamByName('ID_CLIENTE').AsString := LUltimoID;
    QInseriEndereco.ParamByName('CEP').AsString := EdtCEP.Text;
    QInseriEndereco.ParamByName('LOGRADOURO').AsString := EdtLogradouro.Text;
    QInseriEndereco.ParamByName('BAIRRO').AsString := EdtBairro.Text;
    QInseriEndereco.ParamByName('ESTADO').AsString := EdtEstado.Text;
    QInseriEndereco.ParamByName('NUMERO').AsString := EdtNumero.Text;
    QInseriEndereco.ExecSQL;


    ShowMessage('Cliente cadastrado com sucesso!');
  except
    on E: Exception do
      ShowMessage('Erro ao cadastrar cliente: ' + E.Message);
  end;

  EdtNome.Clear;
  EdtTelefone.Clear;
  EdtEmail.Clear;
  EdtCPF.Clear;
  EdtNascimento.Clear;
  EdtNacionalidade.Clear;
  EdtCEP.Clear;
  EdtLogradouro.Clear;
  EdtBairro.Clear;
  EdtEmail.Clear;
  EdtEstado.Clear;
  EdtNumero.Clear;
end;

procedure TFrmCadastroCliente.EdtBairroKeyPress(Sender: TObject; var Key: Char);
begin
if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtEstado.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.EdtCEPKeyPress(Sender: TObject; var Key: Char);
begin
if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtLogradouro.SetFocus;
  end;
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

procedure TFrmCadastroCliente.EdtEstadoKeyPress(Sender: TObject; var Key: Char);
begin
if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtNumero.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.EdtLogradouroKeyPress(Sender: TObject;
  var Key: Char);
begin
if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtBairro.SetFocus;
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

procedure TFrmCadastroCliente.EdtNumeroKeyPress(Sender: TObject; var Key: Char);
begin
if Key = #13 then // 13 é o código da tecla Enter
  begin
    BtnCadastroCliente.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.EdtTelefoneKeyPress(Sender: TObject;
  var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtCEP.SetFocus;
  end;
end;

procedure TFrmCadastroCliente.BuscarEnderecoPeloCEP;
var
  HttpClient: TNetHTTPClient;
  Resposta: string;
  Json: TJSONObject;
  CEP: string;
begin
  CEP := Trim(EdtCEP.Text);
  if CEP = '' then Exit;

  HttpClient := TNetHTTPClient.Create(nil);
  try
    try
      Resposta := HttpClient.Get('https://viacep.com.br/ws/' + CEP + '/json/').ContentAsString;
      Json := TJSONObject.ParseJSONValue(Resposta) as TJSONObject;

      if Assigned(Json) then
      begin
        EdtLogradouro.Text := Json.GetValue<string>('logradouro');
        EdtBairro.Text     := Json.GetValue<string>('bairro');
        EdtEstado.Text         := Json.GetValue<string>('uf');
        Json.Free;
      end;
    except
      on E: Exception do
        ShowMessage('Erro ao consultar CEP: ' + E.Message);
    end;
  finally
    HttpClient.Free;
  end;
end;

end.
