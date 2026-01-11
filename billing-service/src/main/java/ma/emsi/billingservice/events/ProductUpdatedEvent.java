package ma.emsi.billingservice.events;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public record ProductUpdatedEvent(
    String productId,
    String name,
    double price,
    int quantity,
    String eventType
) {}

