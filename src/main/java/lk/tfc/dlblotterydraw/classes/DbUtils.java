package lk.tfc.dlblotterydraw.classes;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.util.Date;

public class DbUtils {
    
    public ResultSet getLotteryNames(){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM lottery_new.games;";
            PreparedStatement ps = con.prepareStatement(query);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getLastDrawNoByLotteryCode(String lotCode, String drawType){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT draw_no, draw_date FROM draws WHERE int_game_code = ? AND draw_type = ? ORDER BY draw_no DESC LIMIT 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawType);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    
    public ResultSet getDrawDetailsByTicketAndDrawNo(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM draws WHERE int_game_code = ? AND draw_no = ? ORDER BY draw_no DESC LIMIT 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    
    public ResultSet getNextSuperByLotteryCode(String lotCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT next_super FROM draws WHERE int_game_code = ? ORDER BY draw_no DESC LIMIT 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getBaseSuperPriceByLotteryCode(String lotCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? ORDER BY prize_value DESC LIMIT 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getPrizeTiersViewOnlyByLotteryCode(String lotCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? and is_view = 1 ORDER BY prize_value DESC;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getAllPrizeTiersByLotteryCode(String lotCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? ORDER BY prize_value DESC;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getSecondChangeRangeByLotteryCode(String lotCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM games WHERE int_short_code = ?;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int insertPrizeWinners(String ticketCode, String drawNo, String drawDate, String bookNo, String ticketNo, String prizeTier, String prizeValue, 
                                        String agentCode, String nameEn, String adrsEn, String nameSin, String adrsSin, String nameTam, String adrsTam, 
                                        String ticketType, String nameSinTtf, String adrsSinTtf){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String chkQuery = "SELECT COUNT(*) FROM winners WHERE ticket_no = ? and draw_date = ? and draw_no = ? and int_game_code = ?";
            PreparedStatement chkStmt = con.prepareStatement(chkQuery);
            chkStmt.setString(1, ticketNo);
            chkStmt.setString(2, drawDate);
            chkStmt.setString(3, drawNo);
            chkStmt.setString(4, ticketCode);
            ResultSet rs = chkStmt.executeQuery();
            
            rs.next();
            int count = rs.getInt(1);
            
            if (count == 0) {
                String inQuery = "INSERT INTO winners (int_game_code, draw_no, book_no, ticket_no, prize_tier, prize_value, agent_code, "
                                    + " agent_name_en, agent_adrs_en, agent_name_sin, agent_adrs_sin, agent_name_tm, agent_adrs_tm, draw_date, "
                                    + "ticket_type, agent_name_sin_ttf, agent_adrs_sin_ttf) VALUES "
                                    + " (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
                PreparedStatement inStmt = con.prepareStatement(inQuery);
                inStmt.setString(1, ticketCode);
                inStmt.setString(2, drawNo);
                inStmt.setString(3, bookNo);
                inStmt.setString(4, ticketNo);
                inStmt.setString(5, prizeTier);
                inStmt.setString(6, prizeValue);
                inStmt.setString(7, agentCode);
                inStmt.setString(8, nameEn);
                inStmt.setString(9, adrsEn);
                inStmt.setString(10, nameSin);
                inStmt.setString(11, adrsSin);
                inStmt.setString(12, nameTam);
                inStmt.setString(13, adrsTam);
                inStmt.setString(14, drawDate);
                inStmt.setString(15, ticketType);
                inStmt.setString(16, nameSinTtf);
                inStmt.setString(17, adrsSinTtf);
                
                result = inStmt.executeUpdate();
            } 

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int insertTempSpecialDrawDetails(String ticketCode, String drawNo, String drawDate,String scNo, String scNo2, int scCnt, int scCnt2, String drawTime, String operator){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String chkQuery = "DELETE FROM draw_second_chance WHERE int_game_code = ? and draw_date = ? and draw_no = ? and id > 0";
            PreparedStatement chkStmt = con.prepareStatement(chkQuery);
            chkStmt.setString(1, ticketCode);
            chkStmt.setString(2, drawDate);
            chkStmt.setString(3, drawNo);
            chkStmt.executeUpdate();

            String inQuery = "INSERT INTO draw_second_chance (int_game_code, draw_date, draw_no, sc_no_1, sc_win_count_1, sc_no_2, sc_win_count_2, "
                    + "draw_time, operator) VALUES "
                    + " (?,?,?,?,?,?,?,?,?)";
            PreparedStatement inStmt = con.prepareStatement(inQuery);
            inStmt.setString(1, ticketCode);
            inStmt.setString(2, drawDate);
            inStmt.setString(3, drawNo);
            inStmt.setString(4, scNo);
            inStmt.setInt(5, scCnt);
            inStmt.setString(6, scNo2);
            inStmt.setInt(7, scCnt2);
            inStmt.setString(8, drawTime);
            inStmt.setString(9, operator);

            result = inStmt.executeUpdate();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int insertTempSpecialPrizeWinners(String ticketCode, String drawNo, String drawDate, String bookNo, String ticketNo, String prizeTier, String prizeValue, 
                                        String agentCode, String nameEn, String adrsEn, String nameSin, String adrsSin, String nameTam, String adrsTam, 
                                        String ticketType, String nameSinTtf, String adrsSinTtf, int rcCnt, String scNo, String scNo2, String drawTime, String operator){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            if (rcCnt == 1) {
                String chkQuery = "DELETE FROM winners_temp WHERE int_game_code = ? and draw_date = ? and draw_no = ? and id > 0";
                PreparedStatement chkStmt = con.prepareStatement(chkQuery);
                chkStmt.setString(1, ticketCode);
                chkStmt.setString(2, drawDate);
                chkStmt.setString(3, drawNo);
                chkStmt.executeUpdate();
            }

            String inQuery = "INSERT INTO winners_temp (int_game_code, draw_no, book_no, ticket_no, prize_tier, prize_value, agent_code, "
                    + " agent_name_en, agent_adrs_en, agent_name_sin, agent_adrs_sin, agent_name_tm, agent_adrs_tm, draw_date, "
                    + "ticket_type, agent_name_sin_ttf, agent_adrs_sin_ttf, special_no, draw_time, operator, special_no_2) VALUES "
                    + " (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            PreparedStatement inStmt = con.prepareStatement(inQuery);
            inStmt.setString(1, ticketCode);
            inStmt.setString(2, drawNo);
            inStmt.setString(3, bookNo);
            inStmt.setString(4, ticketNo);
            inStmt.setString(5, prizeTier);
            inStmt.setString(6, prizeValue);
            inStmt.setString(7, agentCode);
            inStmt.setString(8, nameEn);
            inStmt.setString(9, adrsEn);
            inStmt.setString(10, nameSin);
            inStmt.setString(11, adrsSin);
            inStmt.setString(12, nameTam);
            inStmt.setString(13, adrsTam);
            inStmt.setString(14, drawDate);
            inStmt.setString(15, ticketType);
            inStmt.setString(16, nameSinTtf);
            inStmt.setString(17, adrsSinTtf);
            inStmt.setString(18, scNo);
            inStmt.setString(19, drawTime);
            inStmt.setString(20, operator);
            inStmt.setString(21, scNo2);


            result = inStmt.executeUpdate();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int insertLiveOperator(String drawDate, String operator){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();

            String query = "UPDATE live SET `live_operator` = ? WHERE `date` = ?;";
            PreparedStatement inStmt = con.prepareStatement(query);
            inStmt.setString(1, operator);
            inStmt.setString(2, drawDate);

            result = inStmt.executeUpdate();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getGameDetailsByCode(String ticketCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM games WHERE int_short_code = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, ticketCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    } 
        
    public ResultSet getDrawDetailsByCodeAndDrawNo(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_no = ? and status = 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, ticketCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getJsonWinningNos(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            CallableStatement cs;
            
            if(ticketCode.equals("LW")){
                cs = con.prepareCall("{CALL special_json_get_winning_nos(?,?)}");
            }
            else{
                cs = con.prepareCall("{CALL json_get_winning_nos(?,?)}");
            }
            
            cs.setString(1, ticketCode);
            cs.setString(2, drawNo);

            result = cs.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getJsonPrizeTiers(String lotCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? and is_view = 1 ORDER BY prize_value DESC;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getJsonThisDrawPrize(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_no = ? and status = 1 ORDER BY id DESC LIMIT 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, ticketCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getJsonNextDrawPrize(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_no = ? and status = 1 ORDER BY id DESC LIMIT 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, ticketCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getJsonFileCategory(String ticketCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM file_category WHERE int_game_code = ?;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, ticketCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int insertDrawDetails(String ticketCode, String drawNo, String drawDate, String drawDay, String drawType, String no1, String no2, String no3,
                                String no4, String no5, String no6, String superNo, String scNo, String scNo2, String todaySuper, String nextSuper,
                                String soldBookRange, int soldBookCount, int soldEticketCount, int ticketsPerBook, double soldPrice, int totWinners,
                                double totPrize, double totPrice, double mainPayout, double specialPayout, int spcWinCount, int spcWinCount2, 
                                String dbNum1, String dbNum2, String dbNum3, String dbNum4, String drawTime, String operator){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String chkQuery = "SELECT COUNT(*) FROM draws WHERE draw_no = ?";
            PreparedStatement chkStmt = con.prepareStatement(chkQuery);
            chkStmt.setString(1, drawNo);
            ResultSet rs = chkStmt.executeQuery();
            
            rs.next();
            int count = rs.getInt(1);
            
            if (count == 0) {         
                String inQuery = "INSERT INTO draws (int_game_code, draw_no, draw_date, draw_day, draw_type, no1, no2, no3, no4, no5, no6, super_no, "
                                    + " today_super, next_super, sold_book_range, sold_books, sold_e_tickets, total_sold_tickets, status, special_no,"
                                    + " sold_price, total_winners, total_prize, total_price, main_payout, special_payout, special_winner_count, "
                                    + " act_no1, act_no2, act_no3, act_no4, draw_time, operator, special_no_2, special_winner_count_2) VALUES "
                                    + " (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
                PreparedStatement inStmt = con.prepareStatement(inQuery);
                inStmt.setString(1, ticketCode);
                inStmt.setString(2, drawNo);
                inStmt.setString(3, drawDate);
                inStmt.setString(4, drawDay);
                inStmt.setString(5, drawType);
                inStmt.setString(6, dbNum1);
                inStmt.setString(7, dbNum2);
                inStmt.setString(8, dbNum3);
                inStmt.setString(9, dbNum4);
                inStmt.setString(10, no5);
                inStmt.setString(11, no6);
                inStmt.setString(12, superNo);
                inStmt.setString(13, todaySuper);
                inStmt.setString(14, nextSuper);
                inStmt.setString(15, soldBookRange);
                inStmt.setInt(16, soldBookCount);
                inStmt.setInt(17, soldEticketCount);
                inStmt.setInt(18, (soldBookCount * ticketsPerBook) + soldEticketCount);
                inStmt.setInt(19, 1);
                inStmt.setString(20, scNo);
                inStmt.setDouble(21, soldPrice);
                inStmt.setInt(22, totWinners);
                inStmt.setDouble(23, totPrize);
                inStmt.setDouble(24, totPrice);
                inStmt.setDouble(25, mainPayout);
                inStmt.setDouble(26, specialPayout);
                inStmt.setInt(27, spcWinCount);
                inStmt.setString(28, no1);
                inStmt.setString(29, no2);
                inStmt.setString(30, no3);
                inStmt.setString(31, no4);
                inStmt.setString(32, drawTime);
                inStmt.setString(33, operator);
                inStmt.setString(34, scNo2);
                inStmt.setInt(35, spcWinCount2);
                
                result = inStmt.executeUpdate();
            } 

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getLWXmlWinnersOnlySpecial1(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier in (SELECT org_prize_code FROM prizing_tiers where int_game_code = ? and special_count = '1') " + 
                            "order by w.agent_code asc, cast(w.prize_tier as unsigned)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);
            ps.setString(3, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getLWXmlWinnersOnlySpecial2(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier in (SELECT org_prize_code FROM prizing_tiers where int_game_code = ? and special2_count = '1') " + 
                            "order by w.agent_code asc, cast(w.prize_tier as unsigned)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);
            ps.setString(3, lotCode);


            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
       
    public ResultSet getWinnersForDistrictwiseSummary(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL special_rpt_get_winners_districtwise_log(?,?)}");
            cs.setString(1, ticketCode);
            cs.setString(2, drawNo);
            
            result = cs.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int insertDrawPrizes(String ticketCode, String drawNo, String drawDate, String prizeCode, double prizeValue, String prizeDescription, int winCount, int winPCount, int winECount, int mainCount){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String inQuery = "INSERT INTO draw_prizes (int_game_code, draw_no, draw_date, prize_code, prize_value, prize_description, winner_count, print_count, e_count, main_count) VALUES "
                    + " (?,?,?,?,?,?,?,?,?,?)";
            PreparedStatement inStmt = con.prepareStatement(inQuery);
            inStmt.setString(1, ticketCode);
            inStmt.setString(2, drawNo);
            inStmt.setString(3, drawDate);
            inStmt.setString(4, prizeCode);
            inStmt.setDouble(5, prizeValue);
            inStmt.setString(6, prizeDescription);
            inStmt.setInt(7, winCount);
            inStmt.setInt(8, winPCount);
            inStmt.setInt(9, winECount);
            inStmt.setInt(10, mainCount);

            result = inStmt.executeUpdate();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int updateSuperJackpotPrize(String ticketCode, double nextSuper){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String query = "Update prizing_tiers SET prize_value = ? WHERE int_game_code = ? and org_prize_code = '1'";//super jackpot
            PreparedStatement ps = con.prepareStatement(query);
            ps.setDouble(1, nextSuper);
            ps.setString(2, ticketCode);

            result = ps.executeUpdate();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getXmlMainData(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL xml_get_winners(?,?)}");
            cs.setString(1, ticketCode);
            cs.setString(2, drawNo);
            
            result = cs.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    } 
    
    public ResultSet getSecChanceTempSummary(String ticketCode, String drawDate, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            //String query = "SELECT * FROM draw_second_chance WHERE int_game_code = ? and draw_date = ? and draw_no = ? ORDER BY id DESC;";
            String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_date = ? and draw_no = ? ORDER BY id DESC;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, ticketCode);
            ps.setString(2, drawDate);
            ps.setString(3, drawNo);
            
            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    } 
    
    public ResultSet getXmlAllPrizeTiers(String lotCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? ORDER BY prize_value DESC;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getLWXmlWinnersExceptSpecialAndMain(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM draw_prizes WHERE int_game_code = ? and draw_no = ?  and prize_code not in ('1', '2', '10') ORDER BY prize_code DESC;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getLWXmlWinnersOnlyJackpots(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "select * from prizing_tiers p " +
                            "left outer join games g on p.int_game_code = g.int_short_code " +
                            "left outer join winners w on p.org_prize_code = w.prize_tier " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where g.int_short_code = ? and w.draw_no = ? and p.org_prize_code = '2' " + 
                            "order by w.agent_code asc";            
            
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getLWXmlWinnersOnlySuperJackpot(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier = '1' " +
                            "order by w.agent_code asc";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getKPXmlWinnersExceptSpecialAndMain(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM draw_prizes WHERE int_game_code = ? and draw_no = ?  and prize_code not in ('1', '2', '3', '4', '5') ORDER BY prize_code DESC;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getKPXmlWinnersByTier(String lotCode, String drawNo, String tierCode){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier = ? " +
                            "order by w.agent_code asc";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);
            ps.setString(3, tierCode);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getKPXmlWinnersT5(String lotCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier in ('5', '19') " +
                            "order by w.agent_code asc";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getDayCodeByTicketAndDay(String ticket_code, String day){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL get_day_code_by_ticket_day(?,?)}");
            cs.setString(1, ticket_code);
            cs.setString(2, day);
            
            result = cs.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getPrizeTiers(String ticket_code, int numCnt, int letCnt, int symCnt, int spCnt){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL get_prize_tier_by_game(?,?,?,?,?)}");
            cs.setString(1, ticket_code);
            cs.setInt(2, numCnt);
            cs.setInt(3, letCnt);
            cs.setInt(4, symCnt);
            cs.setInt(5, spCnt);
            
            result = cs.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }    
    
    public int deleteDrawDetails(String lotCode, String drawNo){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            //deleting draw
            String query1 = "delete from lottery_new.draws where int_game_code = ? and draw_no = ? and id > 0 order by id desc limit 1;";
            PreparedStatement ps1 = con.prepareStatement(query1);
            ps1.setString(1, lotCode);
            ps1.setString(2, drawNo);
            
            //deleting draw prizes
            String query2 = "delete from lottery_new.draw_prizes where int_game_code = ? and draw_no = ? and id > 0;";
            PreparedStatement ps2 = con.prepareStatement(query2);
            ps2.setString(1, lotCode);
            ps2.setString(2, drawNo);
            
            //deleting draw winners
            String query3 = "delete from lottery_new.winners where int_game_code = ? and draw_no = ? and id > 0;";
            PreparedStatement ps3 = con.prepareStatement(query3);
            ps3.setString(1, lotCode);
            ps3.setString(2, drawNo);
            
            //deleting temp winners
            String query4 = "delete from lottery_new.winners_temp where int_game_code = ? and draw_no = ? and id > 0;";
            PreparedStatement ps4 = con.prepareStatement(query4);
            ps4.setString(1, lotCode);
            ps4.setString(2, drawNo);

            result = ps1.executeUpdate() + ps2.executeUpdate() + ps3.executeUpdate() + ps4.executeUpdate();
            System.out.println("Draw details deleted");

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getAccessDetails(String username, String password){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from users where user = ? and pass = ? order by id asc limit 1;");
            ps.setString(1, username);
            ps.setString(2, password);
            
            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        } 
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }    
    
    public ResultSet getLastActualDrawNoForToday(String ticketCode, String drawDate){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_type = 'actual' and draw_date = ? order by id desc limit 1;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, ticketCode);
            ps.setString(2, drawDate);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int deleteDrawAndUpdateJackpot(String lotCode, String drawNo, String lastSuper, String drawDate){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            //deleting draw
            String query1 = "delete from lottery_new.draws where int_game_code = ? and draw_no = ? and id > 0 order by id desc limit 1;";
            PreparedStatement ps1 = con.prepareStatement(query1);
            ps1.setString(1, lotCode);
            ps1.setString(2, drawNo);
            
            //deleting draw prizes
            String query2 = "delete from lottery_new.draw_prizes where int_game_code = ? and draw_no = ? and id > 0;";
            PreparedStatement ps2 = con.prepareStatement(query2);
            ps2.setString(1, lotCode);
            ps2.setString(2, drawNo);
            
            //deleting draw winners
            String query3 = "delete from lottery_new.winners where int_game_code = ? and draw_no = ? and id > 0;";
            PreparedStatement ps3 = con.prepareStatement(query3);
            ps3.setString(1, lotCode);
            ps3.setString(2, drawNo);
            
            //update jackpot prize to last super
            String query4 = "update lottery_new.prizing_tiers set prize_value = ? where int_game_code = ? and org_prize_code = '1';";
            PreparedStatement ps4 = con.prepareStatement(query4);
            ps4.setString(1, lastSuper);
            ps4.setString(2, lotCode);

            result = ps1.executeUpdate() + ps2.executeUpdate() + ps3.executeUpdate()+ ps4.executeUpdate();
            System.out.println("Draw details deleted");

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public int deleteLiveMode(){
        
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String curd = new SimpleDateFormat("yyyy/MM/dd").format(new Date());
            //delete live mode
            String query5 = "delete from lottery_new.live where date = ? and id > 0;";
            PreparedStatement ps5 = con.prepareStatement(query5);
            ps5.setString(1, curd);
            ps5.executeUpdate();
            System.out.println("Live Mode deleted.");

        } catch (SQLException e) {
            System.out.println(e);
        } catch (Exception c) {
            System.out.println(c);
        }
        
        return result;
    }
    
    public int insertLiveMode(){
        int result = 0;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String query = "insert into live (id, date, is_live) values (id, curdate(), 'Y')";
            PreparedStatement ps = con.prepareStatement(query);

            result = ps.executeUpdate();
            System.out.println("Live Mode inserted.");

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
    
    public ResultSet getLiveMode(){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            
            String query = "select * from live where date = curdate() order by id desc limit 1";
            PreparedStatement ps = con.prepareStatement(query);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
        
    public ResultSet getExtFilePathsByType(String type){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT * FROM file_paths WHERE type = ?;";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, type);

            result = ps.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    }
}
