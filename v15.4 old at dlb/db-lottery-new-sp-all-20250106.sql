-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: lottery_new
-- ------------------------------------------------------
-- Server version	8.2.0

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
-- Dumping routines for database 'lottery_new'
--
/*!50003 DROP PROCEDURE IF EXISTS `get_data_for_xml` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_data_for_xml`(in in_ticket_code text, in in_draw_no text)
BEGIN
select distinct * from (
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english,
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status,
    w.* from lottery_new.games g
	join lottery_new.draws d on g.int_short_code = d.int_game_code
	join lottery_new.day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	join lottery_new.zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	join lottery_new.day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	join lottery_new.winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no
)m;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_day_code_by_ticket_day` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_day_code_by_ticket_day`(in ticket_code text, in day_name text)
BEGIN
	select * from lottery_new.day_codes
    where int_game_code = ticket_code and upper(day) = upper(day_name);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_prize_tier_by_game` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_prize_tier_by_game`(in in_game_code text, in num_cnt int, in let_cnt int, in sym_cnt int, in sp_cnt int)
BEGIN
	SELECT * FROM lottery_new.prizing_tiers where
    int_game_code = in_game_code and num_count = num_cnt and letter_count = let_cnt and symbol_count = sym_cnt and special_count = sp_cnt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_special_dates_by_draw_date` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_special_dates_by_draw_date`(in in_draw_date text)
BEGIN
	select * from special_dates where draw_date = in_draw_date;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `json_get_winning_nos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `json_get_winning_nos`(in in_ticket_code text, in in_draw_no text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA
select distinct * from (
	select
	wn.id,
	wn.int_game_code, 
	wn.type,
	wn.no,
	wn.description,
	wn.code,
	case
	when wn.code = 'WinningNo1' then d.no1
	when wn.code = 'WinningNo2' then d.no2 
	when wn.code = 'WinningNo3' then d.no3 
	when wn.code = 'WinningNo4' then d.no4 
	when wn.code = 'WinningNo5' then d.no5 
	when wn.code = 'WinningNo6' then d.no6 
	when wn.code = 'Lagna' then z.english 
	when wn.code = 'S1' then d.special_no 
	end as no_value 
	from winning_numbers wn
	join draws d 
	on wn.int_game_code = d.int_game_code and d.draw_no = in_draw_no
	left join zodiacs z
	on d.super_no = z.int_zodiac_code and z.int_game_code = wn.int_game_code 
	where wn.int_game_code = in_ticket_code
	order by wn.id
)m;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select
	wn.id,
	wn.int_game_code, 
	wn.type,
	wn.no,
	wn.description,
	wn.code,
	case
	when wn.code = 'WinningNo1' then d.no1
	when wn.code = 'WinningNo2' then d.no2 
	when wn.code = 'WinningNo3' then d.no3 
	when wn.code = 'WinningNo4' then d.no4 
	when wn.code = 'WinningNo5' then d.no5 
	when wn.code = 'WinningNo6' then d.no6 
	when wn.code = 'EnglishLetter' then d.super_no
	when wn.code = 'SuperNumber' then d.special_no 
	end as no_value 
	from winning_numbers wn
	join draws d 
	on wn.int_game_code = d.int_game_code and d.draw_no = in_draw_no
	where wn.int_game_code = in_ticket_code
	order by wn.id
)m;

end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_all_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_all_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_description, dp.prize_value * dp.winner_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no, d.special_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from lottery_new.draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from lottery_new.draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners where cast(prize_tier as unsigned) >= 10
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	-- select dp.prize_code, dp.prize_value, dp.main_count as winner_count, (dp.prize_value * dp.winner_count) + ((dp.main_count - dp.winner_count) * g.retail_price) as amount, dp.prize_description, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
	select d.draw_time, dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_value * dp.winner_count as amount, dp.prize_description, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
		g.known_name, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no as letter, d.special_no as bonus_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, main_count as no4_let_sup_count from lottery_new.draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, main_count as no4_let_count from lottery_new.draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_e_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_e_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no, d.special_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from lottery_new.draw_prizes where prize_code = '1' and e_count > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from lottery_new.draw_prizes where prize_code = '2' and e_count > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners where ticket_type = 'E'
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
		g.known_name, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no as bonus_no, d.special_no as letter, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_sup_count from lottery_new.draw_prizes where prize_code = '1' and e_count > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_count from lottery_new.draw_prizes where prize_code = '2' and e_count > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_main_draw_summary_by_ticket_draw` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_main_draw_summary_by_ticket_draw`(in in_ticket_code text, in in_draw_no text)
BEGIN
if in_ticket_code = 'LW'
then
-- LAGNA
select distinct * from (
	SELECT g.known_name,
		d.draw_time, 
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.act_no1 as no1,
		d.act_no2 as no2,
		d.act_no3 as no3,
		d.act_no4 as no4,
		d.no5,
		d.no6,
		d.special_no,
		d.super_no,
		d.today_super,
		d.next_super,
		d.total_sold_tickets,
		d.main_payout,
		d.special_payout,
		d.main_payout + d.special_payout as total_payout,
		d.status,
        d.operator,
		symbol
	FROM lottery_new.draws d
		join lottery_new.zodiacs z ON 
		 d.super_no = z.int_zodiac_code 
		join lottery_new.games g ON 
		 d.int_game_code = g.int_short_code 
	WHERE 
		 d.int_game_code = in_ticket_code
		 AND d.draw_no = in_draw_no
)m;
         
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	SELECT g.known_name,
		d.draw_time, 
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.act_no1 as no1,
		d.act_no2 as no2,
		d.act_no3 as no3,
		d.act_no4 as no4,
		d.no5,
		d.no6,
		d.special_no as bonus_no,
		d.super_no as letter,
		d.today_super,
		d.next_super,
		d.total_sold_tickets,
		d.main_payout as total_payout,
		d.status,
        d.operator
	FROM lottery_new.draws d
		join lottery_new.games g ON 
		 d.int_game_code = g.int_short_code 
	WHERE 
		 d.int_game_code = in_ticket_code
		 AND d.draw_no = in_draw_no
)m;
         
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_prize` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_prize`(in in_ticket_no text, in in_draw_no text)
BEGIN

if in_ticket_no = 'LW'
then
-- LAGNA WASANA
    Select distinct * from (
		SELECT int_game_code, draw_no, prize_description, prize_code, floor(prize_value) as prize_value, winner_count, winner_count * floor(prize_value) as amount FROM lottery_new.draw_prizes dp
        where dp.draw_no = in_draw_no and dp.int_game_code = in_ticket_no
		union
		Select int_game_code, draw_no, concat(g.special_prize,'/= SPECIAL PRIZE') as des, '9999' as prize_code, g.special_prize as special, d.special_winner_count, g.special_prize * d.special_winner_count as amount from lottery_new.draws d
		join games g on d.int_game_code = g.int_short_code
		where d.draw_no = in_draw_no and d.int_game_code = in_ticket_no
	)m
	order by m.prize_code asc;

elseif in_ticket_no = 'KP'
then
-- KAPRUKA
    Select distinct * from (
		SELECT int_game_code, draw_no, prize_description, prize_code, floor(prize_value) as prize_value, winner_count, winner_count * floor(prize_value) as amount FROM lottery_new.draw_prizes dp
        where dp.draw_no = in_draw_no and dp.int_game_code = in_ticket_no
	)m
	order by cast(m.prize_code as UNSIGNED) asc;

end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_p_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_p_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, (dp.winner_count - dp.e_count) as winner_count, dp.prize_description, dp.prize_value * (dp.winner_count - dp.e_count) as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no, d.special_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from lottery_new.draw_prizes where prize_code = '1' and (winner_count - e_count) > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from lottery_new.draw_prizes where prize_code = '2' and (winner_count - e_count) > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners where ticket_type = 'P' and cast(prize_tier as unsigned) >= 10
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, (dp.winner_count - dp.e_count) as winner_count, dp.prize_description, dp.prize_value * (dp.winner_count - dp.e_count) as amount, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
		g.known_name, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no as bonus_no, d.special_no as letter, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_sup_count from lottery_new.draw_prizes where prize_code = '1' and (winner_count - e_count) > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_count from lottery_new.draw_prizes where prize_code = '2' and (winner_count - e_count) > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners where ticket_type = 'P'
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_result_sheet_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_result_sheet_summary`(in in_ticket_code text, in in_draw_no text)
BEGIN
	if in_ticket_code = 'LW'
    then
    -- LAGNA WASANA
    select distinct * from (
		select d.draw_time, g.known_name, g.known_name_sinhala, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, z.english, z.sinhala, z.symbol, p.*, 
			CASE 
				WHEN sd.next_draw_date IS NOT NULL THEN sd.next_draw_date
				ELSE DATE_ADD(d.draw_date, INTERVAL 1 DAY)
			END AS next_draw_date
		from lottery_new.draws d
			join lottery_new.zodiacs z on d.super_no = z.int_zodiac_code 
			join lottery_new.games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from lottery_new.draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, next_day, next_day_sinhala from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
            left outer join lottery_new.special_dates sd ON d.draw_date = sd.draw_date
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
             
             
	elseif in_ticket_code = 'KP'
    then
        -- KAPRUKA
    select distinct * from (
        select d.draw_time, g.known_name, g.known_name_sinhala, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no as bonus_no, d.super_no as letter, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, p.*,  
			CASE 
				WHEN sd.next_draw_date IS NOT NULL THEN sd.next_draw_date
				ELSE DATE_ADD(d.draw_date, INTERVAL 1 DAY)
			END AS next_draw_date
		from lottery_new.draws d
			join lottery_new.games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from lottery_new.draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, next_day, next_day_sinhala from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
            left outer join lottery_new.special_dates sd ON d.draw_date = sd.draw_date
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
	
    end if;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_slbc_report` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_slbc_report`(in in_ticket_code text, in in_draw_no text)
BEGIN
	if in_ticket_code = 'LW'
    then
    -- LAGNA WASANA
    select distinct * from (
		select d.draw_time, g.known_name, g.known_name_sinhala, g.known_name_tamil, g.special_prize, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.day_tamil as draw_day_tamil, dc.next_day, 
			nd.day_sinhala as next_day_sinhala, nd.day_tamil as next_day_tamil, nd.day_color as next_day_color, nd.day_color_sinhala as next_day_color_sinhala, nd.day_color_tamil as next_day_color_tamil, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, z.english, z.sinhala, z.symbol, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from lottery_new.draws d
			join lottery_new.zodiacs z on d.super_no = z.int_zodiac_code 
			join lottery_new.games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from lottery_new.draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, next_day from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
            join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, day_color, day_color_sinhala, day_color_tamil from day_codes) nd on dc.int_game_code = nd.int_game_code and dc.next_day = nd.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
             
             
	elseif in_ticket_code = 'KP'
    then
        -- KAPRUKA
    select distinct * from (
        select d.draw_time, g.known_name, g.known_name_sinhala, g.known_name_tamil, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.day_tamil as draw_day_tamil, dc.next_day, 
			nd.day_sinhala as next_day_sinhala, nd.day_tamil as next_day_tamil, nd.day_color as next_day_color, nd.day_color_sinhala as next_day_color_sinhala, nd.day_color_tamil as next_day_color_tamil, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no as bonus_no, d.super_no as letter, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from lottery_new.draws d
			join lottery_new.games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from lottery_new.draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, next_day from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
            join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, day_color, day_color_sinhala, day_color_tamil from day_codes) nd on dc.int_game_code = nd.int_game_code and dc.next_day = nd.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
	
    end if;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_winners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_winners`(in in_ticket_code text, in in_draw text)
BEGIN
if in_ticket_code = 'LW'
then
-- LAGNA WASANA
/*
    select distinct * from (
	select g.known_name, p.org_prize_code as prize_tier, p.prize_description, p.prize_value,    
    d.draw_time, d.today_super, d.draw_no, d.draw_date, w.agent_code, w.ticket_no, w.agent_name_en, w.agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, w.agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join
    (
		-- super jackpot & jackpot
		select int_game_code, draw_no, draw_date, 
			case when prize_tier = 18 then 2 
				when prize_tier = 19 then 1
                else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin_ttf, agent_adrs_tm
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier in (1, 2, 18, 19)
		union
        -- second chances
		select int_game_code, draw_no, draw_date, 10 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin_ttf, agent_adrs_tm
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier >= 10
    ) w 
    on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and (p.org_prize_code >= 10 or p.org_prize_code in ('1', '2')) and w.agent_code is not null
)m;
*/
select distinct * from (
	select g.known_name, p.org_prize_code as prize_tier, p.prize_description, p.prize_value,    
    d.draw_time, d.today_super, d.draw_no, d.draw_date, d.operator, 
    case when w.agent_code is null then 'NO WINNER'
		else w.agent_code end as agent_code, w.ticket_no, w.agent_name_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඩී.එල්.බී ස්වීප් ඇප්"
        else w.agent_name_sin end as agent_name_sin,	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ã't,a'î' iaùma wema"
		else w.agent_name_sin_ttf end as agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else w.agent_adrs_sin_ttf end as agent_adrs_sin_ttf, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඊ ලොට් රි"
		else w.agent_adrs_sin end as agent_adrs_sin, w.agent_adrs_tm,
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else x.district_sin_ttf end as district_sin_ttf	
	from lottery_new.prizing_tiers p
	left outer join lottery_new.draws d on p.int_game_code = d.int_game_code
	left outer join lottery_new.games g on g.int_short_code = d.int_game_code
	left outer join
    (
		-- super jackpot & jackpot
		select int_game_code, draw_no, draw_date, 
			case when prize_tier = 18 then 2 
				when prize_tier = 19 then 1
                else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier in (1, 2, 18, 19)
		union
        -- second chances
		select int_game_code, draw_no, draw_date, 10 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier >= 10
    ) as w 
    on p.org_prize_code = w.prize_tier and d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
    left outer join districts x on substring(w.agent_code, 1, 2) = x.dist_code
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw
)m
order by cast(prize_tier as unsigned), agent_code asc;

