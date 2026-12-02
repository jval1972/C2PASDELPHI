//------------------------------------------------------------------------------
//
//  C2PAS
//  Convert C source code to Pascal code
//  Copyright (C) 2026 by Jim Valavanis
//
//  This program is free software; you can redistribute it and/or
//  modify it under the terms of the GNU General Public License
//  as published by the Free Software Foundation; either version 2
//  of the License, or (at your option) any later version.
//
//  This program is distributed in the hope that it will be useful,
//  but WITHOUT ANY WARRANTY; without even the implied warranty of
//  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
//  GNU General Public License for more details.
//
//  You should have received a copy of the GNU General Public License
//  along with this program; if not, write to the Free Software
//  Foundation, inc., 59 Temple Place - Suite 330, Boston, MA
//  02111-1307, USA.
//
//------------------------------------------------------------------------------
//  Site  : https://github.com/jval1972/C2PASDELPHI
//------------------------------------------------------------------------------

unit main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, Buttons, StdCtrls, Menus, Clipbrd, SynEdit,
  SynHighlighterCpp, SynHighlighterPas;

type
  TForm1 = class(TForm)
    SaveDialog1: TSaveDialog;
    Panel1: TPanel;
    NewButton1: TSpeedButton;
    OpenButton1: TSpeedButton;
    SaveButton1: TSpeedButton;
    SaveAsButton1: TSpeedButton;
    AboutButton1: TSpeedButton;
    ExitButton1: TSpeedButton;
    FormPanel: TPanel;
    OpenDialog1: TOpenDialog;
    ConvertButton1: TSpeedButton;
    ConvertNaiveButton1: TSpeedButton;
    Panel2: TPanel;
    Bevel1: TBevel;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    New1: TMenuItem;
    N1: TMenuItem;
    Open1: TMenuItem;
    Save1: TMenuItem;
    SaveAs1: TMenuItem;
    Exit1: TMenuItem;
    N2: TMenuItem;
    Actions1: TMenuItem;
    Convert1: TMenuItem;
    Convertnaive1: TMenuItem;
    Help1: TMenuItem;
    About1: TMenuItem;
    CEditorPanel: TPanel;
    PEditorPanel: TPanel;
    PopupMenu1: TPopupMenu;
    Undo1: TMenuItem;
    Redo1: TMenuItem;
    N3: TMenuItem;
    Cut1: TMenuItem;
    Copy1: TMenuItem;
    Paste1: TMenuItem;
    Delete1: TMenuItem;
    SelectAll1: TMenuItem;
    N4: TMenuItem;
    PopupMenu2: TPopupMenu;
    Undo2: TMenuItem;
    Redo2: TMenuItem;
    N5: TMenuItem;
    Cut2: TMenuItem;
    Copy2: TMenuItem;
    Paste2: TMenuItem;
    Delete2: TMenuItem;
    N6: TMenuItem;
    SelectAll2: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure NewButton1Click(Sender: TObject);
    procedure SaveButton1Click(Sender: TObject);
    procedure AboutButton1Click(Sender: TObject);
    procedure SaveAsButton1Click(Sender: TObject);
    procedure OpenButton1Click(Sender: TObject);
    procedure ExitButton1Click(Sender: TObject);
    procedure ConvertButton1Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ConvertNaiveButton1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure Undo1Click(Sender: TObject);
    procedure Redo1Click(Sender: TObject);
    procedure Cut1Click(Sender: TObject);
    procedure Paste1Click(Sender: TObject);
    procedure Delete1Click(Sender: TObject);
    procedure SelectAll1Click(Sender: TObject);
    procedure PopupMenu2Popup(Sender: TObject);
    procedure Undo2Click(Sender: TObject);
    procedure Redo2Click(Sender: TObject);
    procedure Cut2Click(Sender: TObject);
    procedure Copy2Click(Sender: TObject);
    procedure Paste2Click(Sender: TObject);
    procedure Delete2Click(Sender: TObject);
    procedure SelectAll2Click(Sender: TObject);
    procedure Copy1Click(Sender: TObject);
  private
    { Private declarations }
    ffilename: string;
    function CheckCanClose: boolean;
    procedure DoNew;
    procedure DoSave(const fname: string);
    procedure DoLoad(const fname: string);
    procedure DoConvert;
    procedure DoConvert_Naive;
    procedure SetFileName(const fname: string);
    procedure DoPopupMenuPopup(Sender: TSynEdit);
    procedure DoUndoClick(Sender: TSynEdit);
    procedure DoRedoClick(Sender: TSynEdit);
    procedure DoCutClick(Sender: TSynEdit);
    procedure DoCopyClick(Sender: TSynEdit);
    procedure DoPasteClick(Sender: TSynEdit);
    procedure DoDeleteClick(Sender: TSynEdit);
    procedure DoSelectAllClick(Sender: TSynEdit);
  protected
    SynPasSyn1: TSynPasSyn;
    SynCppSyn1: TSynCppSyn;
    Memo1: TSynEdit;
    Memo2: TSynEdit;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  c2pas_convert, c2pas_convert_naive;

