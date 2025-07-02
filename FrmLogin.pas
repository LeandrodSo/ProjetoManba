unit FrmLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, System.Hash,
  Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait;

type
  TFrmLogin = class(TForm)
    EdtUsuario: TEdit;
    EdtSenha: TEdit;
    Button1: TButton;
    LblUsuario: TLabel;
    LblSenha: TLabel;
    QLogin: TFDQuery;
    FDConnection1: TFDConnection;
    procedure ValidaLogin;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmLogar: TFrmLogin;
   var Autentica: integer;

implementation

uses FrmPrincipal;

{$R *.dfm}

function GerarHashSenha(const Senha: string): string;
begin
  Result := THashSHA2.GetHashString(Senha);
end;

procedure TFrmLogin.Button1Click(Sender: TObject);
begin
  ValidaLogin;
end;

procedure TFrmLogin.ValidaLogin;
var
  LUsuario, LSenhaHash: string;
begin
  LUsuario := Trim(EdtUsuario.Text);
  LSenhaHash :=  Trim(EdtSenha.Text);
  //GerarHashSenha(Trim(EdtSenha.Text));

  QLogin.Close;
  QLogin.SQL.Text :=
    'SELECT * FROM usuarios WHERE usuario = :usuario AND senha = :senha AND ativo = ''S''';
  QLogin.ParamByName('usuario').AsString := LUsuario;
  QLogin.ParamByName('senha').AsString := LSenhaHash;
  QLogin.Open;

 if not QLogin.IsEmpty then
begin
  ShowMessage('Bem-vindo, ' + QLogin.FieldByName('no_completo').AsString + '!');
  Autentica := 1;
  Close;
end
  else
  begin
    ShowMessage('Usuário ou senha inválidos.');
  end;
end;


end.
