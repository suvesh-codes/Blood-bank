package bloodbank;

import db.DBConnector;
import java.sql.Statement;
import java.sql.ResultSet;

public class LoginAuthenticator {

    public boolean authenticate(String username, String password) {

        String tablePassword = "";

        try {
            Statement st = DBConnector.getStatement();

            String query = "SELECT password FROM receivers WHERE username='" 
                         + username + "' AND password='" + password + "'";

            ResultSet rs = st.executeQuery(query);

            if (rs.next()) {
                tablePassword = rs.getString(1);
            }

            rs.close();
        } catch (Exception e) {
            System.out.println(e);
        }

        if (username != null && password != null 
                && !username.trim().equals("") 
                && password.equals(tablePassword)) {
            return true;
        }

        return false;
    }
}
