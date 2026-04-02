-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 11, 2025 at 06:27 AM
-- Server version: 8.0.31
-- PHP Version: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `recommender_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text,
  `price` decimal(10,2) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category`, `description`, `price`, `rating`, `image_url`) VALUES
(1, 'iPhone 15 Pro', 'Electronics', 'Apple smartphone with A17 Pro chip, 6.1-inch OLED display, and titanium frame.', '1299.00', 4.9, 'https://example.com/iphone15pro.jpg'),
(2, 'Samsung Galaxy S24', 'Electronics', 'Flagship Android phone with AI-powered camera and dynamic AMOLED display.', '1099.00', 4.8, 'https://example.com/galaxys24.jpg'),
(3, 'Sony WH-1000XM5 Headphones', 'Electronics', 'Noise-cancelling wireless headphones with premium sound and long battery life.', '399.00', 4.7, 'https://example.com/sonywh1000xm5.jpg'),
(4, 'Dell XPS 15 Laptop', 'Computers', 'High-performance laptop with Intel i9 processor and 4K OLED display.', '1899.00', 4.6, 'https://example.com/dellxps15.jpg'),
(5, 'Asus ROG Strix Laptop', 'Computers', 'Gaming laptop with NVIDIA RTX 4070 GPU and 240Hz display.', '1799.00', 4.7, 'https://example.com/asusrogstrix.jpg'),
(6, 'HP LaserJet Printer', 'Computers', 'Fast laser printer ideal for office and home printing needs.', '249.00', 4.4, 'https://example.com/hplaserjet.jpg'),
(7, 'Nike Air Max 270', 'Fashion', 'Stylish running shoes with Air cushioning and modern design.', '159.00', 4.5, 'https://example.com/nikeairmax270.jpg'),
(8, 'Adidas Ultraboost', 'Fashion', 'High-performance running shoes with Primeknit upper and Boost midsole.', '179.00', 4.6, 'https://example.com/adidasultraboost.jpg'),
(9, 'Levi’s 511 Jeans', 'Fashion', 'Slim-fit stretch jeans designed for comfort and durability.', '69.00', 4.4, 'https://example.com/levis511.jpg'),
(10, 'Puma Sports T-Shirt', 'Fashion', 'Breathable activewear made with moisture-wicking fabric.', '39.00', 4.2, 'https://example.com/pumatshirt.jpg'),
(11, 'Apple Watch Series 9', 'Electronics', 'Smartwatch with health tracking, GPS, and heart rate monitoring.', '499.00', 4.8, 'https://example.com/applewatch9.jpg'),
(12, 'Amazon Echo Dot (5th Gen)', 'Smart Home', 'Smart speaker with Alexa voice assistant and improved bass.', '59.00', 4.7, 'https://example.com/echodot5.jpg'),
(13, 'Google Nest Hub', 'Smart Home', 'Smart display for controlling home devices and viewing media.', '129.00', 4.5, 'https://example.com/googlenesthub.jpg'),
(14, 'Philips Hue Smart Bulb', 'Smart Home', 'Smart LED bulb with 16M colors and app control.', '29.00', 4.6, 'https://example.com/philipshue.jpg'),
(15, 'Instant Pot Duo 7-in-1', 'Home Appliances', 'Multi-use pressure cooker, slow cooker, and steamer.', '119.00', 4.8, 'https://example.com/instantpot.jpg'),
(16, 'Dyson V15 Vacuum Cleaner', 'Home Appliances', 'Cordless vacuum with laser dust detection and HEPA filtration.', '749.00', 4.9, 'https://example.com/dysonv15.jpg'),
(17, 'Samsung 55\" 4K Smart TV', 'Electronics', 'Ultra HD television with HDR and built-in streaming apps.', '899.00', 4.6, 'https://example.com/samsungtv.jpg'),
(18, 'LG OLED CX 65\"', 'Electronics', 'Premium OLED TV with deep blacks and vibrant colors.', '1999.00', 4.9, 'https://example.com/lgoledcx.jpg'),
(19, 'Sony PlayStation 5', 'Gaming', 'Next-gen gaming console with ultra-fast SSD and 4K graphics.', '499.00', 4.9, 'https://example.com/ps5.jpg'),
(20, 'Xbox Series X', 'Gaming', 'Powerful gaming console with ray tracing and fast load times.', '499.00', 4.8, 'https://example.com/xboxseriesx.jpg'),
(21, 'Nintendo Switch OLED', 'Gaming', 'Hybrid console with vibrant OLED display and handheld mode.', '349.00', 4.7, 'https://example.com/switcholed.jpg'),
(22, 'Canon EOS R8', 'Cameras', 'Full-frame mirrorless camera for professional photography.', '1599.00', 4.8, 'https://example.com/canonr8.jpg'),
(23, 'GoPro Hero 12', 'Cameras', 'Action camera with 5.3K recording and stabilization.', '499.00', 4.7, 'https://example.com/gopro12.jpg'),
(24, 'KitchenAid Mixer', 'Home Appliances', 'Stand mixer for baking and kitchen tasks with multiple attachments.', '399.00', 4.9, 'https://example.com/kitchenaid.jpg'),
(25, 'Philips Hair Dryer', 'Beauty', 'Powerful and lightweight dryer with ionic technology.', '69.00', 4.3, 'https://example.com/philipsdryer.jpg'),
(26, 'Maybelline Mascara', 'Beauty', 'Waterproof mascara for long and voluminous lashes.', '12.99', 4.4, 'https://example.com/maybellinemascara.jpg'),
(27, 'L’Oreal Face Cream', 'Beauty', 'Hydrating and anti-aging cream suitable for all skin types.', '24.99', 4.5, 'https://example.com/lorealcream.jpg'),
(28, 'Colgate Electric Toothbrush', 'Health', 'Rechargeable toothbrush with sonic cleaning technology.', '59.00', 4.6, 'https://example.com/colgatebrush.jpg'),
(29, 'Fitbit Charge 6', 'Wearables', 'Fitness tracker with heart rate, sleep tracking, and SpO2 monitoring.', '149.00', 4.5, 'https://example.com/fitbitcharge6.jpg'),
(30, 'Garmin Forerunner 255', 'Wearables', 'GPS running watch with performance metrics and smart notifications.', '299.00', 4.7, 'https://example.com/garmin255.jpg'),
(31, 'Apple MacBook Air M3', 'Computers', 'Lightweight laptop with Apple Silicon and long battery life.', '1299.00', 4.9, 'https://example.com/macbookairm3.jpg'),
(32, 'Lenovo ThinkPad X1 Carbon', 'Computers', 'Business ultrabook with Intel Core i7 and durable carbon-fiber chassis.', '1799.00', 4.7, 'https://example.com/thinkpadx1.jpg'),
(33, 'Acer Predator Monitor', 'Computers', 'Gaming monitor with 165Hz refresh rate and QHD resolution.', '499.00', 4.6, 'https://example.com/predatormonitor.jpg'),
(34, 'Razer Gaming Mouse', 'Gaming Accessories', 'Ergonomic RGB gaming mouse with high-precision optical sensor.', '79.00', 4.5, 'https://example.com/razermouse.jpg'),
(35, 'Logitech G Pro Keyboard', 'Gaming Accessories', 'Mechanical keyboard with customizable lighting and fast switches.', '129.00', 4.6, 'https://example.com/logitechkeyboard.jpg'),
(36, 'Corsair Headset', 'Gaming Accessories', 'Surround-sound gaming headset with noise-cancelling mic.', '99.00', 4.5, 'https://example.com/corsairheadset.jpg'),
(37, 'Samsung Galaxy Watch 6', 'Wearables', 'Smartwatch with AMOLED screen and fitness tracking features.', '349.00', 4.8, 'https://example.com/galaxywatch6.jpg'),
(38, 'OnePlus Buds Pro 2', 'Electronics', 'True wireless earbuds with ANC and long battery life.', '149.00', 4.5, 'https://example.com/oneplusbuds2.jpg'),
(39, 'Bose SoundLink Speaker', 'Electronics', 'Portable Bluetooth speaker with deep bass and water resistance.', '199.00', 4.7, 'https://example.com/bosesoundlink.jpg'),
(40, 'Mi Power Bank 20000mAh', 'Accessories', 'Fast-charging power bank with dual USB output.', '39.00', 4.4, 'https://example.com/mipowerbank.jpg'),
(41, 'SanDisk 1TB SSD', 'Storage', 'External solid-state drive with high-speed USB-C connectivity.', '149.00', 4.7, 'https://example.com/sandiskssd.jpg'),
(42, 'Seagate 4TB HDD', 'Storage', 'External hard drive for backup and media storage.', '119.00', 4.6, 'https://example.com/seagatehdd.jpg'),
(43, 'TP-Link WiFi Router', 'Networking', 'High-speed dual-band router with MU-MIMO support.', '79.00', 4.5, 'https://example.com/tplinkrouter.jpg'),
(44, 'Netgear Mesh System', 'Networking', 'Whole-home mesh Wi-Fi system with easy setup.', '299.00', 4.6, 'https://example.com/netgearmesh.jpg'),
(45, 'Anker USB-C Hub', 'Accessories', 'Multi-port adapter with HDMI, USB, and SD card slots.', '59.00', 4.6, 'https://example.com/ankerhub.jpg'),
(46, 'Ugreen HDMI Cable', 'Accessories', 'High-speed HDMI 2.1 cable supporting 8K resolution.', '19.00', 4.8, 'https://example.com/ugreencable.jpg'),
(47, 'Samsung Galaxy Tab S9', 'Tablets', 'Android tablet with AMOLED display and S-Pen support.', '899.00', 4.8, 'https://example.com/galaxytabs9.jpg'),
(48, 'Apple iPad Pro M3', 'Tablets', 'High-performance tablet with Liquid Retina XDR display.', '1299.00', 4.9, 'https://example.com/ipadprom3.jpg'),
(49, 'Fire TV Stick 4K', 'Entertainment', 'Streaming device with Alexa remote and Dolby Vision.', '49.00', 4.6, 'https://example.com/firetvstick.jpg'),
(50, 'Chromecast 4K', 'Entertainment', 'Google streaming device with voice control and HDR10.', '59.00', 4.5, 'https://example.com/chromecast4k.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

DROP TABLE IF EXISTS `ratings`;
CREATE TABLE IF NOT EXISTS `ratings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userid` int DEFAULT NULL,
  `productid` int DEFAULT NULL,
  `rating` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ratings`
--

INSERT INTO `ratings` (`id`, `userid`, `productid`, `rating`) VALUES
(1, 1, 1, 5),
(2, 1, 2, 3),
(3, 2, 2, 4),
(4, 2, 3, 5),
(5, 3, 4, 4),
(6, 3, 5, 5);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
