unit Unit10;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Data.DB, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm10 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Image1: TImage;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    BitBtn4: TBitBtn;
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form10: TForm10;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm10.BitBtn2Click(Sender: TObject);
begin
if (DBLookupComboBox1.Text <> '') and (DBLookupComboBox2.Text <> '') then
begin
  if not DataModule2.Asscier_3.Locate('Cat_ poids;Code_specialite',VarArrayOf([DBLookupComboBox1.Text, DBLookupComboBox2.Text]),[] )
  then
    begin
    DataModule2.Asscier_3.Insert;
    DataModule2.Asscier_3.FieldByName('Cat_ poids').Value  := DBLookupComboBox1.Text;
    DataModule2.Asscier_3.FieldByName('Code_specialite').Value := DBLookupComboBox2.Text;
    DataModule2.Asscier_3.Post;
    end
    else
   ShowMessage('⚠️ هذه التركيبة موجودة بالفعل، اختر قيم أخرى.');
end
else
  ShowMessage('⚠️ يرجى إدخال كل القيم قبل الحفظ.');
end;

procedure TForm10.BitBtn3Click(Sender: TObject);
begin
if not DataModule2.Asscier_3.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Asscier_3.Delete; // Supprime l’enregistrement courant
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
