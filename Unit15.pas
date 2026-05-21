unit Unit15;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls,
  Data.DB, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm15 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    Label3: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Image1: TImage;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form15: TForm15;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm15.BitBtn2Click(Sender: TObject);
begin
Edit1.Clear;
Edit2.Clear;
Edit3.Text;
end;

procedure TForm15.BitBtn3Click(Sender: TObject);
begin
if (Edit1.Text<>'') and (Edit2.Text<>'')  and (Edit3.Text<>'') then
begin
  if not DataModule2.Arbitre.Locate('Code_arbit', Edit1.Text, []) then
  begin
    with DataModule2.Arbitre do
    begin
      Insert;
      FieldByName('Code_arbit').Value :=Edit1.Text;
      FieldByName('Nom_arbit').Value :=Edit2.Text;
      FieldByName('Prenom_arbit').Value :=Edit3.Text;
      post;
    end;
  end
  else
  ShowMessage('حكم موجود بهذه المعلومات');

end
else
ShowMessage('أكمل المعلومات');
end;

procedure TForm15.BitBtn4Click(Sender: TObject);
begin
if not DataModule2.Arbitre.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Arbitre.Delete; // Supprime l’enregistrement courant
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
