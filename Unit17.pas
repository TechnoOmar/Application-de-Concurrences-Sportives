unit Unit17;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TForm17 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    DateTimePicker1: TDateTimePicker;
    DBLookupComboBox1: TDBLookupComboBox;
    Edit2: TEdit;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Image1: TImage;
    DataSource2: TDataSource;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form17: TForm17;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm17.BitBtn2Click(Sender: TObject);
begin
Edit1.Clear;
Edit2.Clear;
end;
procedure TForm17.BitBtn3Click(Sender: TObject);
begin
if (Edit1.Text<>'') and (Edit2.Text<>'')  and (DBLookupComboBox1.Text<>'') then
begin
  if not DataModule2.Rapport.Locate('num_rapport', Edit1.Text, []) then
  begin
    with DataModule2.Rapport do
    begin
      Insert;
      FieldByName('num_rapport').Value :=Edit1.Text;
      FieldByName('Nature_activite').Value :=Edit2.Text;
      FieldByName('Date_rapport').Value :=DateTimePicker1.Date;
      FieldByName('Code_activite').Value :=DBLookupComboBox1.KeyValue;
      Post;
    end;
  end;

end;
end;

procedure TForm17.BitBtn4Click(Sender: TObject);
begin
if not DataModule2.Rapport.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Rapport.Delete; // Supprime l’enregistrement courant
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
