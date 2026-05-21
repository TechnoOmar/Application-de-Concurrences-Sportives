unit Unit5;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids, Vcl.DBCtrls, Data.DB, Vcl.Mask, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls;

type
  TForm5 = class(TForm)
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DataSource1: TDataSource;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    DataSource2: TDataSource;
    Image1: TImage;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form5: TForm5;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm5.BitBtn1Click(Sender: TObject);
begin
DataModule2.Club.Append;
end;

procedure TForm5.BitBtn2Click(Sender: TObject);
begin
if (DBEdit1.Text<>'') and (DBEdit2.Text<>'') and (DBLookupComboBox1.Text<>'') then
begin
  if not DataModule2.Club.Locate('Num_club', DBEdit1.Text, []) then
  begin
    DataModule2.Club.Insert;
    DataModule2.Club.Post;
    DBEdit1.Clear;
    DBEdit2.Clear;
  end
  else
  begin
  ShowMessage('نادي موجود بهذه البيانات');
  end;
end
else
ShowMessage('أكمل المعلومات');
end;

procedure TForm5.BitBtn4Click(Sender: TObject);
begin
if not DataModule2.Club.IsEmpty then
  begin
    if MessageDlg('Voulez-vous vraiment supprimer cet enregistrement ?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        DataModule2.Club.Delete; // Supprime l’enregistrement courant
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
