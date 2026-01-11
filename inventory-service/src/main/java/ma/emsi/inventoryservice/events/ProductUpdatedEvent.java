package ma.emsi.inventoryservice.events;

public record ProductUpdatedEvent(
    String productId,
    String name,
    double price,
    int quantity,
    String eventType // CREATED, UPDATED, DELETED
) {}

