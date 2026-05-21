unit Unit8;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Data.DB,
  Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, Vcl.Buttons, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls;

type
  TForm8 = class(TForm)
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
    procedure BitBtn1Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form8: TForm8;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm8.BitBtn1Click(Sender: TObject);
begin
Edit1.Clear;
end;

procedure TForm8.BitBtn2Click(Sender: TObject);
begin
if Edit1.Text<>'' then
begin
  if not DataModule2.Categorie_feminines.Locate('Cat_feminines', Edit1.Text, []) then
  begin
    DataModule2.Categorie_feminines.Insert;
    DataModule2.Categorie_feminines.FieldByName('Cat_feminines').Value := Edit1.Text;
    DataModule2.Categorie_feminines.Post;
  end
  else
  ShowMessage(' اختر صنف اخر');

end
else
ShowMessage('أدخل الصنف');
end;

procedure TForm8.BitBtn3Click(Sender: TObject);
begin
if not DataModule2.Categorie_feminines.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Categorie_feminines.Delete; // Supprime l’enregistrement courant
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
