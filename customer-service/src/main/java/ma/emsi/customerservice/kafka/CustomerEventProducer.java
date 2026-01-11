package ma.emsi.customerservice.kafka;

import ma.emsi.customerservice.entities.Customer;
import ma.emsi.customerservice.events.CustomerCreatedEvent;
import org.springframework.cloud.stream.function.StreamBridge;
import org.springframework.stereotype.Component;

@Component
public class CustomerEventProducer {
    private final StreamBridge streamBridge;

    public CustomerEventProducer(StreamBridge streamBridge) {
        this.streamBridge = streamBridge;
    }

    public void publishCustomerCreatedEvent(Customer customer) {
        try {
            CustomerCreatedEvent event = new CustomerCreatedEvent(
                    customer.getId(),
                    customer.getName(),
                    customer.getEmail()
            );

            boolean sent = streamBridge.send("customerCreatedProducer-out-0", event);
            if (sent) {
                System.out.println("CustomerCreatedEvent published: " + event);
            } else {
                System.out.println("Warning: CustomerCreatedEvent could not be sent (Kafka might not be available)");
            }
        } catch (Exception e) {
            System.out.println("Warning: Failed to publish CustomerCreatedEvent - " + e.getMessage());
        }
    }
}

