package CentreMedical.database;

import java.util.List;
import java.util.Map;

import org.jdbi.v3.core.Jdbi;

/**
 * Lecture générique d'une table. Chaque ligne est rendue telle quelle sous forme de Map
 * (nom de colonne -> valeur) : la construction des objets métier se fait ailleurs (service).
 * Exemple : CommonFetcher.getAll("personne", "nom" + OrderOptions.ORDER_DESC)
 */
public class CommonFetcher {

    private static final Jdbi JDBI = Jdbi.create(ConnectionProvider::getConnection);

    /** @param order contenu du ORDER BY (ex. "nom DESC"), ou null. Jamais une saisie utilisateur. */
    public static List<Map<String, Object>> getAll(String table, String order) {
        return query("SELECT * FROM " + table + orderBy(order));
    }

    /** @return la ligne d'id donné, ou null si elle n'existe pas. */
    public static Map<String, Object> getById(String table, int id) {
        return query("SELECT * FROM " + table + " WHERE id = ?", id)
                .stream().findFirst().orElse(null);
    }

    private static String orderBy(String order) {
        return (order == null || order.isBlank()) ? "" : " ORDER BY " + order;
    }

    private static List<Map<String, Object>> query(String sql, Object... params) {
        return JDBI.withHandle(h -> h.select(sql, params).mapToMap().list());
    }
}
