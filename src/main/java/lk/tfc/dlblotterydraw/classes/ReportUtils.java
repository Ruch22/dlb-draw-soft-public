package lk.tfc.dlblotterydraw.classes;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReportUtils {
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(ReportUtils.class);
    
    public List<int[]> getLatestTempSpecialDrawWinners(String ticketCode, String drawDate, String drawNo){
        
        List<int[]> list = new ArrayList<>();
            
        String query = "SELECT special_no, count(*) as count " +
                            "FROM winners_temp w " +
                            "WHERE w.int_game_code = ? and w.draw_date = ? and w.draw_no = ?" +
                            "Group by w.int_game_code, w.draw_date, w.draw_no, w.special_no";
        
        try (Connection con = DbConfig.getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, ticketCode);
            ps.setString(2, drawDate);
            ps.setString(3, drawNo);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int specialNo = rs.getInt("special_no");
                    int count = rs.getInt("count");

                    list.add(new int[]{specialNo, count});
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
    
    public int getAllLotSummaryRowCount(String ticketCode, String drawNo) {
        String query;
        int cnt = 0;

        if ("LW".equals(ticketCode)) {
            query = "{CALL special_rpt_get_all_lot_summary(?,?)}";
        } else {
            query = "{CALL rpt_get_all_lot_summary(?,?)}";
        }

        try (Connection con = DbConfig.getConnection();
             CallableStatement cs = con.prepareCall(query)) {

            cs.setString(1, ticketCode);
            cs.setString(2, drawNo);

            try (ResultSet rs = cs.executeQuery()) {
                while (rs != null && rs.next()) {
                    cnt++;
                }
            }
            
            return cnt;

        } catch (SQLException e) {
            log.error("DB error in getAllLotSummaryRowCount", e);
            return 0;
        } catch (Exception e) {
            log.error("Unexpected error", e);
            return 0;
        }
    }
    
    public List<Map<String, Object>> getPrizeDetails(String ticketCode, String drawNo) {
        List<Map<String, Object>> list = new ArrayList<>();
        String query = "";
        
        if (ticketCode.equals("LW")){
            query = "{CALL special_rpt_get_prize(?,?)}";
        }
        else if (ticketCode.equals("KP")){
            query = "{CALL rpt_get_prize(?,?)}";
        }

        try (Connection con = DbConfig.getConnection();
             CallableStatement cs = con.prepareCall(query)) {

            cs.setString(1, ticketCode);
            cs.setString(2, drawNo);

            try (ResultSet rs = cs.executeQuery()) {

                ResultSetMetaData meta = rs.getMetaData();
                int columnCount = meta.getColumnCount();

                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    for (int i = 1; i <= columnCount; i++) {
                        row.put(meta.getColumnLabel(i), rs.getObject(i));
                    }
                    list.add(row);
                }
            }

        } catch (SQLException e) {
            log.error("Error fetching prize details", e);
        }

        return list;
    }
    
//    public ResultSet getMainDrawDetailsBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_main_draw_summary_by_ticket_draw(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_main_draw_summary_by_ticket_draw(?,?)}");
//            }
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getSlbcReportDetailsBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_slbc_report(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_slbc_report(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getResultSheetDetailsBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_result_sheet_summary(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_result_sheet_summary(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getPrizeDetailsBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_prize(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_prize(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getSpecialDrawDetailsBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_main_draw_summary_by_ticket_draw(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_main_draw_summary_by_ticket_draw(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getElotSummaryBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_e_lot_summary(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_e_lot_summary(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getPlotSummaryBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_p_lot_summary(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_p_lot_summary(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getTempSpecialDrawWinnersBKP(String ticketCode, String drawDate, String drawNo, int spcCnt){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            CallableStatement cs = con.prepareCall("{CALL special_rpt_get_winners_temp(?,?,?,?)}");
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawDate);
//            cs.setString(3, drawNo);
//            cs.setInt(4, spcCnt);
//
//            result = cs.executeQuery();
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
//    public ResultSet getAllLotSummaryBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_all_lot_summary(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_all_lot_summary(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getWinnersBKP(String ticketCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            
//            CallableStatement cs;
//            
//            if(ticketCode.equals("LW")){
//                cs = con.prepareCall("{CALL special_rpt_get_winners(?,?)}");
//            }
//            else{
//                cs = con.prepareCall("{CALL rpt_get_winners(?,?)}");
//            }
//            
//            cs.setString(1, ticketCode);
//            cs.setString(2, drawNo);
//
//            result = cs.executeQuery();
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
//    public ResultSet getTempWinnersOnlySpecial1BKP(String lotCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            String query = "SELECT * FROM winners_temp w " +
//                            "left outer join games g on w.prize_value = g.special_prize " +
//                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
//                            "where w.int_game_code = ? and w.draw_no = ? and cast(w.prize_tier as unsigned) >= 11 " + 
//                            "and prize_tier not in ('13', '14', '15', '16', '17', '18', '19', '20', '21') " + 
//                            "order by w.agent_code asc, cast(w.prize_tier as unsigned)";
//            PreparedStatement ps = con.prepareStatement(query);
//            ps.setString(1, lotCode);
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
//    
//    public ResultSet getTempWinnersOnlySpecial2BKP(String lotCode, String drawNo){
//        
//        Connection con = null;
//        try {
//            con = DbConfig.getConnection();
//            String query = "SELECT * FROM winners_temp w " +
//                            "left outer join games g on w.prize_value = g.special_prize " +
//                            "left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code " +
//                            "where w.int_game_code = ? and w.draw_no = ? and cast(w.prize_tier as unsigned) >= 10 " + 
//                            "and prize_tier not in ('11', '22', '23', '24', '25', '26', '27', '28', '29', '30') " + 
//                            "order by w.agent_code asc, cast(w.prize_tier as unsigned)";
//            PreparedStatement ps = con.prepareStatement(query);
//            ps.setString(1, lotCode);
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
    
}