elseif in_ticket_code = 'KP'
then
-- KAPRUKA
/*
    select distinct * from (
	select d.draw_time, g.known_name, p.org_prize_code as prize_tier, p.prize_description, p.prize_value, d.today_super, d.draw_no, d.draw_date, w.agent_code, w.ticket_no, w.agent_name_en, w.agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, w.agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join lottery_new.winners w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and (p.org_prize_code in ('1', '2', '3', '4', '5') or p.org_prize_code >= 13)
)m;
*/

select distinct * from (
	select d.draw_time, g.known_name, p.org_prize_code as prize_tier, p.prize_value, p.prize_description, d.today_super, d.draw_no, d.draw_date, d.operator, 
    case when w.agent_code is null then 'NO WINNER'
		else w.agent_code end as agent_code, w.ticket_no, w.agent_name_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඩී.එල්.බී ස්වීප් ඇප්"
        else w.agent_name_sin end as agent_name_sin,	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ã't,a'î' iaùma wema"
		else w.agent_name_sin_ttf end as agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else w.agent_adrs_sin_ttf end as agent_adrs_sin_ttf, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඊ ලොට් රි"
		else w.agent_adrs_sin end as agent_adrs_sin, w.agent_adrs_tm,
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else x.district_sin_ttf end as district_sin_ttf	
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join
    (select int_game_code, draw_no, draw_date, case when prize_tier = 19 then 5 else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from lottery_new.winners where prize_tier in ('1', '2', '3', '4', '5') or prize_tier = 19) w 
	on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
    left outer join districts x on substring(w.agent_code, 1, 2) = x.dist_code
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and p.org_prize_code in  ('1', '2', '3', '4', '5')
)m
order by cast(prize_tier as unsigned), agent_code;

