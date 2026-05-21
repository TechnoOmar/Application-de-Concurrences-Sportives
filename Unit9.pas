unit Unit9;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Mask,
  Vcl.DBCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls;

type
  TForm9 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Edit1: TEdit;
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
  Form9: TForm9;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm9.BitBtn2Click(Sender: TObject);
begin
Edit1.Clear;
end;

procedure TForm9.BitBtn3Click(Sender: TObject);
begin
if Edit1.Text<>'' then
begin
  if not DataModule2.Categorie_poids.Locate('Cat_ poids', Edit1.Text, []) then
  begin
    DataModule2.Categorie_poids.Insert;
    DataModule2.Categorie_poids.FieldByName('Cat_ poids').Value :=Edit1.Text;
    DataModule2.Categorie_poids.Post;
  end
  else
  ShowMessage('أدخل صنف اخر للوزن');

end
else
ShowMessage('أدخل قيمة صنف الاوزان');
end;

procedure TForm9.BitBtn4Click(Sender: TObject);
begin
if not DataModule2.Categorie_poids.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Categorie_poids.Delete; // Supprime l’enregistrement courant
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
