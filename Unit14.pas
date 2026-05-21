unit Unit14;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids, Data.DB, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm14 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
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
  Form14: TForm14;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm14.BitBtn2Click(Sender: TObject);
begin
Edit1.Clear;
Edit2.Clear;
Edit3.Clear;
Edit4.Clear;
end;

procedure TForm14.BitBtn3Click(Sender: TObject);
begin
if (Edit1.Text<>'')  and (Edit2.Text<>'')  and (Edit3.Text<>'') and (Edit4.Text<>'') then
begin
  if not DataModule2.Encadreur.Locate('code_encadr', Edit1.Text, []) then
  begin
    with DataModule2.Encadreur do
    begin
       Insert;
       FieldByName('code_encadr').Value :=Edit1.Text;
       FieldByName('Nom_encadr').Value := Edit2.Text;
       FieldByName('Prenom_encadr').Value := Edit3.Text;
       FieldByName('Function_encadr').Value := Edit4.Text;
       Post;
    end;
  end
  else
  ShowMessage('مؤطر موجود بهذه المعلومات');
end
else
ShowMessage('أكمل المعلومات ');
end;

procedure TForm14.BitBtn4Click(Sender: TObject);
begin
if not DataModule2.Encadreur.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Encadreur.Delete; // Supprime l’enregistrement courant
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