end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_winners_temp` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_winners_temp`(in in_ticket_code text, in in_draw_date text, in in_draw text, in in_spc_count int)
BEGIN
	SELECT g.known_name, g.special_prize, special_no, g.special_prize * in_spc_count as amount, w.*, 10 as prize_code, in_spc_count as winner_count, in_spc_count as special_winner_count, d.district
	FROM winners_temp w
	left outer join games g on g.int_short_code = w.int_game_code
	left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code
	WHERE w.int_game_code = in_ticket_code and w.draw_date = in_draw_date and w.draw_no = in_draw;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_get_data_for_xml` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_get_data_for_xml`(in in_ticket_code text, in in_draw_no text)
BEGIN
select distinct * from (
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english,
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status,
    w.* from games g
	join draws d on g.int_short_code = d.int_game_code
	join day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	join zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	join day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	join winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no
)m;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_get_day_code_by_ticket_day` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_get_day_code_by_ticket_day`(in ticket_code text, in day_name text)
BEGIN
	select * from day_codes
    where int_game_code = ticket_code and upper(day) = upper(day_name);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_get_prize_tier_by_game` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_get_prize_tier_by_game`(in in_game_code text, in num_cnt int, in let_cnt int, in sym_cnt int, in sp_cnt int)
BEGIN
	SELECT * FROM prizing_tiers where
    int_game_code = in_game_code and num_count = num_cnt and letter_count = let_cnt and symbol_count = sym_cnt and special_count = sp_cnt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_json_get_winning_nos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_json_get_winning_nos`(in in_ticket_code text, in in_draw_no text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA
select distinct * from (
	select
	wn.id,
	wn.int_game_code, 
	wn.type,
	wn.no,
	wn.description,
	wn.code,
	case
	when wn.code = 'WinningNo1' then d.no1
	when wn.code = 'WinningNo2' then d.no2 
	when wn.code = 'WinningNo3' then d.no3 
	when wn.code = 'WinningNo4' then d.no4 
	when wn.code = 'WinningNo5' then d.no5 
	when wn.code = 'WinningNo6' then d.no6 
	when wn.code = 'Lagna' then z.english 
	when wn.code = 'S1' then d.special_no 
	when wn.code = 'S2' then d.special_no_2 
	end as no_value 
	from winning_numbers wn
	join draws d 
	on wn.int_game_code = d.int_game_code and d.draw_no = in_draw_no
	left join zodiacs z
	on d.super_no = z.int_zodiac_code and z.int_game_code = wn.int_game_code 
	where wn.int_game_code = in_ticket_code
	order by wn.id
)m;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select
	wn.id,
	wn.int_game_code, 
	wn.type,
	wn.no,
	wn.description,
	wn.code,
	case
	when wn.code = 'WinningNo1' then d.no1
	when wn.code = 'WinningNo2' then d.no2 
	when wn.code = 'WinningNo3' then d.no3 
	when wn.code = 'WinningNo4' then d.no4 
	when wn.code = 'WinningNo5' then d.no5 
	when wn.code = 'WinningNo6' then d.no6 
	when wn.code = 'EnglishLetter' then d.super_no
	when wn.code = 'SuperNumber' then d.special_no 
	when wn.code = 'S1' then d.special_no_2
	when wn.code = 'S2' then d.special_no_3 
	end as no_value 
	from winning_numbers wn
	join draws d 
	on wn.int_game_code = d.int_game_code and d.draw_no = in_draw_no
	where wn.int_game_code = in_ticket_code
	order by wn.id
)m;

end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_all_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_all_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_description, dp.prize_value * dp.winner_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, ifnull(w2.special_winner_count_2, 0) as special_winner_count_2, g.special_prize, g.special_prize_2, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no, d.special_no, d.special_no_2, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from winners where cast(prize_tier as unsigned) >= 11 and prize_tier not in ('13', '14', '15', '16', '17', '18', '19', '20', '21') -- sc1
		group by int_game_code, draw_no ) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
    left outer join ( select int_game_code, draw_no, count(*) as special_winner_count_2 from winners where cast(prize_tier as unsigned) >= 10 and prize_tier not in ('11', '22', '23', '24', '25', '26', '27', '28', '29', '30') -- sc2
		group by int_game_code, draw_no) w2 on d.int_game_code = w2.int_game_code and d.draw_no = w2.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_description, dp.prize_value * dp.winner_count as amount, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count,
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, ifnull(w2.special_winner_count_2, 0) as special_winner_count_2, g.special_prize, g.special_prize_2, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no as letter, d.special_no as bonus_no, d.special_no_2, d.special_no_3, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, main_count as no4_let_sup_count from draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, main_count as no4_let_count from draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from winners where cast(prize_tier as unsigned) >= 21 and prize_tier not in ('23', '24', '25', '26', '27', '28', '29', '30', '31', '32', '33', '34', '59', '62', '65', '68', '71', '74', '77') -- sc1
		group by int_game_code, draw_no ) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
    left outer join ( select int_game_code, draw_no, count(*) as special_winner_count_2 from winners where cast(prize_tier as unsigned) >= 20 and prize_tier not in ('21', '35', '36', '37', '38', '39', '40', '41', '42', '43', '44', '45', '46', '60', '63', '66', '69', '72', '75', '78') -- sc2
		group by int_game_code, draw_no) w2 on d.int_game_code = w2.int_game_code and d.draw_no = w2.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_e_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_e_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, ifnull(w2.special_winner_count_2, 0) as special_winner_count_2, g.special_prize, g.special_prize_2, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no, d.special_no, d.special_no_2, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from draw_prizes where prize_code = '1' and e_count > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from draw_prizes where prize_code = '2' and e_count > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from winners where ticket_type = 'E' and cast(prize_tier as unsigned) >= 11 and prize_tier not in ('13', '14', '15', '16', '17', '18', '19', '20', '21') -- sc1
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count_2 from winners where ticket_type = 'E' and cast(prize_tier as unsigned) >= 10 and prize_tier not in ('11', '22', '23', '24', '25', '26', '27', '28', '29', '30') -- sc2
			group by int_game_code, draw_no) w2 on d.int_game_code = w2.int_game_code and d.draw_no = w2.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count,
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, ifnull(w2.special_winner_count_2, 0) as special_winner_count_2, g.special_prize, g.special_prize_2, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no as bonus_no, d.special_no as letter, d.special_no_2, d.special_no_3, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_sup_count from draw_prizes where prize_code = '1' and e_count > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_count from draw_prizes where prize_code = '2' and e_count > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from winners where ticket_type = 'E' and cast(prize_tier as unsigned) >= 21 and prize_tier not in ('23', '24', '25', '26', '27', '28', '29', '30', '31', '32', '33', '34', '59', '62', '65', '68', '71', '74', '77') -- sc1
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count_2 from winners where ticket_type = 'E' and cast(prize_tier as unsigned) >= 20 and prize_tier not in ('21', '35', '36', '37', '38', '39', '40', '41', '42', '43', '44', '45', '46', '60', '63', '66', '69', '72', '75', '78') -- sc2
			group by int_game_code, draw_no) w2 on d.int_game_code = w2.int_game_code and d.draw_no = w2.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_main_draw_summary_by_ticket_draw` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_main_draw_summary_by_ticket_draw`(in in_ticket_code text, in in_draw_no text)
BEGIN
if in_ticket_code = 'LW'
then
-- LAGNA
select distinct * from (
	SELECT g.known_name,
		d.draw_time, 
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.act_no1 as no1,
		d.act_no2 as no2,
		d.act_no3 as no3,
		d.act_no4 as no4,
		d.no5,
		d.no6,
		d.special_no,
		d.special_no_2,
		d.super_no,
		d.today_super,
		d.next_super,
		d.total_sold_tickets,
		d.main_payout,
		d.special_payout,
		d.main_payout + d.special_payout as total_payout,
		d.status, d.operator,
		symbol
	FROM draws d
		join zodiacs z ON 
		 d.super_no = z.int_zodiac_code 
		join games g ON 
		 d.int_game_code = g.int_short_code 
	WHERE 
		 d.int_game_code = in_ticket_code
		 AND d.draw_no = in_draw_no
)m;
         
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	SELECT g.known_name,
		d.draw_time, 
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.act_no1 as no1,
		d.act_no2 as no2,
		d.act_no3 as no3,
		d.act_no4 as no4,
		d.no5,
		d.no6,
		d.special_no as bonus_no,
		d.super_no as letter,
		d.special_no_2,
		d.special_no_3,
		d.today_super,
		d.next_super,
		d.total_sold_tickets,
		d.main_payout,
		d.special_payout,
		d.main_payout + d.special_payout as total_payout,
		d.status, d.operator
	FROM draws d
		join games g ON 
		 d.int_game_code = g.int_short_code 
	WHERE 
		 d.int_game_code = in_ticket_code
		 AND d.draw_no = in_draw_no
)m;
         
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_prize` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_prize`(in in_ticket_no text, in in_draw_no text)
BEGIN

if in_ticket_no = 'LW'
then
-- LAGNA WASANA
    Select distinct * from (
		SELECT int_game_code, draw_no, prize_description, prize_code, floor(prize_value) as prize_value, winner_count, winner_count * floor(prize_value) as amount FROM draw_prizes dp
        where dp.draw_no = in_draw_no and dp.int_game_code = in_ticket_no
		union
		Select int_game_code, draw_no, concat(g.special_prize,'/= SPECIAL PRIZE') as des, '9998' as prize_code, g.special_prize as special, d.special_winner_count, g.special_prize * d.special_winner_count as amount from draws d
		join games g on d.int_game_code = g.int_short_code
		where d.draw_no = in_draw_no and d.int_game_code = in_ticket_no
		union
		Select int_game_code, draw_no, concat(g.special_prize_2,'/= SPECIAL PRIZE') as des, '9999' as prize_code, g.special_prize_2 as special, d2.special_winner_count_2, g.special_prize_2 * d2.special_winner_count_2 as amount from draws d2
		join games g on d2.int_game_code = g.int_short_code
		where d2.draw_no = in_draw_no and d2.int_game_code = in_ticket_no
	)m
	order by m.prize_code asc;

elseif in_ticket_no = 'KP'
then
-- KAPRUKA
    Select distinct * from (
		SELECT int_game_code, draw_no, prize_description, prize_code, floor(prize_value) as prize_value, winner_count, winner_count * floor(prize_value) as amount FROM draw_prizes dp
        where dp.draw_no = in_draw_no and dp.int_game_code = in_ticket_no
		union
		Select int_game_code, draw_no, concat(g.special_prize,'/= SPECIAL PRIZE (MOTOR BIKES)') as des, '9998' as prize_code, g.special_prize as special, d.special_winner_count, g.special_prize * d.special_winner_count as amount from draws d
		join games g on d.int_game_code = g.int_short_code
		where d.draw_no = in_draw_no and d.int_game_code = in_ticket_no
		union
		Select int_game_code, draw_no, concat(g.special_prize_2,'/= SPECIAL PRIZE') as des, '9999' as prize_code, g.special_prize_2 as special, d2.special_winner_count_2, g.special_prize_2 * d2.special_winner_count_2 as amount from draws d2
		join games g on d2.int_game_code = g.int_short_code
		where d2.draw_no = in_draw_no and d2.int_game_code = in_ticket_no
	)m
	order by cast(m.prize_code as UNSIGNED) asc;

end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_p_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_p_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, (dp.winner_count - dp.e_count) as winner_count, dp.prize_description, dp.prize_value * (dp.winner_count - dp.e_count) as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, ifnull(w2.special_winner_count_2, 0) as special_winner_count_2, g.special_prize, g.special_prize_2, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no, d.special_no, d.special_no_2, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from draw_prizes where prize_code = '1' and (winner_count - e_count) > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from draw_prizes where prize_code = '2' and (winner_count - e_count) > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from winners where ticket_type = 'P' and cast(prize_tier as unsigned) >= 11 and prize_tier not in ('13', '14', '15', '16', '17', '18', '19', '20', '21') -- sc1
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count_2 from winners where ticket_type = 'P' and cast(prize_tier as unsigned) >= 10 and prize_tier not in ('11', '22', '23', '24', '25', '26', '27', '28', '29', '30') -- sc2
			group by int_game_code, draw_no) w2 on d.int_game_code = w2.int_game_code and d.draw_no = w2.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select d.draw_time, dp.prize_code, dp.prize_value, (dp.winner_count - dp.e_count) as winner_count, dp.prize_description, dp.prize_value * (dp.winner_count - dp.e_count) as amount, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count,
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, ifnull(w2.special_winner_count_2, 0) as special_winner_count_2, g.special_prize, g.special_prize_2, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no as bonus_no, d.special_no as letter, d.special_no_2, d.special_no_3, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status, d.operator from draw_prizes dp
	join draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_sup_count from draw_prizes where prize_code = '1' and (winner_count - e_count) > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_count from draw_prizes where prize_code = '2' and (winner_count - e_count) > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from winners where ticket_type = 'P' and cast(prize_tier as unsigned) >= 21 and prize_tier not in ('23', '24', '25', '26', '27', '28', '29', '30', '31', '32', '33', '34', '59', '62', '65', '68', '71', '74', '77') -- sc1
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count_2 from winners where ticket_type = 'P' and cast(prize_tier as unsigned) >= 20 and prize_tier not in ('21', '35', '36', '37', '38', '39', '40', '41', '42', '43', '44', '45', '46', '60', '63', '66', '69', '72', '75', '78') -- sc2
			group by int_game_code, draw_no) w2 on d.int_game_code = w2.int_game_code and d.draw_no = w2.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_result_sheet_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_result_sheet_summary`(in in_ticket_code text, in in_draw_no text)
