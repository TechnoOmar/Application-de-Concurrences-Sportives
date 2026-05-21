unit Unit4;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls,
  Data.DB, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm4 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    Image1: TImage;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form4: TForm4;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm4.BitBtn1Click(Sender: TObject);
begin
Edit1.Clear;
Edit2.Clear;
end;

procedure TForm4.BitBtn2Click(Sender: TObject);
begin
if (Edit1.Text<>'') and (Edit2.Text<>'') then
begin
  if not DataModule2.Specialite.Locate('Code_specialite', Edit1.Text, []) then
  begin
    DataModule2.Specialite.Insert;
    DataModule2.Specialite.FieldByName('Code_specialite').Value :=Edit1.Text;
    DataModule2.Specialite.FieldByName('nom_specialite').Value :=Edit2.Text;
    DataModule2.Specialite.Post;
  end
  else
  begin
    ShowMessage('اختصاص موجود بهذا الاسم');
  end;

end
else
ShowMessage('أكمل المعلومات');
end;

procedure TForm4.BitBtn3Click(Sender: TObject);
begin
if (Edit1.Text<>'') and (Edit2.Text<>'')  then
begin
  if DataModule2.Specialite.Locate('Code_specialite', Edit1.Text, []) then
  begin
    DataModule2.Specialite.Delete;
    DataModule2.Specialite.Insert;
    DataModule2.Specialite.FieldByName('Code_specialite').Value :=Edit1.Text;
    DataModule2.Specialite.FieldByName('nom_specialite').Value :=Edit2.Text;
    DataModule2.Specialite.Post;
    ShowMessage('تم التعديل بنجاح');
  end
  else
  ShowMessage('اختصاص غير موجود');

end
else
ShowMessage('حدد الاختصاص المراد تعديله');

end;

procedure TForm4.BitBtn4Click(Sender: TObject);
begin
if not DataModule2.Specialite.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Specialite.Delete; // Supprime l’enregistrement courant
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
