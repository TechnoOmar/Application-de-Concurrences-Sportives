unit Unit2;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  TDataModule2 = class(TDataModule)
    ADOConnection1: TADOConnection;
    Concurrent: TADOTable;
    ConcurrentCode_concurrent: TWideStringField;
    ConcurrentNom_concurrent: TWideStringField;
    ConcurrentPrenom_concurrent: TWideStringField;
    ConcurrentSexe_concur: TWideStringField;
    ConcurrentClass_concur: TWideStringField;
    ConcurrentCode_specialite: TWideStringField;
    ConcurrentNum_club: TIntegerField;
    Specialite: TADOTable;
    Club: TADOTable;
    SpecialiteCode_specialite: TWideStringField;
    Specialitenom_specialite: TWideStringField;
    ClubNum_club: TIntegerField;
    ClubNom_club: TWideStringField;
    Clubcode_wil: TIntegerField;
    Wilaya: TADOTable;
    WilayaCode_wil: TIntegerField;
    WilayaNom_wil: TWideStringField;
    Categorie_masculines: TADOTable;
    Asscier_1: TADOTable;
    Categorie_masculinesCat_masculines: TWideStringField;
    Asscier_1Cat_masculines: TWideStringField;
    Asscier_1Code_specialite: TWideStringField;
    Categorie_feminines: TADOTable;
    Categorie_femininesCat_feminines: TWideStringField;
    Categorie_poids: TADOTable;
    Categorie_poidsCat_poids: TWideStringField;
    Asscier_3: TADOTable;
    Asscier_3Cat_poids: TWideStringField;
    Asscier_3Code_specialite: TWideStringField;
    Activite: TADOTable;
    ActiviteCode_activite: TWideStringField;
    ActiviteActivite_progrme: TWideStringField;
    ActiviteDate_activite: TDateTimeField;
    ActiviteLieu_activité: TWideStringField;
    ActiviteOccasion_Activite: TWideStringField;
    ActiviteDuree_activite: TWideStringField;
    ActiviteNbr_arbitres: TIntegerField;
    ActiviteNbr_wil_particip: TIntegerField;
    ActiviteNbr_clubs_particip: TIntegerField;
    ActiviteSexe_concerne: TWideStringField;
    ActiviteClasse: TWideStringField;
    ActiviteCode_wil: TIntegerField;
    ADOQListeConSpec: TADOQuery;
    ADOQListeConSpecCode_concurrent: TWideStringField;
    ADOQListeConSpecNom_concurrent: TWideStringField;
    ADOQListeConSpecPrenom_concurrent: TWideStringField;
    ADOQListeConSpecSexe_concur: TWideStringField;
    ADOQListeConSpecClass_concur: TWideStringField;
    ADOQListeConSpecConcurrentCode_specialite: TWideStringField;
    ADOQListeConSpecConcurrentNum_club: TIntegerField;
    ADOQListeConSpecSpecialiteCode_specialite: TWideStringField;
    ADOQListeConSpecnom_specialite: TWideStringField;
    ADOQListeConSpecclubNum_club: TIntegerField;
    ADOQListeConSpecNom_club: TWideStringField;
    ADOQListeConSpeccode_wil: TIntegerField;
    Encadreur: TADOTable;
    Encadreurcode_encadr: TWideStringField;
    EncadreurNom_encadr: TWideStringField;
    EncadreurPrenom_encadr: TWideStringField;
    EncadreurFunction_encadr: TWideStringField;
    Arbitre: TADOTable;
    ArbitreCode_arbit: TWideStringField;
    ArbitreNom_arbit: TWideStringField;
    ArbitrePrenom_arbit: TWideStringField;
    Rapport: TADOTable;
    Rapportnum_rapport: TWideStringField;
    RapportDate_rapport: TDateTimeField;
    RapportNature_activite: TWideStringField;
    RapportCode_activite: TWideStringField;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

var
  DataModule2: TDataModule2;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
