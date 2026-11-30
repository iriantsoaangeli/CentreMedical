package CentreMedical.database;

import java.util.List;

import org.jdbi.v3.core.Jdbi;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.mapper.reflect.ConstructorMapper;
import org.jdbi.v3.core.mapper.reflect.FieldMapper;

/**
 * Lecture générique d'une table, chaque ligne convertie en objet T (record ou classe).
 * Jdbi associe les colonnes aux champs (date_naissance -> dateNaissance).
 * Exemple : new CommonFetcher("personne").getAll("nom" + OrderOptions.ORDER_DESC, Personne.class)
 */
public class CommonFetcher {

    private static final Jdbi JDBI = Jdbi.create(ConnectionProvider::getConnection);

    private final String table;

    public CommonFetcher(String table) {
        this.table = table;
    }

    /** @param order contenu du ORDER BY (ex. "nom DESC"), ou null. Jamais une saisie utilisateur. */
    public <T> List<T> getAll(String order, Class<T> type) {
        return query("SELECT * FROM " + table + orderBy(order), type);
    }

    public <T> List<T> getById(String order, Class<T> type, int id) {
        return query("SELECT * FROM " + table + " WHERE id = ?" + orderBy(order), type, id);
    }

    private static String orderBy(String order) {
        return (order == null || order.isBlank()) ? "" : " ORDER BY " + order;
    }

    private static <T> List<T> query(String sql, Class<T> type, Object... params) {
        RowMapper<T> mapper = type.isRecord() ? ConstructorMapper.of(type) : FieldMapper.of(type);
        return JDBI.withHandle(h -> h.select(sql, params).map(mapper).list());
    }
}
