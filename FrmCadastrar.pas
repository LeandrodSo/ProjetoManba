unit FrmCadastrar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, System.ImageList,
  Vcl.ImgList, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmEditaProduto = class(TForm)
    BtnSalvar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    EdtProduto: TEdit;
    EdtValor: TEdit;
    ImageList1: TImageList;
    QueryInserir: TFDQuery;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEditaProduto: TFrmEditaProduto;

implementation

{$R *.dfm}





end.

