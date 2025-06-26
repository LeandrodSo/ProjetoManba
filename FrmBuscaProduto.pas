unit FrmBuscaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.ImageList, Vcl.ImgList, Vcl.Grids, Vcl.StdCtrls,
  Vcl.DBGrids;

type
  TFrmBuscaProduto = class(TForm)
    ImageList1: TImageList;
    FDConnection1: TFDConnection;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    QBusca: TFDQuery;
    LblNome: TLabel;
    GbxCodigo: TGroupBox;
    GbxValor: TGroupBox;
    BtnPesquisar: TButton;
    CbxCodigo: TCheckBox;
    CbxValor: TCheckBox;
    EdtNome: TEdit;
    EdtCodigo: TEdit;
    EdtValor: TEdit;
    DsBusca: TDataSource;
    DbgProdutos: TDBGrid;
    procedure BtnPesquisarClick(Sender: TObject);
    procedure CbxCodigoClick(Sender: TObject);
    procedure CbxValorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BuscaProduto: TFrmBuscaProduto;

implementation

{$R *.dfm}

procedure TFrmBuscaProduto.BtnPesquisarClick(Sender: TObject);
begin
QBusca.Close;
Qbusca.SQL.Clear;
Qbusca.SQL.Add('SELECT * FROM produtos WHERE 1=1');

if Trim(EdtCodigo.Text) <> '' then
  begin
    Qbusca.SQL.Add('AND ID = :ID');
    Qbusca.ParamByName('ID').AsInteger := StrToIntDef(EdtCodigo.Text, 0);
  end;

  if Trim(EdtValor.Text) <> '' then
  begin
    Qbusca.SQL.Add('AND PRECO = :PRECO');
    Qbusca.ParamByName('PRECO').AsFloat := StrToFloatDef(EdtValor.Text, 0);
  end;

  if Trim(EdtNome.Text) <> '' then
  begin
    Qbusca.SQL.Add('AND NOME LIKE :NOME');
    Qbusca.ParamByName('NOME').AsString := '%' + Trim(EdtNome.Text) + '%';
  end;

  Qbusca.Open;
end;


procedure TFrmBuscaProduto.CbxCodigoClick(Sender: TObject);
begin
EdtCodigo.Enabled := CbxCodigo.Checked;
if not CbxCodigo.Checked then
EdtCodigo.Text := EmptyStr;
end;


procedure TFrmBuscaProduto.CbxValorClick(Sender: TObject);
begin
EdtValor.Enabled := CbxValor.Checked;
if not CbxValor.Checked then
EdtValor.Text := EmptyStr;
end;

end.
