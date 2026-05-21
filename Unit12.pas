unit Unit12;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, frxClass, frxDBSet;

type
  TForm12 = class(TForm)
    DBLookupComboBox1: TDBLookupComboBox;
    DataSource2: TDataSource;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DataSource1: TDataSource;
    frxReport1: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    procedure DBLookupComboBox1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form12: TForm12;

implementation

{$R *.dfm}

uses Unit2;

procedure TForm12.BitBtn2Click(Sender: TObject);
begin
DataModule2.ADOQListeConSpec.Close;
DataModule2.ADOQListeConSpec.SQL.Text :=
    'SELECT * ' +
  'FROM Concurrent, Specialite, Club ' +
  'WHERE Concurrent.Code_specialite = Specialite.Code_specialite ' +
  'AND Concurrent.Num_club = Club.Num_club ' +  // ← espace ajouté ici
  'AND Concurrent.Code_specialite = :CoS';

  DataModule2.ADOQListeConSpec.Parameters.ParamByName('CoS').Value:= DBLookupComboBox1.KeyValue;
  DataModule2.ADOQListeConSpec.Open;

  DBGrid1.DataSource := DataSource1;
  frxDBDataset1.DataSource := DataSource1;
  frxReport1.ShowReport;

end;

procedure TForm12.DBLookupComboBox1Click(Sender: TObject);
begin
  DataModule2.ADOQListeConSpec.Close;
  DataModule2.ADOQListeConSpec.SQL.Text :=
    'SELECT * ' +
  'FROM Concurrent, Specialite, Club ' +
  'WHERE Concurrent.Code_specialite = Specialite.Code_specialite ' +
  'AND Concurrent.Num_club = Club.Num_club ' +  // ← espace ajouté ici
  'AND Concurrent.Code_specialite = :CoS';

  DataModule2.ADOQListeConSpec.Parameters.ParamByName('CoS').Value:= DBLookupComboBox1.KeyValue;
  DataModule2.ADOQListeConSpec.Open;

  DBGrid1.DataSource := DataSource1;
end;

end.
