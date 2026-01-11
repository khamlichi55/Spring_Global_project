package ma.emsi.inventoryservice;

import ma.emsi.inventoryservice.entities.Product;
import ma.emsi.inventoryservice.kafka.ProductEventProducer;
import ma.emsi.inventoryservice.repository.ProductRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

import java.util.UUID;

@SpringBootApplication
public class InventoryServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(InventoryServiceApplication.class, args);
    }

    @Bean
    CommandLineRunner commandLineRunner(ProductRepository productRepository, ProductEventProducer productEventProducer) {
        return args -> {
            Product product1 = productRepository.save(Product.builder()
                            .id(UUID.randomUUID().toString())
                            .name("Computer")
                            .price(1000.0)
                            .quantity(10)
                    .build());
            productEventProducer.publishProductUpdatedEvent(product1, "CREATED");
            
            Product product2 = productRepository.save(Product.builder()
                    .id(UUID.randomUUID().toString())
                    .name("Printer")
                    .price(200.0)
                    .quantity(11)
                    .build());
            productEventProducer.publishProductUpdatedEvent(product2, "CREATED");
            
            Product product3 = productRepository.save(Product.builder()
                    .id(UUID.randomUUID().toString())
                    .name("Smartphone")
                    .price(500.0)
                    .quantity(12)
                    .build());
            productEventProducer.publishProductUpdatedEvent(product3, "CREATED");
            
            productRepository.findAll().forEach(System.out::println);
        };
    }

}
