package ma.emsi.customerservice.events;

public record CustomerCreatedEvent(
    Long customerId,
    String name,
    String email
) {}

