package ma.emsi.billingservice.kafka;

import ma.emsi.billingservice.events.CustomerCreatedEvent;
import ma.emsi.billingservice.events.ProductUpdatedEvent;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Component;

import java.util.function.Consumer;

@Component
@ConditionalOnProperty(name = "spring.cloud.stream.kafka.binder.brokers", matchIfMissing = false)
public class BillEventConsumer {

    @Bean
    public Consumer<CustomerCreatedEvent> customerCreatedConsumer() {
        return event -> {
            System.out.println("Billing Service received CustomerCreatedEvent: " + event);
            // Logique métier : par exemple, créer un profil de facturation pour le nouveau client
            // ou mettre à jour le cache local
        };
    }

    @Bean
    public Consumer<ProductUpdatedEvent> productUpdatedConsumer() {
        return event -> {
            System.out.println("Billing Service received ProductUpdatedEvent: " + event);
            // Logique métier : par exemple, mettre à jour les prix dans les factures en attente
            // ou invalider le cache des produits
        };
    }
}

