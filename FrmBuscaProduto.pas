unit FrmBuscaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.ImageList, Vcl.ImgList, Vcl.Grids, Vcl.StdCtrls;

type
  TFrmBuscaProduto = class(TForm)
    ImageList1: TImageList;
    FDConnection1: TFDConnection;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    QBusca: TFDQuery;
    LblNome: TLabel;
    GbxCodigo: TGroupBox;
    GbxValor: TGroupBox;
    GridProdutos: TStringGrid;
    BtnPesquisar: TButton;
    CbxCodigo: TCheckBox;
    CbxValor: TCheckBox;
    EdtNome: TEdit;
    EdtCodigo: TEdit;
    EdtValor: TEdit;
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

  GridProdutos.ColCount := QBusca.FieldCount;

  // Personalizar os cabeçalhos do StringGrid
  GridProdutos.Cells[0, 0] := 'Codigo';
  GridProdutos.Cells[1, 0] := 'Nome';
  GridProdutos.Cells[2, 0] := 'Valor';
  GridProdutos.Cells[3, 0] := 'Saldo';

  // Definir a quantidade de linhas baseada no número de registros retornados + 1 (para o cabeçalho)
  GridProdutos.RowCount := QBusca.RecordCount + 1;

  // Preencher as linhas com os dados da consulta
  QBusca.First;
  var row := 1;
  while not QBusca.Eof do
  begin
    for var col := 0 to QBusca.FieldCount - 1 do
      GridProdutos.Cells[col, row] := QBusca.Fields[col].AsString;
    QBusca.Next;
    Inc(row);
  end;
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
