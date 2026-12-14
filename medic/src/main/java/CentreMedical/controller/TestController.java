package CentreMedical.controller;

import javax.management.relation.Role;

import angeli.lib.fetcher.CommonFetcher;
import angeli.lib.fetcher.DBConnect;
import angeli.sprint.annotation.Controller;
import angeli.sprint.annotation.URL;
import angeli.sprint.annotation.WebAPI;

@Controller
public class TestController {

    @URL("/rakoto")
    @WebAPI
    public Object getAllPatients() {
        try{
        DBConnect db = new DBConnect("jdbc:postgresql://localhost:5432/centremedical", "postgres", "postgres");
        CommonFetcher f = new CommonFetcher(db, "role");
        return f.selectAll(Role.class);
        }
        catch(Exception e){
            return e.getMessage()+"\n"+e.getClass();
        }
    }
}