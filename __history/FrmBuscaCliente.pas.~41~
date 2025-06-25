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
  Vcl.Menus;

type
  TBuscaCliente = class(TForm)
    GridClientes: TStringGrid;
    BtnPesquisar: TButton;
    CbxCodigo: TCheckBox;
    EdtNome: TEdit;
    QCadastroCliente: TFDQuery;
    FDConnection1: TFDConnection;
    DsCadastroCliente: TDataSource;
    LblNome: TLabel;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    GbxCodigo: TGroupBox;
    EdtCodigo: TEdit;
    PpMVisuaizar: TPopupMenu;
    AlterarCliente1: TMenuItem;
    procedure BtnPesquisarClick(Sender: TObject);
    procedure CbxCodigoClick(Sender: TObject);
    procedure GridClientesMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure AlterarCliente1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
 BuscaCliente: TBuscaCliente;

implementation

{$R *.dfm}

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


procedure TBuscaCliente.BtnPesquisarClick(Sender: TObject);
begin
QCadastroCliente.Close;
QCadastroCliente.SQL.Clear;
QCadastroCliente.SQL.Add('SELECT * FROM cliente WHERE 1=1');

if Trim(EdtCodigo.Text) <> '' then
  begin
    QCadastroCliente.SQL.Add('AND ID = :ID');
    QCadastroCliente.ParamByName('ID').AsInteger := StrToIntDef(EdtCodigo.Text, 0);
  end;

  if Trim(EdtNome.Text) <> '' then
  begin
    QCadastroCliente.SQL.Add('AND NOME LIKE :NOME');
    QCadastroCliente.ParamByName('NOME').AsString := '%' + Trim(EdtNome.Text) + '%';
  end;

  QCadastroCliente.Open;

  // Define o número de colunas baseado nos campos da query
  GridClientes.ColCount := QCadastroCliente.FieldCount;

  // Define os cabeçalhos dinamicamente com base nos nomes dos campos
  for var col := 0 to QCadastroCliente.FieldCount - 1 do
    GridClientes.Cells[col, 0] := QCadastroCliente.Fields[col].DisplayName;

  // Ajusta a quantidade de linhas do grid
  GridClientes.RowCount := QCadastroCliente.RecordCount + 1; // +1 para o cabeçalho

  // Preenche os dados nas células
  QCadastroCliente.First;
  var row := 1;
  while not QCadastroCliente.Eof do
  begin
    for var col := 0 to QCadastroCliente.FieldCount - 1 do
      GridClientes.Cells[col, row] := QCadastroCliente.Fields[col].AsString;
    QCadastroCliente.Next;
    Inc(row);
  end;
end;

procedure TBuscaCliente.CbxCodigoClick(Sender: TObject);
begin
EdtCodigo.Enabled := CbxCodigo.Checked;
if not CbxCodigo.Checked then
EdtCodigo.Text := EmptyStr;
end;

procedure TBuscaCliente.GridClientesMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Col, Row: Integer;
begin
  if Button = mbRight then
  begin
    GridClientes.MouseToCell(X, Y, Col, Row);

    if (Row > 0) and (Row < GridClientes.RowCount) then
    begin
      GridClientes.Row := Row; // seleciona a linha visualmente
      PpMVisuaizar.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
    end;
  end;
end;
end.
