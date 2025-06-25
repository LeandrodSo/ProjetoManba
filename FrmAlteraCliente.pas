unit FrmAlteraCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.DBCtrls, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef,
  FireDAC.VCLUI.Wait;

type
    TFrmAlteraCliente = class(TForm)
    QCarregaCliente: TFDQuery;
    DsAlteraCliente: TDataSource;
    LblCódigo: TLabel;
    DbeCodigo: TDBEdit;
    FDConnection1: TFDConnection;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    DbeNome: TDBEdit;
    DbeTelefone: TDBEdit;
    DbeEmail: TDBEdit;
    DbeCPF: TDBEdit;
    DbeNascimento: TDBEdit;
    DbeNacionalidade: TDBEdit;
    BtnAtualizar: TButton;
    QAtualizaCliente: TFDQuery;
    LblNome: TLabel;
    LblCPF: TLabel;
    LblTelefone: TLabel;
    LblEmail: TLabel;
    LblNacionalidade: TLabel;
    LblNascimento: TLabel;
    procedure FormShow(Sender: TObject);
    procedure BtnAtualizarClick(Sender: TObject);
  private
    var NomeOriginal, EmailOriginal, TelefoneOriginal, NacionalidadeOriginal, CPFOriginal: string;
    var NascimentoOriginal: TDate;
    { Private declarations }
    procedure VerificaAlteracoesCliente(var SQLUpdate: string; var CamposAlterados: Boolean);
    procedure AtualizaCliente;
  public
    ClienteID: Integer;
    procedure CarregarCliente;
    { Public declarations }
  end;

var
  AlteraCliente: TFrmAlteraCliente;

implementation

{$R *.dfm}

procedure TFrmAlteraCliente.BtnAtualizarClick(Sender: TObject);
begin
  AtualizaCliente;
  CarregarCliente;
end;

procedure TFrmAlteraCliente.CarregarCliente;
begin
  QCarregaCliente.Close;
  QCarregaCliente.SQL.Text := 'SELECT * FROM ClIENTE WHERE ID = :ID';
  QCarregaCliente.ParamByName('ID').AsInteger := ClienteID;
  QCarregaCliente.Open;

  NomeOriginal := QCarregaCliente.FieldByName('NOME').AsString;
  EmailOriginal := QCarregaCliente.FieldByName('EMAIL').AsString;
  TelefoneOriginal := QCarregaCliente.FieldByName('TELEFONE').AsString;
  CPFOriginal := QCarregaCliente.FieldByName('CPF').AsString;
  NascimentoOriginal := QCarregaCliente.FieldByName('DATA_NASCIMENTO').AsDateTime;
  NacionalidadeOriginal := QCarregaCliente.FieldByName('NACIONALIDADE').AsString;
end;

procedure TFrmAlteraCliente.FormShow(Sender: TObject);
begin
CarregarCliente;
end;

procedure TFrmAlteraCliente.VerificaAlteracoesCliente(var SQLUpdate: string; var CamposAlterados: Boolean);
var
  LNascInformada: TDateTime;
begin
  SQLUpdate := 'UPDATE cliente SET ';
  CamposAlterados := False;

  if Trim(DbeNome.Text) <> NomeOriginal then
  begin
    SQLUpdate := SQLUpdate + 'NOME = :nome, ';
    CamposAlterados := True;
  end;

  if Trim(DbeEmail.Text) <> EmailOriginal then
  begin
    SQLUpdate := SQLUpdate + 'EMAIL = :email, ';
    CamposAlterados := True;
  end;

  if Trim(DBeTelefone.Text) <> TelefoneOriginal then
  begin
    SQLUpdate := SQLUpdate + 'TELEFONE = :telefone, ';
    CamposAlterados := True;
  end;

  if Trim(DBeCPF.Text) <> CPFOriginal then
  begin
    SQLUpdate := SQLUpdate + 'CPF = :cpf, ';
    CamposAlterados := True;
  end;

 if TryStrToDate(Trim(DbeNascimento.Text), LNascInformada) then
begin
  if Trunc(LNascInformada) <> Trunc(NascimentoOriginal) then
  begin
    SQLUpdate := SQLUpdate + 'DATA_NASCIMENTO = :DATA_NASCIMENTO, ';
    CamposAlterados := True;
  end;
end;

    if Trim(DBeNacionalidade.Text) <> NacionalidadeOriginal then
  begin
    SQLUpdate := SQLUpdate + 'NACIONALIDADE = :nacionalidade, ';
    CamposAlterados := True;
  end;

  // Remove última vírgula e espaço, se houver alterações
  if CamposAlterados then
  begin
    Delete(SQLUpdate, Length(SQLUpdate) - 1, 2);
    SQLUpdate := SQLUpdate + ' WHERE ID = :id';
  end;
end;

procedure TFrmAlteraCliente.AtualizaCliente;
var
  SQLUpdate: string;
  CamposAlterados: Boolean;
begin
  VerificaAlteracoesCliente(SQLUpdate, CamposAlterados);

  if not CamposAlterados then
  begin
    ShowMessage('Nenhuma alteração foi detectada.');
    Exit;
  end;

  QAtualizaCliente.SQL.Text := SQLUpdate;

  // Preencher os parâmetros apenas se eles estiverem no SQL
  if Pos(':nome', SQLUpdate) > 0 then
    QAtualizaCliente.ParamByName('NOME').AsString := DbeNome.Text;

  if Pos(':email', SQLUpdate) > 0 then
    QAtualizaCliente.ParamByName('EMAIL').AsString := DbeEmail.Text;

  if Pos(':telefone', SQLUpdate) > 0 then
    QAtualizaCliente.ParamByName('TELEFONE').AsString := DbeTelefone.Text;

  if Pos(':cpf', SQLUpdate) > 0 then
    QAtualizaCliente.ParamByName('CPF').AsString := DbeCPF.Text;

  if Pos(':DATA_NASCIMENTO', SQLUpdate) > 0 then
    QAtualizaCliente.ParamByName('DATA_NASCIMENTO').AsDate := StrToDate(DbeNascimento.Text);

  if Pos(':nacionalidade', SQLUpdate) > 0 then
    QAtualizaCliente.ParamByName('NACIONALIDADE').AsString := DbeNacionalidade.Text;

  QAtualizaCliente.ParamByName('ID').AsInteger := StrToInt(DbeCodigo.Text);

  try
    QAtualizaCliente.ExecSQL;
    ShowMessage('Dados atualizados com sucesso.');
  except
    on E: Exception do
      ShowMessage('Erro ao atualizar: ' + E.Message);
  end;
end;

end.
