# Sprint 1:

- Table patient : simple
- Table utilisateur : la ou il y a des medecins et patients
- Table role : medecin, patient

Dans la table utilisateur on va mettre informations comme mail, nom, password (hashed), etc

Flow:
Medecin:
Login -> Page info -> crud patient (Nom, Mail, password)
Patient:
Login -> Page information personnel (just mail et nom);

- [ ] module : authentification
  - [ ] creation du service auth
  - [ ] creation de fonction auth()
    - [ ] check l'email
    - [ ] check mdp
    - [ ] return true if all of them are true
  - [ ] creation AuthController()
    - [ ] appel de auth()
    - [ ] if true
      - [ ] we find via findByEmail and get the role
      - [ ] insert into session email and role
      - [ ] redirect with ModAndView
  - [ ] fonction pour redirect vers la page de login
  - [ ] creation du dto
  - [ ] creation de la page de login

- [ ] Page Home
  - [ ] Creation UtilisateurService
    - [ ] fonction qui charge l'utilisateur
  - [ ] Creation du controller
    - [ ] fonction qui charge les informations a chaque visite
      - [ ] get l'email depuis la session
      - [ ] charge l'utilisateur
      - [ ] envoyer l'user vers la page home.jsp
  - [ ] creation de la page home

- [ ] Patients
  - [ ] helper
    - [ ] validation de formulaire
    - [ ] remplir objet depuis dto
  - [ ] Liste
    - [ ] creation listePatient.jsp
    - [ ] creation du service
    - [ ] fonction getAllPatients
    - [ ] creation controller
    - [ ] fonction listerPatient
    - [ ] boucler dans la page la liste
    - [ ] ajouter un bouton ajouter, supprimer et modifier sous la colonne action
  - [ ] CRUD
    - [ ] creation de chaque fonction
      - [ ] Create
        - [ ] creation du dto pour
        - [ ] creation de la page
        - [ ] insert dans la base
      - [ ] Update
        - [ ] utiliser le dto de create
        - [ ] update dans la base
      - [ ] Delete
        - [ ] Simple delete pour l'instant
      - [ ] Read
        - [ ] details dans la table patient

# Sprint 2

Ajout d'une fonction getAll et findById pour les patients
Creation d'un programme autonome pour fetch depuis l'endpoint de getAll (api)
Pour chaque patient on genere et save un code qr de format {id}-qrcode.jpeg.
Les qr seront stockés dans un repertoire ${repertoire}/patient/id/qrcode/
L'information stocké dans le qrcode est l'url php visant l'endpoint du findById dans le PatientController (ex: http://localhost/7777/patient/{id}). Ensuite on doit prendre le qrcode pour l'afficher dans la fiche du patient.
Avec VirtualHost de Apache pour le cdn.

- [ ] Dans PatientController
  - [ ] getAll() api pour le p-auto
  - [ ] findById() api pour le php
- [ ] Programme autonome
  - [ ] construction d'un struct
  - [ ] appel de getAll() pour avoir les donnees
  - [ ] choix du repertoire
  - [ ] choix de l'url php
  - [ ] Pour chaque element
    - [ ] check si il y a deja un qrcode pour cet id, continue if true
    - [ ] generer qrcode
    - [ ] save dans le repertoire
  - [ ] refetch toutes les x secondes (?)
- [ ] CDN
  - [ ] configurer les attributs (ServerName, DocumentRoot)
  - [ ] ajouter le repertoire des qrcode dans un virtualhost de apache
- [ ] fiche patient (java)
  - [ ] get l'image par rapport a l'id du patient depuis le server apache (?)
    - http://{cdnBaseUrl}/patient/{id}/qrcode/{id}-qrcode.jpeg
  - [ ] afficher avec img l'image
  - [ ] construire une classe util pour construire le string url

# Sprint 2 bis

Le programme autonome synchronise le CDN avec l'API : il génère les QR manquants et supprime ceux des patients qui n'existent plus.

- [ ] suppression qrcode
  - [ ] un seul appel getAll() par cycle, partagé entre génération et suppression
  - [ ] si l'appel API échoue, ne rien supprimer
  - [ ] si l'API renvoie une liste vide, ne rien supprimer (protection)
  - [ ] lister les dossiers ${repertoire}/patient/ (seulement les noms numériques)
  - [ ] supprimer les dossiers dont l'id n'est plus dans la liste de l'API
        scanner les ids des qrcodes existant
  - [ ] comparer avec les ids de getAll
  - [ ] supprimer les qrcodes orphelins

# Sprint 3
Ajout de middleware message broker (RabbitMQ?).
le consumer est un programme standalone avec le qrcode generator et le producer sera dans le controller? java de l'ajout de patient.

