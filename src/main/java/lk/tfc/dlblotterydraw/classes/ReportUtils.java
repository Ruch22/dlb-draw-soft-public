package lk.tfc.dlblotterydraw.classes;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ReportUtils {
    public ResultSet getMainDrawDetails(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_main_draw_summary_by_ticket_draw(?,?)}");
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
    
    public ResultSet getSlbcReportDetails(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_slbc_report(?,?)}");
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
    
    public ResultSet getResultSheetDetails(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_result_sheet_summary(?,?)}");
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
    
    public ResultSet getPrizeDetails(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_prize(?,?)}");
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
    
    public ResultSet getSpecialDrawDetails(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_main_draw_summary_by_ticket_draw(?,?)}");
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
    
    public ResultSet getElotSummary(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_e_lot_summary(?,?)}");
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
    
    public ResultSet getPlotSummary(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_p_lot_summary(?,?)}");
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
    
    public ResultSet getLatestTempSpecialDrawWinners(String ticketCode, String drawDate, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            String query = "SELECT special_no, count(*) as count " +
                            "FROM winners_temp w " +
                            "WHERE w.int_game_code = ? and w.draw_date = ? and w.draw_no = ?" +
                            "Group by w.int_game_code, w.draw_date, w.draw_no, w.special_no";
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
    
    public ResultSet getTempSpecialDrawWinners(String ticketCode, String drawDate, String drawNo, int spcCnt){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_winners_temp(?,?,?,?)}");
            cs.setString(1, ticketCode);
            cs.setString(2, drawDate);
            cs.setString(3, drawNo);
            cs.setInt(4, spcCnt);

            result = cs.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }
        catch (Exception c) {
            System.out.println(c);
        } 
        
        return result;
    } 
    
    public ResultSet getAllLotSummary(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_all_lot_summary(?,?)}");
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
    
    public ResultSet getWinners(String ticketCode, String drawNo){
        ResultSet result = null;
        Connection con = null;
        try {
            con = DbConfig.getConnection();
            CallableStatement cs = con.prepareCall("{CALL rpt_get_winners(?,?)}");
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
}
