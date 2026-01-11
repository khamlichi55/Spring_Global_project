package ma.emsi.billingservice.kafka;

import ma.emsi.billingservice.entities.Bill;
import ma.emsi.billingservice.events.BillCreatedEvent;
import org.springframework.cloud.stream.function.StreamBridge;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class BillEventProducer {
    private final StreamBridge streamBridge;

    public BillEventProducer(StreamBridge streamBridge) {
        this.streamBridge = streamBridge;
    }

    public void publishBillCreatedEvent(Bill bill) {
        try {
            List<BillCreatedEvent.ProductItemEvent> productItemEvents = bill.getProductItems().stream()
                    .map(item -> new BillCreatedEvent.ProductItemEvent(
                            item.getProductId(),
                            item.getQuantity(),
                            item.getUnitPrice(),
                            item.getAmount()
                    ))
                    .toList();

            BillCreatedEvent event = new BillCreatedEvent(
                    bill.getId(),
                    bill.getCustomerId(),
                    bill.getBillingDate(),
                    productItemEvents,
                    bill.getTotal()
            );

            boolean sent = streamBridge.send("billCreatedProducer-out-0", event);
            if (sent) {
                System.out.println("BillCreatedEvent published: " + event);
            } else {
                System.out.println("Warning: BillCreatedEvent could not be sent (Kafka might not be available)");
            }
        } catch (Exception e) {
            System.out.println("Warning: Failed to publish BillCreatedEvent - " + e.getMessage());
        }
    }
}

