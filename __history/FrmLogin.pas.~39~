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
    BtnLogin: TButton;
    LblUsuario: TLabel;
    LblSenha: TLabel;
    QLogin: TFDQuery;
    FDConnection1: TFDConnection;
    procedure ValidaLogin;
    procedure BtnLoginClick(Sender: TObject);
    procedure EdtUsuarioKeyPress(Sender: TObject; var Key: Char);
    procedure EdtSenhaKeyPress(Sender: TObject; var Key: Char);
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

procedure TFrmLogin.BtnLoginClick(Sender: TObject);
begin
  ValidaLogin;
end;

procedure TFrmLogin.EdtSenhaKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    BtnLogin.SetFocus;
  end;
end;

procedure TFrmLogin.EdtUsuarioKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then // 13 é o código da tecla Enter
  begin
    EdtSenha.SetFocus;
  end;
end;

procedure TFrmLogin.ValidaLogin;
var
  LUsuario, LSenhaHash: string;
begin
  LUsuario := Trim(EdtUsuario.Text);

  // Aplicando SHA256 na senha digitada
  LSenhaHash := THashSHA2.GetHashString(Trim(EdtSenha.Text), SHA256);

  QLogin.Close;
  QLogin.SQL.Text :=
    'SELECT * FROM usuarios WHERE usuario = :usuario AND senha = :senha AND ativo = ''S''';
  QLogin.ParamByName('usuario').AsString := LUsuario;
  QLogin.ParamByName('senha').AsString := LSenhaHash;
  QLogin.Open;

  if not QLogin.IsEmpty then
  begin
    Autentica := 1;
    Close;
  end
  else
  begin
    ShowMessage('Usuário ou senha inválidos.');
  end;
end;

end.
