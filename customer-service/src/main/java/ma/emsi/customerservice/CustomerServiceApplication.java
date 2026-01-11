package ma.emsi.customerservice;

import ma.emsi.customerservice.config.CustomerConfigParams;
import ma.emsi.customerservice.entities.Customer;
import ma.emsi.customerservice.kafka.CustomerEventProducer;
import ma.emsi.customerservice.repository.CustomerRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
@EnableConfigurationProperties(CustomerConfigParams.class)
public class CustomerServiceApplication {

	public static void main(String[] args) {
		SpringApplication.run(CustomerServiceApplication.class, args);
	}

	@Bean
	CommandLineRunner commandLineRunner(CustomerRepository customerRepository, CustomerEventProducer customerEventProducer) {
		return args -> {
			Customer customer1 = customerRepository.save(Customer.builder()
							.name("Hajar").email("hajar@gmail.com")
					.build());
			customerEventProducer.publishCustomerCreatedEvent(customer1);
			
			Customer customer2 = customerRepository.save(Customer.builder()
					.name("Mehdi").email("mehdi@gmail.com")
					.build());
			customerEventProducer.publishCustomerCreatedEvent(customer2);
			
			Customer customer3 = customerRepository.save(Customer.builder()
					.name("Hind").email("hind@gmail.com")
					.build());
			customerEventProducer.publishCustomerCreatedEvent(customer3);
			
			customerRepository.findAll().forEach(customer -> {
				System.out.println("---------------");
				System.out.println(customer.getId());
				System.out.println(customer.getEmail());
				System.out.println(customer.getName());
			});
		};
	}

}