BEGIN
	if in_ticket_code = 'LW'
    then
    -- LAGNA WASANA
    select distinct * from (
		select d.draw_time, g.known_name, g.known_name_sinhala, g.special_prize, g.special_prize_2, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no, d.special_no_2, d.special_winner_count, d.special_winner_count_2, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, z.english, z.sinhala, z.symbol, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from draws d
			join zodiacs z on d.super_no = z.int_zodiac_code 
			join games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, next_day, next_day_sinhala from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
             
             
	elseif in_ticket_code = 'KP'
    then
        -- KAPRUKA
    select distinct * from (
        select d.draw_time, g.known_name, g.known_name_sinhala, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no as bonus_no, d.super_no as letter, special_no_2, special_no_3, d.special_winner_count, d.special_winner_count_2, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from draws d
			join games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, next_day, next_day_sinhala from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
	
    end if;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_slbc_report` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_slbc_report`(in in_ticket_code text, in in_draw_no text)
BEGIN
	if in_ticket_code = 'LW'
    then
    -- LAGNA WASANA
    select distinct * from (
		select d.draw_time, g.known_name, g.known_name_sinhala, g.known_name_tamil, g.special_prize, g.special_prize_2, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.day_tamil as draw_day_tamil, dc.next_day, 
			nd.day_sinhala as next_day_sinhala, nd.day_tamil as next_day_tamil, nd.day_color as next_day_color, nd.day_color_sinhala as next_day_color_sinhala, nd.day_color_tamil as next_day_color_tamil, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no, d.special_no_2, d.special_winner_count, d.special_winner_count_2, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, z.english, z.sinhala, z.symbol, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from draws d
			join zodiacs z on d.super_no = z.int_zodiac_code 
			join games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, next_day from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
            join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, day_color, day_color_sinhala, day_color_tamil from day_codes) nd on dc.int_game_code = nd.int_game_code and dc.next_day = nd.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
             
             
	elseif in_ticket_code = 'KP'
    then
        -- KAPRUKA
    select distinct * from (
        select d.draw_time, g.known_name, g.known_name_sinhala, g.known_name_tamil, g.special_prize, g.special_prize_2, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.day_tamil as draw_day_tamil, dc.next_day, 
			nd.day_sinhala as next_day_sinhala, nd.day_tamil as next_day_tamil, nd.day_color as next_day_color, nd.day_color_sinhala as next_day_color_sinhala, nd.day_color_tamil as next_day_color_tamil, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no as bonus_no, d.super_no as letter, d.special_no_2, d.special_no_3, d.special_winner_count, d.special_winner_count_2, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, d.operator, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from draws d
			join games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, next_day from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
            join (select 1 as t_id, int_game_code, day, day_sinhala, day_tamil, day_color, day_color_sinhala, day_color_tamil from day_codes) nd on dc.int_game_code = nd.int_game_code and dc.next_day = nd.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
	
    end if;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_winners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_winners`(in in_ticket_code text, in in_draw text)
BEGIN
if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select g.known_name, g.known_name_sinhala, p.org_prize_code as prize_tier, p.prize_description, p.prize_value,    
    d.draw_time, d.today_super, d.draw_no, d.draw_date,  d.special_no, d.special_no_2, d.operator,
    case when w.agent_code is null then 'NO WINNER'
		else w.agent_code end as agent_code, w.ticket_no, w.agent_name_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඩී.එල්.බී ස්වීප් ඇප්"
        else w.agent_name_sin end as agent_name_sin,	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ã't,a'î' iaùma wema"
		else w.agent_name_sin_ttf end as agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else w.agent_adrs_sin_ttf end as agent_adrs_sin_ttf, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඊ ලොට් රි"
		else w.agent_adrs_sin end as agent_adrs_sin, w.agent_adrs_tm,
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else x.district_sin_ttf end as district_sin_ttf	
	from prizing_tiers p
	left outer join draws d on p.int_game_code = d.int_game_code
	left outer join games g on g.int_short_code = d.int_game_code
	left outer join
    (
		-- super jackpot & jackpot
		select int_game_code, draw_no, draw_date, 
			case when prize_tier in (2, 20, 29, 38) then 2 
				when prize_tier in (1, 21, 30, 39) then 1
                else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier in (1, 2, 20, 21, 29, 30, 38, 39)
		union
        -- second chance 1
		select int_game_code, draw_no, draw_date, 11 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 11 and prize_tier not in ('13', '14', '15', '16', '17', '18', '19', '20', '21')
        union
        -- second chance 2
		select int_game_code, draw_no, draw_date, 10 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 10 and prize_tier not in ('11', '22', '23', '24', '25', '26', '27', '28', '29', '30')
    ) as w 
    on p.org_prize_code = w.prize_tier and d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
    left outer join districts x on substring(w.agent_code, 1, 2) = x.dist_code
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw
)m
order by cast(prize_tier as unsigned), agent_code asc;

elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select g.known_name, g.known_name_sinhala, p.org_prize_code as prize_tier, p.prize_description, p.prize_value,    
    d.draw_time, d.today_super, d.draw_no, d.draw_date, d.special_no_2, d.special_no_3, d.operator,
    case when w.agent_code is null then 'NO WINNER'
		else w.agent_code end as agent_code, w.ticket_no, w.agent_name_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඩී.එල්.බී ස්වීප් ඇප්"
        else w.agent_name_sin end as agent_name_sin,	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ã't,a'î' iaùma wema"
		else w.agent_name_sin_ttf end as agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else w.agent_adrs_sin_ttf end as agent_adrs_sin_ttf, 	
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "ඊ ලොට් රි"
		else w.agent_adrs_sin end as agent_adrs_sin, w.agent_adrs_tm,
    case when w.agent_code is null then '--------Èkd ke;--------'
		when w.ticket_type = 'E' then "B f,dÜß"
		else x.district_sin_ttf end as district_sin_ttf	
	from prizing_tiers p
	left outer join draws d on p.int_game_code = d.int_game_code
	left outer join games g on g.int_short_code = d.int_game_code
	left outer join
    (
		-- super jackpot & jackpot
		select int_game_code, draw_no, draw_date, 
			case when prize_tier in (5, 19, 30, 42, 54, 77, 78, 79) then 5
				when prize_tier in (4, 31, 43, 55) then 4
				when prize_tier in (3, 32, 44, 56) then 3
				when prize_tier in (2, 33, 45, 57) then 2 
				when prize_tier in (1, 34, 46, 58) then 1
                else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier in (1, 2, 3, 4, 5, 19, 30, 31, 32, 33, 34, 42, 43, 44, 45, 46, 54, 55, 56, 57, 58, 77, 78, 79)
		union
        -- second chance 1
		select int_game_code, draw_no, draw_date, 21 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 21 and prize_tier not in ('23', '24', '25', '26', '27', '28', '29', '30', '31', '32', '33', '34', '59', '62', '65', '68', '71', '74', '77')
        union
        -- second chance 2
		select int_game_code, draw_no, draw_date, 20 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 20 and prize_tier not in ('21', '35', '36', '37', '38', '39', '40', '41', '42', '43', '44', '45', '46', '60', '63', '66', '69', '72', '75', '78')
    ) as w 
    on p.org_prize_code = w.prize_tier and d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
    left outer join districts x on substring(w.agent_code, 1, 2) = x.dist_code
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw
)m
order by cast(prize_tier as unsigned), agent_code asc;

end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_winners_districtwise_log` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_winners_districtwise_log`(in in_ticket_code text, in in_draw text)
BEGIN
if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select p.org_prize_code as prize_tier, p.prize_description, substring(w.agent_code, 1, 2) as district_code, d.operator, 
    case when x.district is null
		then 'E-LOTTERY' else x.district end as district,
	count(substring(w.agent_code, 1, 2)) as winner_count
	from prizing_tiers p
	left outer join draws d on p.int_game_code = d.int_game_code
	left outer join games g on g.int_short_code = d.int_game_code
	left outer join
    (
		-- second chance 1
		select int_game_code, draw_no, draw_date, 11 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 11 and prize_tier not in ('13', '14', '15', '16', '17', '18', '19', '20', '21')
        union
        -- second chance 2
		select int_game_code, draw_no, draw_date, 10 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 10 and prize_tier not in ('11', '22', '23', '24', '25', '26', '27', '28', '29', '30')
    ) as w 
    on p.org_prize_code = w.prize_tier and d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
    left outer join districts x on substring(w.agent_code, 1, 2) = x.dist_code
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw
    group by p.org_prize_code, p.prize_description, x.district, substring(w.agent_code, 1, 2), d.operator
)m
where prize_tier in ('10', '11')
order by cast(prize_tier as unsigned);

elseif in_ticket_code = 'KP'
then
-- LAGNA WASANA
select distinct * from (
	select p.org_prize_code as prize_tier, p.prize_description, substring(w.agent_code, 1, 2) as district_code, d.operator, 
    case when x.district is null
		then 'E-LOTTERY' else x.district end as district,
	count(substring(w.agent_code, 1, 2)) as winner_count
	from prizing_tiers p
	left outer join draws d on p.int_game_code = d.int_game_code
	left outer join games g on g.int_short_code = d.int_game_code
	left outer join
    (
		-- second chance 1
		select int_game_code, draw_no, draw_date, 21 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 21 and prize_tier not in ('23', '24', '25', '26', '27', '28', '29', '30', '31', '32', '33', '34', '59', '62', '65', '68', '71', '74', '77')
        union
        -- second chance 2
		select int_game_code, draw_no, draw_date, 20 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin, agent_adrs_sin_ttf, agent_adrs_tm, ticket_type
		from winners where int_game_code = in_ticket_code and draw_no = in_draw and cast(prize_tier as unsigned) >= 20 and prize_tier not in ('21', '35', '36', '37', '38', '39', '40', '41', '42', '43', '44', '45', '46', '60', '63', '66', '69', '72', '75', '78')
    ) as w 
    on p.org_prize_code = w.prize_tier and d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
    left outer join districts x on substring(w.agent_code, 1, 2) = x.dist_code
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw
    group by p.org_prize_code, p.prize_description, x.district, substring(w.agent_code, 1, 2), d.operator
)m
where prize_tier in ('20', '21')
order by cast(prize_tier as unsigned) desc;

end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_rpt_get_winners_temp` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_rpt_get_winners_temp`(in in_ticket_code text, in in_draw_date text, in in_draw text, in in_spc_count int)
BEGIN
	set @spc_count = 0;
	set @spc_count_2 = 0;
    
    if in_ticket_code = 'LW'
	then
		-- S1
		select count(id) into @spc_count from winners_temp 
		where int_game_code = in_ticket_code and draw_date = in_draw_date and draw_no = in_draw and prize_tier in ('11', '12');
		
		-- S2
		select count(id) into @spc_count_2 from winners_temp 
		where int_game_code = in_ticket_code and draw_date = in_draw_date and draw_no = in_draw and prize_tier in ('10', '12');
	
    elseif in_ticket_code = 'KP'
	then
		-- S1
		select count(id) into @spc_count from winners_temp 
		where int_game_code = in_ticket_code and draw_date = in_draw_date and draw_no = in_draw and prize_tier in ('21', '22');
		
		-- S2
		select count(id) into @spc_count_2 from winners_temp 
		where int_game_code = in_ticket_code and draw_date = in_draw_date and draw_no = in_draw and prize_tier in ('20', '21');
	end if;
    
	SELECT g.known_name, g.special_prize, g.special_prize_2, special_no, special_no_2, g.special_prize * @spc_count as amount, g.special_prize_2 * @spc_count_2 as amount_2, 
    w.*, w.prize_tier as prize_code, @spc_count as winner_count, @spc_count_2 as winner_count_2, @spc_count as special_winner_count, @spc_count_2 as special_winner_count_2, d.district FROM winners_temp w
	left outer join games g on g.int_short_code = w.int_game_code
	left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code
	WHERE w.int_game_code = in_ticket_code and w.draw_date = in_draw_date and w.draw_no = in_draw
	order by cast(w.prize_tier as unsigned), w.agent_code asc;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_xml_get_data` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_xml_get_data`(in in_ticket_code text, in in_draw_no text)
BEGIN
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english,
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_no_2, d.special_winner_count, d.special_winner_count_2, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status,
    w.* from games g
	left outer join draws d on g.int_short_code = d.int_game_code
	left outer join day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	left outer join zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	left outer join day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	left outer join winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `special_xml_get_winners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `special_xml_get_winners`(in in_ticket_code text, in in_draw_no text)
BEGIN
    select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, DATE_ADD(d.draw_date, INTERVAL 1 DAY) AS next_draw_date, dc.next_day, nd.day_color as next_day_color, z.english, 
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_no_2, d.special_no_3, d.special_winner_count, d.special_winner_count_2, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status, w.* from games g
	left outer join draws d on g.int_short_code = d.int_game_code
	left outer join day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	left outer join zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	left outer join day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	left outer join winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no
	order by cast(prize_tier as unsigned), agent_code asc;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `xml_get_data` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `xml_get_data`(in in_ticket_code text, in in_draw_no text)
BEGIN
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english,
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status,
    w.* from games g
	left outer join draws d on g.int_short_code = d.int_game_code
	left outer join day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	left outer join zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	left outer join day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	left outer join winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `xml_get_winners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `xml_get_winners`(in in_ticket_code text, in in_draw_no text)
BEGIN
    SELECT 
		g.known_name, 
		g.known_name_sinhala, 
		g.org_index_code, 
		dc.day_color, 
		CASE 
			WHEN sd.next_draw_date IS NOT NULL THEN sd.next_draw_date
			ELSE DATE_ADD(d.draw_date, INTERVAL 1 DAY)
		END AS next_draw_date, 
		dc.next_day, 
		nd.day_color AS next_day_color, 
		z.english, 
		d.int_game_code, 
		d.draw_no, 
		d.draw_date, 
		d.draw_day, 
		d.draw_type, 
		d.act_no1 AS no1, 
		d.act_no2 AS no2, 
		d.act_no3 AS no3, 
		d.act_no4 AS no4, 
		d.super_no, 
		d.special_no, 
		d.special_no_2, 
		d.special_winner_count, 
		d.special_winner_count_2, 
		d.today_super, 
		d.next_super, 
		d.sold_book_range, 
		d.sold_books, 
		d.sold_e_tickets, 
		d.sold_price, 
		d.total_sold_tickets, 
		d.total_winners, 
		d.total_prize, 
		d.total_price, 
		d.main_payout, 
		d.special_payout, 
		d.status, 
		w.* 
	FROM games g
	LEFT OUTER JOIN draws d ON g.int_short_code = d.int_game_code
	LEFT OUTER JOIN day_codes dc ON d.draw_day = dc.day AND d.int_game_code = dc.int_game_code
	LEFT OUTER JOIN zodiacs z ON d.super_no = z.int_zodiac_code AND d.int_game_code = z.int_game_code
	LEFT OUTER JOIN day_codes nd ON dc.next_day = nd.day AND d.int_game_code = nd.int_game_code
	LEFT OUTER JOIN winners w ON d.int_game_code = w.int_game_code AND d.draw_no = w.draw_no AND d.draw_date = w.draw_date
	LEFT OUTER JOIN special_dates sd ON d.draw_date = sd.draw_date
	WHERE g.int_short_code = in_ticket_code 
	  AND d.draw_no = in_draw_no
	ORDER BY w.agent_code ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-01-06 13:43:07
