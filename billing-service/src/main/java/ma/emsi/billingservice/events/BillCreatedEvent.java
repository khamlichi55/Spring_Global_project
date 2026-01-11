package ma.emsi.billingservice.events;

import java.util.Date;
import java.util.List;

public record BillCreatedEvent(
    Long billId,
    Long customerId,
    Date billingDate,
    List<ProductItemEvent> productItems,
    Double total
) {
    public record ProductItemEvent(
        String productId,
        int quantity,
        double unitPrice,
        double amount
    ) {}
}