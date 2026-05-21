unit Unit6;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm6 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Edit1: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    DBGrid1: TDBGrid;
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
  Form6: TForm6;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm6.BitBtn2Click(Sender: TObject);
begin
Edit1.Clear;
end;

procedure TForm6.BitBtn3Click(Sender: TObject);
begin
if Edit1.Text<>'' then
begin
  if not DataModule2.Categorie_masculines.Locate('Cat_masculines', Edit1.Text, []) then
  begin
    DataModule2.Categorie_masculines.Insert;
    DataModule2.Categorie_masculines.FieldByName('Cat_masculines').Value := Edit1.Text;
    DataModule2.Categorie_masculines.Post;
  end
  else
  ShowMessage(' اختر صنف اخر');

end
else
ShowMessage('أدخل الصنف');

end;

procedure TForm6.BitBtn4Click(Sender: TObject);
begin
if not DataModule2.Categorie_masculines.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Categorie_masculines.Delete; // Supprime l’enregistrement courant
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
