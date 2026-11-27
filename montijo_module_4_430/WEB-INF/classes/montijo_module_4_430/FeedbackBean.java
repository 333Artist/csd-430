package montijo_module_4_430;



import java.io.Serializable;

/**
 * JavaBean representing customer feedback data.
 * Implements Serializable to allow state saving and use with JSP useBean actions.
 */
public class FeedbackBean implements Serializable {
    private static final long serialVersionUID = 1L;

    // Private fields corresponding to the 5 input fields
    private String customerName;
    private String customerEmail;
    private String favoriteItem;
    private String satisfactionRating;
    private String comments;

    // Default No-Arg Constructor (Required for JavaBeans)
    public FeedbackBean() {
        this.customerName = "N/A";
        this.customerEmail = "N/A";
        this.favoriteItem = "N/A";
        this.satisfactionRating = "N/A";
        this.comments = "No additional comments provided.";
    }

    // Getters and Setters
    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        if (customerName != null && !customerName.trim().isEmpty()) {
            this.customerName = customerName;
        }
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public void setCustomerEmail(String customerEmail) {
        if (customerEmail != null && !customerEmail.trim().isEmpty()) {
            this.customerEmail = customerEmail;
        }
    }

    public String getFavoriteItem() {
        return favoriteItem;
    }

    public void setFavoriteItem(String favoriteItem) {
        if (favoriteItem != null && !favoriteItem.trim().isEmpty()) {
            this.favoriteItem = favoriteItem;
        }
    }

    public String getSatisfactionRating() {
        return satisfactionRating;
    }

    public void setSatisfactionRating(String satisfactionRating) {
        if (satisfactionRating != null && !satisfactionRating.trim().isEmpty()) {
            this.satisfactionRating = satisfactionRating;
        }
    }

    public String getComments() {
        return comments;
    }

    public void setComments(String comments) {
        if (comments != null && !comments.trim().isEmpty()) {
            this.comments = comments;
        }
    }
}