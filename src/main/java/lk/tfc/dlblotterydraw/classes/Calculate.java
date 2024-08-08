//package lk.tfc.dlblotterydraw.classes;
//
//import java.io.BufferedReader;
//import java.io.File;
//import java.io.FileInputStream;
//import java.io.IOException;
//import java.io.InputStreamReader;
//import java.io.PrintWriter;
//import java.nio.file.Files;
//import java.nio.file.StandardCopyOption;
//import java.sql.ResultSet;
//import java.text.SimpleDateFormat;
//import java.time.LocalDateTime;
//import java.util.ArrayList;
//import java.util.Date;
//import java.util.HashMap;
//import java.util.LinkedHashMap;
//import java.util.List;
//import java.util.Map;
//import java.util.logging.Level;
//import java.util.logging.Logger;
//import javax.swing.SwingWorker;
//import javax.swing.table.DefaultTableModel;
//import lk.tfc.dlblotterydraw.DrawScreen;
//
//public class Calculate extends SwingWorker<Void, Void>{
//    
//    private String selLotType, ticket_code, draw, drawDate, scNo, dayOfWeek, dayCode, 
//            agentfName, no1, no2, no3, no4, zodiacCode, engLet, fPath, flDtPath, flSlPath, 
//            flAgPath, drawType, testPath, livePath, dbNum1, dbNum2, dbNum3, dbNum4;
//    private ResultSet rsGame;
//    private boolean isLive;
//    
//    private DbUtils utils = new DbUtils();
//    private ReportUtils rptUtils = new ReportUtils();
//
//    public Calculate(String selLotType, String ticket_code, String draw, String drawDate, String scNo, String dayOfWeek, String dayCode, 
//                     String agentfName, String no1, String no2, String no3, String no4, String zodiacCode, String engLet, String fPath, 
//                     String flDtPath, String flSlPath, String flAgPath, String drawType, String testPath, String livePath, 
//                     String dbNum1, String dbNum2, String dbNum3, String dbNum4, ResultSet rsGame, boolean isLive) {
//        this.selLotType = selLotType;
//        this.ticket_code = ticket_code;
//        this.draw = draw;
//        this.drawDate = drawDate;
//        this.scNo = scNo;
//        this.dayOfWeek = dayOfWeek;
//        this.dayCode = dayCode;
//        this.agentfName = agentfName;
//        this.no1 = no1;
//        this.no2 = no2;
//        this.no3 = no3;
//        this.no4 = no4;
//        this.zodiacCode = zodiacCode;
//        this.engLet = engLet;
//        this.fPath = fPath;
//        this.flDtPath = flDtPath;
//        this.flSlPath = flSlPath;
//        this.flAgPath = flAgPath;
//        this.drawType = drawType;
//        this.testPath = testPath;
//        this.livePath = livePath;
//        this.dbNum1 = dbNum1;
//        this.dbNum2 = dbNum2;
//        this.dbNum3 = dbNum3;
//        this.dbNum4 = dbNum4;
//        this.rsGame = rsGame;
//        this.isLive = isLive;
//    }
//    
//    @Override
//    protected Void doInBackground() throws Exception {
//        genWinnerFiles(selLotType, ticket_code, draw, drawDate, scNo, dayOfWeek, dayCode, agentfName, no1, no2, no3, no4, zodiacCode, engLet, fPath, flDtPath, flSlPath, flAgPath, drawType, testPath, livePath, dbNum1, dbNum2, dbNum3, dbNum4, rsGame, isLive);
//        return null;
//    }
//
//    @Override
//    protected void done() {
//        //update UI
//    }
//
//    private String genWinnerFiles(String selLotType, String ticket_code, String draw, String drawDate, String scNo, String dayOfWeek, String dayCode, String agentfName, String no1, String no2, String no3, String no4, String zodiacCode, String engLet, String fPath, String flDtPath, String flSlPath, String flAgPath, String drawType, String testPath, String livePath, String dbNum1, String dbNum2, String dbNum3, String dbNum4, ResultSet rsGame, boolean isLive) {
//        String output = "";
//        
//        if (selLotType.equals("LW")) {
//            output = processLW(ticket_code, draw, drawDate, scNo, dayOfWeek, dayCode, agentfName, no1, no2, no3, no4, zodiacCode, fPath, flDtPath, flSlPath, flAgPath, drawType, testPath, livePath, dbNum1, dbNum2, dbNum3, dbNum4, rsGame, isLive);
//        } else if (selLotType.equals("KP")) {
//            output = processKP(ticket_code, draw, drawDate, dayOfWeek, dayCode, agentfName, no1, no2, no3, no4, engLet, fPath, flDtPath, flSlPath, flAgPath, drawType, testPath, livePath, dbNum1, dbNum2, dbNum3, dbNum4, rsGame, isLive);
//        }
//
//        return output;
//    }
//
//    public void startFileGeneration(String selLotType, String ticket_code, String draw, String drawDate, String scNo, String dayOfWeek, String dayCode, String agentfName, String no1, String no2, String no3, String no4, String zodiacCode, String engLet, String fPath, String flDtPath, String flSlPath, String flAgPath, String drawType, String testPath, String livePath, String dbNum1, String dbNum2, String dbNum3, String dbNum4, ResultSet rsGame, boolean isLive) {
//        new Calculate(selLotType, ticket_code, draw, drawDate, scNo, dayOfWeek, dayCode, agentfName, no1, no2, no3, no4, zodiacCode, engLet, fPath, flDtPath, flSlPath, flAgPath, drawType, testPath, livePath, dbNum1, dbNum2, dbNum3, dbNum4, rsGame, isLive).execute();
//    }  
//    
//    //lagna
//    private String processLW(String ticket_code, String draw, String drawDate, String scNo, String dayOfWeek, String dayCode, String agentfName, String no1, String no2, String no3, String no4, String zodiacCode, String fPath, String flDtPath, String flSlPath, String flAgPath, String drawType, String testPath, String livePath, String dbNum1, String dbNum2, String dbNum3, String dbNum4, ResultSet rsGame, boolean isLive){
//        String output = "";
//        try {
//            System.out.println(LocalDateTime.now());
//
//            String printFileDate = drawDate;
//            String outDrawDate = drawDate.split("_")[2] + "/" + drawDate.split("_")[1] + "/" + drawDate.split("_")[0];
//            
//            int ticketsPBook = rsGame.getInt("tickets_per_book");
//            
//            int rdCnt = 0;
//            int cntSales = 0;
//            int cnt4ZodMatch = 0;
//            int cnt4Match = 0;
//            int cnt3ZodMatch = 0;
//            int cnt3Match = 0;
//            int cnt2ZodMatch = 0;
//            int cnt2Match = 0;
//            int cnt1ZodMatch = 0;
//            int cnt1Match = 0;
//            int cntZodMatch = 0;
//            int cntScMatch = 0;
//            int cntTotWin = 0;
//            
//            String soldBookRange = "";
//            int soldBookCount = 0;
//            int soldEticketCount = 0;     
//            
//            String printBookRange = "";
//            String alloEtickRange = "";         
//            
//            boolean isSuperJackpot = false;
//
//            LinkedHashMap<String, String> winLog = new LinkedHashMap<>();
//            LinkedHashMap<String, String> prizeTiers = new LinkedHashMap<>();
//            LinkedHashMap<String, Double> valueTiers = new LinkedHashMap<>();
//            LinkedHashMap<String, String> tierCounts = new LinkedHashMap<>();
//            ResultSet rs = utils.getAllPrizeTiersByLotteryCode(ticket_code);
//            while(rs != null && rs.next()){
//                String key = rs.getString("num_count") + rs.getString("letter_count") + rs.getString("symbol_count") + rs.getString("special_count");
//                String val = rs.getString("org_prize_code") + "~" + rs.getDouble("prize_value");
//
//                prizeTiers.put(key, val);
//                valueTiers.put(rs.getString("org_prize_code"), rs.getDouble("prize_value"));
//                tierCounts.put(rs.getString("org_prize_code"), "0~0");
//            }
//            
//            //for (String name: tierCounts.keySet()) {
//            //    String key = name;
//            //    String value = tierCounts.get(name);
//            //    System.out.println(key + " " + value);
//            //}
//            
//            String winNo = no1 + "-" + no2 + "-" + no3 + "-" + no4;
//
//            List<String> winTickets = new ArrayList<>();
//            List<String> saleTickets = new ArrayList<>();
//
//            String[] win3Nos = {no1 + "-" + no2 + "-" + no3,
//                no1 + "-" + no2 + "-" + no4,
//                no1 + "-" + no3 + "-" + no4,
//                no2 + "-" + no3 + "-" + no4};
//
//            String[] win2Nos = {no1 + "-" + no2,
//                no1 + "-" + no3,
//                no1 + "-" + no4,
//                no2 + "-" + no3,
//                no2 + "-" + no4,
//                no3 + "-" + no4};
//
//            String[] win1Nos = {no1, no2, no3, no4};
//
//            BufferedReader brPrint = new BufferedReader(new InputStreamReader(new FileInputStream(flDtPath), "UTF-8"));//print file  
//            BufferedReader brSold = new BufferedReader(new InputStreamReader(new FileInputStream(flSlPath), "UTF-8"));//sold file 
//            
//            String dirName = "DLB_Draw_Result_" + ticket_code + "_" + draw + "_" + drawDate.replace("_", "-");
//            String outDir = fPath + "\\" + ticket_code + "\\Output\\" + dirName;
//            String logDir = fPath + "\\" + ticket_code + "\\Output";
//            
//            File directory = new File(outDir);
//            if (! directory.exists()){
//                directory.mkdirs();
//            }
//
//            String outLogFile = logDir + "\\" + ticket_code + "_" + draw + "_" + drawDate.replace("_", "-") +"_LOG.txt";
//            String outSalesFile = outDir + "\\" + dirName + "_SalesTickets.txt";
//            String outEwinnerFile = outDir + "\\DLB_WINNER_" + ticket_code + "_" + draw + "_" + printFileDate + ".txt";
//            String outPwinnerFile = outDir + "\\DLB_PRINTED_WINNER_" + ticket_code + "_" + draw + "_" + printFileDate + ".txt";
//            PrintWriter wrSalesTickets = new PrintWriter(outSalesFile);
//            PrintWriter wrEwinner = new PrintWriter(outEwinnerFile);
//            PrintWriter wrPwinner = new PrintWriter(outPwinnerFile);
//            PrintWriter wrLog = new PrintWriter(outLogFile);
//            
//            HashMap<String, String> soldPMap = new HashMap<>();
//            //List<String> soldEMap = new ArrayList<>();
//
//            String rlSold;
//            String endBookNo = "";
//            String endEBookNo = "";
//            int cntRlSales = 0;
//            int cntRlESales = 0;
//            System.out.println("DLB Sold file reading start - " + LocalDateTime.now());
//            while ((rlSold = brSold.readLine()) != null) {
//                String key = "";
//                String val = "";
//                String slBookNo = "";
//                String slAgentCode = "";
//                String slTicketSeq = "";
//                String slTicketType = "";
//
//                if (rlSold.split(" ").length >= 2){//except 1st 2 lines
//                    cntRlSales++;
//                    if (rlSold.split(" ").length == 2) {//print
//                        slBookNo = rlSold.split(" ")[0];
//                        slAgentCode = rlSold.split(" ")[1];
//                        slTicketType = "P";
//
//                        key = slBookNo + "~" + slTicketType + "~";
//                        val = slBookNo + "~" + slAgentCode + "~" + slTicketSeq + "~" + slTicketType;
//                        soldPMap.put(key, val);
//
//                        if (cntRlSales == 1){
//                            soldBookRange = slBookNo;
//                        }
//                        endBookNo = slBookNo;
//                        soldBookCount ++;
//                    } 
//                    else if (rlSold.split(" ").length > 2) {//e
//                        cntRlESales++;
//                        slBookNo = rlSold.split(" ")[0];
//                        slTicketSeq = rlSold.split(" ")[1];
//                        slAgentCode = rlSold.split(" ")[2];
//                        slTicketType = "E";
//
//                        key = slBookNo + "~" + slTicketType + "~" + slTicketSeq;
//                        val = slBookNo + "~" + slAgentCode + "~" + slTicketSeq + "~" + slTicketType;
//                        soldPMap.put(key, val);
//
//                        soldEticketCount++;
//                    
//                        if (cntRlESales == 1){
//                            alloEtickRange = slBookNo;
//                        }
//                        endEBookNo = slBookNo;
//                    }
//                }
//            }
//            alloEtickRange = alloEtickRange + " TO " + endEBookNo;
//            soldBookRange = soldBookRange + " - " + endBookNo;
//            brSold.close();
//            System.out.println("DLB Sold file reading ended - " + LocalDateTime.now());
//
//            System.out.println("Print file reading start - " + LocalDateTime.now());
//            String rlPrint;
//            String alloPrintRange = "";
//            String alloERange = "";
//            String alloERangeEn = "";
//            while ((rlPrint = brPrint.readLine()) != null) {
//                rdCnt++;
//                String[] rlPrintP = rlPrint.split(" ");
//                String ticketNo = rlPrintP[1];
//                String printBookNo = ticketNo.substring(4, 13);
//                String printCheckDigit = ticketNo.substring(13, 14);
//                String printSeqNo = ticketNo.substring(14, 16);
//                String slNo1 = rlPrintP[2];
//                String slNo2 = rlPrintP[3];
//                String slNo3 = rlPrintP[4];
//                String slNo4 = rlPrintP[5];
//                String rlLet = rlPrintP[6];
//                String rlSpecial = rlPrintP[7];
//                String rlTicket = slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4 + "-" + rlLet;
//                String rlTicketType = "";
//                String rlSeqNo = "";
//                
//                if (rdCnt <= 900000){
//                    rlTicketType = "P";
//                    rlSeqNo = "";
//                
//                    
//                    if (rdCnt == 1){
//                        alloPrintRange = printBookNo;
//                    }
//                    else if (rdCnt == 900000){
//                        alloPrintRange = alloPrintRange + " TO " + printBookNo;
//                    }    
//                }
//                else{
//                    rlTicketType = "E";
//                    rlSeqNo = printSeqNo;
//                    
//                    
//                    if (rdCnt == 900001) {
//                        alloERange = printBookNo;
//                    }
//                    alloERangeEn = printBookNo;
//                }
//                
//                //tickets adding
//                String val = soldPMap.get(printBookNo + "~" + rlTicketType + "~" + rlSeqNo);
//                if (val != null) {
//                    String selBookNo = val.split("~")[0];
//                    String selAgentCode = val.split("~")[1];
//                    String selTicketSeq = val.split("~")[2];
//                    String selTicketType = val.split("~")[3];
//                    //String drawNo = ticketNo.substring(0, 4);
//                    String checkDigit = ticketNo.substring(13, 14);
//                    String newTicketNo = "";
//
//                    if (selTicketType.equals("P")) {//print tickets
//                        newTicketNo = draw + "-" + printBookNo + "-" + printCheckDigit + "-" + printSeqNo;
//                        String sales = draw + "|" + outDrawDate + "|" + newTicketNo + "|" + slNo1 + " " + slNo2 + " " + slNo3 + " " + slNo4 + " " + rlLet + "|" + rlSpecial + "|" + selAgentCode + "|" + selTicketType;
//                        wrSalesTickets.println(sales);
//                        saleTickets.add(rlPrint);
//                    }
//                    else if (selBookNo.equals(printBookNo) && selTicketType.equals("E") && printSeqNo.equals(selTicketSeq)) { //without considering check digit for e tickets      
//                        newTicketNo = draw + "-" + selBookNo + "-" + printCheckDigit + "-" + selTicketSeq;
//                        String sales = draw + "|" + outDrawDate + "|" + newTicketNo + "|" + slNo1 + " " + slNo2 + " " + slNo3 + " " + slNo4 + " " + rlLet + "|" + rlSpecial + "|" + selAgentCode + "|" + selTicketType;
//                        wrSalesTickets.println(sales);
//                        saleTickets.add(rlPrint);
//                    }
//                }
//            }
//            alloERange = alloERange + " TO " + alloERangeEn;
//            brPrint.close();
//            wrSalesTickets.close();
//            System.out.println("Print file reading ended - " + LocalDateTime.now());
//
//            System.out.println("Int Sales file reading start - " + LocalDateTime.now());
//            BufferedReader brSales = new BufferedReader(new InputStreamReader(new FileInputStream(outSalesFile), "UTF-8"));//sales file 
//            String rlSales;
//            while ((rlSales = brSales.readLine()) != null) {
//                cntSales++;
//                String[] p = rlSales.split("\\|");
//                String slDrawNo = p[0];
//                String slTicketNo = p[2];
//                String slBookNo = slTicketNo.split("-")[1];
//                String slCheckDigit = slTicketNo.split("-")[2];
//                String slTicketSeq = slTicketNo.split("-")[3];
//                String slNo1 = p[3].split(" ")[0];
//                String slNo2 = p[3].split(" ")[1];
//                String slNo3 = p[3].split(" ")[2];
//                String slNo4 = p[3].split(" ")[3];
//                String slLet = p[3].split(" ")[4];
//                String slSpecial = p[4];
//                String slAgent = p[5];
//                String slTicketType = p[6];
//                int numCnt = 0;
//                int letCnt = 0;
//                int symCnt = 0;
//                int spCnt = 0;
//                String tKey = "";
//
//                boolean is4NosZodMatched = false;
//                boolean is4NosMatched = false;
//                boolean is3NosZodMatched = false;
//                boolean is3NosMatched = false;
//                boolean is2NosZodMatched = false;
//                boolean is2NosMatched = false;
//                boolean is1NosZodMatched = false;
//                boolean is1NosMatched = false;
//                boolean isZodMatched = false;
//                boolean isMatch = false;
//                boolean isScMatch = false;
//                
//
//                String[] rl3Nos = {slNo1 + "-" + slNo2 + "-" + slNo3,
//                    slNo1 + "-" + slNo2 + "-" + slNo4,
//                    slNo1 + "-" + slNo3 + "-" + slNo4,
//                    slNo2 + "-" + slNo3 + "-" + slNo4};
//
//                String[] rl2Nos = {slNo1 + "-" + slNo2,
//                    slNo1 + "-" + slNo3,
//                    slNo1 + "-" + slNo4,
//                    slNo2 + "-" + slNo3,
//                    slNo2 + "-" + slNo4,
//                    slNo3 + "-" + slNo4};
//
//                String[] rl1Nos = {slNo1, slNo2, slNo3, slNo4};
//                
//                if (slSpecial.equals(scNo)){
//                    isScMatch = true;
//                    spCnt = 1;
//                    //System.out.println(rlSales);
//                }
//                
//                if ((slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4 + "-" + slLet).equalsIgnoreCase(winNo + "-" + zodiacCode)) {
//                    is4NosZodMatched = true;
//                    isMatch = true;
//                    numCnt = 4;
//                    symCnt = 1;
//                } 
//                //checking 4nos + zodiac not matched
//                else if ((slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4).equalsIgnoreCase(winNo)) {
//                    is4NosMatched = true;
//                    isMatch = true;
//                    numCnt = 4;
//                    symCnt = 0;
//                }
//                //checking 3nos if 4nos not matched
//                if (!is4NosZodMatched && !is4NosMatched && !isMatch){
//                    for (String t3nos : rl3Nos) {
//                        for (String m3nos : win3Nos) {
//                            if ((t3nos + "-" + slLet).equals(m3nos + "-" + zodiacCode)) {//checking 3nos + zodiac
//                                is3NosZodMatched = true;
//                                isMatch = true;
//                                numCnt = 3;
//                                symCnt = 1;
//                                
//                                break;
//                            } else if (t3nos.equals(m3nos)) {//checking 3nos
//                                is3NosMatched = true;
//                                isMatch = true;
//                                numCnt = 3;
//                                symCnt = 0;
//                                
//                                break;
//                            }
//                        }
//                    }
//                }
//                //checking 2nos if 3nos not matched
//                if (!is4NosZodMatched && !is4NosMatched && !is3NosZodMatched && !is3NosMatched && !isMatch){
//                    for (String t2nos : rl2Nos) {
//                        for (String m2nos : win2Nos) {
//                            if ((t2nos + "-" + slLet).equals(m2nos + "-" + zodiacCode)) {//checking 2nos + zodiac
//                                is2NosZodMatched = true;
//                                isMatch = true;
//                                numCnt = 2;
//                                symCnt = 1;
//                                
//                                break;
//                            } else if (t2nos.equals(m2nos)) {//checking 2nos
//                                is2NosMatched = true;
//                                isMatch = true;
//                                numCnt = 2;
//                                symCnt = 0;
//                                
//                                break;
//                            }
//                        }
//                    }
//                }
//                //checking 1nos if 2nos not matched
//                if (!is4NosZodMatched && !is4NosMatched && !is3NosZodMatched && !is3NosMatched && !is2NosZodMatched && !is2NosMatched && !isMatch) {
//                    for (String t1nos : rl1Nos) {
//                        for (String m1nos : win1Nos) {
//                            if ((t1nos + "-" + slLet).equals(m1nos + "-" + zodiacCode)) {//checking 1nos + zodiac
//                                is1NosZodMatched = true;
//                                isMatch = true;
//                                numCnt = 1;
//                                symCnt = 1;
//                                
//                                break;
//                            } else if (t1nos.equals(m1nos)) {//checking 1nos
//                                is1NosMatched = true;
//                                isMatch = true;
//                                numCnt = 1;
//                                symCnt = 0;
//                                
//                                break;
//                            }
//                        }
//                    }
//                }
//                //checking zodiac only
//                if (!is4NosZodMatched && !is4NosMatched && !is3NosZodMatched && !is3NosMatched && !is2NosZodMatched && !is2NosMatched && !is1NosZodMatched && !is1NosMatched && !isMatch && slLet.equals(zodiacCode)) {
//                    isZodMatched = true;
//                    isMatch = true;
//                    numCnt = 0;
//                    symCnt = 1;
//                }
//
//                String tierCode = "";
//                String tierValue = "";
//                String tVal = "";
//                boolean isWin = false;
//                boolean isWinLog = false;
//                
//                //counting each tier win count
//                if (is4NosZodMatched) {
//                    cnt4ZodMatch++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "401" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    isWinLog = true;
//                    isSuperJackpot = true;
//                } 
//                else if (is4NosMatched) {
//                    cnt4Match++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "400" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    isWinLog = true;
//                } 
//                else if (is3NosZodMatched) {
//                    cnt3ZodMatch++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "301" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                } 
//                else if (is3NosMatched) {
//                    cnt3Match++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "300" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                } 
//                else if (is2NosZodMatched) {
//                    cnt2ZodMatch++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "201" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                } 
//                else if (is2NosMatched) {
//                    cnt2Match++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "200" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                } 
//                else if (is1NosZodMatched) {
//                    cnt1ZodMatch++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "101" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                } 
//                else if (is1NosMatched) {
//                    cnt1Match++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "100" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                } 
//                else if (isZodMatched ) {
//                    cntZodMatch++;
//                    cntTotWin++;
//                    isWin = true;
//                    //tKey = "001" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                }
//                else if (isScMatch){   
//                    cntTotWin++;
//                    //tKey = "000" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                }
//                
//                if (isScMatch){   
//                    isWin = true;     
//                    isWinLog = true;                   
//                    cntScMatch++;
//                }
//                
//                //counting all winner count
//                if (isScMatch) {
//                    if (is4NosZodMatched || is4NosMatched || is3NosZodMatched || is3NosMatched || is2NosZodMatched || is2NosMatched || is1NosZodMatched || is1NosMatched || isZodMatched) {
//                        cntTotWin++;
//                    }
//                } 
//                else if (is4NosZodMatched || is4NosMatched || is3NosZodMatched || is3NosMatched || is2NosZodMatched || is2NosMatched || is1NosZodMatched || is1NosMatched || isZodMatched) {
//                    //cntTotWin++;
//                }
//                
//                //getting tier code and counting tier code
//                if (isWin){
//                    tVal = prizeTiers.get(tKey);
//                    if (tVal != null){
//                        if (tVal.split("~").length >= 2){
//                            tierCode = tVal.split("~")[0];
//                            tierValue = tVal.split("~")[1];
//                        }
//                    }
//                    
//                    winTickets.add(rlSales + "|" + tierCode);
//                    //tierCounts.put(tierCode, tierCounts.getOrDefault(tierCode, 0) + 1);
//                    
//                    String tCounts = tierCounts.getOrDefault(tierCode, "0~0");
//                    if (tCounts != null){
//                        if (tCounts.split("~").length >= 2){
//                            int pCount = Integer.parseInt(tCounts.split("~")[0]);
//                            int eCount = Integer.parseInt(tCounts.split("~")[1]);
//                            String nStrCount = "";
//                            
//                            if (slTicketType.equals("P")){
//                                pCount++;
//                            }
//                            else if (slTicketType.equals("E")){
//                                eCount++;
//                            }
//                            
//                            nStrCount = String.valueOf(pCount) + "~" + String.valueOf(eCount);
//                            tierCounts.put(tierCode, nStrCount);
//                        }
//                    }
//                }
//
//                String agCode = "";
//                String agNameEn = "";
//                String agAdrsEn = "";
//                String agNameSn = "";
//                String agAdrsSn = "";
//                String agNameSinTtf = "";
//                String agAdrsSinTtf = "";
//                String agNameTm = "";
//                String agAdrsTm = "";
//
//                if (isWinLog){
//                    BufferedReader brAgent = new BufferedReader(new InputStreamReader(new FileInputStream(flAgPath), "UTF-16"));//agent file  
//                    String rlAgent;
//                    while ((rlAgent = brAgent.readLine()) != null) {
//                        String[] r = (rlAgent + "|").split("	");                        
//                        if (r.length >= 12) {           
//                            agCode = r[0];               
//                            agNameEn = r[1];
//                            agAdrsEn = r[2] + "\n" + r[3] + "\n" + r[4];
//                            agNameSn = r[5];
//                            agAdrsSn = r[6] + "\n" + r[7];
//                            agNameSinTtf = r[8];
//                            agAdrsSinTtf = r[9];
//                            agNameTm = r[10];
//                            agAdrsTm = r[11].replace("|", "");
//                        }
//
//                        if (agCode.equals(slAgent.replace("/", ""))) {
//                            break;
//                        }
//                    }
//                    brAgent.close();
//                    //System.out.println(r[0] + " ~ " + slAgent.replace("/", ""));
//                    utils.insertPrizeWinners(ticket_code, draw, outDrawDate, slBookNo, slTicketNo, tierCode, tierValue, slAgent.replace("/", ""), agNameEn, agAdrsEn, agNameSn, agAdrsSn, agNameTm, agAdrsTm, slTicketType, agNameSinTtf, agAdrsSinTtf);
//
//                }
//            } 
//            brSales.close();
//            //File fOutSales = new File(outSalesFile);
//            //if (fOutSales.exists()){
//            //    fOutSales.delete();
//            //}
//            System.out.println("Int Sales file reading ended - " + LocalDateTime.now());
//            
//            System.out.println("Winner file writing start - " + LocalDateTime.now());
//            //print win / e win files write
//            for (String win : winTickets) {
//                String winTicket = win.split("\\|")[2];
//                String winDraw = winTicket.split("-")[0];
//                String winBook = winTicket.split("-")[1];
//                String winDigit = winTicket.split("-")[2];
//                String winSeq = winTicket.split("-")[3];
//                String winAgent = win.split("\\|")[5];
//                String winType = win.split("\\|")[6];
//                String winTier = win.split("\\|")[7];
//                String pWin = "";
//                String eWin = "";
//                String newOutDrawDate = outDrawDate.split("/")[2] + "/" + outDrawDate.split("/")[1] + "/" + outDrawDate.split("/")[0];
//
//                eWin = newOutDrawDate + " " + winDraw + winBook + " " + winSeq + " " + winTier + " " + winAgent;
//                pWin = newOutDrawDate + " " + winBook + " " + winSeq + " " + winTier + " " + winAgent;
//                
//                if (winType.equals("P")){
//                    wrPwinner.println(pWin);
//                }
//                else if (winType.equals("E")){
//                    wrEwinner.println(eWin);
//                }
//                
//                /*
//                String val1 = soldPMap.get(winBook);
//                if (val1 != null) {
//                    String selAgentCode = val1.split("~")[1];
//                    String selTicketType = val1.split("~")[3];
//
//                    pWin = outDrawDate + " " + winBook + " " + winSeq + " " + winTier + " " + selAgentCode;
//
//                    if (selTicketType.equals("P")) {
//                        wrPwinner.println(pWin);
//                    }
//                }
//                for (String val2 : soldEMap) {
//                    String selBookNo = val2.split("~")[0];
//                    String selAgentCode = val2.split("~")[1];
//                    String selTicketSeq = val2.split("~")[2];
//                    String selTicketType = val2.split("~")[3];
//                    String newTicketNo = "";
//
//                    if (selBookNo.equals(winBook)) {
//                        if (selTicketType.equals("E") && winSeq.equals(selTicketSeq)) { //without considering check digit for e tickets      
//                            newTicketNo = winDraw + "-" + selBookNo + "-" + winDigit + "-" + selTicketSeq;
//                            String eWin = outDrawDate + " " + selBookNo + " " + winSeq + " " + winTier + " " + selAgentCode;
//                            wrEwinner.println(eWin);
//                        }
//                    }
//                }
//                */
//            }
//            System.out.println("Winner file writing end - " + LocalDateTime.now());
//            
//            double addPrize = 0;
//            double todaySuper = 0;
//            if (isSuperJackpot){
//                spNext.setValue(rsGame.getDouble("base_super"));
//                todaySuper = rsGame.getDouble("base_super");
//            }
//            else{
//                double ticketValue = rsGame.getDouble("retail_price");
//                double percentage = rsGame.getDouble("percentage");
//                todaySuper = ((Number) spToday.getValue()).doubleValue();
//                addPrize = (cntSales * ticketValue * (percentage / 100));
//                double nextSuper = todaySuper + addPrize;
//                spNext.setValue(nextSuper);
//            }
//            
//            DefaultTableModel model = (DefaultTableModel) tblWinners.getModel();
//            
//            double totPrize = 0;
//            double totPrice = 0;
//            
//            System.out.println("Table update start - " + LocalDateTime.now());
//            for (Map.Entry<String, String> entry : tierCounts.entrySet()) {
//                String tierCode = entry.getKey();
//                int pCount = Integer.parseInt(entry.getValue().split("~")[0]);
//                int eCount = Integer.parseInt(entry.getValue().split("~")[1]);
//                int count = pCount + eCount;
//                int finCount = 0;
//                System.out.println("Tier Code: " + tierCode + ", Count: " + count);
//
//                for (int row = 0; row < model.getRowCount(); row++) {
//                    if (row == 0){
//                        finCount = cnt4ZodMatch;
//                    }
//                    else if (row == 1){
//                        finCount = cnt4Match;
//                    }
//                    else if (row == 2){
//                        finCount = cnt3ZodMatch;
//                    }
//                    else if (row == 3){
//                        finCount = cnt3Match;
//                    }
//                    else if (row == 4){
//                        finCount = cnt2ZodMatch;
//                    }
//                    else if (row == 5){
//                        finCount = cnt2Match;
//                    }
//                    else if (row == 6){
//                        finCount = cnt1ZodMatch;
//                    }
//                    else if (row == 7){
//                        finCount = cnt1Match;
//                    }
//                    else if (row == 8){
//                        finCount = cntZodMatch;
//                    }
//                    
//                    String prizeDes = (String) model.getValueAt(row, 0);
//                    String prizeTier = (String) model.getValueAt(row, 1);
//                    if (prizeTier.equals(tierCode)) {
//                        // update winners col
//                        model.setValueAt(String.format("%,d", finCount), row, 2);
//
//                        // update amount col
//                        double prize = Double.parseDouble(model.getValueAt(row, 3).toString().replace(",", ""));
//                        double amount = finCount * prize;
//                        model.setValueAt(String.format("%,.2f", amount), row, 4);
//                        
//                        //pCount
//                        model.setValueAt(String.format("%,d", pCount), row, 5);
//                        //eCount
//                        model.setValueAt(String.format("%,d", eCount), row, 6);
//                        
//                        totPrice = totPrice + amount;
//                        totPrize = totPrize + prize;
//                        
//                        utils.insertDrawPrizes(ticket_code, draw, outDrawDate, prizeTier, prize, prizeDes, finCount, pCount, eCount, 0);
//                    }
//                }
//            }
//            
//            double finTotal = totPrice + (cntScMatch * rsGame.getDouble("special_prize"));
//            
//            System.out.println("Table update ended - " + LocalDateTime.now());
//                         
//            output = "TOTAL PRINTED : " + rdCnt + "\n" +
//                    "TOTAL SOLD : " + cntSales + "\n" +
//                    "TOTAL E-TICKET SOLD : " + soldEticketCount + "\n" +
//                    "4NOS + ZOD MATCHED : " + cnt4ZodMatch + "\n" +
//                    "4NOS MATCHED : " + cnt4Match + "\n" +
//                    "3NOS + ZOD MATCHED : " + cnt3ZodMatch + "\n" +
//                    "3NOS MATCHED : " + cnt3Match + "\n" +
//                    "2NOS + ZOD MATCHED : " + cnt2ZodMatch + "\n" +
//                    "2NOS MATCHED : " + cnt2Match + "\n" +
//                    "1NOS + ZOD MATCHED : " + cnt1ZodMatch + "\n" +
//                    "1NO MATCHED : " + cnt1Match + "\n" +
//                    "ZOD MATCHED : " + cntZodMatch + "\n" +
//                    "SECOND CHANCE MATCHED : " + cntScMatch + "\n" +
//                    "TOTAL WINNERS : " + cntTotWin;
//            
//            
//            wrLog.println("TOTAL ALLOCATED TICKETS	" + rdCnt);
//            wrLog.println("TOTAL ALLOCATED FOR PRINT BOOK RANGE	" + alloPrintRange);
//            wrLog.println("TOTAL ALLOCATED FOR E-LOT BOOK RANGE	" + alloERange);
//            wrLog.println("SOLD PRINTED BOOK RANGE	" + soldBookRange.replace("-", "TO"));
//            wrLog.println("SOLD E-TICKET BOOK RANGE	" + alloEtickRange.replace("-", "TO"));
//            wrLog.println("PRINTED TICKET DISTRIBUTOR SALE	" + (soldBookCount * rsGame.getInt("tickets_per_book")));
//            wrLog.println("E-TICKET SALE	" + soldEticketCount);
//            wrLog.println("TOTAL TICKET SALE	" + cntSales);
//
//            double retailPrice = (double) spTicket.getValue();
//            double pctMainPayout = totPrice / (retailPrice * cntSales) * 100;
//            double pctSpcPayout = (cntScMatch * rsGame.getDouble("special_prize")) / (retailPrice * cntSales) * 100;
//                    
//            txtTotwin.setText(String.format("%,d", cntTotWin));
//            txtTotPrize.setText(String.format("%,.2f", totPrize));
//            txtTotPrice.setText(String.format("%,.2f", totPrice));
//            txtPayout.setText(String.format("%,.2f", pctMainPayout) + "%");
//            
//            System.out.println(LocalDateTime.now().toString());
//
//            wrPwinner.flush();
//            wrEwinner.flush();
//            wrLog.flush();
//            
//            wrPwinner.close();
//            wrEwinner.close();
//            wrLog.close();
//            
//            System.out.println("DB update start - " + LocalDateTime.now());
//            utils.insertDrawDetails(ticket_code, draw, outDrawDate, dayOfWeek, drawType, dbNum1, dbNum2, dbNum3, dbNum4, "", "", zodiacCode, scNo, spToday.getValue().toString(), spNext.getValue().toString(), soldBookRange, soldBookCount, soldEticketCount, ticketsPBook, retailPrice, cntTotWin, totPrize, finTotal, pctMainPayout, pctSpcPayout, cntScMatch, no1, no2, no3, no4);
//            System.out.println("DB update ended - " + LocalDateTime.now());
//                       
//            
//            System.out.println("File generation start - " + LocalDateTime.now());
//            //files generation
//            String rptDir = fPath + "\\" + ticket_code + "\\Output\\" + ticket_code + "_" + draw + "_" + drawDate + "_BAK";
//            Reports reports = new Reports();
//            String fnResultSheet = ticket_code + "_" + draw + "_RESULT_SHEET.PDF";
//            String fnPrize = ticket_code + "_PRIZE_" + outDrawDate.replace("/", "-") + "_" + draw + ".png";
//            String fnSc = "DLB_" + ticket_code + "_SPECIAL_DRAW_" + outDrawDate.replace("/", "-") + "_" + draw + ".png";
//            String fnDrawSummary = ticket_code + "_" + draw + "_DRAW_SUMMARY_";
//            String fnEmain = ticket_code + "_" + draw + "_E_MAIN_";
//            String fnMain = ticket_code + "_" + draw + "_MAIN_DRAW_";
//            String fnWinner = ticket_code + "_" + draw + "_SINHALA_";
//            String fnSpcDraw = ticket_code + "_" + draw + "_SPECIAL_SUMMARY_";
//            
//            ResultSet rsResultSheet = rptUtils.getResultSheetDetails(ticket_code, draw);
//            ResultSet rsResultSheet2 = rptUtils.getResultSheetDetails(ticket_code, draw);
//            ResultSet rsPrize = rptUtils.getPrizeDetails(ticket_code, draw);
//            ResultSet rsSc = rptUtils.getSpecialDrawDetails(ticket_code, draw);
//
//            ResultSet rsMainDraw1 = rptUtils.getMainDrawDetails(ticket_code, draw);
//            ResultSet rsEDraw1 = rptUtils.getElotSummary(ticket_code, draw);
//            ResultSet rsAllDraw1 = rptUtils.getAllLotSummary(ticket_code, draw);
//            ResultSet rsWinner1 = rptUtils.getWinners(ticket_code, draw);
//            ResultSet rsSpcDraw1 = rptUtils.getAllLotSummary(ticket_code, draw);
//
//            ResultSet rsMainDraw2 = rptUtils.getMainDrawDetails(ticket_code, draw);
//            ResultSet rsEDraw2 = rptUtils.getElotSummary(ticket_code, draw);
//            ResultSet rsAllDraw2 = rptUtils.getAllLotSummary(ticket_code, draw);
//            ResultSet rsWinner2 = rptUtils.getWinners(ticket_code, draw);
//            ResultSet rsSpcDraw2 = rptUtils.getAllLotSummary(ticket_code, draw);
//            
//            //result sheet
//            reports.compileReport (ticket_code + " Result Sheet", outDir, fnResultSheet, rsResultSheet, null, false, true, false);
//            //prize tier
//            HashMap<String, Object> prizeParam = new HashMap<>();
//            prizeParam.put("no1", no1);
//            prizeParam.put("no2", no2);
//            prizeParam.put("no3", no3);
//            prizeParam.put("no4", no4);
//            prizeParam.put("zod", zodiacCode);
//            prizeParam.put("draw_no", draw);
//            reports.compileReport(ticket_code + " Prize", outDir, fnPrize, rsPrize, prizeParam, false, false, true);
//            //special draw
//            HashMap<String, Object> fPAram = new HashMap<>();
//            prizeParam.put("f_type", 1);
//            reports.compileReport (ticket_code + " Special Draw", outDir, fnSc, rsSc, fPAram, false, false, true);
//                
//            //xml
//            CreateXml_LW xml = new CreateXml_LW();
//            xml.createXml(ticket_code, draw, outDrawDate, outDir);
//            
//            //json
//            CreateJson json = new CreateJson();
//            json.createJson(ticket_code, draw, outDrawDate, dayOfWeek, dayCode, agentfName, flSlPath, outDir);
//              
//            //zip
//            String zipDir = outDir;
//            String zipPath = outDir + ".zip";
//            FolderToZip zip = new FolderToZip();
//            zip.zipFolder(zipDir, zipPath);
//            /////////////////////      
//            
//            //main reports
//            File rptD = new File(rptDir);
//            if (! rptD.exists()){
//                rptD.mkdirs();
//            }
//            
//            for (int i = 0; i < 2; i++) {
//                int x = i + 1;
//                HashMap<String, Object> param = new HashMap<>();
//                param.put("f_type", i);
//
//                String nDrawSum = "";
//                String nAll = "";
//                String nE = "";
//                String nWin = "";
//                String nSpc = "";
//
//                if (i == 0) {
//                    nDrawSum = fnDrawSummary + "ADMIN.PDF";
//                    nE = fnEmain + "ADMIN.PDF";
//                    nAll = fnMain + "ADMIN.PDF";
//                    nWin = fnWinner + "ADMIN.PDF";
//                    nSpc = fnSpcDraw + "ADMIN.PDF";
//
//                    reports.compileReport(ticket_code + " Draw Summary", rptDir, nDrawSum, rsMainDraw1, param, false, true, false);
//                    reports.compileReport(ticket_code + " E Draw", rptDir, nE, rsEDraw1, param, false, true, false);
//                    reports.compileReport(ticket_code + " All Draw", rptDir, nAll, rsAllDraw1, param, false, true, false);
//                    reports.compileReport(ticket_code + " Winners", rptDir, nWin, rsWinner1, param, false, true, false);
//                    reports.compileReport(ticket_code + " Special Summary", rptDir, nSpc, rsSpcDraw1, param, false, true, false);
//                } else if (i == 1) {
//                    nDrawSum = fnDrawSummary + "PANEL.PDF";
//                    nE = fnEmain + "PANEL.PDF";
//                    nAll = fnMain + "PANEL.PDF";
//                    nWin = fnWinner + "PANEL.PDF";
//                    nSpc = fnSpcDraw + "PANEL.PDF";
//
//                    reports.compileReport(ticket_code + " Draw Summary", rptDir, nDrawSum, rsMainDraw2, param, false, true, false);
//                    reports.compileReport(ticket_code + " E Draw", rptDir, nE, rsEDraw2, param, false, true, false);
//                    reports.compileReport(ticket_code + " All Draw", rptDir, nAll, rsAllDraw2, param, false, true, false);
//                    reports.compileReport(ticket_code + " Winners", rptDir, nWin, rsWinner2, param, false, true, false);
//                    reports.compileReport(ticket_code + " Special Summary", rptDir, nSpc, rsSpcDraw2, param, false, true, false);
//                }
//
//            }
//            reports.compileReport (ticket_code + " Result Sheet", rptDir, fnResultSheet, rsResultSheet2, null, false, true, false);
//            /////////////   
//            
//            //moving files
//            moveFiles(ticket_code, draw, drawDate, logDir, testPath, livePath, isSuperJackpot, todaySuper, addPrize, rsGame.getDouble("base_super"), isLive);
//                        
//            System.out.println("File generation end - " + LocalDateTime.now());
//            
//            return output;
//            
//        } catch (Exception e) {
//            e.printStackTrace();
//            System.out.println(e.getMessage());
//            return e.getMessage();
//        }
//    }
//    
//    private void moveFiles(String ticketCode, String drawNo, String drawDate, String sourceDir, String testPath, String livePath, boolean isSuperJackpot, double todaySuper, double addPrize, double baseJackpot, boolean isLive){       
//        try {
//            String dateTime = new SimpleDateFormat("yyyy-MM-dd HH-mm-ss").format(new Date());
//            String testDir = testPath + "\\" + ticketCode + "\\" + drawNo + " " + dateTime;
//            String liveDir = livePath + "\\" + ticketCode + "\\" + drawNo;
//
//            if (isLive) {//live
//                File directoryLive = new File(liveDir);
//                if (!directoryLive.exists()) {
//                    directoryLive.mkdirs();
//                }
//                
//                if (isSuperJackpot){//super jackpot
//                    utils.updateSuperJackpotPrize(ticketCode, baseJackpot);
//                }
//                else{//not a super jackpot
//                    utils.updateSuperJackpotPrize(ticketCode, todaySuper+addPrize);
//                }
//                System.out.println("Jackpot prize updated");
//                    
//                Files.move(new File(sourceDir).toPath(), new File(liveDir).toPath(), StandardCopyOption.REPLACE_EXISTING);
//
//                System.out.println("Files moved to Live");
//            }
//            else if(!isLive){//test
//
//                File directoryTest = new File(testDir);
//                if (!directoryTest.exists()) {
//                    directoryTest.mkdirs();
//                }
//
//                Files.move(new File(sourceDir).toPath(), new File(testDir).toPath(), StandardCopyOption.REPLACE_EXISTING);
//                System.out.println("Files moved to Testing");
//                deleteDrawDetails(ticketCode, drawNo);//delete record
//            }
//        } catch (IOException ex) {
//            Logger.getLogger(DrawScreen.class.getName()).log(Level.SEVERE, null, ex);
//        }
//            
//    }
//    
//    private void deleteDrawDetails(String ticket_code, String drawNo){
//        try{
//            utils.deleteDrawDetails(ticket_code, drawNo);
//        }
//        catch(Exception e){
//            e.printStackTrace();
//        }
//    }
//    
//    
//    //kapruka
//    private String processKP(String ticket_code, String draw, String drawDate, String dayOfWeek, String dayCode, String agentfName, String no1, String no2, String no3, String no4, String engLet, String fPath, String flDtPath, String flSlPath, String flAgPath, String drawType, String testPath, String livePath, String dbNum1, String dbNum2, String dbNum3, String dbNum4, ResultSet rsGame, boolean isLive){
//        String output = "";
//        try {
//            System.out.println(LocalDateTime.now());
//
//            String printFileDate = drawDate;
//            String outDrawDate = drawDate.split("_")[2] + "/" + drawDate.split("_")[1] + "/" + drawDate.split("_")[0];
//                                   
//            int ticketsPBook = rsGame.getInt("tickets_per_book");
//            
//            String supNo = txtSuperNO.getText();
//            
//            int rdCnt = 0;
//            int cntSales = 0;
//            int cnt4LetSupMatch = 0;
//            int cnt4LetMatch = 0;
//            int cnt4SupMatch = 0;
//            int cnt4Match = 0;
//            int cnt3LetSupMatch = 0;
//            int cnt3LetMatch = 0;
//            int cnt3SupMatch = 0;
//            int cnt3Match = 0;
//            int cnt2LetSupMatch = 0;
//            int cnt2LetMatch = 0;
//            int cnt2SupMatch = 0;
//            int cnt2Match = 0;
//            int cnt1LetSupMatch = 0;
//            int cnt1LetMatch = 0;
//            int cnt1SupMatch = 0;
//            int cnt1Match = 0;
//            int cntLetSupMatch = 0;
//            int cntLetMatch = 0;
//            int cntSupMatch = 0;
//            int cntTotWin = 0;
//            
//            int pCnt4LetSupMatch = 0;
//            int pCnt4LetMatch = 0;
//            int pCnt4SupMatch = 0;
//            int pCnt4Match = 0;
//            int pCnt3LetMatch = 0;
//            int pCnt3Match = 0;
//            int pCnt2LetMatch = 0;
//            int pCnt2Match = 0;
//            int pCnt1LetMatch = 0;
//            int pCnt1Match = 0;
//            int pCntLetMatch = 0;
//            int pCntSupMatch = 0;
//            
//            int eCnt4LetSupMatch = 0;
//            int eCnt4LetMatch = 0;
//            int eCnt4SupMatch = 0;
//            int eCnt4Match = 0;
//            int eCnt3LetSupMatch = 0;
//            int eCnt3LetMatch = 0;
//            int eCnt3SupMatch = 0;
//            int eCnt3Match = 0;
//            int eCnt2LetSupMatch = 0;
//            int eCnt2LetMatch = 0;
//            int eCnt2SupMatch = 0;
//            int eCnt2Match = 0;
//            int eCnt1LetSupMatch = 0;
//            int eCnt1LetMatch = 0;
//            int eCnt1SupMatch = 0;
//            int eCnt1Match = 0;
//            int eCntLetSupMatch = 0;
//            int eCntLetMatch = 0;
//            int eCntSupMatch = 0;
//            
//            String soldBookRange = "";
//            int soldBookCount = 0;
//            int soldEticketCount = 0;     
//            
//            String alloEtickRange = "";
//            
//            boolean isSuperJackpot = false;
//
//            LinkedHashMap<String, String> winLog = new LinkedHashMap<>();
//            LinkedHashMap<String, String> prizeTiers = new LinkedHashMap<>();
//            LinkedHashMap<String, Double> valueTiers = new LinkedHashMap<>();
//            LinkedHashMap<String, String> tierCounts = new LinkedHashMap<>();
//            ResultSet rs = utils.getAllPrizeTiersByLotteryCode(ticket_code);
//            while(rs != null && rs.next()){
//                String key = rs.getString("num_count") + rs.getString("letter_count") + rs.getString("symbol_count") + rs.getString("special_count");
//                String val = rs.getString("org_prize_code") + "~" + rs.getDouble("prize_value");
//
//                prizeTiers.put(key, val);
//                valueTiers.put(rs.getString("org_prize_code"), rs.getDouble("prize_value"));
//                tierCounts.put(rs.getString("org_prize_code"), "0~0");
//            }
//            
//            for (String name: prizeTiers.keySet()) {
//                String key = name;
//                String value = prizeTiers.get(name);
//                System.out.println(key + " " + value);
//            }
//            
//            String winNo = no1 + "-" + no2 + "-" + no3 + "-" + no4;
//
//            List<String> winTickets = new ArrayList<>();
//            List<String> saleTickets = new ArrayList<>();
//
//            String[] win3Nos = {no1 + "-" + no2 + "-" + no3,
//                no1 + "-" + no2 + "-" + no4,
//                no1 + "-" + no3 + "-" + no4,
//                no2 + "-" + no3 + "-" + no4};
//
//            String[] win2Nos = {no1 + "-" + no2,
//                no1 + "-" + no3,
//                no1 + "-" + no4,
//                no2 + "-" + no3,
//                no2 + "-" + no4,
//                no3 + "-" + no4};
//
//            String[] win1Nos = {no1, no2, no3, no4};
//
//            BufferedReader brPrint = new BufferedReader(new InputStreamReader(new FileInputStream(flDtPath), "UTF-8"));//print file  
//            BufferedReader brSold = new BufferedReader(new InputStreamReader(new FileInputStream(flSlPath), "UTF-8"));//sold file 
//            
//            String dirName = "DLB_Draw_Result_" + ticket_code + "_" + draw + "_" + drawDate.replace("_", "-");
//            String outDir = fPath + "\\" + ticket_code + "\\Output\\" + dirName;
//            String logDir = fPath + "\\" + ticket_code + "\\Output";
//            
//            File directory = new File(outDir);
//            if (! directory.exists()){
//                directory.mkdirs();
//            }
//
//            String outLogFile = logDir + "\\" + ticket_code + "_" + draw + "_" + drawDate.replace("_", "-") +"_LOG.txt";
//            String outSalesFile = outDir + "\\" + dirName + "_SalesTickets.txt";
//            String outEwinnerFile = outDir + "\\DLB_WINNER_" + ticket_code + "_" + draw + "_" + printFileDate + ".txt";
//            String outPwinnerFile = outDir + "\\DLB_PRINTED_WINNER_" + ticket_code + "_" + draw + "_" + printFileDate + ".txt";
//            PrintWriter wrSalesTickets = new PrintWriter(outSalesFile);
//            PrintWriter wrEwinner = new PrintWriter(outEwinnerFile);
//            PrintWriter wrPwinner = new PrintWriter(outPwinnerFile);
//            PrintWriter wrLog = new PrintWriter(outLogFile);
//            
//            HashMap<String, String> soldPMap = new HashMap<>();
//            //List<String> soldEMap = new ArrayList<>();
//
//            String rlSold;
//            String endBookNo = "";
//            String endEBookNo = "";
//            int cntRlSales = 0;
//            int cntRlESales = 0;
//            System.out.println("DLB Sold file reading start - " + LocalDateTime.now());
//            while ((rlSold = brSold.readLine()) != null) {
//                String key = "";
//                String val = "";
//                String slBookNo = "";
//                String slAgentCode = "";
//                String slTicketSeq = "";
//                String slTicketType = "";
//
//                if (rlSold.split(" ").length >= 2){//except 1st 2 lines
//                    cntRlSales++;
//                    if (rlSold.split(" ").length == 2) {//print
//                        slBookNo = rlSold.split(" ")[0];
//                        slAgentCode = rlSold.split(" ")[1];
//                        slTicketType = "P";
//
//                        key = slBookNo + "~" + slTicketType + "~";
//                        val = slBookNo + "~" + slAgentCode + "~" + slTicketSeq + "~" + slTicketType;
//                        soldPMap.put(key, val);
//
//                        if (cntRlSales == 1){
//                            soldBookRange = slBookNo;
//                        }
//                        endBookNo = slBookNo;
//                        soldBookCount ++;
//                    } 
//                    else if (rlSold.split(" ").length > 2) {//e
//                        cntRlESales++;
//                        slBookNo = rlSold.split(" ")[0];
//                        slTicketSeq = rlSold.split(" ")[1];
//                        slAgentCode = rlSold.split(" ")[2];
//                        slTicketType = "E";
//
//                        key = slBookNo + "~" + slTicketType + "~" + slTicketSeq;
//                        val = slBookNo + "~" + slAgentCode + "~" + slTicketSeq + "~" + slTicketType;
//                        soldPMap.put(key, val);
//
//                        soldEticketCount++;
//                    
//                        if (cntRlESales == 1){
//                            alloEtickRange = slBookNo;
//                        }
//                        endEBookNo = slBookNo;
//                    }
//                }
//            } 
//            soldBookRange = soldBookRange + " - " + endBookNo;
//            brSold.close();
//            System.out.println("DLB Sold file reading ended - " + LocalDateTime.now());
//
//            System.out.println("Print file reading start - " + LocalDateTime.now());
//            String rlPrint;
//            String alloPrintRange = "";
//            String alloERange = "";
//            String alloERangeEn = "";
//            while ((rlPrint = brPrint.readLine()) != null) {  
//                rdCnt++;          
//                String[] rlPrintP = rlPrint.split(" ");
//                String ticketNo = rlPrintP[1];
//                String printBookNo = ticketNo.substring(4, 13);
//                String printCheckDigit = ticketNo.substring(13, 14);
//                String printSeqNo = ticketNo.substring(14, 16);
//                String slNo1 = rlPrintP[2];
//                String slNo2 = rlPrintP[3];
//                String slNo3 = rlPrintP[4];
//                String slNo4 = rlPrintP[5];
//                String rlLet = rlPrintP[6];
//                String rlSpecial = rlPrintP[7];
//                String rlTicket = slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4 + "-" + rlLet;
//                String rlTicketType = "";
//                String rlSeqNo = "";
//                
//                if (rdCnt <= 900000){
//                    rlTicketType = "P";
//                    rlSeqNo = "";
//                    
//                    if (rdCnt == 1){
//                        alloPrintRange = printBookNo;
//                    }
//                    else if (rdCnt == 900000){
//                        alloPrintRange = alloPrintRange + " TO " + printBookNo;
//                    }
//                }
//                else{
//                    rlTicketType = "E";
//                    rlSeqNo = printSeqNo;
//                    
//                    if (rdCnt == 900001){
//                        alloERange = printBookNo;
//                    }
//                    alloERangeEn = printBookNo;
//                }
//                
//                //tickets adding
//                String val = soldPMap.get(printBookNo + "~" + rlTicketType + "~" + rlSeqNo);
//                if (val != null) {
//                    String selBookNo = val.split("~")[0];
//                    String selAgentCode = val.split("~")[1];
//                    String selTicketSeq = val.split("~")[2];
//                    String selTicketType = val.split("~")[3];
//                    //String drawNo = ticketNo.substring(0, 4);
//                    String checkDigit = ticketNo.substring(13, 14);
//                    String newTicketNo = "";
//
//                    if (selTicketType.equals("P")) {//print tickets
//                        newTicketNo = draw + "-" + printBookNo + "-" + printCheckDigit + "-" + printSeqNo;
//                        String sales = draw + "|" + outDrawDate + "|" + newTicketNo + "|" + slNo1 + " " + slNo2 + " " + slNo3 + " " + slNo4 + " " + rlLet + "|" + rlSpecial + "|" + selAgentCode + "|" + selTicketType;
//                        wrSalesTickets.println(sales);
//                        saleTickets.add(rlPrint);
//                    }
//                    else if (selBookNo.equals(printBookNo) && selTicketType.equals("E") && printSeqNo.equals(selTicketSeq)) { //without considering check digit for e tickets      
//                        newTicketNo = draw + "-" + selBookNo + "-" + printCheckDigit + "-" + selTicketSeq;
//                        String sales = draw + "|" + outDrawDate + "|" + newTicketNo + "|" + slNo1 + " " + slNo2 + " " + slNo3 + " " + slNo4 + " " + rlLet + "|" + rlSpecial + "|" + selAgentCode + "|" + selTicketType;
//                        wrSalesTickets.println(sales);
//                        saleTickets.add(rlPrint);
//                    }
//                }
//            } 
//            alloEtickRange = alloEtickRange + " - " + endEBookNo;
//            brPrint.close();
//            wrSalesTickets.close();
//            System.out.println("Print file reading ended - " + LocalDateTime.now());
//
//            System.out.println("Int Sales file reading start - " + LocalDateTime.now());
//            BufferedReader brSales = new BufferedReader(new InputStreamReader(new FileInputStream(outSalesFile), "UTF-8"));//sales file 
//            String rlSales;
//            while ((rlSales = brSales.readLine()) != null) {
//                cntSales++;
//                String[] p = rlSales.split("\\|");
//                String slDrawNo = p[0];
//                String slTicketNo = p[2];
//                String slBookNo = slTicketNo.split("-")[1];
//                String slCheckDigit = slTicketNo.split("-")[2];
//                String slTicketSeq = slTicketNo.split("-")[3];
//                String slNo1 = p[3].split(" ")[0];
//                String slNo2 = p[3].split(" ")[1];
//                String slNo3 = p[3].split(" ")[2];
//                String slNo4 = p[3].split(" ")[3];
//                String slLet = p[3].split(" ")[4];
//                String slSup = p[4];
//                String slAgent = p[5];
//                String slTicketType = p[6];
//                int numCnt = 0;
//                int letCnt = 0;
//                int symCnt = 0;
//                int spCnt = 0;
//                String tKey = "";
//
//                boolean is4NosLetSupMatched = false;
//                boolean is4NosLetMatched = false;
//                boolean is4NosSupMatched = false;
//                boolean is4NosMatched = false;
//                boolean is3NosLetMatched = false;
//                boolean is3NosMatched = false;
//                boolean is2NosLetMatched = false;
//                boolean is2NosMatched = false;
//                boolean is1NosLetMatched = false;
//                boolean is1NosMatched = false;
//                boolean isLetMatched = false;
//                boolean isMatch = false;
//                boolean isSupMatch = false;
//                
//
//                String[] rl3Nos = {slNo1 + "-" + slNo2 + "-" + slNo3,
//                    slNo1 + "-" + slNo2 + "-" + slNo4,
//                    slNo1 + "-" + slNo3 + "-" + slNo4,
//                    slNo2 + "-" + slNo3 + "-" + slNo4};
//
//                String[] rl2Nos = {slNo1 + "-" + slNo2,
//                    slNo1 + "-" + slNo3,
//                    slNo1 + "-" + slNo4,
//                    slNo2 + "-" + slNo3,
//                    slNo2 + "-" + slNo4,
//                    slNo3 + "-" + slNo4};
//
//                String[] rl1Nos = {slNo1, slNo2, slNo3, slNo4};
//                
//                if(slSup.equals(supNo)){
//                    //System.out.println(slSup + " --- " + supNo);
//                    isSupMatch = true;
//                    spCnt = 1;
//                    cntSupMatch++;
//                }
//                
//                if ((slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4 + "-" + slLet).equalsIgnoreCase(winNo + "-" + engLet) && slSup.equals(supNo)) {
//                    is4NosLetSupMatched = true;
//                    isMatch = true;
//                    numCnt = 4;
//                    letCnt = 1;
//                } 
//                else if ((slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4 + "-" + slLet).equalsIgnoreCase(winNo + "-" + engLet)) {
//                    is4NosLetMatched = true;
//                    isMatch = true;
//                    numCnt = 4;
//                    letCnt = 1;
//                } 
//                else if ((slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4).equalsIgnoreCase(winNo) && slSup.equals(supNo)) {
//                    is4NosSupMatched = true;
//                    isMatch = true;
//                    numCnt = 4;
//                    letCnt = 0;
//                } 
//                
//                else if ((slNo1 + "-" + slNo2 + "-" + slNo3 + "-" + slNo4).equalsIgnoreCase(winNo)) {
//                    is4NosMatched = true;
//                    isMatch = true;
//                    numCnt = 4;
//                    letCnt = 0;
//                }
//                
//                if (!is4NosLetSupMatched && !is4NosLetMatched && !is4NosSupMatched && !is4NosMatched && !isMatch){
//                    for (String t3nos : rl3Nos) {
//                        for (String m3nos : win3Nos) {
//                            if ((t3nos + "-" + slLet).equals(m3nos + "-" + engLet)) {//checking 3nos + zodiac
//                                is3NosLetMatched = true;
//                                isMatch = true;
//                                numCnt = 3;
//                                letCnt = 1;
//                                break;
//                            } else if (t3nos.equals(m3nos)) {//checking 3nos
//                                is3NosMatched = true;
//                                isMatch = true;
//                                numCnt = 3;
//                                letCnt = 0;
//                                break;
//                            }
//                        }
//                    }
//                }
//                //checking 2nos if 3nos not matched
//                if (!is4NosLetSupMatched && !is4NosLetMatched && !is4NosSupMatched && !is4NosMatched && !is3NosLetMatched && !is3NosMatched && !isMatch){
//                    for (String t2nos : rl2Nos) {
//                        for (String m2nos : win2Nos) {
//                            if ((t2nos + "-" + slLet).equals(m2nos + "-" + engLet)) {//checking 2nos + zodiac
//                                is2NosLetMatched = true;
//                                isMatch = true;
//                                numCnt = 2;
//                                letCnt = 1;
//                                break;
//                            } else if (t2nos.equals(m2nos)) {//checking 2nos
//                                is2NosMatched = true;
//                                isMatch = true;
//                                numCnt = 2;
//                                letCnt = 0;
//                                break;
//                            }
//                        }
//                    }
//                }
//                //checking 1nos if 2nos not matched
//                if (!is4NosLetSupMatched && !is4NosLetMatched && !is4NosSupMatched && !is4NosMatched && !is3NosLetMatched && !is3NosMatched && !is2NosLetMatched && !is2NosMatched && !isMatch) {
//                    for (String t1nos : rl1Nos) {
//                        for (String m1nos : win1Nos) {
//                            if ((t1nos + "-" + slLet).equals(m1nos + "-" + engLet)) {//checking 1nos + zodiac
//                                is1NosLetMatched = true;
//                                isMatch = true;
//                                numCnt = 1;
//                                letCnt = 1;
//                                break;
//                            } else if (t1nos.equals(m1nos)) {//checking 1nos
//                                is1NosMatched = true;
//                                isMatch = true;
//                                numCnt = 1;
//                                letCnt = 0;
//                                break;
//                            }
//                        }
//                    }
//                }
//                
//                if (!is4NosLetSupMatched && !is4NosLetMatched && !is4NosSupMatched && !is4NosMatched && !is3NosLetMatched && !is3NosMatched && !is2NosLetMatched && !is2NosMatched && !is1NosLetMatched && !is1NosMatched && !isMatch && slLet.equals(engLet)) {
//                    isLetMatched = true;
//                    isMatch = true;
//                    numCnt = 0;
//                    letCnt = 1;
//                }
//
//                if (!is4NosLetSupMatched && !is4NosLetMatched && !is4NosSupMatched && !is4NosMatched && slSup.equals(supNo)) {
//                    isSupMatch = true;
//                    isMatch = true;
//                    
//                    if (is3NosLetMatched ){
//                        numCnt = 3; letCnt = 1; 
//                        cnt3LetSupMatch++;
//                    }
//                    else if (is3NosMatched){
//                        numCnt = 3;
//                        cnt3SupMatch++;
//                    }
//                    
//                    else if (is2NosLetMatched ){
//                        numCnt = 2; letCnt = 1; 
//                        cnt2LetSupMatch++;
//                    }
//                    else if (is2NosMatched){
//                        numCnt = 2;
//                        cnt2SupMatch++;
//                    }
//                    else if (is1NosLetMatched) {
//                        numCnt = 1; letCnt = 1;
//                        cnt1LetSupMatch++;
//                    }
//                    else if (is1NosMatched) {
//                        numCnt = 1;
//                        cnt1SupMatch++;
//                    }
//                    else if(slLet.equals(engLet)){
//                    letCnt = 1;
//                    //cntSupMatch++;
//                    }
//                    else{
//                        numCnt = 0; letCnt = 0;  
//                    }
//                    
//                    spCnt = 1;
//                }
//
//                String tierCode = "";
//                String tierValue = "";
//                String tVal = "";
//                boolean isWin = false;
//                boolean isWinLog = false;
//                
//                //counting each tier win count
//                if (is4NosLetSupMatched) {
//                    cnt4LetSupMatch++;
//                    isWin = true;
//                    //tKey = "401" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    isWinLog = true;
//                    isSuperJackpot = true;
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt4LetSupMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt4LetSupMatch++;
//                    }
//                } 
//                else if (is4NosLetMatched) {
//                    cnt4LetMatch++;
//                    isWin = true;
//                    //tKey = "401" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    isWinLog = true;
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt4LetMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt4LetMatch++;
//                    }
//                } 
//                else if (is4NosSupMatched) {
//                    cnt4SupMatch++;
//                    isWin = true;
//                    //tKey = "401" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    isWinLog = true;
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt4SupMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt4SupMatch++;
//                    }
//                } 
//                else if (is4NosMatched) {
//                    cnt4Match++;
//                    isWin = true;
//                    //tKey = "400" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    isWinLog = true;
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt4Match++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt4Match++;
//                    }
//                } 
//                else if (is3NosLetMatched) {
//                    cnt3LetMatch++;
//                    isWin = true;
//                    //tKey = "301" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    isWinLog = true;
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt3LetMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt3LetMatch++;
//                                                
//                        if (isSupMatch){
//                            eCnt3LetSupMatch++;
//                        }
//                    }
//                    
//                } 
//                else if (is3NosMatched) {
//                    cnt3Match++;
//                    isWin = true;
//                    //tKey = "300" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt3Match++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt3Match++;
//                                                
//                        if (isSupMatch){
//                            eCnt3SupMatch++;
//                        }
//                    }
//                    
//                    
//                } 
//                else if (is2NosLetMatched) {
//                    cnt2LetMatch++;
//                    isWin = true;
//                    //tKey = "201" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt2LetMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt2LetMatch++;
//                                                
//                        if (isSupMatch){
//                            eCnt2LetSupMatch++;
//                        }
//                    }
//                    
//                    
//                } 
//                else if (is2NosMatched) {
//                    cnt2Match++;
//                    isWin = true;
//                    //tKey = "200" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt2Match++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt2Match++;
//                                                
//                        if (isSupMatch){
//                            eCnt2SupMatch++;
//                        }
//                    }
//                    
//                    
//                } 
//                else if (is1NosLetMatched) {
//                    cnt1LetMatch++;
//                    isWin = true;
//                    //tKey = "101" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt1LetMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt1LetMatch++;
//                                                
//                        if (isSupMatch){
//                            eCnt1LetSupMatch++;
//                        }
//                    }
//                    
//                    
//                } 
//                else if (is1NosMatched) {
//                    cnt1Match++;
//                    isWin = true;
//                    //tKey = "100" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    
//                    if(slTicketType.equals("P")){
//                        pCnt1Match++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCnt1Match++;
//                                                
//                        if (isSupMatch){
//                            eCnt1SupMatch++;
//                        }
//                    }
//                    
//                    
//                } 
//                else if (isLetMatched ) {
//                    cntLetMatch++;
//                    isWin = true;
//                    //tKey = "001" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    
//                    if(slTicketType.equals("P")){
//                        pCntLetMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCntLetMatch++;
//                                                
//                        if (isSupMatch){
//                            eCntLetSupMatch++;
//                        }
//                    }
//                    
//                }
//                else if (isSupMatch){                    
//                    //cntSupMatch++;
//                    isWin = true;
//                    //tKey = "000" + String.valueOf(spCnt);
//                    tKey = String.valueOf(numCnt) + String.valueOf(letCnt) + String.valueOf(symCnt) + String.valueOf(spCnt);
//                    
//                    if(slTicketType.equals("P")){
//                        pCntSupMatch++;
//                    }
//                    else if(slTicketType.equals("E")){
//                        eCntSupMatch++;
//                    }
//                }              
//                 
//                //getting tier code and counting tier code
//                if (isWin){
//                    //counting all winner count
//                    //cntTotWin++;//xx
//                
//                    //System.out.println("Lookup key : " + tKey + " | NUmbers " + slNo1 + " " + slNo2 + " " + slNo3 + " " + slNo4 + " " + slLet + " " + slSup);
//                    tVal = prizeTiers.get(tKey); 
//                    if (tVal != null){
//                        if (tVal.split("~").length >= 2){
//                            tierCode = tVal.split("~")[0];
//                            tierValue = tVal.split("~")[1];
//                        }
//                    }
//                    
//                    winTickets.add(rlSales + "|" + tierCode);
//                    //tierCounts.put(tierCode, tierCounts.getOrDefault(tierCode, 0) + 1);
//                    
//                    String tCounts = tierCounts.getOrDefault(tierCode, "0~0");
//                    if (tCounts != null){
//                        if (tCounts.split("~").length >= 2){
//                            int pCount = Integer.parseInt(tCounts.split("~")[0]);
//                            int eCount = Integer.parseInt(tCounts.split("~")[1]);
//                            String nStrCount = "";
//                            
//                            if (slTicketType.equals("P")){
//                                pCount++;
//                            }
//                            else if (slTicketType.equals("E")){
//                                eCount++;
//                            }
//                            
//                            nStrCount = String.valueOf(pCount) + "~" + String.valueOf(eCount);
//                            tierCounts.put(tierCode, nStrCount);
//                        }
//                    }
//                }
//                
//                if (isWinLog){
//                    BufferedReader brAgent = new BufferedReader(new InputStreamReader(new FileInputStream(flAgPath), "UTF-16"));//agent file  
//                    String rlAgent;
//                    String agCode = "";
//                    String agNameEn = "";
//                    String agAdrsEn = "";
//                    String agNameSn = "";
//                    String agAdrsSn = "";
//                    String agNameSinTtf = "";
//                    String agAdrsSinTtf = "";
//                    String agNameTm = "";
//                    String agAdrsTm = "";
//                            
//                    while ((rlAgent = brAgent.readLine()) != null) {
//                        String[] r = (rlAgent + "|").split("	");
//                        if (r.length >= 12) {
//                            agCode = r[0];
//                            agNameEn = r[1];
//                            agAdrsEn = r[2] + "\n" + r[3] + "\n" + r[4];
//                            agNameSn = r[5];
//                            agAdrsSn = r[6] + "\n" + r[7];
//                            agNameSinTtf = r[8];
//                            agAdrsSinTtf = r[9];
//                            agNameTm = r[10];
//                            agAdrsTm = r[11].replace("|", "");
//
//                            if (agCode.equals(slAgent.replace("/", ""))){
//                                break;
//                            }
//                        }
//                    }
//                    brAgent.close();
//
//                    //System.out.println(r[0] + " ~ " + slAgent.replace("/", ""));
//                    utils.insertPrizeWinners(ticket_code, draw, outDrawDate, slBookNo, slTicketNo, tierCode, tierValue, slAgent.replace("/", ""), agNameEn, agAdrsEn, agNameSn, agAdrsSn, agNameTm, agAdrsTm, slTicketType, agNameSinTtf, agAdrsSinTtf);
//                            
//                }
//            }
//            
//            alloERange = alloERange + " TO " + alloERangeEn;
//            
//            brSales.close();
//            //File fOutSales = new File(outSalesFile);
//            //if (fOutSales.exists()){
//            //    fOutSales.delete();
//            //}
//            System.out.println("Int Sales file reading ended - " + LocalDateTime.now());
//            
//            System.out.println("Winner file writing start - " + LocalDateTime.now());
//            //print win / e win files write
//            for (String win : winTickets) {
//                String winTicket = win.split("\\|")[2];
//                String winDraw = winTicket.split("-")[0];
//                String winBook = winTicket.split("-")[1];
//                String winDigit = winTicket.split("-")[2];
//                String winSeq = winTicket.split("-")[3];
//                String winAgent = win.split("\\|")[5];
//                String winType = win.split("\\|")[6];
//                String winTier = win.split("\\|")[7];
//                String pWin = "";
//                String eWin = "";
//                String newOutDrawDate = outDrawDate.split("/")[2] + "/" + outDrawDate.split("/")[1] + "/" + outDrawDate.split("/")[0];
//
//                eWin = newOutDrawDate + " " + winDraw + winBook + " " + winSeq + " " + winTier + " " + winAgent;
//                pWin = newOutDrawDate + " " + winBook + " " + winSeq + " " + winTier + " " + winAgent;
//                
//                if (winType.equals("P")){
//                    wrPwinner.println(pWin);
//                }
//                else if (winType.equals("E")){
//                    wrEwinner.println(eWin);
//                }
//                
//                /*
//                String val1 = soldPMap.get(winBook);
//                if (val1 != null) {
//                    String selAgentCode = val1.split("~")[1];
//                    String selTicketType = val1.split("~")[3];
//
//                    pWin = outDrawDate + " " + winBook + " " + winSeq + " " + winTier + " " + selAgentCode;
//
//                    if (selTicketType.equals("P")) {
//                        wrPwinner.println(pWin);
//                    }
//                }
//                for (String val2 : soldEMap) {
//                    String selBookNo = val2.split("~")[0];
//                    String selAgentCode = val2.split("~")[1];
//                    String selTicketSeq = val2.split("~")[2];
//                    String selTicketType = val2.split("~")[3];
//                    String newTicketNo = "";
//
//                    if (selBookNo.equals(winBook)) {
//                        if (selTicketType.equals("E") && winSeq.equals(selTicketSeq)) { //without considering check digit for e tickets      
//                            newTicketNo = winDraw + "-" + selBookNo + "-" + winDigit + "-" + selTicketSeq;
//                            String eWin = outDrawDate + " " + selBookNo + " " + winSeq + " " + winTier + " " + selAgentCode;
//                            wrEwinner.println(eWin);
//                        }
//                    }
//                }
//                */
//            }
//            System.out.println("Winner file writing end - " + LocalDateTime.now());
//            
//            double addPrize = 0;
//            double todaySuper = 0;
//            if (isSuperJackpot){
//                spNext.setValue(rsGame.getDouble("base_super"));
//                todaySuper = rsGame.getDouble("base_super");
//            }
//            else{
//                double ticketValue = ((Number) spTicket.getValue()).doubleValue();                
//                double percentage = 0;
//                
//                todaySuper = ((Number) spToday.getValue()).doubleValue();
//                if (todaySuper >= 150000000 && todaySuper <= 250000000){
//                    percentage = 5;
//                }
//                else if (todaySuper > 250000000 && todaySuper <= 300000000){
//                    percentage = 3;
//                }
//                else if (todaySuper > 300000000 && todaySuper <= 400000000){
//                    percentage = 2.5;
//                }
//                else if (todaySuper > 400000000 && todaySuper <= 500000000){
//                    percentage = 2;
//                }
//                else{
//                    percentage = 1;
//                }
//                addPrize = (cntSales * ticketValue * (percentage / 100));
//                double nextSuper = todaySuper + addPrize;
//                spNext.setValue(nextSuper);
//            }
//            
//            DefaultTableModel model = (DefaultTableModel) tblWinners.getModel();
//            
//            double totPrize = 0;
//            double totPrice = 0;
//            
//            System.out.println("Table update start - " + LocalDateTime.now());
//            /*
//            for (Map.Entry<String, String> entry : tierCounts.entrySet()) {
//                String tierCode = entry.getKey();
//                int pCount = Integer.parseInt(entry.getValue().split("~")[0]);
//                int eCount = Integer.parseInt(entry.getValue().split("~")[1]);
//                int count = pCount + eCount;
//                System.out.println("Tier Code: " + tierCode + ", Count: " + count);
//
//                
//            }*/
//            for (int row = 0; row < model.getRowCount(); row++) {
//                String prizeDes = (String) model.getValueAt(row, 0);
//                String prizeTier = (String) model.getValueAt(row, 1);
//                int finCnt = 0;
//                int pCount = 0;
//                int eCount = 0;
//                int mCount = 0;
//
//                if (row == 0) {//1
//                    finCnt = cnt4LetSupMatch;
//                    pCount = pCnt4LetSupMatch;
//                    eCount = eCnt4LetSupMatch;
//                    mCount = cnt4LetSupMatch;
//                } else if (row == 1) {//2
//                    finCnt = cnt4LetMatch;
//                    pCount = pCnt4LetMatch;
//                    eCount = eCnt4LetMatch;
//                    mCount = cnt4LetMatch;
//                } else if (row == 2) {//3
//                    finCnt = cnt4SupMatch;
//                    pCount = pCnt4SupMatch;
//                    eCount = eCnt4SupMatch;
//                    mCount = cnt4SupMatch;
//                } else if (row == 3) {//4
//                    finCnt = cnt4Match;
//                    pCount = pCnt4Match;
//                    eCount = eCnt4Match;
//                    mCount = cnt4Match;
//                } else if (row == 4) {//5
//                    finCnt = cnt3LetMatch;
//                    pCount = pCnt3LetMatch;
//                    eCount = eCnt3LetMatch;
//                    mCount = cnt3LetMatch + cnt3LetSupMatch;
//                } else if (row == 5) {//6
//                    finCnt = cnt3Match;
//                    pCount = pCnt3Match;
//                    eCount = eCnt3Match;
//                    mCount = cnt3Match + cnt3SupMatch;
//                } else if (row == 6) {//7
//                    finCnt = cnt2LetMatch;
//                    pCount = pCnt2LetMatch;
//                    eCount = eCnt2LetMatch;
//                    mCount = cnt2LetMatch + cnt2LetSupMatch;
//                } else if (row == 7) {//8
//                    finCnt = cnt2Match;
//                    pCount = pCnt2Match;
//                    eCount = eCnt2Match;
//                    mCount = cnt2Match + cnt2SupMatch;
//                } else if (row == 8) {//9
//                    finCnt = cnt1LetMatch;
//                    pCount = pCnt1LetMatch;
//                    eCount = eCnt1LetMatch;
//                    mCount = cnt1LetMatch + cnt1LetSupMatch;
//                } else if (row == 9) {//10
//                    finCnt = cnt1Match;
//                    pCount = pCnt1Match;
//                    eCount = eCnt1Match;
//                    mCount = cnt1Match + cnt1SupMatch;
//                } else if (row == 10) {//11
//                    finCnt = cntLetMatch;
//                    pCount = pCntLetMatch;
//                    eCount = eCntLetMatch;
//                    mCount = cntLetMatch + cntLetSupMatch;
//                } else if (row == 11) {//12
//                    finCnt = cntSupMatch;
//                    pCount = pCntSupMatch;
//                    eCount = eCnt3LetSupMatch + eCnt3SupMatch + eCnt2LetSupMatch + eCnt2SupMatch + eCnt1LetSupMatch + eCnt1SupMatch + eCntLetSupMatch + eCntSupMatch;
//                    mCount = cntSupMatch;
//                }
//
//                // update winners col
//                model.setValueAt(String.format("%,d", finCnt), row, 2);
//
//                // update amount col
//                double prize = Double.parseDouble(model.getValueAt(row, 3).toString().replace(",", ""));
//                double amount = finCnt * prize;
//                //double drawAmount = mCount * prize;
//                model.setValueAt(String.format("%,.2f", amount), row, 4);
//
//                //pCount
//                model.setValueAt(String.format("%,d", pCount), row, 5);
//                //eCount
//                model.setValueAt(String.format("%,d", eCount), row, 6);
//
//                totPrice = totPrice + amount;
//                totPrize = totPrize + prize;
//                
//                cntTotWin = cntTotWin + finCnt;
//                
//                utils.insertDrawPrizes(ticket_code, draw, outDrawDate, prizeTier, prize, prizeDes, finCnt, pCount, eCount, mCount);
//            }
//            
//            System.out.println("Table update ended - " + LocalDateTime.now());
//                        
//            output = "TOTAL PRINTED : " + rdCnt + "\n" +
//                    "TOTAL SOLD : " + cntSales + "\n" +
//                    "TOTAL E-TICKET SOLD : " + soldEticketCount + "\n" +
//                    "4NOS + LET + SUP MATCHED : " + cnt4LetSupMatch + "\n" +
//                    "4NOS + LET MATCHED : " + cnt4LetMatch + "\n" +
//                    "4NOS + SUP MATCHED : " + cnt4SupMatch + "\n" +
//                    "4NOS MATCHED : " + cnt4Match + "\n" +
//                    "3NOS + LET MATCHED : " + cnt3LetMatch + "\n" +
//                    "3NOS MATCHED : " + cnt3Match + "\n" +
//                    "2NOS + LET MATCHED : " + cnt2LetMatch + "\n" +
//                    "2NOS MATCHED : " + cnt2Match + "\n" +
//                    "1NOS + LET MATCHED : " + cnt1LetMatch + "\n" +
//                    "1NO MATCHED : " + cnt1Match + "\n" +
//                    "LET MATCHED : " + cntLetMatch + "\n" +
//                    "SUP MATCHED : " + cntSupMatch + "\n" +
//                    "TOTAL WINNERS : " + cntTotWin;
//            
//            wrLog.println("TOTAL ALLOCATED TICKETS	" + rdCnt);
//            wrLog.println("TOTAL ALLOCATED FOR PRINT BOOK RANGE	" + alloPrintRange);
//            wrLog.println("TOTAL ALLOCATED FOR E-LOT BOOK RANGE	" + alloERange);
//            wrLog.println("SOLD PRINTED BOOK RANGE	" + soldBookRange.replace("-", "TO"));
//            wrLog.println("SOLD E-TICKET BOOK RANGE	" + alloEtickRange.replace("-", "TO"));
//            wrLog.println("PRINTED TICKET DISTRIBUTOR SALE	" + (soldBookCount * rsGame.getInt("tickets_per_book")));
//            wrLog.println("E-TICKET SALE	" + soldEticketCount);
//            wrLog.println("TOTAL TICKET SALE	" + cntSales);
//
//            
//            //need to do
//            double retailPrice = (double) spTicket.getValue();
//            double pctMainPayout = totPrice / (retailPrice * cntSales) * 100;
//            double pctSpcPayout = (1 * rsGame.getDouble("special_prize")) / (retailPrice * cntSales) * 100;
//                    
//            txtTotwin.setText(String.format("%,d", cntTotWin));
//            txtTotPrize.setText(String.format("%,.2f", totPrize));
//            txtTotPrice.setText(String.format("%,.2f", totPrice));
//            txtPayout.setText(String.format("%,.2f", pctMainPayout) + "%");
//            
//            System.out.println(LocalDateTime.now().toString());
//
//            wrPwinner.flush();
//            wrEwinner.flush();
//            wrLog.flush();
//            
//            wrPwinner.close();
//            wrEwinner.close();
//            wrLog.close();
//            
//            System.out.println("DB update start - " + LocalDateTime.now());
//            //need below to do
//            utils.insertDrawDetails(ticket_code, draw, outDrawDate, dayOfWeek, drawType, dbNum1, dbNum2, dbNum3, dbNum4, "", "", engLet, supNo, spToday.getValue().toString(), spNext.getValue().toString(), soldBookRange, soldBookCount, soldEticketCount, ticketsPBook, retailPrice, cntTotWin, totPrize, totPrice, pctMainPayout, pctSpcPayout, 1, no1, no2, no3, no4);
//            System.out.println("DB update ended - " + LocalDateTime.now());
//                       
//            
//            System.out.println("File generation start - " + LocalDateTime.now());
//            //files generation
//            String rptDir = fPath + "\\" + ticket_code + "\\Output\\" + ticket_code + "_" + draw + "_" + drawDate + "_BAK";
//            Reports reports = new Reports();
//            String fnResultSheet = ticket_code + "_" + draw + "_RESULT_SHEET.PDF";
//            String fnPrize = ticket_code + "_PRIZE_" + outDrawDate.replace("/", "-") + "_" + draw + ".png";
//            String fnSc = "DLB_" + ticket_code + "_SPECIAL_DRAW_" + outDrawDate.replace("/", "-") + "_" + draw + ".png";
//            String fnDrawSummary = ticket_code + "_" + draw + "_DRAW_SUMMARY_";
//            String fnEmain = ticket_code + "_" + draw + "_E_MAIN_";
//            String fnMain = ticket_code + "_" + draw + "_MAIN_DRAW_";
//            String fnWinner = ticket_code + "_" + draw + "_SINHALA_";
//            
//            ResultSet rsResultSheet = rptUtils.getResultSheetDetails(ticket_code, draw);
//            ResultSet rsResultSheet2 = rptUtils.getResultSheetDetails(ticket_code, draw);
//            ResultSet rsPrize = rptUtils.getPrizeDetails(ticket_code, draw);
//            ResultSet rsSc = rptUtils.getSpecialDrawDetails(ticket_code, draw);
//
//            ResultSet rsMainDraw1 = rptUtils.getMainDrawDetails(ticket_code, draw);
//            ResultSet rsEDraw1 = rptUtils.getElotSummary(ticket_code, draw);
//            ResultSet rsAllDraw1 = rptUtils.getAllLotSummary(ticket_code, draw);
//            ResultSet rsWinner1 = rptUtils.getWinners(ticket_code, draw);
//
//            ResultSet rsMainDraw2 = rptUtils.getMainDrawDetails(ticket_code, draw);
//            ResultSet rsEDraw2 = rptUtils.getElotSummary(ticket_code, draw);
//            ResultSet rsAllDraw2 = rptUtils.getAllLotSummary(ticket_code, draw);
//            ResultSet rsWinner2 = rptUtils.getWinners(ticket_code, draw);
//            
//            //result sheet
//            reports.compileReport (ticket_code + " Result Sheet", outDir, fnResultSheet, rsResultSheet, null, false, true, false);
//            //prize tier
//            HashMap<String, Object> prizeParam = new HashMap<>();
//            prizeParam.put("no1", no1);
//            prizeParam.put("no2", no2);
//            prizeParam.put("no3", no3);
//            prizeParam.put("no4", no4);
//            prizeParam.put("eng_let", engLet);
//            prizeParam.put("super_no", supNo);
//            prizeParam.put("draw_no", draw);
//            reports.compileReport(ticket_code + " Prize", outDir, fnPrize, rsPrize, prizeParam, false, false, true);
//                
//            //xml
//            CreateXml_KP xml = new CreateXml_KP();
//            xml.createXml(ticket_code, draw, outDrawDate, outDir);
//            
//            //json
//            CreateJson json = new CreateJson();
//            json.createJson(ticket_code, draw, outDrawDate, dayOfWeek, dayCode, agentfName, flSlPath, outDir);
//              
//            //zip
//            String zipDir = outDir;
//            String zipPath = outDir + ".zip";
//            FolderToZip zip = new FolderToZip();
//            zip.zipFolder(zipDir, zipPath);
//            /////////////////////      
//            
//            //main reports
//            File rptD = new File(rptDir);
//            if (! rptD.exists()){
//                rptD.mkdirs();
//            }
//            
//            for (int i = 0; i < 2; i++) {
//                int x = i + 1;
//                HashMap<String, Object> param = new HashMap<>();
//                param.put("f_type", i);
//
//                String nDrawSum = "";
//                String nAll = "";
//                String nE = "";
//                String nWin = "";
//
//                if (i == 0) {
//                    nDrawSum = fnDrawSummary + "ADMIN.PDF";
//                    nE = fnEmain + "ADMIN.PDF";
//                    nAll = fnMain + "ADMIN.PDF";
//                    nWin = fnWinner + "ADMIN.PDF";
//
//                    reports.compileReport(ticket_code + " Draw Summary", rptDir, nDrawSum, rsMainDraw1, param, false, true, false);
//                    reports.compileReport(ticket_code + " E Draw", rptDir, nE, rsEDraw1, param, false, true, false);
//                    reports.compileReport(ticket_code + " All Draw", rptDir, nAll, rsAllDraw1, param, false, true, false);
//                    reports.compileReport(ticket_code + " Winners", rptDir, nWin, rsWinner1, param, false, true, false);
//                } else if (i == 1) {
//                    nDrawSum = fnDrawSummary + "PANEL.PDF";
//                    nE = fnEmain + "PANEL.PDF";
//                    nAll = fnMain + "PANEL.PDF";
//                    nWin = fnWinner + "PANEL.PDF";
//
//                    reports.compileReport(ticket_code + " Draw Summary", rptDir, nDrawSum, rsMainDraw2, param, false, true, false);
//                    reports.compileReport(ticket_code + " E Draw", rptDir, nE, rsEDraw2, param, false, true, false);
//                    reports.compileReport(ticket_code + " All Draw", rptDir, nAll, rsAllDraw2, param, false, true, false);
//                    reports.compileReport(ticket_code + " Winners", rptDir, nWin, rsWinner2, param, false, true, false);
//                }
//
//            }
//            reports.compileReport (ticket_code + " Result Sheet", rptDir, fnResultSheet, rsResultSheet2, null, false, true, false);
//            /////////////   
//            
//            //moving files
//            moveFiles(ticket_code, draw, drawDate, logDir, testPath, livePath, isSuperJackpot, todaySuper, addPrize, rsGame.getDouble("base_super"), isLive);
//                        
//            System.out.println("File generation end - " + LocalDateTime.now());
//            
//            return output;
//            
//        } catch (Exception e) {
//            e.printStackTrace();
//            System.out.println(e.getMessage());
//            return e.getMessage();
//        }
//    }
//    
//}