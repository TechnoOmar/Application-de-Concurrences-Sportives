unit Unit7;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Data.DB, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm7 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn5: TBitBtn;
    DBGrid1: TDBGrid;
    DBLookupComboBox2: TDBLookupComboBox;
    Image1: TImage;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form7: TForm7;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm7.BitBtn1Click(Sender: TObject);
begin
DataModule2.Asscier_1.Append;
end;

procedure TForm7.BitBtn2Click(Sender: TObject);
begin
if (DBLookupComboBox1.Text <> '') and (DBLookupComboBox2.Text <> '') then
begin
  if not DataModule2.Asscier_1.Locate('Cat_masculines;Code_specialite',VarArrayOf([DBLookupComboBox1.Text, DBLookupComboBox2.Text]),[] )
  then
  begin
  if DataModule2.Specialite.Locate('Code_specialite', DBLookupComboBox2.Text, []) then
    begin
    DataModule2.Asscier_1.Insert;
    DataModule2.Asscier_1.FieldByName('Cat_masculines').Value  := DBLookupComboBox1.Text;
    DataModule2.Asscier_1.FieldByName('Code_specialite').Value := DBLookupComboBox2.Text;
    DataModule2.Asscier_1.Post;
    end
    else
    ShowMessage('رمز التخصص غير موجود');

  end
  else
    ShowMessage('⚠️ هذه التركيبة موجودة بالفعل، اختر قيم أخرى.');
end
else
  ShowMessage('⚠️ يرجى إدخال كل القيم قبل الحفظ.');

end;

procedure TForm7.BitBtn3Click(Sender: TObject);
begin
if not DataModule2.Asscier_1.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Asscier_1.Delete; // Supprime l’enregistrement courant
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
