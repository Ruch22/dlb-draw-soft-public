package lk.tfc.dlblotterydraw.classes;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import lk.tfc.dlblotterydraw.Main;


public class CreateJson {  
    
    DbUtils utils = new DbUtils();
    SHA256 sha256 = new SHA256();
    
    public void createJson(String ticketCode, String drawNo, String drawDate, String drawDay, String dayCode, String agentFname, String salesFilePath, String outputPath) {
        try {
            File salesFile = new File(salesFilePath);
            ResultSet rsGame = utils.getGameDetailsByCode(ticketCode);            
            rsGame.next();
            
            ResultSet rsWinningNos = utils.getJsonWinningNos(ticketCode, drawNo);
            ResultSet rsPrizeTiers = utils.getJsonPrizeTiers(ticketCode);
            ResultSet rsThisDraw = utils.getJsonThisDrawPrize(ticketCode, drawNo);
            ResultSet rsThisDraw2 = utils.getJsonThisDrawPrize(ticketCode, drawNo);
            ResultSet rsNextDraw = utils.getJsonNextDrawPrize(ticketCode, drawNo);
            ResultSet rsFileCat = utils.getJsonFileCategory(ticketCode);
            
            rsThisDraw2.next();
            
            OffsetDateTime currentDateTime = OffsetDateTime.now();
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss.SSSSSSSX");
            
            LinkedHashMap<String, Object> mainMap = new LinkedHashMap<>();

            String gameSeries = ticketCode;
            String gameDescription = rsGame.getString("known_name").toUpperCase() + " " + drawDay;
            String drawnTime = currentDateTime.format(formatter);
            String salesFileChecksum = sha256.getFileChecksum(salesFilePath);
            BigDecimal totalPayable = new BigDecimal(rsThisDraw2.getDouble("total_price"));
            String salesFileName = salesFile.getName();

            List<LinkedHashMap<String, Object>> winningNos = new LinkedList<>();
            while(rsWinningNos != null && rsWinningNos.next()){
                if(ticketCode.equals("KP") || (ticketCode.equals("LW") && !rsWinningNos.getString("type").startsWith("Special"))){
                    LinkedHashMap<String, Object> newWin = new LinkedHashMap<>();                
                    newWin.put("Type", rsWinningNos.getString("type"));
                    newWin.put("Code", rsWinningNos.getString("code"));
                    newWin.put("Value", rsWinningNos.getString("no_value"));
                    newWin.put("Description", rsWinningNos.getObject("description"));
                    winningNos.add(newWin);
                }
            } 

            List<LinkedHashMap<String, Object>> prizeCodes = new LinkedList<>();
            while (rsPrizeTiers != null && rsPrizeTiers.next()) {
                LinkedHashMap<String, Object> newPrize = new LinkedHashMap<>();
                newPrize.put("Code", rsPrizeTiers.getString("org_prize_code"));
                newPrize.put("PrizeType", rsPrizeTiers.getString("prize_type"));
                newPrize.put("Description", rsPrizeTiers.getObject("prize_description"));
                newPrize.put("Value", new BigDecimal(rsPrizeTiers.getDouble("prize_value")));
                prizeCodes.add(newPrize);
            }

            List<LinkedHashMap<String, Object>> thisDrawPrizes = new LinkedList<>();
            while (rsThisDraw != null && rsThisDraw.next()) {
                LinkedHashMap<String, Object> newDraw = new LinkedHashMap<>();
                newDraw.put("Description", "This Draw First Prize (Super Jackpot)");
                newDraw.put("Value", new BigDecimal(rsThisDraw.getDouble("today_super")).setScale(2, RoundingMode.HALF_UP));
                newDraw.put("PrizeCode", "01");
                thisDrawPrizes.add(newDraw);
            }

            List<LinkedHashMap<String, Object>> nextDrawPrizes = new LinkedList<>();
            while (rsNextDraw != null && rsNextDraw.next()) {
                LinkedHashMap<String, Object> newDraw = new LinkedHashMap<>();
                newDraw.put("Description", "Next Draw First Prize (Super Jackpot)");
                newDraw.put("Value", new BigDecimal(rsNextDraw.getDouble("next_super")).setScale(2, RoundingMode.HALF_UP));
                newDraw.put("PrizeCode", "01");
                nextDrawPrizes.add(newDraw);
            }

            File folder = new File(outputPath);
            File[] fl = folder.listFiles();          
            
            List<LinkedHashMap<String, Object>> files = new LinkedList<>();
            while (rsFileCat != null && rsFileCat.next()) {
                String fKeyword = rsFileCat.getString("keyword").toUpperCase();
                String fName = "";
                String fChecksum = "";
                
                LinkedHashMap<String, Object> newFile = new LinkedHashMap<>();
                
                if (fl != null) {
                    for (int i = 0; i < fl.length; i++) {
                        if (fl[i].isFile()) {
                            String nfPath = fl[i].getAbsolutePath();
                            String nfName = fl[i].getName();

                            if (nfName.toUpperCase().contains(fKeyword)) {
                                fName = nfName;
                                fChecksum = sha256.getFileChecksum(nfPath);
                            }
                        }
                    }
                }
                
                if(ticketCode.equals("KP") || (ticketCode.equals("LW") && !rsFileCat.getString("type").startsWith("Special"))){
                    newFile.put("Type", rsFileCat.getString("type"));
                    newFile.put("Description", rsFileCat.getString("description"));
                    newFile.put("Filename", fName);
                    newFile.put("Checksum", fChecksum);
                    files.add(newFile);
                }
            }

            mainMap.put("GameSeries", gameSeries);
            mainMap.put("DrawNo", Integer.parseInt(drawNo));
            mainMap.put("GameDescription", gameDescription);
            mainMap.put("DrawDate", drawDate.replace("/", "-"));
            mainMap.put("DrawnTime", drawnTime);
            mainMap.put("SalesFileName", salesFileName);
            mainMap.put("SalesFileChecksum", salesFileChecksum);
            mainMap.put("TotalPayable", totalPayable.setScale(2, RoundingMode.HALF_UP));
            mainMap.put("WinningNos", winningNos);
            mainMap.put("PrizeCodes", prizeCodes);
            mainMap.put("ThisDrawPrizes", thisDrawPrizes);
            mainMap.put("NextDrawPrizes", nextDrawPrizes);
            mainMap.put("Files", files);

            ObjectMapper objectMapper = new ObjectMapper();
            String jsonString = objectMapper.writeValueAsString(mainMap);

            Gson gson = new GsonBuilder().setPrettyPrinting().create();
            JsonElement je = JsonParser.parseString​(jsonString);
            String prettyJson = gson.toJson(je);

            //System.out.println(prettyJson);
            String filePath = outputPath + "\\" + folder.getName().toUpperCase() + ".json";
            writeFile(filePath, prettyJson);
            
            //write json checksum
            String jsonCheckPath = filePath + "_Checksum.txt";
            String jsonChecksum = sha256.getFileChecksum(filePath);
            writeFile(jsonCheckPath, jsonChecksum);
        } 
        catch (JsonProcessingException ex) {
            Logger.getLogger(Main.class.getName()).log(Level.SEVERE, null, ex);
        } 
        catch (SQLException ex) {
            Logger.getLogger(CreateJson.class.getName()).log(Level.SEVERE, null, ex);
        }
    } 
    
    private void writeFile(String filePath, String content) {
        try {
            FileWriter writer = new FileWriter(filePath);
            writer.write(content);
            writer.close();
            System.out.println("Json file created");
        } 
        catch (IOException e) {
            System.out.println("Error\n\n" + e.getMessage());
            e.printStackTrace();
        }
    }    
}
