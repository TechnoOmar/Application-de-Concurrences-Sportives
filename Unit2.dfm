object DataModule2: TDataModule2
  OldCreateOrder = False
  Height = 416
  Width = 619
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.ACE.OLEDB.12.0;Data Source=C:\application con' +
      'currence sportif\BDConcurenceSportifs.accdb;Persist Security Inf' +
      'o=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.ACE.OLEDB.12.0'
    Left = 208
    Top = 32
  end
  object Concurrent: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Concurrent'
    Left = 88
    Top = 24
    object ConcurrentCode_concurrent: TWideStringField
      FieldName = 'Code_concurrent'
      Size = 10
    end
    object ConcurrentNom_concurrent: TWideStringField
      FieldName = 'Nom_concurrent'
    end
    object ConcurrentPrenom_concurrent: TWideStringField
      FieldName = 'Prenom_concurrent'
    end
    object ConcurrentSexe_concur: TWideStringField
      FieldName = 'Sexe_concur'
      Size = 30
    end
    object ConcurrentClass_concur: TWideStringField
      FieldName = 'Class_concur'
      Size = 255
    end
    object ConcurrentCode_specialite: TWideStringField
      FieldName = 'Code_specialite'
      Size = 10
    end
    object ConcurrentNum_club: TIntegerField
      FieldName = 'Num_club'
    end
  end
  object Specialite: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Specialite'
    Left = 328
    Top = 32
    object SpecialiteCode_specialite: TWideStringField
      FieldName = 'Code_specialite'
      Size = 10
    end
    object Specialitenom_specialite: TWideStringField
      FieldName = 'nom_specialite'
      Size = 100
    end
  end
  object Club: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Club'
    Left = 136
    Top = 112
    object ClubNum_club: TIntegerField
      FieldName = 'Num_club'
    end
    object ClubNom_club: TWideStringField
      FieldName = 'Nom_club'
      Size = 60
    end
    object Clubcode_wil: TIntegerField
      FieldName = 'code_wil'
    end
  end
  object Wilaya: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Wilaya'
    Left = 264
    Top = 120
    object WilayaCode_wil: TIntegerField
      FieldName = 'Code_wil'
    end
    object WilayaNom_wil: TWideStringField
      FieldName = 'Nom_wil'
      Size = 30
    end
  end
  object Categorie_masculines: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Categorie_masculines'
    Left = 352
    Top = 128
    object Categorie_masculinesCat_masculines: TWideStringField
      FieldName = 'Cat_masculines'
      Size = 100
    end
  end
  object Asscier_1: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Asscier_1'
    Left = 168
    Top = 176
    object Asscier_1Cat_masculines: TWideStringField
      FieldName = 'Cat_masculines'
      Size = 100
    end
    object Asscier_1Code_specialite: TWideStringField
      FieldName = 'Code_specialite'
      Size = 10
    end
  end
  object Categorie_feminines: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Categorie_feminines'
    Left = 64
    Top = 168
    object Categorie_femininesCat_feminines: TWideStringField
      FieldName = 'Cat_feminines'
      Size = 100
    end
  end
  object Categorie_poids: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Categorie_poids'
    Left = 400
    Top = 48
    object Categorie_poidsCat_poids: TWideStringField
      FieldName = 'Cat_ poids'
      Size = 100
    end
  end
  object Asscier_3: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Asscier_3'
    Left = 440
    Top = 192
    object Asscier_3Cat_poids: TWideStringField
      FieldName = 'Cat_ poids'
      Size = 100
    end
    object Asscier_3Code_specialite: TWideStringField
      FieldName = 'Code_specialite'
      Size = 10
    end
  end
  object Activite: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Activite'
    Left = 304
    Top = 248
    object ActiviteCode_activite: TWideStringField
      FieldName = 'Code_activite'
      Size = 10
    end
    object ActiviteActivite_progrme: TWideStringField
      FieldName = 'Activite_progrme'
    end
    object ActiviteDate_activite: TDateTimeField
      FieldName = 'Date_activite'
    end
    object ActiviteLieu_activité: TWideStringField
      FieldName = 'Lieu_activit'#233
      Size = 50
    end
    object ActiviteOccasion_Activite: TWideStringField
      FieldName = 'Occasion_Activite'
      Size = 30
    end
    object ActiviteDuree_activite: TWideStringField
      FieldName = 'Duree_activite'
      Size = 30
    end
    object ActiviteNbr_arbitres: TIntegerField
      FieldName = 'Nbr_arbitres'
    end
    object ActiviteNbr_wil_particip: TIntegerField
      FieldName = 'Nbr_wil_particip'
    end
    object ActiviteNbr_clubs_particip: TIntegerField
      FieldName = 'Nbr_clubs_particip'
    end
    object ActiviteSexe_concerne: TWideStringField
      FieldName = 'Sexe_concerne'
    end
    object ActiviteClasse: TWideStringField
      FieldName = 'Classe'
      Size = 30
    end
    object ActiviteCode_wil: TIntegerField
      FieldName = 'Code_wil'
    end
  end
  object ADOQListeConSpec: TADOQuery
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'CoS'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    SQL.Strings = (
      'select*'
      'from Concurrent, Specialite, club'
      
        'where (Concurrent.Code_specialite = Specialite.Code_specialite )' +
        ' and (Concurrent.Num_club = Club.Num_club)  and (Concurrent.Code' +
        '_specialite =:CoS)')
    Left = 416
    Top = 272
    object ADOQListeConSpecCode_concurrent: TWideStringField
      FieldName = 'Code_concurrent'
      Size = 10
    end
    object ADOQListeConSpecNom_concurrent: TWideStringField
      FieldName = 'Nom_concurrent'
    end
    object ADOQListeConSpecPrenom_concurrent: TWideStringField
      FieldName = 'Prenom_concurrent'
    end
    object ADOQListeConSpecSexe_concur: TWideStringField
      FieldName = 'Sexe_concur'
      Size = 30
    end
    object ADOQListeConSpecClass_concur: TWideStringField
      FieldName = 'Class_concur'
      Size = 255
    end
    object ADOQListeConSpecConcurrentCode_specialite: TWideStringField
      FieldName = 'Concurrent.Code_specialite'
      Size = 10
    end
    object ADOQListeConSpecConcurrentNum_club: TIntegerField
      FieldName = 'Concurrent.Num_club'
    end
    object ADOQListeConSpecSpecialiteCode_specialite: TWideStringField
      FieldName = 'Specialite.Code_specialite'
      Size = 10
    end
    object ADOQListeConSpecnom_specialite: TWideStringField
      FieldName = 'nom_specialite'
      Size = 100
    end
    object ADOQListeConSpecclubNum_club: TIntegerField
      FieldName = 'club.Num_club'
    end
    object ADOQListeConSpecNom_club: TWideStringField
      FieldName = 'Nom_club'
      Size = 60
    end
    object ADOQListeConSpeccode_wil: TIntegerField
      FieldName = 'code_wil'
    end
  end
  object Encadreur: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Encadreur'
    Left = 208
    Top = 256
    object Encadreurcode_encadr: TWideStringField
      FieldName = 'code_encadr'
      Size = 10
    end
    object EncadreurNom_encadr: TWideStringField
      FieldName = 'Nom_encadr'
    end
    object EncadreurPrenom_encadr: TWideStringField
      FieldName = 'Prenom_encadr'
    end
    object EncadreurFunction_encadr: TWideStringField
      FieldName = 'Function_encadr'
      Size = 30
    end
  end
  object Arbitre: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Arbitre'
    Left = 120
    Top = 288
    object ArbitreCode_arbit: TWideStringField
      FieldName = 'Code_arbit'
      Size = 10
    end
    object ArbitreNom_arbit: TWideStringField
      FieldName = 'Nom_arbit'
    end
    object ArbitrePrenom_arbit: TWideStringField
      FieldName = 'Prenom_arbit'
    end
  end
  object Rapport: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'Rapport'
    Left = 296
    Top = 312
    object Rapportnum_rapport: TWideStringField
      FieldName = 'num_rapport'
      Size = 10
    end
    object RapportDate_rapport: TDateTimeField
      FieldName = 'Date_rapport'
    end
    object RapportNature_activite: TWideStringField
      FieldName = 'Nature_activite'
      Size = 30
    end
    object RapportCode_activite: TWideStringField
      FieldName = 'Code_activite'
      Size = 10
    end
  end
end
