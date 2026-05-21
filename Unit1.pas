unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg,
  Vcl.Menus;

type
  TForm1 = class(TForm)
    Image1: TImage;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    N15: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N26Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N19Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses Unit3, Unit4, Unit5, Unit6, Unit7, Unit8, Unit9, Unit10, Unit11, Unit12,
  Unit13, Unit14, Unit15, Unit16, Unit17;

procedure TForm1.N11Click(Sender: TObject);
begin
form6.show;
end;

procedure TForm1.N12Click(Sender: TObject);
begin
form8.show;
end;

procedure TForm1.N13Click(Sender: TObject);
begin
form9.show;
end;

procedure TForm1.N14Click(Sender: TObject);
begin
form7.show;
end;

procedure TForm1.N16Click(Sender: TObject);
begin
form10.show;
end;

procedure TForm1.N19Click(Sender: TObject);
begin
form12.show;
end;

procedure TForm1.N20Click(Sender: TObject);
begin
form16.show;
end;

procedure TForm1.N26Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure TForm1.N2Click(Sender: TObject);
begin
form3.show;
end;

procedure TForm1.N3Click(Sender: TObject);
begin
form4.show;
end;

procedure TForm1.N4Click(Sender: TObject);
begin
form5.show;
end;

procedure TForm1.N5Click(Sender: TObject);
begin
form13.show;
end;

procedure TForm1.N6Click(Sender: TObject);
begin
form11.show;
end;

procedure TForm1.N7Click(Sender: TObject);
begin
form17.show;
end;

procedure TForm1.N8Click(Sender: TObject);
begin
form14.show;
end;

procedure TForm1.N9Click(Sender: TObject);
begin
form15.show;
end;

end.
