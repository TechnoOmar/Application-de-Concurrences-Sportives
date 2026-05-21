unit Unit11;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Mask,
  Vcl.DBCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls;

type
  TForm11 = class(TForm)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    Label11: TLabel;
    DBEdit11: TDBEdit;
    Label12: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    Image1: TImage;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    DataSource2: TDataSource;
    BitBtn5: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form11: TForm11;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm11.BitBtn1Click(Sender: TObject);
begin
DataModule2.Activite.Append;
end;
procedure TForm11.BitBtn2Click(Sender: TObject);
begin
if (DBEdit1.Text<>'')  and (DBEdit2.Text<>'') and (DBEdit3.Text<>'') and (DBEdit4.Text<>'') and (DBEdit5.Text<>'') and (DBEdit6.Text<>'') and (DBEdit7.Text<>'') and (DBEdit8.Text<>'') and (DBEdit9.Text<>'') and (DBEdit10.Text<>'') and (DBEdit11.Text<>'') and (DBLookupComboBox1.Text<>'')then
begin
  if not DataModule2.Activite.Locate('', DBEdit1.Text, []) then
  begin
    DataModule2.Activite.Insert;
    DataModule2.Activite.Post;
  end
  else
  ShowMessage('نشاط موجود بهذا الرمز...');
end
else
ShowMessage('أدخل كل المعلومات');

end;

procedure TForm11.BitBtn3Click(Sender: TObject);
begin
if not DataModule2.Activite.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Activite.Delete; // Supprime l’enregistrement courant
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
procedure TForm11.BitBtn4Click(Sender: TObject);
var Saisie: string;
begin
  // Demander une valeur à l'utilisateur
  Saisie := InputBox('Recherche', 'Entrez le nom du client :', '');

  if Saisie <> '' then
  begin
    // Exemple avec Locate
    if DataModule2.Activite.Locate('Code_activite', Saisie, [loCaseInsensitive, loPartialKey]) then
      ShowMessage('Enregistrement trouvé : ' + DataModule2.Activite.FieldByName('Code_activite').AsString)
    else
      ShowMessage('Aucun enregistrement trouvé pour "' + Saisie + '".');
  end;
end;

end.
