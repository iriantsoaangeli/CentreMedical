package CentreMedical.dto;

public record PatientDTO(
    String nom, 
    String prenom , 
    String naissance,
    String deces,
    String sex,
    String adresse,
    String telephone,
    String marriage ,
    String mail,
    String dateInscription
) {}
