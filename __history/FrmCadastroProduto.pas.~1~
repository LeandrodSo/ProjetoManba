unit FrmCadastroProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef;

type
  TFrmCadastroProduto = class(TForm)
    EdtNome: TEdit;
    EdtValor: TEdit;
    Cadastrar: TButton;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    FDConnection1: TFDConnection;
    QInserir: TFDQuery;
    LblNome: TLabel;
    LbelValor: TLabel;
    EdtQuantidade: TEdit;
    LblQuantidade: TLabel;
    procedure CadastrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CadastroProduto: TFrmCadastroProduto;

implementation

{$R *.dfm}

procedure TFrmCadastroProduto.CadastrarClick(Sender: TObject);
begin
  // Verifica se os campos estão preenchidos
  if (EdtNome.Text = EmptyStr) or (EdtValor.Text = EmptyStr) then
  begin
    ShowMessage('Por favor, preencha o nome e o preço do produto.');
    Exit;
  end;

  QInserir.ParamByName('NOME').AsString := EdtNome.Text;
  QInserir.ParamByName('PRECO').AsFloat := StrToFloat(EdtValor.Text); // Converte o texto para float
  QInserir.ParamByName('SALDO').AsFloat := StrToFloat(EdtQuantidade.Text); // Converte o texto para float

  // Executa a consulta de inserção
  try
    QInserir.ExecSQL; // Executa o comando INSERT
    ShowMessage('Produto cadastrado com sucesso!');
  except
    on E: Exception do
      ShowMessage('Erro ao cadastrar produto: ' + E.Message);
  end;

  // Limpa os campos
  EdtNome.Clear;
  EdtValor.Clear;
end;

end.
