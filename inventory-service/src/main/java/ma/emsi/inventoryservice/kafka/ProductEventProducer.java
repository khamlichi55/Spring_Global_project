package ma.emsi.inventoryservice.kafka;

import ma.emsi.inventoryservice.entities.Product;
import ma.emsi.inventoryservice.events.ProductUpdatedEvent;
import org.springframework.cloud.stream.function.StreamBridge;
import org.springframework.stereotype.Component;

@Component
public class ProductEventProducer {
    private final StreamBridge streamBridge;

    public ProductEventProducer(StreamBridge streamBridge) {
        this.streamBridge = streamBridge;
    }

    public void publishProductUpdatedEvent(Product product, String eventType) {
        try {
            ProductUpdatedEvent event = new ProductUpdatedEvent(
                    product.getId(),
                    product.getName(),
                    product.getPrice(),
                    product.getQuantity(),
                    eventType
            );

            boolean sent = streamBridge.send("productUpdatedProducer-out-0", event);
            if (sent) {
                System.out.println("ProductUpdatedEvent published: " + event);
            } else {
                System.out.println("Warning: ProductUpdatedEvent could not be sent (Kafka might not be available)");
            }
        } catch (Exception e) {
            System.out.println("Warning: Failed to publish ProductUpdatedEvent - " + e.getMessage());
        }
    }
}

