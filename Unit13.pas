unit Unit13;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls,
  Vcl.Buttons, Data.DB;

type
  TForm13 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    DBGrid1: TDBGrid;
    BitBtn4: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form13: TForm13;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm13.BitBtn1Click(Sender: TObject);
begin
Edit1.Clear;
Edit2.Clear;
end;

procedure TForm13.BitBtn2Click(Sender: TObject);
begin
if (Edit1.Text<>'') and (Edit2.Text<>'') then
begin
  if not DataModule2.Wilaya.Locate('Code_wil', Edit1.Text, []) then
  begin
    with DataModule2.Wilaya do
    begin
      Insert;
      FieldByName('Code_wil').Value := Edit1.Text;
      FieldByName('Nom_wil').Value := Edit2.Text;
      Post;
    end;
  end
  else
  ShowMessage('أختر ولاية اخرى');

end
else
ShowMessage('أكمل المعلومات ');
end;

procedure TForm13.BitBtn3Click(Sender: TObject);
begin
if not DataModule2.Wilaya.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Wilaya.Delete; // Supprime l’enregistrement courant
        ShowMessage('Enregistrement supprimé avec succès.');
      except
        on E: Exception do
          ShowMessage('Erreur lors de la suppression : ' + E.Message);
      end;
    end;
  end
  else
    ShowMessage('Aucun enregistrement à supprimer.');
end;

end.