{$R *.dfm}

resourcestring
  rsTitle = 'C2PAS Editor';

procedure TForm1.FormCreate(Sender: TObject);
begin
  Memo1 := TSynEdit.Create(Self);
  Memo1.Parent := CEditorPanel;
  Memo1.Align := alClient;
  Memo1.Highlighter := nil;
  Memo1.Gutter.ShowLineNumbers := True;
  Memo1.Gutter.AutoSize := True;
  Memo1.MaxScrollWidth := 255;
  Memo1.WantTabs := True;

  SynCppSyn1 := TSynCppSyn.Create(Self);
  SynCppSyn1.UseUserSettings(0);

  Memo1.Highlighter := SynCppSyn1;
  Memo1.ReadOnly := False;
  Memo1.PopupMenu := PopupMenu1;

  Memo2 := TSynEdit.Create(Self);
  Memo2.Parent := PEditorPanel;
  Memo2.Align := alClient;
  Memo2.Highlighter := nil;
  Memo2.Gutter.ShowLineNumbers := True;
  Memo2.Gutter.AutoSize := True;
  Memo2.MaxScrollWidth := 255;
  Memo2.WantTabs := True;

  SynPasSyn1 := TSynPasSyn.Create(Self);
  SynPasSyn1.UseUserSettings(0);

  Memo2.Highlighter := SynPasSyn1;
  Memo2.ReadOnly := False;
  Memo2.PopupMenu := PopupMenu2;

  CEditorPanel.Width := Width div 2;
  DoNew;
  if ParamCount > 0 then
    DoLoad(ParamStr(1));
end;

procedure TForm1.DoLoad(const fname: string);
begin
  Memo1.Lines.LoadFromFile(fname);
  Memo2.Lines.Clear;
  SetFileName(fname);
  DoConvert_Naive;
end;

procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := CheckCanClose;
end;

function TForm1.CheckCanClose: boolean;
var
  ret: integer;
begin
  if Memo2.Modified then
  begin
    ret := MessageBox(Handle, 'Do you want to save changes?', PChar(rsTitle), MB_YESNOCANCEL or MB_ICONQUESTION or MB_APPLMODAL);
    if ret = IDCANCEL then
    begin
      Result := False;
      exit;
    end;
    if ret = IDNO then
    begin
      Result := True;
      exit;
    end;
    if ret = IDYES then
    begin
      SaveButton1Click(self);
      Result := not Memo2.Modified;
      Exit;
    end;
  end;
  Result := True;
end;

procedure TForm1.NewButton1Click(Sender: TObject);
begin
  if not CheckCanClose then
    Exit;
  DoNew;
end;

procedure TForm1.DoNew;
begin
  Memo1.Lines.Clear;
  Memo2.Lines.Clear;
  SetFileName('');
  Memo2.Modified := False;
end;

function MkSortName(const fname: string): string;
var
  i: integer;
begin
  if Length(fname) < 40 then
  begin
    Result := fname;
    exit;
  end;
  Result := '';
  for i := Length(fname) downto Length(fname) - 35 do
    Result := fname[i] + Result;
  Result := '...' + Result;
  for i := 3 downto 1 do
    Result := fname[i] + Result;
end;

procedure TForm1.SetFileName(const fname: string);
var
  i: integer;
  l: integer;
