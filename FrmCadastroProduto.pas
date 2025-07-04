unit FrmCadastroProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef, Vcl.ExtCtrls, Vcl.DBCtrls;

type
  TFrmCadastroProduto = class(TForm)
    Cadastrar: TButton;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    FDConnection1: TFDConnection;
    QInserir: TFDQuery;
    NCM: TLabel;
    LblDescricao: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    EdtDescricao: TEdit;
    CbxAtivo: TDBCheckBox;
    EdtValorVenda: TEdit;
    EdtValorCusto: TEdit;
    EdtDescontoMaximo: TEdit;
    EdtNome: TEdit;
    CbxControlaValidade: TDBCheckBox;
    CbxControlaLote: TDBCheckBox;
    EdtEstoqueMinimo: TEdit;
    EdtEstoqueMaximo: TEdit;
    EdtCodigoInterno: TEdit;
    LcbNCM: TDBLookupComboBox;
    LblCategoria: TLabel;
    EdtCategoria: TEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CadastroProduto: TFrmCadastroProduto;

implementation

{$R *.dfm}

end.
