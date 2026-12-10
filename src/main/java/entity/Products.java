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

import java.math.BigDecimal;

/**
 * Entity that maps one row of the Derby "product" table.
 *
 *   product_id | product_name | product_description | product_color | product_size | product_price
 *
 * Getter names follow JavaBean rules so JSP EL can read them, e.g. ${p.productName}.
 */
public class Products {

    private int productId;
    private String productName;
    private String productDescription;
    private String productColor;
    private String productSize;
    private BigDecimal productPrice;

    public Products() {
    }

    public Products(int productId, String productName, String productDescription,
                    String productColor, String productSize, BigDecimal productPrice) {
        this.productId = productId;
        this.productName = productName;
        this.productDescription = productDescription;
        this.productColor = productColor;
        this.productSize = productSize;
        this.productPrice = productPrice;
    }

    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }

    public String getProductDescription() { return productDescription; }
    public void setProductDescription(String productDescription) { this.productDescription = productDescription; }

    public String getProductColor() { return productColor; }
    public void setProductColor(String productColor) { this.productColor = productColor; }

    public String getProductSize() { return productSize; }
    public void setProductSize(String productSize) { this.productSize = productSize; }

    public BigDecimal getProductPrice() { return productPrice; }
    public void setProductPrice(BigDecimal productPrice) { this.productPrice = productPrice; }

    @Override
    public String toString() {
        return "Products{productId=" + productId + ", productName=" + productName
                + ", productDescription=" + productDescription + ", productColor=" + productColor
                + ", productSize=" + productSize + ", productPrice=" + productPrice + '}';
    }
}