- [ ] setup
  - [ ] installation de RabbitMQ
  - [ ] configuration
  - [ ] dependance spring-rabbit (3.2.6) dans le pom
  - [ ] proprietes rabbitmq.\* dans application.properties
- [ ] the producer
  - [ ] creer une classe utilitaire (MessageHandler, @Component)
    - [ ] creer le CachingConnectionFactory (host, port, user, password)
    - [ ] creer le RabbitTemplate et le RabbitAdmin
    - [ ] fermer la connexion a l'arret (DisposableBean)
    - [ ] fonction send(String queue, Object message)
      - [ ] declarer la file (durable, creee si absente)
      - [ ] add the message to the queue (convertAndSend)
  - [ ] appeler send() dans le controller de l'ajout de patient
  - [ ] tester l'envoi avec un vrai serveur RabbitMQ (interface web :15672)
- [ ] standalone program (the consumer)
  - [ ] set le nom de la file
  - [ ] set le nom de l'url
  - [ ] se connecter avec l'url
  - [ ] ouvrir un chanel avec le queue-name depuis la connexion
  - [ ] recuperer le message
  - [ ] print it
- [ ] qrgen devient un consumer
  - [ ] ecouter la file "patients" (ack manuel)
  - [ ] lire l'id du patient dans le message
    - [ ] message invalide : ack et ignorer (sinon il reste bloque dans la file)
  - [ ] generer et sauvegarder le qrcode du patient recu
  - [ ] arret propre (Ctrl+C / SIGTERM)
  - [ ] logger l'erreur si la generation du qrcode echoue
- [ ] programme de rattrapage (standalone/synchro)
  - [ ] deplacer la synchronisation API -> CDN hors de qrgen
  - [ ] generer les qrcodes manquants
  - [ ] supprimer les qrcodes orphelins
  - [ ] mettre en commun le code QR avec qrgen (module standalone/qrcommun)

# Sprint 4

A propos de :
Parametre et ordonnance
Etablissement medical

Parametre
pulse
temperature
tension
poids

on fait une consultation et on doit savoir qui et ou on l'a fait

Consultation
Qui patient
Qui docteur
Ou etablissement
Date heure

Entite Medicament aussi
libelle

Une consultation donne un parametre et un ordonnance

Ordonnance:
posologie
medicament
nbr jours de consommation

Workflow : en tant que medecin
page consultation -> choisit le patient, l'etablissement -> saisie les parametres -> saisie lignes d'ordonnances.

Livraison : page pour faire une consultation et une fiche patient (qui get l'api de findById (n'importe quel techno)) avec la liste de consultation et ses details.

- [ ] etablir les tables a utiliser
  - [ ] parametre
  - [ ] medicament
  - [ ] etablissement
  - [ ] consultationMere
  - [ ] consultationFille
  - [ ] ordonnanceMere
  - [ ] ordonnanceFille
- [ ] Creation table medecin pour les informations du medecin
- [ ] changement de logique pour la recuperation d'information du patient 
- [ ] creation des entities et repositories
  - [ ] parametre
  - [ ] medicament
  - [ ] etablissement
  - [ ] consultationMere
  - [ ] consultationFille
  - [ ] ordonnanceMere
  - [ ] ordonnanceFille
- [ ] Consultation
  - [ ] backend
    - [ ] showConsultationForm
      - [ ] ListParametre
      - [ ] ListPatient
      - [ ] ListEtablissement
      - [ ] ListMedicament
    - [ ] creation de ConsultationFormDto
    - [ ] lier les donnees de chaque variable dans le formulaire
      - [ ] fonction de validation de donnees
      - [ ] validate consultationFille et consultationMere
    - [ ] fonction d'insertion
      - [ ] valider donneer avant d'inserer
    - [ ] fonction d'update
    - [ ] fonction delete
    - [ ] utiliser findById pour la fiche de patient
    - [ ] fonction pour lister les consultations du patient
    - [ ] getConsultationDetails pour une consultation precise (new endpoint)
  - [ ] frontend
    - [ ] creation le formulaire pour la consultation
- [ ] CRUD pour les medicaments
  - [ ] faire les pages
    - [ ] liste
      - [ ] detail
    - [ ] form (avec dto)
- [ ] Front
  - [ ] etablir le contrat et le format de donnees
  - [ ] creation page vue pour la fiche du patient
  - [ ] creation component pour lister les consultations
  - [ ] fetch depuis l'endpoint de findById de java
  - [ ] mettre VITE_USE_MOCK to false
  - [ ] configurer l'env pour pointer vers l'api java
