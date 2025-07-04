program ProjetoCRUD;

uses
  Vcl.Forms,
  FrmAlteraCliente in 'FrmAlteraCliente.pas' {FrmAlteraCliente},
  FrmBuscaCliente in 'FrmBuscaCliente.pas' {BuscaCliente},
  FrmBuscaProduto in 'FrmBuscaProduto.pas' {FrmBuscaProduto},
  FrmCadastrar in 'FrmCadastrar.pas' {FrmEditaProduto},
  FrmCadastroCliente in 'FrmCadastroCliente.pas' {FrmCadastroCliente},
  FrmCadastroProduto in 'FrmCadastroProduto.pas' {FrmCadastroProduto},
  FrmLogin in 'FrmLogin.pas' {FrmLogin},
  FrmPrincipal in 'FrmPrincipal.pas' {FrmInicio};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  // Criação manual do form de login
  with TFrmLogin.Create(nil) do
  try
    Autentica := 0;
    ShowModal;
  finally
    Free;
  end;

  // Verifica se login foi autenticado com sucesso
  if Autentica = 1 then
  begin
    Application.CreateForm(TFrmInicio, FrmInicio);
  Application.CreateForm(TBuscaCliente, BuscaCliente);
  Application.CreateForm(TFrmEditaProduto, FrmEditaProduto);
  Application.CreateForm(TFrmInicio, FrmInicio);
  Application.Run;
  end
  else
    Application.Terminate;
end.
