/**
 * Project: JavaTechStore
 * Purpose Details: A Mock Tech Store
 * Course: Java Programming
 * Author: Alex Beauchamp
 * Date Developed: 12/07/2026
 * Last Date Changed: 12/09/2026
 * Revision: 1.0
 */
package entity;
import java.util.List;
import java.util.Optional;

/**
 *
 * @author Gokhan
 * @param <T>
 */
public interface DAO<T> 
{
    //Optional is a container used to contain not-null objects.
    //https://www.tutorialspoint.com/java8/java8_optional_class.htm
    Optional<T> get(int id);
    List<T> getAll();
    void insert(T t);
    void update(T t);
    void delete(T t);
    List<String> getColumnNames();
}
