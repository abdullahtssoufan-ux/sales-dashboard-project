-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: sales_project
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary view structure for view `full_sales`
--

DROP TABLE IF EXISTS `full_sales`;
/*!50001 DROP VIEW IF EXISTS `full_sales`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `full_sales` AS SELECT 
 1 AS `order_id`,
 1 AS `order_date`,
 1 AS `customer_name`,
 1 AS `region`,
 1 AS `product_name`,
 1 AS `category`,
 1 AS `gross_sale`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `worst_by_product`
--

DROP TABLE IF EXISTS `worst_by_product`;
/*!50001 DROP VIEW IF EXISTS `worst_by_product`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `worst_by_product` AS SELECT 
 1 AS `product_name`,
 1 AS `avg_sale`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `sale_by_product`
--

DROP TABLE IF EXISTS `sale_by_product`;
/*!50001 DROP VIEW IF EXISTS `sale_by_product`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `sale_by_product` AS SELECT 
 1 AS `product_name`,
 1 AS `avg_sale`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `sales_dedup`
--

DROP TABLE IF EXISTS `sales_dedup`;
/*!50001 DROP VIEW IF EXISTS `sales_dedup`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `sales_dedup` AS SELECT 
 1 AS `order_id`,
 1 AS `order_date`,
 1 AS `customer_id`,
 1 AS `product_id`,
 1 AS `quantity`,
 1 AS `discount`,
 1 AS `sales_channel`,
 1 AS `last_updated`,
 1 AS `rn`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `sale_by_region`
--

DROP TABLE IF EXISTS `sale_by_region`;
/*!50001 DROP VIEW IF EXISTS `sale_by_region`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `sale_by_region` AS SELECT 
 1 AS `region`,
 1 AS `avg_sale`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `full_sales`
--

/*!50001 DROP VIEW IF EXISTS `full_sales`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `full_sales` AS select `o_r`.`order_id` AS `order_id`,`o_r`.`order_date` AS `order_date`,`c`.`customer_name` AS `customer_name`,`c`.`region` AS `region`,`p`.`product_name` AS `product_name`,`p`.`category` AS `category`,(`o_r`.`quantity` * `p`.`base_price`) AS `gross_sale` from ((`customers` `c` join `orders_clean` `o_r` on((`c`.`customer_id` = `o_r`.`customer_id`))) join `products (1)` `p` on((`o_r`.`product_id` = `p`.`product_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `worst_by_product`
--

/*!50001 DROP VIEW IF EXISTS `worst_by_product`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `worst_by_product` AS select `full_sales`.`product_name` AS `product_name`,round(avg(`full_sales`.`gross_sale`),0) AS `avg_sale` from `full_sales` group by `full_sales`.`product_name` order by `avg_sale` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `sale_by_product`
--

/*!50001 DROP VIEW IF EXISTS `sale_by_product`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `sale_by_product` AS select `full_sales`.`product_name` AS `product_name`,round(avg(`full_sales`.`gross_sale`),0) AS `avg_sale` from `full_sales` group by `full_sales`.`product_name` order by `avg_sale` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `sales_dedup`
--

/*!50001 DROP VIEW IF EXISTS `sales_dedup`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `sales_dedup` AS select `t`.`order_id` AS `order_id`,`t`.`order_date` AS `order_date`,`t`.`customer_id` AS `customer_id`,`t`.`product_id` AS `product_id`,`t`.`quantity` AS `quantity`,`t`.`discount` AS `discount`,`t`.`sales_channel` AS `sales_channel`,`t`.`last_updated` AS `last_updated`,`t`.`rn` AS `rn` from (select `orders (1)`.`order_id` AS `order_id`,`orders (1)`.`order_date` AS `order_date`,`orders (1)`.`customer_id` AS `customer_id`,`orders (1)`.`product_id` AS `product_id`,`orders (1)`.`quantity` AS `quantity`,`orders (1)`.`discount` AS `discount`,`orders (1)`.`sales_channel` AS `sales_channel`,`orders (1)`.`last_updated` AS `last_updated`,row_number() OVER (PARTITION BY `orders (1)`.`order_id` ORDER BY `orders (1)`.`last_updated` desc )  AS `rn` from `orders (1)`) `t` where (`t`.`rn` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `sale_by_region`
--

/*!50001 DROP VIEW IF EXISTS `sale_by_region`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `sale_by_region` AS select `full_sales`.`region` AS `region`,round(avg(`full_sales`.`gross_sale`),0) AS `avg_sale` from `full_sales` group by `full_sales`.`region` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-25 10:59:52
