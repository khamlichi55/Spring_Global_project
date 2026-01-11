package ma.emsi.billingservice.events;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public record CustomerCreatedEvent(
    Long customerId,
    String name,
    String email
) {}

