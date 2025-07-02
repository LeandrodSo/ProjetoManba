unit FrmBuscaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FrmAlteraCliente,
  FireDAC.Comp.Client, System.ImageList, Vcl.ImgList, Vcl.Grids, Vcl.StdCtrls,
  Vcl.Menus, Vcl.DBGrids, Vcl.VirtualImageList, Vcl.BaseImageCollection,
  Vcl.ImageCollection;

type
  TBuscaCliente = class(TForm)
    BtnPesquisar: TButton;
    CbxCodigo: TCheckBox;
    EdtNome: TEdit;
    QCarregaCliente: TFDQuery;
    FDConnection1: TFDConnection;
    DsCarregaCliente: TDataSource;
    LblNome: TLabel;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    GbxCodigo: TGroupBox;
    EdtCodigo: TEdit;
    PpMVisuaizar: TPopupMenu;
    AlterarCliente1: TMenuItem;
    DeletarCliente1: TMenuItem;
    QDeletaCliente: TFDQuery;
    DbgCliente: TDBGrid;
    procedure BtnPesquisarClick(Sender: TObject);
    procedure CbxCodigoClick(Sender: TObject);
    procedure AlterarCliente1Click(Sender: TObject);
    procedure DeletarCliente1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
 BuscaCliente: TBuscaCliente;

implementation

{$R *.dfm}
{
procedure TBuscaCliente.AlterarCliente1Click(Sender: TObject);
var
  ClienteID: Integer;
  FrmAlteraCliente : TFrmAlteraCliente;
begin
  // Pega o ID da linha selecionada (supondo que esteja na primeira coluna)
  ClienteID := StrToIntDef(GridClientes.Cells[0, GridClientes.Row], 0);
  FrmAlteraCliente := TFrmAlteraCliente.Create(Self);  // Altere o nome da variável para o nome que preferir
  FrmAlteraCliente.ClienteID := ClienteID;
  try
    FrmAlteraCliente.ShowModal;  // Exibe a tela como modal (pode usar Show se quiser uma tela não-modal)
  finally
    FrmAlteraCliente.Free;  // Libera os recursos quando o formulário for fechado
  end;
end;
 }

procedure TBuscaCliente.AlterarCliente1Click(Sender: TObject);
var
  ClienteID: Integer;
  FrmAlteraCliente: TFrmAlteraCliente;
begin
  // Verifica se há um registro selecionado
  if not QCarregaCliente.IsEmpty then
  begin
    ClienteID := QCarregaCliente.FieldByName('ID').AsInteger;

    FrmAlteraCliente := TFrmAlteraCliente.Create(Self);
    try
      FrmAlteraCliente.ClienteID := ClienteID; // Supondo que essa propriedade exista
      FrmAlteraCliente.ShowModal;
    finally
      FrmAlteraCliente.Free;
    end;
  end;
end;

procedure TBuscaCliente.BtnPesquisarClick(Sender: TObject);
var
teste: string;
begin
QCarregaCliente.Close;
QCarregaCliente.SQL.Clear;
QCarregaCliente.SQL.Add(
  'SELECT c.id, c.nome, c.telefone, c.email, c.data_cadastro, c.cpf, ' +
  'c.data_nascimento, c.nacionalidade, ' +
  'e.cep, e.logradouro, e.bairro, e.estado, e.numero ' +
  'FROM cliente c ' +
  'LEFT JOIN endereco e ON e.id_cliente = c.id ' +
  'WHERE 1=1'
);

if Trim(EdtCodigo.Text) <> '' then
  begin
    QCarregaCliente.SQL.Add('AND ID = :ID');
    QCarregaCliente.ParamByName('ID').AsInteger := StrToIntDef(EdtCodigo.Text, 0);
  end;

  if Trim(EdtNome.Text) <> '' then
  begin
    QCarregaCliente.SQL.Add('AND NOME LIKE :NOME');
    QCarregaCliente.ParamByName('NOME').AsString := '%' + Trim(EdtNome.Text) + '%';
  end;
QCarregaCliente.Open;
end;

procedure TBuscaCliente.CbxCodigoClick(Sender: TObject);
begin
EdtCodigo.Enabled := CbxCodigo.Checked;
if not CbxCodigo.Checked then
EdtCodigo.Text := EmptyStr;
end;

procedure TBuscaCliente.DeletarCliente1Click(Sender: TObject);
begin
  // Verifica se há um registro selecionado
  if not QCarregaCliente.IsEmpty then
  begin
    QDeletaCliente.Close;
    QDeletaCliente.ParamByName('ID').AsInteger := QCarregaCliente.FieldByName('ID').AsInteger;
    QDeletaCliente.ExecSQL;
    BtnPesquisarClick(Self);
    end;
  end;

end.
