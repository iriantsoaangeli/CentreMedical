package CentreMedical.controller;

import angeli.sprint.annotation.Controller;
import angeli.sprint.annotation.URL;
import angeli.sprint.annotation.WebAPI;

@Controller
public class PatientController {

    @URL ("/patients")
    @WebAPI 
    public String getAllPatients() {
        return "All patients";
    }
}