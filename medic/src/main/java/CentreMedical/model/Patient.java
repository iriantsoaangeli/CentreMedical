package CentreMedical.model;

import java.sql.Date;

import CentreMedical.type.MarriageType;

public class Patient {
    String nom ;
    String prenom ;
    Date dateNaissance ;
    Date deces ;
    Date dateInscription ;
    String sex ;
    String adresse ;
    String telephone ;
    MarriageType marriage  ;

    public Patient(String nom, String prenom, Date dateNaissance, Date deces, Date dateInscription, String sex,
            String adresse, String telephone, MarriageType marriage) {
        this.nom = nom;
        this.prenom = prenom;
        this.dateNaissance = dateNaissance;
        this.deces = deces;
        this.dateInscription = dateInscription;
        this.sex = sex;
        this.adresse = adresse;
        this.telephone = telephone;
        this.marriage = marriage;
    }
}



