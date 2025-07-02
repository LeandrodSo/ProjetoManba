unit FrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.StdCtrls,
  Data.FMTBcd, Data.DB, Data.SqlExpr, System.ImageList, Vcl.ImgList,
  Data.DBXMySQL, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ButtonGroup,
  Vcl.Buttons, Vcl.CategoryButtons, Vcl.ExtCtrls, FrmCadastroCliente, FrmBuscaProduto, FrmCadastroProduto, FrmBuscaCliente,
  Vcl.BaseImageCollection, Vcl.ImageCollection, Vcl.VirtualImageList;

type
    TFrmInicio = class(TForm)
    BtnCadastro: TButton;
    BtnBusca: TButton;
    BtnVenda: TButton;
    BtnTelaCadastroCliente: TButton;
    BtnTelaCadastroProduto: TButton;
    BtnTelaBuscaCliente: TButton;
    BtnTelaBuscaProduto: TButton;
    VirtualImageList1: TVirtualImageList;
    ImageCollection1: TImageCollection;
    procedure BtnCadastroClick(Sender: TObject);
    procedure FormMouseEnter(Sender: TObject);
    procedure BtnTelaCadastroClienteClick(Sender: TObject);
    procedure BtnBuscaClick(Sender: TObject);
    procedure BtnTelaBuscaProdutoClick(Sender: TObject);
    procedure BtnTelaCadastroProdutoClick(Sender: TObject);
    procedure BtnTelaBuscaClienteClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmInicio: TFrmInicio;

implementation

{$R *.dfm}

procedure TFrmInicio.BtnBuscaClick(Sender: TObject);
begin
BtnTelaBuscaCliente.Visible := True;
BtnTelaBuscaProduto.Visible := True;
end;

procedure TFrmInicio.BtnCadastroClick(Sender: TObject);
begin
BtnTelaCadastroCliente.Visible := True;
BtnTelaCadastroProduto.Visible := True;
end;

procedure TFrmInicio.FormMouseEnter(Sender: TObject);
begin
BtnTelaCadastroCliente.Visible := False;
BtnTelaCadastroProduto.Visible := False;
BtnTelaBuscaCliente.Visible := False;
BtnTelaBuscaProduto.Visible := False;
end;

procedure TFrmInicio.BtnTelaBuscaClienteClick(Sender: TObject);
var
  FrmBuscaCliente: TBuscaCliente;
begin
  FrmBuscaCliente := TBuscaCliente.Create(Self);  // Altere o nome da variável para o nome que preferir
  try
    FrmBuscaCliente.ShowModal;  // Exibe a tela como modal (pode usar Show se quiser uma tela não-modal)
  finally
    FrmBuscaCliente.Free;  // Libera os recursos quando o formulário for fechado
  end;
end;

procedure TFrmInicio.BtnTelaBuscaProdutoClick(Sender: TObject);
var
  FrmBuscaProduto: TFrmBuscaProduto;
begin
  FrmBuscaProduto := TFrmBuscaProduto.Create(Self);
  try
    FrmBuscaProduto.ShowModal;
  finally
    FrmBuscaProduto.Free;
  end;
end;

procedure TFrmInicio.BtnTelaCadastroClienteClick(Sender: TObject);
var
   FrmCadastroCliente: TFrmCadastroCliente;
begin
  // Criar a instância do formulário
  FrmCadastroCliente := TFrmCadastroCliente.Create(Self);  // Altere o nome da variável para o nome que preferir
  try
    FrmCadastroCliente.ShowModal;  // Exibe a tela como modal (pode usar Show se quiser uma tela não-modal)
  finally
    FrmCadastroCliente.Free;  // Libera os recursos quando o formulário for fechado
  end;
end;

procedure TFrmInicio.BtnTelaCadastroProdutoClick(Sender: TObject);
var
  FrmCadastroProduto: TFrmCadastroProduto;
begin
// Criar a instância do formulário
  FrmCadastroProduto := TFrmCadastroProduto.Create(Self);  // Altere o nome da variável para o nome que preferir
  try
    FrmCadastroProduto.ShowModal;  // Exibe a tela como modal (pode usar Show se quiser uma tela não-modal)
  finally
    FrmCadastroProduto.Free;  // Libera os recursos quando o formulário for fechado
  end;
end;

end.



