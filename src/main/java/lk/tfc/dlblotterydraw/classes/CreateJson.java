package lk.tfc.dlblotterydraw.classes;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonElement;
import com.google.gson.JsonParser;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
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
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(CreateJson.class);
    
    DbUtils utils = new DbUtils();
    SHA256 sha256 = new SHA256();
    
    String cn_known_name = "";
    String cn_known_name_sinhala = "";
    String cn_known_name_tamil = "";
    String cn_int_short_code = "";
    String cn_org_short_code = "";
    String cn_org_index_code = "";
    String cn_retail_price = "";
    String cn_sc_status = "";
    String cn_sc_start = "";
    String cn_sc_end = "";
    String cn_percentage = "";
    String cn_base_super = "";
    String cn_ball_count = "";
    String cn_tickets_per_book = "";
    String cn_active_status = "";
    String cn_special_prize = "";
    String cn_sc_status_2 = "";
    String cn_sc_start_2 = "";
    String cn_sc_end_2 = "";
    String cn_special_prize_2 = "";
    String cn_print_ticket_end = "";
    
    public void createJson(String ticketCode, String drawNo, String drawDate, String drawDay, String dayCode, String agentFname, String salesFilePath, String outputPath) throws IOException, SQLException {
        try {
            File salesFile = new File(salesFilePath);
            List<String[]> rsGame = utils.getGameDetailsByCode(ticketCode);
            
            for (String[] row : rsGame) {
                cn_known_name = row[0];
                cn_known_name_sinhala = row[1];
                cn_known_name_tamil = row[2];
                cn_int_short_code = row[3];
                cn_org_short_code = row[4];
                cn_org_index_code = row[5];
                cn_retail_price = row[6];
                cn_sc_status = row[7];
                cn_sc_start = row[8];
                cn_sc_end = row[9];
                cn_percentage = row[10];
                cn_base_super = row[11];
                cn_ball_count = row[12];
                cn_tickets_per_book = row[13];
                cn_active_status = row[14];
                cn_special_prize = row[15];
                cn_sc_status_2 = row[16];
                cn_sc_start_2 = row[17];
                cn_sc_end_2 = row[18];
                cn_special_prize_2 = row[19];
                cn_print_ticket_end = row[20];
            }
            
            List<String[]> rsWinningNos = utils.getJsonWinningNos(ticketCode, drawNo);
            List<String[]> rsPrizeTiers = utils.getJsonPrizeTiers(ticketCode);
            List<String[]> rsThisDraw = utils.getJsonThisDrawPrize(ticketCode, drawNo);
            List<String[]> rsNextDraw = utils.getJsonNextDrawPrize(ticketCode, drawNo);
            List<String[]> rsFileCat = utils.getJsonFileCategory(ticketCode);
                        
            OffsetDateTime currentDateTime = OffsetDateTime.now();
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss.SSSSSSSX");
            
            LinkedHashMap<String, Object> mainMap = new LinkedHashMap<>();

            double total_price = 0;
            double today_super = 0;

            for(String[] row : rsThisDraw){
                total_price = Double.parseDouble(row[0]);
                today_super = Double.parseDouble(row[1]);
            }

            String gameSeries = ticketCode;
            String gameDescription = cn_known_name.toUpperCase() + " " + drawDay;
            String drawnTime = currentDateTime.format(formatter);
            String salesFileChecksum = sha256.getFileChecksum(salesFilePath);
            BigDecimal totalPayable = new BigDecimal(total_price);
            String salesFileName = salesFile.getName();

            List<LinkedHashMap<String, Object>> winningNos = new LinkedList<>();
            for(String[] row : rsWinningNos){
                if(ticketCode.equals("KP") || (ticketCode.equals("LW") && !row[0].startsWith("Special"))){
                    LinkedHashMap<String, Object> newWin = new LinkedHashMap<>();                
                    newWin.put("Type", row[0]);
                    newWin.put("Code", row[1]);
                    newWin.put("Value", row[2]);
                    newWin.put("Description", row[3]);
                    winningNos.add(newWin);
                }
            } 

            List<LinkedHashMap<String, Object>> prizeCodes = new LinkedList<>();
            for(String[] row : rsPrizeTiers){
                LinkedHashMap<String, Object> newPrize = new LinkedHashMap<>();
                newPrize.put("Code", row[0]);
                newPrize.put("PrizeType", row[1]);
                newPrize.put("Description", row[2]);
                newPrize.put("Value", new BigDecimal(Double.parseDouble(row[3])));
                prizeCodes.add(newPrize);
            }

            List<LinkedHashMap<String, Object>> thisDrawPrizes = new LinkedList<>();
            for(String[] row : rsThisDraw){
                LinkedHashMap<String, Object> newDraw = new LinkedHashMap<>();
                newDraw.put("Description", "This Draw First Prize (Super Jackpot)");
                newDraw.put("Value", new BigDecimal(today_super).setScale(2, RoundingMode.HALF_UP));
                newDraw.put("PrizeCode", "01");
                thisDrawPrizes.add(newDraw);
            }

            List<LinkedHashMap<String, Object>> nextDrawPrizes = new LinkedList<>();
            for(String[] row : rsNextDraw){
                LinkedHashMap<String, Object> newDraw = new LinkedHashMap<>();
                newDraw.put("Description", "Next Draw First Prize (Super Jackpot)");
                newDraw.put("Value", new BigDecimal(Double.parseDouble(row[0])).setScale(2, RoundingMode.HALF_UP));
                newDraw.put("PrizeCode", "01");
                nextDrawPrizes.add(newDraw);
            }

            File folder = new File(outputPath);
            File[] fl = folder.listFiles();          
            
            List<LinkedHashMap<String, Object>> files = new LinkedList<>();
            for(String[] row : rsFileCat){
                String fKeyword = row[0].toUpperCase();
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
                
                if(ticketCode.equals("KP") || (ticketCode.equals("LW") && !row[1].startsWith("Special"))){
                    newFile.put("Type", row[1]);
                    newFile.put("Description", row[2]);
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
            JsonElement je = JsonParser.parseString(jsonString);
            String prettyJson = gson.toJson(je);

            Path baseDir = Paths.get(outputPath).toRealPath(); // allowed base
            String jsonFileName = folder.getName().toUpperCase() + ".json";
            Path jsonPath = baseDir.resolve(jsonFileName).normalize();

            // Validate
            if (!jsonPath.startsWith(baseDir)) {
                throw new SecurityException("Invalid JSON path: " + jsonPath);
            }

            String filePath = jsonPath.toString();
            writeFile(filePath, prettyJson);

            // checksum file
            String checksumFileName = jsonFileName + "_Checksum.txt";
            Path checksumPath = baseDir.resolve(checksumFileName).normalize();

            // Validate
            if (!checksumPath.startsWith(baseDir)) {
                throw new SecurityException("Invalid checksum path: " + checksumPath);
            }

            String jsonCheckPath = checksumPath.toString();
            String jsonChecksum = sha256.getFileChecksum(filePath);
            writeFile(jsonCheckPath, jsonChecksum);
        } 
        catch (JsonProcessingException ex) {
            log.info("Json Processing Error ", ex);
        } 
    } 
    
    public void writeFile(String filePath, String content) throws IOException {
        Path path = Paths.get(filePath).toAbsolutePath();

        log.info("Writing file: {}", path);

        // parent directories exist
        Files.createDirectories(path.getParent());

        try (BufferedWriter writer = Files.newBufferedWriter(path)) {
            writer.write(content);
        } catch (IOException e) {
            log.error("Error writing file: {}", path, e);
            throw e;
        }

        log.info("File written successfully: {}", path);
    }
}