begin
  ffilename := fname;
  Caption := rsTitle;
  if ffilename <> '' then
  begin
    l := Length(ffilename);
    if l > 4 then
      if (not (ffilename[l] in ['s', 'S'])) or
         (not (ffilename[l - 1] in ['a', 'A'])) or
         (not (ffilename[l - 2] in ['p', 'P'])) or
         (not (ffilename[l - 3] in ['.'])) then
      begin
        for i := l downto 1 do
          if ffilename[i] = '.' then
          begin
            ffilename[i] := '_';
            break;
          end
          else if ffilename[i] in ['/', '\'] then
            break;
        ffilename := ffilename + '.pas';
      end;
    Caption := Caption + ' - ' + MkSortName(ffilename);
  end;
end;

procedure TForm1.SaveButton1Click(Sender: TObject);
begin
  if ffilename = '' then
  begin
    if SaveDialog1.Execute then
      ffilename := SaveDialog1.FileName
    else
    begin
      Beep;
      Exit;
    end;
  end;
  DoSave(ffilename);
end;

procedure TForm1.DoSave(const fname: string);
begin
  SetFileName(fname);
  Memo2.Lines.SaveToFile(ffilename);
  Memo2.Modified := False;
end;

procedure TForm1.AboutButton1Click(Sender: TObject);
begin
  MessageBox(
    Handle,
    PChar(Format('%s'#13#10'Version 1.0'#13#10#13#10'A tool for translating C source code to Pascal.'#13#10, [rsTitle])),
    PChar(rsTitle),
    MB_OK or MB_ICONINFORMATION or MB_APPLMODAL
  );
end;

procedure TForm1.SaveAsButton1Click(Sender: TObject);
begin
  if SaveDialog1.Execute then
    DoSave(SaveDialog1.FileName);
end;

procedure TForm1.OpenButton1Click(Sender: TObject);
begin
  if not CheckCanClose then
    Exit;

  if OpenDialog1.Execute then
  begin
    DoLoad(OpenDialog1.FileName);
  end;
end;

procedure TForm1.ExitButton1Click(Sender: TObject);
begin
  Close;
end;

procedure TForm1.DoConvert;
var
  s: TStringList;
begin
  Screen.Cursor := crHourGlass;
  s := TStringList.Create;
  try
    s.Text := AnsiString(Memo1.Lines.Text);
    s.Text := c2pas_parse(s);
    Memo2.Lines.Text := c2pas_parse1(s);
    Memo2.Modified := True;
//    c2pas_parse2(s);

{  Memo2.Lines.Text := c2pas_parse(Memo1.Lines);
  Memo2.Lines.Text := c2pas_parse1(Memo2.Lines);}
  finally
    s.Free;
  end;
  Screen.Cursor := crDefault;
end;

procedure TForm1.DoConvert_Naive;
var
  c2p: TC2PasNaiveConverter;
begin
  Screen.Cursor := crHourGlass;
  try
    c2p := TC2PasNaiveConverter.Create(Memo1.Lines.Text);
    try
      Memo2.Lines.Text := c2p.Pascal_Source;
      Memo2.Modified := True;
    finally
      c2p.Free;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TForm1.ConvertButton1Click(Sender: TObject);
begin
  DoConvert;
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  CEditorPanel.Width := Width div 2;
end;

procedure TForm1.ConvertNaiveButton1Click(Sender: TObject);
begin
  DoConvert_Naive;
end;

procedure TForm1.DoPopupMenuPopup(Sender: TSynEdit);
begin
  Undo1.Enabled := Sender.CanUndo;
  Redo1.Enabled := Sender.CanRedo;
  Cut1.Enabled := Sender.SelAvail;
  Copy1.Enabled := Sender.SelAvail;
  Paste1.Enabled := Sender.CanPaste;
  Delete1.Enabled := Sender.SelAvail;
  SelectAll1.Enabled := Sender.Lines.Count > 0;
end;

procedure TForm1.DoUndoClick(Sender: TSynEdit);
begin
  if Sender.CanUndo then
    Sender.Undo;
end;

procedure TForm1.DoRedoClick(Sender: TSynEdit);
begin
  if Sender.CanRedo then
    Sender.Redo;
end;

procedure TForm1.DoCutClick(Sender: TSynEdit);
begin
  Sender.CutToClipboard;
end;

procedure TForm1.DoCopyClick(Sender: TSynEdit);
begin
  Sender.CopyToClipboard;
end;

procedure TForm1.DoPasteClick(Sender: TSynEdit);
begin
  Sender.PasteFromClipboard;
end;

procedure TForm1.DoDeleteClick(Sender: TSynEdit);
begin
  if not Sender.ReadOnly and Sender.SelAvail then
  begin
    Sender.BeginUndoBlock;
    try
      Sender.SelText := '';
    finally
      Sender.EndUndoBlock;
    end;
  end;
end;

procedure TForm1.DoSelectAllClick(Sender: TSynEdit);
begin
  Sender.SelectAll;
end;

procedure TForm1.PopupMenu1Popup(Sender: TObject);
begin
  DoPopupMenuPopup(Memo1);
end;

procedure TForm1.Undo1Click(Sender: TObject);
begin
  DoUndoClick(Memo1);
end;

procedure TForm1.Redo1Click(Sender: TObject);
begin
  DoRedoClick(Memo1);
end;

procedure TForm1.Cut1Click(Sender: TObject);
begin
  DoCutClick(Memo1);
end;

procedure TForm1.Copy1Click(Sender: TObject);
begin
  DoCopyClick(Memo1);
end;

procedure TForm1.Paste1Click(Sender: TObject);
begin
  DoPasteClick(Memo1);
end;

procedure TForm1.Delete1Click(Sender: TObject);
begin
  DoDeleteClick(Memo1);
end;

procedure TForm1.SelectAll1Click(Sender: TObject);
begin
  DoSelectAllClick(Memo1);
end;

procedure TForm1.PopupMenu2Popup(Sender: TObject);
begin
  DoPopupMenuPopup(Memo2);
end;

procedure TForm1.Undo2Click(Sender: TObject);
begin
  DoUndoClick(Memo2);
end;

procedure TForm1.Redo2Click(Sender: TObject);
begin
  DoRedoClick(Memo2);
end;

procedure TForm1.Cut2Click(Sender: TObject);
begin
  DoCutClick(Memo2);
end;

procedure TForm1.Copy2Click(Sender: TObject);
begin
  DoCopyClick(Memo2);
end;

procedure TForm1.Paste2Click(Sender: TObject);
begin
  DoPasteClick(Memo2);
end;

procedure TForm1.Delete2Click(Sender: TObject);
begin
  DoDeleteClick(Memo2);
end;

procedure TForm1.SelectAll2Click(Sender: TObject);
begin
  DoSelectAllClick(Memo2);
end;

end.
