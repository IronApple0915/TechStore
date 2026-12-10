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

import core.DB;
import java.sql.*;
import java.util.*;

/**
 * Data Access Object for the Derby "product" table (Create, Read, Update, Delete).
 * All SQL uses PreparedStatement parameters to prevent SQL injection.
 */
public class ProductsDAO implements DAO<Products> {

    private static final String TABLE = "product";

    private Products read(ResultSet rs) throws SQLException {
        return new Products(
                rs.getInt("product_id"),
                rs.getString("product_name"),
                rs.getString("product_description"),
                rs.getString("product_color"),
                rs.getString("product_size"),
                rs.getBigDecimal("product_price"));
    }

    /** READ one product by its id. */
    @Override
    public Optional<Products> get(int id) {
        String sql = "SELECT * FROM " + TABLE + " WHERE product_id = ?";
        try (Connection c = DB.getInstance().connect(); PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? Optional.of(read(rs)) : Optional.empty();
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Database read failed", e);
        }
    }

    /** READ all products. */
    @Override
    public List<Products> getAll() {
        List<Products> result = new ArrayList<>();
        String sql = "SELECT * FROM " + TABLE + " ORDER BY product_id";
        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) result.add(read(rs));
            return result;
        } catch (SQLException e) {
            throw new IllegalStateException("Database read failed", e);
        }
    }

    /** READ products whose name, description or color contains the text (case-insensitive). */
    public List<Products> search(String text) {
        if (text == null || text.isBlank()) return getAll();
        List<Products> result = new ArrayList<>();
        String sql = "SELECT * FROM " + TABLE + " WHERE LOWER(product_name) LIKE ? OR LOWER(product_description) LIKE ?"
                + " OR LOWER(product_color) LIKE ? ORDER BY product_id";
        String like = "%" + text.trim().toLowerCase(Locale.ROOT) + "%";
        try (Connection c = DB.getInstance().connect(); PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setString(1, like);
            stmt.setString(2, like);
            stmt.setString(3, like);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) result.add(read(rs));
            }
            return result;
        } catch (SQLException e) {
            throw new IllegalStateException("Database read failed", e);
        }
    }

    /** CREATE a product. The generated product_id is written back into the object. */
    @Override
    public void insert(Products p) {
        String sql = "INSERT INTO " + TABLE + " (product_name, product_description, product_color, product_size, product_price)"
                + " VALUES (?, ?, ?, ?, ?)";
        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, p.getProductName());
            stmt.setString(2, p.getProductDescription());
            stmt.setString(3, p.getProductColor());
            stmt.setString(4, p.getProductSize());
            stmt.setBigDecimal(5, p.getProductPrice());
            stmt.executeUpdate();
            try (ResultSet keys = stmt.getGeneratedKeys()) {
                if (keys.next()) p.setProductId(keys.getInt(1));
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Database insert failed", e);
        }
    }

    /** UPDATE every column of an existing product. */
    @Override
    public void update(Products p) {
        String sql = "UPDATE " + TABLE + " SET product_name=?, product_description=?, product_color=?, product_size=?, product_price=?"
                + " WHERE product_id=?";
        try (Connection c = DB.getInstance().connect(); PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setString(1, p.getProductName());
            stmt.setString(2, p.getProductDescription());
            stmt.setString(3, p.getProductColor());
            stmt.setString(4, p.getProductSize());
            stmt.setBigDecimal(5, p.getProductPrice());
            stmt.setInt(6, p.getProductId());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database update failed", e);
        }
    }

    /** DELETE a product by its id. */
    @Override
    public void delete(Products p) {
        String sql = "DELETE FROM " + TABLE + " WHERE product_id=?";
        try (Connection c = DB.getInstance().connect(); PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setInt(1, p.getProductId());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database delete failed", e);
        }
    }

    @Override
    public List<String> getColumnNames() {
        return Arrays.asList("product_id", "product_name", "product_description",
                "product_color", "product_size", "product_price");
    }
}
