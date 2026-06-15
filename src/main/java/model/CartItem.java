package model;

public class CartItem {

    private int productId;

    private String productName;

    private String size;

    private double price;

    private int quantity;

    public CartItem() {
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(
            int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(
            String productName) {
        this.productName = productName;
    }

    public String getSize() {
        return size;
    }

    public void setSize(
            String size) {
        this.size = size;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(
            double price) {
        this.price = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(
            int quantity) {
        this.quantity = quantity;
    }

    public double getTotal() {

        return price * quantity;
    }
}