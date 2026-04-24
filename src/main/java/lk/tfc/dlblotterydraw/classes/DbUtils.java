package lk.tfc.dlblotterydraw.classes;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class DbUtils {
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(DbUtils.class);
    
    public List<String[]> getConfig(){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM lottery_new.config;";
            
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)){

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("SFTP_SERVER"), //0
                        rs.getString("SFTP_PASSWORD"), //1
                        rs.getString("SECOND_SFTP_SERVER"), //2
                        rs.getString("SECOND_SFTP_PASSWORD"), //3
                        rs.getString("KP_MONDAY"), //4
                        rs.getString("KP_TUESDAY"), //5
                        rs.getString("KP_WEDNESDAY"), //6
                        rs.getString("KP_THURSDAY"), //7
                        rs.getString("KP_FRIDAY"), //8
                        rs.getString("KP_SATURDAY"), //9
                        rs.getString("KP_SUNDAY"), //10
                        rs.getString("LW_MONDAY"), //11
                        rs.getString("LW_TUESDAY"), //12
                        rs.getString("LW_WEDNESDAY"), //13
                        rs.getString("LW_THURSDAY"), //14
                        rs.getString("LW_FRIDAY"), //15
                        rs.getString("LW_SATURDAY"), //16
                        rs.getString("LW_SUNDAY"), //17
                        rs.getString("LOCAL_LW_DIR"), //18
                        rs.getString("LOCAL_KP_DIR"), //19
                        rs.getString("LOCAL_AGENT_DIR"), //20
                        rs.getString("LOCAL_NOT_VALID_DIR"), //21
                        rs.getString("TEMP_DIR"), //22
                        rs.getString("TEMP_DIR2"), //23
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    }
    
    public List<String[]> getLotteryNames(){
        
        List<String[]> list = new ArrayList<>();
        
        String query = "SELECT * FROM lottery_new.games;";
            
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String tik = rs.getString("int_short_code") + "-" + rs.getString("known_name");
                    list.add(new String[]{tik});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    }
    
    public String getLastDrawNoByLotteryCode(String lotCode, String drawType){
        
        String drawNo = "0";
        try {
            String query = "SELECT draw_no, draw_date FROM draws WHERE int_game_code = ? AND draw_type = ? ORDER BY draw_no DESC LIMIT 1;";
            
            try (Connection con = DbConfig.getConnection();
                PreparedStatement ps = con.prepareStatement(query)) {
                ps.setString(1, lotCode);
                ps.setString(2, drawType);

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs != null && rs.next()) {
                        drawNo = rs.getString("draw_no");
                    }
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return drawNo;
    }
        
    public boolean getDrawCompletedByTicketAndDrawNos(String lotCode, String drawNo){
        boolean isCompleted = false;
        
        String query = "SELECT * FROM draws WHERE int_game_code = ? AND draw_no = ? ORDER BY draw_no DESC LIMIT 1;";
            
        try (Connection con = DbConfig.getConnection();
                PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    isCompleted = true;
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return isCompleted;
    }
        
    public double getNextSuperByLotteryCode(String lotCode){
        double nextsuper = 0;
        String query = "SELECT next_super FROM draws WHERE int_game_code = ? ORDER BY draw_no DESC LIMIT 1;";
            
        try (Connection con = DbConfig.getConnection();
                PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, lotCode);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    nextsuper = rs.getDouble("next_super");
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return nextsuper;
    }
    
    public double getBaseSuperPriceByLotteryCode(String lotCode){
        double baseSuper = 0;
        String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? ORDER BY prize_value DESC LIMIT 1;";
            
        try (Connection con = DbConfig.getConnection();
                PreparedStatement ps = con.prepareStatement(query)){
            ps.setString(1, lotCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    baseSuper = rs.getDouble("prize_value");
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return baseSuper;
    }
    
    public List<String[]> getPrizeTiersViewOnlyByLotteryCode(String lotCode){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? and is_view = 1 ORDER BY prize_value DESC;";
        
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, lotCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String val = rs.getString("prize_value");
                    String tierCode = rs.getString("org_prize_code");
                    String matches = rs.getString("description");

                    list.add(new String[]{val, tierCode, matches});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getAllPrizeTiersByLotteryCode(String lotCode){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? ORDER BY prize_value DESC;";
        
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, lotCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new String[]{rs.getString("num_count"), rs.getString("letter_count"), rs.getString("symbol_count"), rs.getString("special_count"), rs.getString("special2_count"), rs.getString("org_prize_code"), rs.getString("prize_value")});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
//    public ResultSet getSecondChangeRangeByLotteryCode(String lotCode){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            String query = "SELECT * FROM games WHERE int_short_code = ?;";
//            PreparedStatement ps = con.prepareStatement(query);
//            ps.setString(1, lotCode);
//
//            result = ps.executeQuery();
//
//        } catch (SQLException e) {
//            log.error("Error from DB", e);
//        }
//        catch (Exception c) {
//            log.error("Error ", c);
//        }
//        
//        return result;
//    }
    
    public List<String[]> getGameDetailsByCode(String ticketCode){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM games WHERE int_short_code = ?";
        
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, ticketCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new String[]{
                        rs.getString("known_name"), //0
                        rs.getString("known_name_sinhala"), //1
                        rs.getString("known_name_tamil"), //2
                        rs.getString("int_short_code"), //3
                        rs.getString("org_short_code"), //4
                        rs.getString("org_index_code"), //5
                        rs.getString("retail_price"), //6
                        rs.getString("sc_status"), //7
                        rs.getString("sc_start"), //8
                        rs.getString("sc_end"), //9
                        rs.getString("percentage"), //10
                        rs.getString("base_super"), //11
                        rs.getString("ball_count"), //12
                        rs.getString("tickets_per_book"), //13
                        rs.getString("active_status"), //14
                        rs.getString("special_prize"), //15
                        rs.getString("sc_status_2"), //16
                        rs.getString("sc_start_2"), //17
                        rs.getString("sc_end_2"), //18
                        rs.getString("special_prize_2"), //19
                        rs.getString("print_ticket_end") //20
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    } 
        
//    public ResultSet getDrawDetailsByCodeAndDrawNo(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_no = ? and status = 1;";
//            PreparedStatement ps = con.prepareStatement(query);
//            ps.setString(1, ticketCode);
//            ps.setString(2, drawNo);
//
//            result = ps.executeQuery();
//
//        } catch (SQLException e) {
//            log.error("Error from DB", e);
//        }
//        catch (Exception c) {
//            log.error("Error ", c);
//        } 
//        
//        return result;
//    }
    
    public List<String[]> getJsonWinningNos(String ticketCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "";
        
            if(ticketCode.equals("LW")){
                query = "{CALL special_json_get_winning_nos(?,?)}";
            }
            else{
                query = "{CALL json_get_winning_nos(?,?)}";
            }
            
        try (Connection con = DbConfig.getConnection();
             CallableStatement cs = con.prepareCall(query)) {
                        
            cs.setString(1, ticketCode);
            cs.setString(2, drawNo);

            try (ResultSet rs = cs.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{rs.getString("type"), rs.getString("code"), rs.getString("no_value"), rs.getString("description")});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getJsonPrizeTiers(String lotCode){
        
        String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? and is_view = 1 ORDER BY prize_value DESC;";
        List<String[]> list = new ArrayList<>();
        
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, lotCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{rs.getString("org_prize_code"), rs.getString("prize_type"), rs.getString("prize_description"), rs.getString("prize_value")});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getJsonThisDrawPrize(String ticketCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_no = ? and status = 1 ORDER BY id DESC LIMIT 1;";
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, ticketCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{rs.getString("total_price"), rs.getString("today_super")});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    }
    
    public List<String[]> getJsonNextDrawPrize(String ticketCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_no = ? and status = 1 ORDER BY id DESC LIMIT 1;";
            
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, ticketCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{rs.getString("next_super")});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getJsonFileCategory(String ticketCode){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM file_category WHERE int_game_code = ?;";
        
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, ticketCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{rs.getString("keyword"), rs.getString("type"), rs.getString("description")});
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
//    public ResultSet getLWXmlWinnersOnlySpecial1(String lotCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            String query = "SELECT * FROM winners w " +
//                            "left outer join games g on w.prize_value = g.special_prize " +
//                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
//                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier in (SELECT org_prize_code FROM prizing_tiers where int_game_code = ? and special_count = '1') " + 
//                            "order by w.agent_code asc, cast(w.prize_tier as unsigned)";
//            PreparedStatement ps = con.prepareStatement(query);
//            ps.setString(1, lotCode);
//            ps.setString(2, drawNo);
//            ps.setString(3, lotCode);
//
//            result = ps.executeQuery();
//
//        } catch (SQLException e) {
//            log.error("Error from DB", e);
//        }
//        catch (Exception c) {
//            log.error("Error ", c);
//        }
//        
//        return result;
//    }
//    
//    public ResultSet getLWXmlWinnersOnlySpecial2(String lotCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            String query = "SELECT * FROM winners w " +
//                            "left outer join games g on w.prize_value = g.special_prize " +
//                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
//                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier in (SELECT org_prize_code FROM prizing_tiers where int_game_code = ? and special2_count = '1') " + 
//                            "order by w.agent_code asc, cast(w.prize_tier as unsigned)";
//            PreparedStatement ps = con.prepareStatement(query);
//            ps.setString(1, lotCode);
//            ps.setString(2, drawNo);
//            ps.setString(3, lotCode);
//
//
//            result = ps.executeQuery();
//
//        } catch (SQLException e) {
//            log.error("Error from DB", e);
//        }
//        catch (Exception c) {
//            log.error("Error ", c);
//        }
//        
//        return result;
//    }
       
//    public List<String[]> getWinnersForDistrictwiseSummary(String ticketCode, String drawNo){
//        
//        List<String[]> list = new ArrayList<>();
//        try (Connection con = DbConfig.getConnection();
//             CallableStatement cs = con.prepareCall("{CALL special_rpt_get_winners_districtwise_log(?,?)}")) {
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//            
//            try (ResultSet rs = cs.executeQuery()) {
//                while (rs != null && rs.next()) {
//                    //list.add(new String[]{rs.getString("keyword"), rs.getString("type"), rs.getString("description")});
//                }
//            }
//
//        } catch (SQLException e) {
//            log.error("Error from DB", e);
//        }
//        catch (Exception c) {
//            log.error("Error ", c);
//        }
//        
//        return list;
//    }
    
    public List<String[]> getXmlMainData(String ticketCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        try (Connection con = DbConfig.getConnection();
             CallableStatement cs = con.prepareCall("{CALL xml_get_winners(?,?)}")){
            
            cs.setString(1, ticketCode);
            cs.setString(2, drawNo);
            
            try (ResultSet rs = cs.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("known_name"), //0
                        rs.getString("draw_no"),//1
                        rs.getString("special_no"),//2 
                        rs.getString("special_no_2"), //3
                        rs.getString("special_winner_count"), //4
                        rs.getString("special_winner_count_2"), //5
                        rs.getString("day_color"), //6
                        rs.getString("today_super"), //7
                        rs.getString("english"), //8
                        rs.getString("no1"), //9
                        rs.getString("no2"), //10
                        rs.getString("no3"), //11
                        rs.getString("no4"), //12
                        rs.getString("total_price"), //13
                        rs.getString("total_winners"), //14
                        rs.getString("next_draw_date"), //15
                        rs.getString("next_day_color"), //16
                        rs.getString("next_super"),//17
                        rs.getString("super_no")//18
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    } 
    
//    public ResultSet getSecChanceTempSummary(String ticketCode, String drawDate, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            //String query = "SELECT * FROM draw_second_chance WHERE int_game_code = ? and draw_date = ? and draw_no = ? ORDER BY id DESC;";
//            String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_date = ? and draw_no = ? ORDER BY id DESC;";
//            PreparedStatement ps = con.prepareStatement(query);
//            ps.setString(1, ticketCode);
//            ps.setString(2, drawDate);
//            ps.setString(3, drawNo);
//            
//            result = ps.executeQuery();
//
//        } catch (SQLException e) {
//            log.error("Error from DB", e);
//        }
//        catch (Exception c) {
//            log.error("Error ", c);
//        } 
//        
//        return result;
//    } 
    
    public List<String[]> getXmlAllPrizeTiers(String lotCode){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM prizing_tiers WHERE int_game_code = ? ORDER BY prize_value DESC;";
        
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, lotCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("org_prize_code"), //0
                        rs.getString("prize_value")//1
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getLWXmlWinnersExceptSpecialAndMain(String lotCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM draw_prizes WHERE int_game_code = ? and draw_no = ?  and prize_code not in ('1', '2', '10') ORDER BY prize_code DESC;";
            
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("prize_code"), //0
                        rs.getString("prize_value"), //1
                        rs.getString("winner_count"), //2
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    }
    
    public List<String[]> getLWXmlWinnersOnlyJackpots(String lotCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "select * from prizing_tiers p " +
                            "left outer join games g on p.int_game_code = g.int_short_code " +
                            "left outer join winners w on p.org_prize_code = w.prize_tier " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where g.int_short_code = ? and w.draw_no = ? and p.org_prize_code = '2' " + 
                            "order by w.agent_code asc";   
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("agent_code"), //0
                        rs.getString("agent_name_en"), //1
                        rs.getString("agent_name_sin_ttf"), //2
                        rs.getString("agent_name_tm"), //3
                        rs.getString("agent_adrs_en"), //4
                        rs.getString("agent_adrs_sin_ttf"), //5
                        rs.getString("agent_adrs_tm"), //6
                        rs.getString("district") //7
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getLWXmlWinnersOnlySuperJackpot(String lotCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier = '1' " +
                            "order by w.agent_code asc";
            
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("agent_code"), //0
                        rs.getString("agent_name_en"), //1
                        rs.getString("agent_name_sin_ttf"), //2
                        rs.getString("agent_name_tm"), //3
                        rs.getString("agent_adrs_en"), //4
                        rs.getString("agent_adrs_sin_ttf"), //5
                        rs.getString("agent_adrs_tm"), //6
                        rs.getString("district") //7
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    }
    
    public List<String[]> getKPXmlWinnersExceptSpecialAndMain(String lotCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM draw_prizes WHERE int_game_code = ? and draw_no = ?  and prize_code not in ('1', '2', '3', '4', '5') ORDER BY prize_code DESC;";
            
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("prize_code"), //0
                        rs.getString("prize_value"), //1
                        rs.getString("winner_count"), //2
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getKPXmlWinnersByTier(String lotCode, String drawNo, String tierCode){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier = ? " +
                            "order by w.agent_code asc";
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);
            ps.setString(3, tierCode);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("agent_code"), //0
                        rs.getString("agent_name_en"), //1
                        rs.getString("agent_name_sin_ttf"), //2
                        rs.getString("agent_name_tm"), //3
                        rs.getString("agent_adrs_en"), //4
                        rs.getString("agent_adrs_sin_ttf"), //5
                        rs.getString("agent_adrs_tm"), //6
                        rs.getString("district") //7
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getKPXmlWinnersT5(String lotCode, String drawNo){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM winners w " +
                            "left outer join games g on w.prize_value = g.special_prize " +
                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
                            "where w.int_game_code = ? and w.draw_no = ? and prize_tier in ('5', '19') " +
                            "order by w.agent_code asc";
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, lotCode);
            ps.setString(2, drawNo);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("agent_code"), //0
                        rs.getString("agent_name_en"), //1
                        rs.getString("agent_name_sin_ttf"), //2
                        rs.getString("agent_name_tm"), //3
                        rs.getString("agent_adrs_en"), //4
                        rs.getString("agent_adrs_sin_ttf"), //5
                        rs.getString("agent_adrs_tm"), //6
                        rs.getString("district") //7
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    }
    
    public List<String[]> getDayCodeByTicketAndDay(String ticket_code, String day){
        
        List<String[]> list = new ArrayList<>();
        
        try (Connection con = DbConfig.getConnection();
             CallableStatement cs = con.prepareCall("{CALL get_day_code_by_ticket_day(?,?)}")){
            
            cs.setString(1, ticket_code);
            cs.setString(2, day);
            
            try (ResultSet rs = cs.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("day_code"), //0
                        rs.getString("day_index") //1
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getPrizeTiers(String ticket_code, int numCnt, int letCnt, int symCnt, int spCnt){
        
        List<String[]> list = new ArrayList<>();
        try (Connection con = DbConfig.getConnection();
             CallableStatement cs = con.prepareCall("{CALL get_prize_tier_by_game(?,?,?,?,?)}")){
            
            cs.setString(1, ticket_code);
            cs.setInt(2, numCnt);
            cs.setInt(3, letCnt);
            cs.setInt(4, symCnt);
            cs.setInt(5, spCnt);
            
            try (ResultSet rs = cs.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("day_code"), //0
                        rs.getString("day_index") //1
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }    
    
    public List<String[]> getAccessDetails(String username, String password){
        
        List<String[]> list = new ArrayList<>();
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement("select * from users where user = ? and pass = ? order by id asc limit 1;")){
            
            ps.setString(1, username);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("pass") //0
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }    
    
    public List<String[]> getLastActualDrawNoForToday(String ticketCode, String drawDate){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM draws WHERE int_game_code = ? and draw_type = 'actual' and draw_date = ? order by id desc limit 1;";
            
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, ticketCode);
            ps.setString(2, drawDate);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("draw_no"), //0
                        rs.getString("next_super"), //1
                        rs.getString("today_super"), //2
                        rs.getString("no1"), //3
                        rs.getString("no2"), //4
                        rs.getString("no3"), //5
                        rs.getString("no4"), //6
                        rs.getString("super_no"), //7
                        rs.getString("special_no"), //8
                        rs.getString("special_no_2"), //9
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    public List<String[]> getLiveMode(){
        
        List<String[]> list = new ArrayList<>();
        String query = "select * from live where date = curdate() order by id desc limit 1";
        
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("live_operator"), //0
                        rs.getString("is_live") //1
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } 
        
        return list;
    }
        
    public List<String[]> getExtFilePathsByType(String type){
        
        List<String[]> list = new ArrayList<>();
        String query = "SELECT * FROM file_paths WHERE type = ?;";
            
        try (Connection con = DbConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(query)){
            
            ps.setString(1, type);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs != null && rs.next()) {
                    list.add(new String[]{ 
                        rs.getString("path"), //0
                        rs.getString("username"), //1
                        rs.getString("password") //2
                    });
                }
            }

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        
        return list;
    }
    
    
    
    public int insertPrizeWinners(String ticketCode, String drawNo, String drawDate, String bookNo, String ticketNo, String prizeTier, String prizeValue, 
                                        String agentCode, String nameEn, String adrsEn, String nameSin, String adrsSin, String nameTam, String adrsTam, 
                                        String ticketType, String nameSinTtf, String adrsSinTtf){
        int result = 0;
        Connection con = null;
        PreparedStatement chkStmt = null;
        PreparedStatement inStmt = null;
        ResultSet rs = null;
    
        try {
            con = DbConfig.getConnection();
            
            String chkQuery = "SELECT COUNT(*) FROM winners WHERE ticket_no = ? and draw_date = ? and draw_no = ? and int_game_code = ?";
            chkStmt = con.prepareStatement(chkQuery);
            chkStmt.setString(1, ticketNo);
            chkStmt.setString(2, drawDate);
            chkStmt.setString(3, drawNo);
            chkStmt.setString(4, ticketCode);
            rs = chkStmt.executeQuery();
            
            rs.next();
            int count = rs.getInt(1);
            
            if (count == 0) {
                String inQuery = "INSERT INTO winners (int_game_code, draw_no, book_no, ticket_no, prize_tier, prize_value, agent_code, "
                                    + " agent_name_en, agent_adrs_en, agent_name_sin, agent_adrs_sin, agent_name_tm, agent_adrs_tm, draw_date, "
                                    + "ticket_type, agent_name_sin_ttf, agent_adrs_sin_ttf) VALUES "
                                    + " (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
                inStmt = con.prepareStatement(inQuery);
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
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (chkStmt != null) chkStmt.close(); } catch (Exception e) {}
            try { if (inStmt != null) inStmt.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int insertTempSpecialDrawDetails(String ticketCode, String drawNo, String drawDate,String scNo, String scNo2, int scCnt, int scCnt2, String drawTime, String operator){
        int result = 0;
        Connection con = null;
        PreparedStatement chkStmt = null;
        PreparedStatement inStmt = null;
        
        try {
            con = DbConfig.getConnection();
            
            String chkQuery = "DELETE FROM draw_second_chance WHERE int_game_code = ? and draw_date = ? and draw_no = ? and id > 0";
            chkStmt = con.prepareStatement(chkQuery);
            chkStmt.setString(1, ticketCode);
            chkStmt.setString(2, drawDate);
            chkStmt.setString(3, drawNo);
            chkStmt.executeUpdate();

            String inQuery = "INSERT INTO draw_second_chance (int_game_code, draw_date, draw_no, sc_no_1, sc_win_count_1, sc_no_2, sc_win_count_2, "
                    + "draw_time, operator) VALUES "
                    + " (?,?,?,?,?,?,?,?,?)";
            inStmt = con.prepareStatement(inQuery);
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
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
            try { if (chkStmt != null) chkStmt.close(); } catch (Exception e) {}
            try { if (inStmt != null) inStmt.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int insertTempSpecialPrizeWinners(String ticketCode, String drawNo, String drawDate, String bookNo, String ticketNo, String prizeTier, String prizeValue, 
                                        String agentCode, String nameEn, String adrsEn, String nameSin, String adrsSin, String nameTam, String adrsTam, 
                                        String ticketType, String nameSinTtf, String adrsSinTtf, int rcCnt, String scNo, String scNo2, String drawTime, String operator){
        int result = 0;
        Connection con = null;
        PreparedStatement chkStmt = null;
        PreparedStatement inStmt = null;
        
        try {
            con = DbConfig.getConnection();
            
            if (rcCnt == 1) {
                String chkQuery = "DELETE FROM winners_temp WHERE int_game_code = ? and draw_date = ? and draw_no = ? and id > 0";
                chkStmt = con.prepareStatement(chkQuery);
                chkStmt.setString(1, ticketCode);
                chkStmt.setString(2, drawDate);
                chkStmt.setString(3, drawNo);
                chkStmt.executeUpdate();
            }

            String inQuery = "INSERT INTO winners_temp (int_game_code, draw_no, book_no, ticket_no, prize_tier, prize_value, agent_code, "
                    + " agent_name_en, agent_adrs_en, agent_name_sin, agent_adrs_sin, agent_name_tm, agent_adrs_tm, draw_date, "
                    + "ticket_type, agent_name_sin_ttf, agent_adrs_sin_ttf, special_no, draw_time, operator, special_no_2) VALUES "
                    + " (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            inStmt = con.prepareStatement(inQuery);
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
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
            try { if (chkStmt != null) chkStmt.close(); } catch (Exception e) {}
            try { if (inStmt != null) inStmt.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int insertLiveOperator(String drawDate, String operator){
        int result = 0;
        Connection con = null;
        PreparedStatement inStmt = null;
        
        try {
            con = DbConfig.getConnection();

            String query = "UPDATE live SET `live_operator` = ? WHERE `date` = ?;";
            inStmt = con.prepareStatement(query);
            inStmt.setString(1, operator);
            inStmt.setString(2, drawDate);

            result = inStmt.executeUpdate();

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
            try { if (inStmt != null) inStmt.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int deleteDrawDetails(String lotCode, String drawNo){
        int result = 0;
        Connection con = null;
        PreparedStatement ps1 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        PreparedStatement ps4 = null;
        
        try {
            con = DbConfig.getConnection();
            
            //deleting draw
            String query1 = "delete from lottery_new.draws where int_game_code = ? and draw_no = ? and id > 0 order by id desc limit 1;";
            ps1 = con.prepareStatement(query1);
            ps1.setString(1, lotCode);
            ps1.setString(2, drawNo);
            
            //deleting draw prizes
            String query2 = "delete from lottery_new.draw_prizes where int_game_code = ? and draw_no = ? and id > 0;";
            ps2 = con.prepareStatement(query2);
            ps2.setString(1, lotCode);
            ps2.setString(2, drawNo);
            
            //deleting draw winners
            String query3 = "delete from lottery_new.winners where int_game_code = ? and draw_no = ? and id > 0;";
            ps3 = con.prepareStatement(query3);
            ps3.setString(1, lotCode);
            ps3.setString(2, drawNo);
            
            //deleting temp winners
            String query4 = "delete from lottery_new.winners_temp where int_game_code = ? and draw_no = ? and id > 0;";
            ps4 = con.prepareStatement(query4);
            ps4.setString(1, lotCode);
            ps4.setString(2, drawNo);

            result = ps1.executeUpdate() + ps2.executeUpdate() + ps3.executeUpdate() + ps4.executeUpdate();
            log.info("Draw details deleted");

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
	            try { if (ps1 != null) ps1.close(); } catch (Exception e) {}
	            try { if (ps2 != null) ps2.close(); } catch (Exception e) {}
	            try { if (ps3 != null) ps3.close(); } catch (Exception e) {}
	            try { if (ps4 != null) ps4.close(); } catch (Exception e) {}
	            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int deleteDrawAndUpdateJackpot(String lotCode, String drawNo, String lastSuper, String drawDate){
        int result = 0;
        Connection con = null;
        PreparedStatement ps1 = null;
        PreparedStatement ps2 = null;
        PreparedStatement ps3 = null;
        PreparedStatement ps4 = null;
        
        try {
            con = DbConfig.getConnection();
            
            //deleting draw
            String query1 = "delete from lottery_new.draws where int_game_code = ? and draw_no = ? and id > 0 order by id desc limit 1;";
            ps1 = con.prepareStatement(query1);
            ps1.setString(1, lotCode);
            ps1.setString(2, drawNo);
            
            //deleting draw prizes
            String query2 = "delete from lottery_new.draw_prizes where int_game_code = ? and draw_no = ? and id > 0;";
            ps2 = con.prepareStatement(query2);
            ps2.setString(1, lotCode);
            ps2.setString(2, drawNo);
            
            //deleting draw winners
            String query3 = "delete from lottery_new.winners where int_game_code = ? and draw_no = ? and id > 0;";
            ps3 = con.prepareStatement(query3);
            ps3.setString(1, lotCode);
            ps3.setString(2, drawNo);
            
            //update jackpot prize to last super
            String query4 = "update lottery_new.prizing_tiers set prize_value = ? where int_game_code = ? and org_prize_code = '1';";
            ps4 = con.prepareStatement(query4);
            ps4.setString(1, lastSuper);
            ps4.setString(2, lotCode);

            result = ps1.executeUpdate() + ps2.executeUpdate() + ps3.executeUpdate()+ ps4.executeUpdate();
            log.info("Draw details deleted");

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
	            try { if (ps1 != null) ps1.close(); } catch (Exception e) {}
	            try { if (ps2 != null) ps2.close(); } catch (Exception e) {}
	            try { if (ps3 != null) ps3.close(); } catch (Exception e) {}
	            try { if (ps4 != null) ps4.close(); } catch (Exception e) {}
	            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int deleteLiveMode(){
        
        int result = 0;
        Connection con = null;
        PreparedStatement ps5 = null;

        try {
            con = DbConfig.getConnection();
            
            String curd = new SimpleDateFormat("yyyy/MM/dd").format(new Date());
            //delete live mode
            String query5 = "delete from lottery_new.live where date = ? and id > 0;";
            ps5 = con.prepareStatement(query5);
            ps5.setString(1, curd);
            ps5.executeUpdate();
            log.info("Live Mode deleted.");

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }finally {
	            try { if (ps5 != null) ps5.close(); } catch (Exception e) {}
	            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int insertLiveMode(){
        int result = 0;
        Connection con = null;
        PreparedStatement ps = null;
        
        try {
            con = DbConfig.getConnection();
            
            String query = "insert into live (id, date, is_live) values (id, curdate(), 'Y')";
            ps = con.prepareStatement(query);

            result = ps.executeUpdate();
            log.info("Live Mode inserted.");

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
	            try { if (ps != null) ps.close(); } catch (Exception e) {}
	            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int insertDrawPrizes(String ticketCode, String drawNo, String drawDate, String prizeCode, double prizeValue, String prizeDescription, int winCount, int winPCount, int winECount, int mainCount){
        int result = 0;
        Connection con = null;
        PreparedStatement inStmt = null;
        
        try {
            con = DbConfig.getConnection();
            
            String inQuery = "INSERT INTO draw_prizes (int_game_code, draw_no, draw_date, prize_code, prize_value, prize_description, winner_count, print_count, e_count, main_count) VALUES "
                    + " (?,?,?,?,?,?,?,?,?,?)";
            inStmt = con.prepareStatement(inQuery);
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
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        }
        finally {
	            try { if (inStmt != null) inStmt.close(); } catch (Exception e) {}
	            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
    public int updateSuperJackpotPrize(String ticketCode, double nextSuper){
        int result = 0;
        Connection con = null;
        PreparedStatement ps = null;
        
        try {
            con = DbConfig.getConnection();
            
            String query = "Update prizing_tiers SET prize_value = ? WHERE int_game_code = ? and org_prize_code = '1'";//super jackpot
            ps = con.prepareStatement(query);
            ps.setDouble(1, nextSuper);
            ps.setString(2, ticketCode);

            result = ps.executeUpdate();

        } catch (SQLException e) {
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
	            try { if (ps != null) ps.close(); } catch (Exception e) {}
	            try { if (con != null) con.close(); } catch (Exception e) {}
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
        PreparedStatement chkStmt = null;
        PreparedStatement inStmt = null;
        
        try {
            con = DbConfig.getConnection();
            
            String chkQuery = "SELECT COUNT(*) FROM draws WHERE draw_no = ?";
            chkStmt = con.prepareStatement(chkQuery);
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
                inStmt = con.prepareStatement(inQuery);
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
                
                int totalTickets;
                try {
                    int product = Math.multiplyExact(soldBookCount, ticketsPerBook);
                    totalTickets = Math.addExact(product, soldEticketCount);

                } catch (ArithmeticException e) {
                    log.error("Integer overflow while calculating total tickets: soldBookCount={}, ticketsPerBook={}, soldEticketCount={}",
                            soldBookCount, ticketsPerBook, soldEticketCount, e);
                    throw new IllegalArgumentException("Total tickets calculation overflow", e);
                }

                inStmt.setInt(18, totalTickets);
                
                //inStmt.setInt(18, (soldBookCount * ticketsPerBook) + soldEticketCount);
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
            log.error("Error from DB", e);
        }
        catch (Exception c) {
            log.error("Error ", c);
        } finally {
            try { if (chkStmt != null) chkStmt.close(); } catch (Exception e) {}
            try { if (inStmt != null) inStmt.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
        
        return result;
    }
    
}
