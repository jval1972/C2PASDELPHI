program c2pas;

uses
  Forms,
  c2pas_convert in 'c2pas_convert.pas',
  c2pas_memmgr in 'c2pas_memmgr.pas',
  main in 'main.pas' {Form1},
  c2pas_script in 'c2pas_script.pas',
  c2pas_utils in 'c2pas_utils.pas',
  c2pas_convert_naive in 'c2pas_convert_naive.pas',
  c2pas_data in 'c2pas_data.pas',
  frm_PageSetup in 'SynEdit\frm_PageSetup.pas' {PageSetupDlg},
  frm_PrintPreview in 'SynEdit\frm_PrintPreview.pas' {ScriptPrintPreviewDlg},
  SynCompletionProposal in 'SynEdit\SynCompletionProposal.pas',
  SynEdit in 'SynEdit\SynEdit.pas',
  SynEditHighlighter in 'SynEdit\SynEditHighlighter.pas',
  SynEditHighlighterOptions in 'SynEdit\SynEditHighlighterOptions.pas',
  SynEditKbdHandler in 'SynEdit\SynEditKbdHandler.pas',
  SynEditKeyCmds in 'SynEdit\SynEditKeyCmds.pas',
  SynEditKeyConst in 'SynEdit\SynEditKeyConst.pas',
  SynEditMiscClasses in 'SynEdit\SynEditMiscClasses.pas',
  SynEditMiscProcs in 'SynEdit\SynEditMiscProcs.pas',
  SynEditPrint in 'SynEdit\SynEditPrint.pas',
  SynEditPrinterInfo in 'SynEdit\SynEditPrinterInfo.pas',
  SynEditPrintHeaderFooter in 'SynEdit\SynEditPrintHeaderFooter.pas',
  SynEditPrintMargins in 'SynEdit\SynEditPrintMargins.pas',
  SynEditPrintPreview in 'SynEdit\SynEditPrintPreview.pas',
  SynEditPrintTypes in 'SynEdit\SynEditPrintTypes.pas',
  SynEditRegexSearch in 'SynEdit\SynEditRegexSearch.pas',
  SynEditSearch in 'SynEdit\SynEditSearch.pas',
  SynEditStrConst in 'SynEdit\SynEditStrConst.pas',
  SynEditTextBuffer in 'SynEdit\SynEditTextBuffer.pas',
  SynEditTypes in 'SynEdit\SynEditTypes.pas',
  SynEditWordWrap in 'SynEdit\SynEditWordWrap.pas',
  SynHighlighterCpp in 'SynEdit\SynHighlighterCpp.pas',
  SynHighlighterMulti in 'SynEdit\SynHighlighterMulti.pas',
  SynHighlighterPas in 'SynEdit\SynHighlighterPas.pas',
  SynRegExpr in 'SynEdit\SynRegExpr.pas',
  SynTextDrawer in 'SynEdit\SynTextDrawer.pas',
  SynUnicode in 'SynEdit\SynUnicode.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TPageSetupDlg, PageSetupDlg);
  Application.CreateForm(TScriptPrintPreviewDlg, ScriptPrintPreviewDlg);
  Application.Run;
end.
