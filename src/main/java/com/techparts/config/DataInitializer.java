package com.techparts.config;

import com.techparts.entity.*;
import com.techparts.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.util.List;

/**
 * Seeds the MongoDB database with demo data on startup if the products collection
 * is empty. MongoDB auto-generates ObjectId strings for all document _id fields.
 *
 * Uses CommandLineRunner so it runs after the application context is fully
 * initialised (including Spring Security, repositories, etc.).
 *
 * Note: @Transactional is not needed here because each save() call is a
 * single-document atomic operation in MongoDB.
 */
@Component
@RequiredArgsConstructor
@Slf4j
public class DataInitializer implements CommandLineRunner {

    private final UserRepository userRepository;
    private final CategoryRepository categoryRepository;
    private final ProductRepository productRepository;
    private final PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) {
        if (userRepository.count() > 0 && productRepository.count() > 0) {
            log.info("Database already seeded — skipping DataInitializer.");
            return;
        }
        // Clean any partial seed before re-seeding (e.g. users exist but no products)
        userRepository.deleteAll();
        categoryRepository.deleteAll();
        productRepository.deleteAll();

        log.info("Seeding MongoDB database with demo data...");
        seedUsers();
        List<Category> categories = seedCategories();
        seedProducts(categories);
        log.info("MongoDB seeding complete.");
    }

    // ── Users ────────────────────────────────────────────────────────────────

    private void seedUsers() {
        userRepository.saveAll(List.of(
            User.builder()
                .firstName("Admin").lastName("TechParts")
                .email("admin@techparts.tn")
                .password(passwordEncoder.encode("admin123"))
                .role(Role.ADMIN)
                .phone("+216 71 000 000")
                .address("1 Avenue Habib Bourguiba, Tunis, 1001, Tunisie")
                .build(),

            User.builder()
                .firstName("Mohamed").lastName("Ben Salah")
                .email("mohamed.bensalah@email.com")
                .password(passwordEncoder.encode("customer123"))
                .role(Role.CUSTOMER)
                .phone("+216 55 123 456")
                .address("12 Rue de Carthage, Tunis, 1002, Tunisie")
                .build()
        ));
    }

    // ── Categories ───────────────────────────────────────────────────────────

    private List<Category> seedCategories() {
        return categoryRepository.saveAll(List.of(
            Category.builder().name("CPUs")
                .description("Processors for desktops and workstations from Intel and AMD.")
                .imageUrl("https://placehold.co/400x300/1a1a2e/ffffff?text=CPUs").build(),

            Category.builder().name("GPUs")
                .description("Dedicated graphics cards for gaming, content creation, and AI workloads.")
                .imageUrl("https://placehold.co/400x300/16213e/ffffff?text=GPUs").build(),

            Category.builder().name("Motherboards")
                .description("ATX, mATX, and ITX motherboards for every platform.")
                .imageUrl("https://placehold.co/400x300/0f3460/ffffff?text=Motherboards").build(),

            Category.builder().name("RAM")
                .description("DDR4 and DDR5 memory kits for desktops and laptops.")
                .imageUrl("https://placehold.co/400x300/533483/ffffff?text=RAM").build(),

            Category.builder().name("Storage")
                .description("NVMe SSDs, SATA SSDs, and HDDs for every budget.")
                .imageUrl("https://placehold.co/400x300/e94560/ffffff?text=Storage").build(),

            Category.builder().name("Power Supplies")
                .description("80+ certified power supplies from 550W to 1600W.")
                .imageUrl("https://placehold.co/400x300/2b2d42/ffffff?text=PSUs").build(),

            Category.builder().name("Cases")
                .description("Full-tower, mid-tower, and mini-ITX PC cases.")
                .imageUrl("https://placehold.co/400x300/8d99ae/1a1a2e?text=Cases").build(),

            Category.builder().name("Peripherals")
                .description("Keyboards, mice, headsets, and monitors.")
                .imageUrl("https://placehold.co/400x300/ef233c/ffffff?text=Peripherals").build()
        ));
    }

    // ── Products ─────────────────────────────────────────────────────────────

    private void seedProducts(List<Category> cats) {
        Category cpus         = cats.get(0);
        Category gpus         = cats.get(1);
        Category motherboards = cats.get(2);
        Category ram          = cats.get(3);
        Category storage      = cats.get(4);
        Category psus         = cats.get(5);
        Category cases        = cats.get(6);
        Category peripherals  = cats.get(7);

        productRepository.saveAll(List.of(

            // ── CPUs ──────────────────────────────────────────────────────────
            Product.builder()
                .name("Intel Core i9-13900K").brand("Intel").model("BX8071513900K")
                .description("24-core (8P+16E) flagship desktop processor. 5.8 GHz max boost. Compatible with LGA1700 Z790/Z690 motherboards.")
                .price(new BigDecimal("589.99")).stockQuantity(45)
                .imageUrl("https://placehold.co/600x500/1a1a2e/ffffff?text=i9-13900K")
                .category(cpus).featured(true).build(),

            Product.builder()
                .name("AMD Ryzen 9 7950X").brand("AMD").model("100-100000514WOF")
                .description("16-core, 32-thread Zen 4 processor. Up to 5.7 GHz. AM5 socket.")
                .price(new BigDecimal("549.99")).stockQuantity(38)
                .imageUrl("https://placehold.co/600x500/ED1C24/ffffff?text=Ryzen+9+7950X")
                .category(cpus).featured(false).build(),

            Product.builder()
                .name("AMD Ryzen 5 7600X").brand("AMD").model("100-100000593WOF")
                .description("6-core, 12-thread mainstream processor. 4.7 GHz base / 5.3 GHz boost. Great price-to-performance ratio.")
                .price(new BigDecimal("249.99")).stockQuantity(90)
                .imageUrl("https://placehold.co/600x500/ED1C24/ffffff?text=Ryzen+5+7600X")
                .category(cpus).featured(false).build(),

            Product.builder()
                .name("Intel Core i5-13600K").brand("Intel").model("BX8071513600K")
                .description("14-core (6P+8E) mid-range powerhouse. 5.1 GHz max boost. Excellent gaming performance.")
                .price(new BigDecimal("319.99")).stockQuantity(65)
                .imageUrl("https://placehold.co/600x500/1a1a2e/ffffff?text=i5-13600K")
                .category(cpus).featured(false).build(),

            // ── GPUs ──────────────────────────────────────────────────────────
            Product.builder()
                .name("NVIDIA GeForce RTX 4090").brand("NVIDIA").model("ASIN-RTX4090-FE")
                .description("Flagship Ada Lovelace GPU with 24 GB GDDR6X. Unmatched 4K and 8K gaming performance.")
                .price(new BigDecimal("1599.99")).stockQuantity(12)
                .imageUrl("https://placehold.co/600x500/76b900/ffffff?text=RTX+4090")
                .category(gpus).featured(true).build(),

            Product.builder()
                .name("NVIDIA GeForce RTX 4070 Ti").brand("ASUS").model("ASUS-RTX4070TI-OC-12G")
                .description("ASUS ROG STRIX OC Edition. 12 GB GDDR6X. Triple-fan cooling, 2.7 GHz boost clock.")
                .price(new BigDecimal("799.99")).stockQuantity(28)
                .imageUrl("https://placehold.co/600x500/1a1a2e/00ff88?text=RTX+4070+Ti")
                .category(gpus).featured(true).build(),

            Product.builder()
                .name("AMD Radeon RX 7900 XTX").brand("AMD").model("21308-01-20G")
                .description("Flagship RDNA 3 GPU with 24 GB GDDR6. 355W TDP, excellent rasterisation performance.")
                .price(new BigDecimal("949.99")).stockQuantity(20)
                .imageUrl("https://placehold.co/600x500/ED1C24/ffffff?text=RX+7900+XTX")
                .category(gpus).featured(false).build(),

            Product.builder()
                .name("NVIDIA GeForce RTX 4060").brand("MSI").model("RTX-4060-GAMING-X-8G")
                .description("MSI Gaming X edition. 8 GB GDDR6. Ideal 1080p card with DLSS 3 support.")
                .price(new BigDecimal("299.99")).stockQuantity(75)
                .imageUrl("https://placehold.co/600x500/e94560/ffffff?text=RTX+4060")
                .category(gpus).featured(false).build(),

            // ── Motherboards ──────────────────────────────────────────────────
            Product.builder()
                .name("ASUS ROG Maximus Z790 Hero").brand("ASUS").model("ROG-MAXIMUS-Z790-HERO")
                .description("Z790 ATX flagship motherboard. DDR5, PCIe 5.0, Thunderbolt 4, Wi-Fi 6E. For Intel LGA1700.")
                .price(new BigDecimal("629.99")).stockQuantity(18)
                .imageUrl("https://placehold.co/600x500/1a1a2e/00ff88?text=ROG+Z790")
                .category(motherboards).featured(false).build(),

            Product.builder()
                .name("MSI MAG X670E Tomahawk WiFi").brand("MSI").model("MAG-X670E-TOMAHAWK-WIFI")
                .description("X670E ATX board for AMD AM5. DDR5, PCIe 5.0 M.2 slots, Wi-Fi 6E, USB 3.2 Gen 2x2.")
                .price(new BigDecimal("329.99")).stockQuantity(33)
                .imageUrl("https://placehold.co/600x500/e94560/ffffff?text=MSI+X670E")
                .category(motherboards).featured(false).build(),

            // ── RAM ───────────────────────────────────────────────────────────
            Product.builder()
                .name("Corsair Vengeance DDR5-6000 32GB").brand("Corsair").model("CMK32GX5M2B6000C30")
                .description("32 GB (2x16 GB) DDR5-6000 kit. CL30, 1.35V, Intel XMP 3.0 ready. Sleek black heatspreader.")
                .price(new BigDecimal("139.99")).stockQuantity(120)
                .imageUrl("https://placehold.co/600x500/0f3460/ffffff?text=Corsair+DDR5")
                .category(ram).featured(true).build(),

            Product.builder()
                .name("G.Skill Trident Z5 RGB DDR5-6400 64GB").brand("G.Skill").model("F5-6400J3239G32GX2-TZ5RS")
                .description("64 GB (2x32 GB) DDR5-6400 kit with RGB lighting. CL32. Intel XMP 3.0 and AMD EXPO profiles.")
                .price(new BigDecimal("229.99")).stockQuantity(55)
                .imageUrl("https://placehold.co/600x500/533483/ffffff?text=Trident+Z5")
                .category(ram).featured(false).build(),

            Product.builder()
                .name("Corsair Vengeance LPX DDR4-3200 16GB").brand("Corsair").model("CMK16GX4M2E3200C16")
                .description("16 GB (2x8 GB) DDR4-3200 kit. Low-profile black heatspreader. Intel XMP 2.0.")
                .price(new BigDecimal("44.99")).stockQuantity(150)
                .imageUrl("https://placehold.co/600x500/0f3460/ffffff?text=Vengeance+LPX")
                .category(ram).featured(false).build(),

            // ── Storage ───────────────────────────────────────────────────────
            Product.builder()
                .name("Samsung 980 Pro 2TB NVMe").brand("Samsung").model("MZ-V8P2T0B/AM")
                .description("PCIe 4.0 NVMe SSD. 7,000 MB/s sequential read. M.2 2280 form factor. 5-year warranty.")
                .price(new BigDecimal("179.99")).stockQuantity(88)
                .imageUrl("https://placehold.co/600x500/1428A0/ffffff?text=Samsung+980+Pro")
                .category(storage).featured(true).build(),

            Product.builder()
                .name("Seagate Barracuda 4TB HDD").brand("Seagate").model("ST4000DM004")
                .description("3.5\" desktop hard drive. 5400 RPM, 256 MB cache. Budget-friendly bulk storage.")
                .price(new BigDecimal("79.99")).stockQuantity(95)
                .imageUrl("https://placehold.co/600x500/2b2d42/ffffff?text=Barracuda+4TB")
                .category(storage).featured(false).build(),

            Product.builder()
                .name("WD Black SN850X 1TB NVMe").brand("WD").model("WDS100T2X0E")
                .description("PCIe 4.0 gaming SSD. 7,300 MB/s read. Optimised for PS5 and PC. 5-year warranty.")
                .price(new BigDecimal("119.99")).stockQuantity(72)
                .imageUrl("https://placehold.co/600x500/e94560/ffffff?text=SN850X+1TB")
                .category(storage).featured(false).build(),

            Product.builder()
                .name("Samsung 870 EVO 1TB SATA SSD").brand("Samsung").model("MZ-77E1T0B/AM")
                .description("2.5\" SATA SSD. 560 MB/s read, 530 MB/s write. Great upgrade for older systems.")
                .price(new BigDecimal("89.99")).stockQuantity(110)
                .imageUrl("https://placehold.co/600x500/1428A0/ffffff?text=870+EVO+1TB")
                .category(storage).featured(false).build(),

            // ── Power Supplies ────────────────────────────────────────────────
            Product.builder()
                .name("Corsair RM1000x 1000W 80+ Gold").brand("Corsair").model("CP-9020201-NA")
                .description("Fully modular 1000W PSU. 80+ Gold certified. Zero RPM fan mode. 10-year warranty.")
                .price(new BigDecimal("189.99")).stockQuantity(42)
                .imageUrl("https://placehold.co/600x500/2b2d42/ffffff?text=RM1000x")
                .category(psus).featured(false).build(),

            Product.builder()
                .name("Seasonic Focus GX-850 850W 80+ Gold").brand("Seasonic").model("SSR-850FX")
                .description("Fully modular 850W PSU. 80+ Gold, hybrid fan control, 10-year warranty.")
                .price(new BigDecimal("139.99")).stockQuantity(60)
                .imageUrl("https://placehold.co/600x500/533483/ffffff?text=Seasonic+850W")
                .category(psus).featured(false).build(),

            Product.builder()
                .name("be quiet! Dark Power 13 1000W 80+ Titanium").brand("be quiet!").model("BN311")
                .description("1000W titanium-rated PSU. Overclocking key included. Whisper-quiet operation.")
                .price(new BigDecimal("299.99")).stockQuantity(22)
                .imageUrl("https://placehold.co/600x500/0f3460/ffffff?text=Dark+Power+13")
                .category(psus).featured(false).build(),

            // ── Cases ─────────────────────────────────────────────────────────
            Product.builder()
                .name("Lian Li O11 Dynamic EVO").brand("Lian Li").model("O11DEW-X")
                .description("Mid-tower ATX case with dual-chamber design. Full panoramic tempered glass. Supports 420mm radiators.")
                .price(new BigDecimal("189.99")).stockQuantity(30)
                .imageUrl("https://placehold.co/600x500/8d99ae/1a1a2e?text=O11+Dynamic")
                .category(cases).featured(true).build(),

            Product.builder()
                .name("Fractal Design Meshify 2 XL").brand("Fractal Design").model("FD-C-MES2X-01")
                .description("Full-tower ATX case. High-airflow mesh front panel. 420mm radiator support. USB-C front panel.")
                .price(new BigDecimal("219.99")).stockQuantity(25)
                .imageUrl("https://placehold.co/600x500/8d99ae/1a1a2e?text=Meshify+2+XL")
                .category(cases).featured(false).build(),

            Product.builder()
                .name("NZXT H7 Flow").brand("NZXT").model("CC-H71FB-01")
                .description("Mid-tower ATX case with perforated mesh for maximum airflow. Clean cable management design.")
                .price(new BigDecimal("149.99")).stockQuantity(40)
                .imageUrl("https://placehold.co/600x500/2b2d42/ffffff?text=NZXT+H7")
                .category(cases).featured(false).build(),

            // ── Peripherals ───────────────────────────────────────────────────
            Product.builder()
                .name("Logitech G Pro X Superlight 2").brand("Logitech").model("910-006549")
                .description("Ultra-lightweight wireless gaming mouse. 60g weight, HERO 2 25K sensor, 95-hour battery life.")
                .price(new BigDecimal("159.99")).stockQuantity(85)
                .imageUrl("https://placehold.co/600x500/ef233c/ffffff?text=G+Pro+X+SL2")
                .category(peripherals).featured(false).build(),

            Product.builder()
                .name("Noctua NH-D15 CPU Cooler").brand("Noctua").model("NH-D15")
                .description("Dual-tower air cooler. Two NF-A15 fans, 250W TDP. Compatible with LGA1700, AM5, and more.")
                .price(new BigDecimal("99.99")).stockQuantity(68)
                .imageUrl("https://placehold.co/600x500/D08B49/ffffff?text=NH-D15")
                .category(peripherals).featured(false).build(),

            Product.builder()
                .name("Corsair K70 RGB Pro Mechanical Keyboard").brand("Corsair").model("CH-9109411-NA")
                .description("Full-size mechanical keyboard with Cherry MX Red switches. Per-key RGB, aluminium frame, USB passthrough.")
                .price(new BigDecimal("139.99")).stockQuantity(55)
                .imageUrl("https://placehold.co/600x500/0f3460/ffffff?text=K70+RGB")
                .category(peripherals).featured(false).build(),

            Product.builder()
                .name("ASUS ROG Swift 27\" 4K 144Hz Monitor").brand("ASUS").model("PG27UQ")
                .description("27\" IPS 4K (3840x2160) display. 144Hz, 1ms, G-Sync Ultimate, HDR1000.")
                .price(new BigDecimal("799.99")).stockQuantity(18)
                .imageUrl("https://placehold.co/600x500/1a1a2e/00ff88?text=ROG+Swift+4K")
                .category(peripherals).featured(false).build(),

            Product.builder()
                .name("SteelSeries Arctis Nova Pro Wireless").brand("SteelSeries").model("61520")
                .description("Wireless gaming headset with active noise cancellation. Dual wireless (2.4GHz + Bluetooth), 44-hour battery.")
                .price(new BigDecimal("349.99")).stockQuantity(35)
                .imageUrl("https://placehold.co/600x500/ef233c/ffffff?text=Arctis+Nova+Pro")
                .category(peripherals).featured(false).build()
        ));
    }
}
