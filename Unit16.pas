unit Unit16;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Data.DB,
  Vcl.StdCtrls, Vcl.Buttons;

type
  TForm16 = class(TForm)
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    Label1: TLabel;
    procedure Edit1Change(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form16: TForm16;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm16.Edit1Change(Sender: TObject);
begin

  if Edit1.Text <> '' then
  begin
    // Active le filtre selon ce qui est écrit dans Edit1
    DataModule2.Specialite.Filtered := False;
    DataModule2.Specialite.Filter := 'nom_specialite LIKE ' + QuotedStr('%' + Edit1.Text + '%');
    DataModule2.Specialite.Filtered := True;
  end
  else
    DataModule2.Specialite.Filtered := False;  // enlève le filtre si Edit vide
end;


end.


end.
