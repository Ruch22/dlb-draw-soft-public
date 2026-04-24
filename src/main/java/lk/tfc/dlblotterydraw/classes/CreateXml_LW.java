package lk.tfc.dlblotterydraw.classes;

import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.ResultSet;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;
import javax.xml.parsers.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.*;

public class CreateXml_LW {
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(CreateXml_LW.class);

    DbUtils utils = new DbUtils();
    
    String cn_known_name = "";
    String cn_draw_no = "";
    String cn_special_no = "";
    String cn_special_no_2 = "";
    String cn_special_winner_count = "";
    String cn_special_winner_count_2 = "";
    String cn_day_color = "";
    String cn_today_super = "";
    String cn_english = "";
    String cn_no_1 = "";
    String cn_no_2 = "";
    String cn_no_3 = "";
    String cn_no_4 = "";
    String cn_total_price = "";
    String cn_total_winners = "";
    String cn_next_draw_date = "";
    String cn_next_day_color = "";
    String cn_next_super = "";
    
    public void createXml(String ticketCode, String drawNo, String drawDate, String outPath) {
        try {
            List<String[]> rsMain = utils.getXmlMainData(ticketCode, drawNo);
            List<String[]> rsWinBase = utils.getLWXmlWinnersExceptSpecialAndMain(ticketCode, drawNo);
//            ResultSet rsWinSpc1 = utils.getLWXmlWinnersOnlySpecial1(ticketCode, drawNo);
//            ResultSet rsWinSpc2 = utils.getLWXmlWinnersOnlySpecial2(ticketCode, drawNo);
            List<String[]> rsWinJack = utils.getLWXmlWinnersOnlyJackpots(ticketCode, drawNo);
            List<String[]> rsWinSup = utils.getLWXmlWinnersOnlySuperJackpot(ticketCode, drawNo);
            List<String[]> rsPrize = utils.getXmlAllPrizeTiers(ticketCode);
            
//            ResultSet rsCntWinSpc1 = utils.getLWXmlWinnersOnlySpecial1(ticketCode, drawNo);
//            ResultSet rsCntWinSpc2 = utils.getLWXmlWinnersOnlySpecial2(ticketCode, drawNo);
            
            //ResultSet rsSpcTemp = utils.getSecChanceTempSummary(ticketCode, drawDate, drawNo);
            
            String prizeSuperJackpot = "0";
            String prizeJackpot = "0";
            int prizeSpecial1 = 0;
            int prizeSpecial2 = 0;
            String spcNo = "0";
            String spcNo2 = "0";
            
            for(String[] row : rsMain){
                cn_known_name = row[0];
                cn_draw_no = row[1];
                cn_special_no = row[2];
                cn_special_no_2 = row[3];
                cn_special_winner_count = row[4];
                cn_special_winner_count_2 = row[5];
                cn_day_color = row[6];
                cn_today_super = row[7];
                cn_english = row[8];
                cn_no_1 = row[9];
                cn_no_2 = row[10];
                cn_no_3 = row[11];
                cn_no_4 = row[12];
                cn_total_price = row[13];
                cn_total_winners = row[14];
                cn_next_draw_date = row[15];
                cn_next_day_color = row[16];
                cn_next_super = row[17];
            }
            
            for(String[] row : rsPrize){
                switch (row[0]) {
                    case "1":
                        prizeSuperJackpot = String.format("%,.2f", Double.parseDouble(row[1]));
                        break;
                    case "2":
                        prizeJackpot = String.format("%,.2f", Double.parseDouble(row[1]));
                        break;
                    case "11":
                        prizeSpecial1 = new java.math.BigDecimal(row[1]).intValue();
                        break;
                    case "10":
                        prizeSpecial2 = new java.math.BigDecimal(row[1]).intValue();
                        break;
                    default:
                        break;
                }
            }
            
            spcNo = cn_special_no;
            spcNo2 = cn_special_no_2;
            
            String nDrawDate = drawDate.replace("/", "-") + " " + new SimpleDateFormat("HH:mm:ss").format(new Date());
            int noCount = 5;
            
            int spc1Cnt = Integer.parseInt(cn_special_winner_count);
            int spc2Cnt = Integer.parseInt(cn_special_winner_count_2);
                        
            int jkCnt = 0;
            for(String[] row : rsWinJack){ 
                jkCnt++;
            }
            
            int sjkCnt = 0;
            for(String[] row : rsWinSup){  
                sjkCnt++;
            }
            
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.newDocument();
            

            //root
            Element root = document.createElement("lottery");
            document.appendChild(root);
            //code
            Element code = document.createElement("code");
            code.appendChild(document.createTextNode(ticketCode));
            //name
            Element name = document.createElement("name");
            name.appendChild(document.createTextNode(cn_known_name.toUpperCase()));
            //number
            Element number = document.createElement("number");
            number.appendChild(document.createTextNode(cn_draw_no));
            //date
            Element date = document.createElement("date");
            date.appendChild(document.createTextNode(nDrawDate));
            //color
            Element color = document.createElement("color");
            color.appendChild(document.createTextNode(cn_day_color));
            //super
            Element super_ = document.createElement("super");
            super_.appendChild(document.createTextNode(String.format("%,.2f", Double.parseDouble(cn_today_super)).replace(",", "")));
            //balls
            Element balls = document.createElement("balls");            
            for(int i = 1; i <= noCount; i++){
                String val = "";
                if (i == noCount){
                    val = cn_english;
                }else{
                    if (i == 1){
                        val = cn_no_1;
                    }
                    else if (i == 2){
                        val = cn_no_2;
                    }
                    else if (i == 3){
                        val = cn_no_3;
                    }
                    else if (i == 4){
                        val = cn_no_4;
                    }
                }
                
                Element ball = document.createElement("ball");
                ball.appendChild(document.createTextNode(val));
                balls.appendChild(document.adoptNode(ball));
            }
            //total
            Element total = document.createElement("total");
            total.appendChild(document.createTextNode(String.format("%,.2f", Double.parseDouble(cn_total_price))));
            //count
            Element count = document.createElement("count");
            count.appendChild(document.createTextNode(cn_total_winners));
            //next
            Element next = document.createElement("next");
            Element nDate = document. createElement("date");
            nDate.appendChild(document.createTextNode(cn_next_draw_date));
            Element nColor = document. createElement("color");
            nColor.appendChild(document.createTextNode(cn_next_day_color));
            Element nSuper = document. createElement("super");
            nSuper.appendChild(document.createTextNode(String.format("%,.2f", Double.parseDouble(cn_next_super))));
            next.appendChild(document.adoptNode(nDate));
            next.appendChild(document.adoptNode(nColor));
            next.appendChild(document.adoptNode(nSuper));
            
            //results
            Element results = document.createElement("results");
            //win prize 1 - base tiers
            for(String[] row : rsWinBase){
                Element prize = document.createElement("prize");
                //code
                Element pCode = document.createElement("code");
                pCode.appendChild(document.createTextNode(row[0]));                
                //index
                Element pIndex = document.createElement("index");
                pIndex.appendChild(document.createTextNode(row[0]));                
                //value
                Element pValue = document.createElement("value");
                pValue.appendChild(document.createTextNode(row[1]));                
                //count
                Element pCount = document.createElement("count");
                pCount.appendChild(document.createTextNode(row[2]));
                
                prize.appendChild(document.adoptNode(pCode));
                prize.appendChild(document.adoptNode(pIndex));
                prize.appendChild(document.adoptNode(pValue));
                prize.appendChild(document.adoptNode(pCount));
                
                results.appendChild(document.adoptNode(prize));
            }
            
            /*
            //second chance 1 winners only for lagna wasana
            //win prize 2 - second chance 
            Element prize2 = document.createElement("prize");
            //code
            Element pCode2 = document.createElement("code");
            pCode2.appendChild(document.createTextNode("2"));
            //index
            Element pIndex2 = document.createElement("index");
            pIndex2.appendChild(document.createTextNode("2"));     //HC           
            //value
            Element pValue2 = document.createElement("value");
            pValue2.appendChild(document.createTextNode(String.valueOf(prizeSpecial1)));
            //count
            Element pCount2 = document.createElement("count");
            pCount2.appendChild(document.createTextNode(String.valueOf(spc1Cnt)));
            //game
            Element pGame2 = document.createElement("game");
            pGame2.appendChild(document.createTextNode("1"));   //HC

            prize2.appendChild(document.adoptNode(pCode2));
            prize2.appendChild(document.adoptNode(pIndex2));
            prize2.appendChild(document.adoptNode(pValue2));
            prize2.appendChild(document.adoptNode(pCount2));
            prize2.appendChild(document.adoptNode(pGame2));

            //agents            
            if (spc1Cnt > 0) {
                while (rsWinSpc1 != null && rsWinSpc1.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinSpc1.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinSpc1.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinSpc1.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinSpc1.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinSpc1.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinSpc1.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinSpc1.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinSpc1.getString("district")));

                    pAgent.appendChild(document.adoptNode(aCode));
                    pAgent.appendChild(document.adoptNode(aNameEn));
                    pAgent.appendChild(document.adoptNode(aNameSi));
                    pAgent.appendChild(document.adoptNode(aNameTm));
                    pAgent.appendChild(document.adoptNode(aLocationEn));
                    pAgent.appendChild(document.adoptNode(aLocationSi));
                    pAgent.appendChild(document.adoptNode(aLocationTm));
                    pAgent.appendChild(document.adoptNode(aDist));

                    prize2.appendChild(document.adoptNode(pAgent));
                }
            }
            results.appendChild(document.adoptNode(prize2));
            
            
            //second chance 2 winners only for lagna wasana
            //win prize 2 - second chance 
            Element prize22 = document.createElement("prize");
            //code
            Element pCode22 = document.createElement("code");
            pCode22.appendChild(document.createTextNode("2"));
            //index
            Element pIndex22 = document.createElement("index");
            pIndex22.appendChild(document.createTextNode("2"));     //HC           
            //value
            Element pValue22 = document.createElement("value");
            pValue22.appendChild(document.createTextNode(String.valueOf(prizeSpecial2)));
            //count
            Element pCount22 = document.createElement("count");
            pCount22.appendChild(document.createTextNode(String.valueOf(rsMain.getString("special_winner_count_2"))));
            //game
            Element pGame22 = document.createElement("game");
            pGame22.appendChild(document.createTextNode("1"));   //HC

            prize22.appendChild(document.adoptNode(pCode22));
            prize22.appendChild(document.adoptNode(pIndex22));
            prize22.appendChild(document.adoptNode(pValue22));
            prize22.appendChild(document.adoptNode(pCount22));
            prize22.appendChild(document.adoptNode(pGame22));

            
            //agents            
            if (spc2Cnt > 0) {
                while (rsWinSpc2 != null && rsWinSpc2.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinSpc2.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinSpc2.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinSpc2.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinSpc2.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinSpc2.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinSpc2.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinSpc2.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinSpc2.getString("district")));

                    pAgent.appendChild(document.adoptNode(aCode));
                    pAgent.appendChild(document.adoptNode(aNameEn));
                    pAgent.appendChild(document.adoptNode(aNameSi));
                    pAgent.appendChild(document.adoptNode(aNameTm));
                    pAgent.appendChild(document.adoptNode(aLocationEn));
                    pAgent.appendChild(document.adoptNode(aLocationSi));
                    pAgent.appendChild(document.adoptNode(aLocationTm));
                    pAgent.appendChild(document.adoptNode(aDist));

                    prize22.appendChild(document.adoptNode(pAgent));
                }
            }
            results.appendChild(document.adoptNode(prize22));
            */
            
            
            //win prize 3 - jackpots
            Element prize3 = document.createElement("prize");            
            //code
            Element pCode3 = document.createElement("code");
            pCode3.appendChild(document.createTextNode("2"));
            //index
            Element pIndex3 = document.createElement("index");
            pIndex3.appendChild(document.createTextNode("2"));     //HC           
            //value
            Element pValue3 = document.createElement("value");
            pValue3.appendChild(document.createTextNode(prizeJackpot));
            //count
            Element pCount3 = document.createElement("count");
            pCount3.appendChild(document.createTextNode(String.valueOf(jkCnt)));
            
            prize3.appendChild(document.adoptNode(pCode3));
            prize3.appendChild(document.adoptNode(pIndex3));
            prize3.appendChild(document.adoptNode(pValue3));
            prize3.appendChild(document.adoptNode(pCount3));
                
            //agents
            if (jkCnt > 0){
                for(String[] row : rsWinJack){
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(row[0]));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(row[1]));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(row[2]));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(row[3]));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(row[4].replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(row[5].replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(row[6].replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(row[7]));

                    pAgent.appendChild(document.adoptNode(aCode));
                    pAgent.appendChild(document.adoptNode(aNameEn));
                    pAgent.appendChild(document.adoptNode(aNameSi));
                    pAgent.appendChild(document.adoptNode(aNameTm));
                    pAgent.appendChild(document.adoptNode(aLocationEn));
                    pAgent.appendChild(document.adoptNode(aLocationSi));
                    pAgent.appendChild(document.adoptNode(aLocationTm));
                    pAgent.appendChild(document.adoptNode(aDist));

                    prize3.appendChild(document.adoptNode(pAgent));
                }
            }
            results.appendChild(document.adoptNode(prize3));
            
            
            
            //win prize 4 - super jackpot
            Element prize4 = document.createElement("prize");            
            //code
            Element pCode4 = document.createElement("code");
            pCode4.appendChild(document.createTextNode("2"));
            //index
            Element pIndex4 = document.createElement("index");
            pIndex4.appendChild(document.createTextNode("2"));     //HC           
            //value
            Element pValue4 = document.createElement("value");
            pValue4.appendChild(document.createTextNode(prizeSuperJackpot));
            //count
            Element pCount4 = document.createElement("count");
            pCount4.appendChild(document.createTextNode(String.valueOf(sjkCnt)));
            
            prize4.appendChild(document.adoptNode(pCode4));
            prize4.appendChild(document.adoptNode(pIndex4));
            prize4.appendChild(document.adoptNode(pValue4));
            prize4.appendChild(document.adoptNode(pCount4));
                
            //agents
            if (sjkCnt > 0){
                for(String[] row : rsWinSup){
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(row[0]));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(row[1]));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(row[2]));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(row[3]));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(row[4].replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(row[5].replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(row[6].replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(row[7]));

                    pAgent.appendChild(document.adoptNode(aCode));
                    pAgent.appendChild(document.adoptNode(aNameEn));
                    pAgent.appendChild(document.adoptNode(aNameSi));
                    pAgent.appendChild(document.adoptNode(aNameTm));
                    pAgent.appendChild(document.adoptNode(aLocationEn));
                    pAgent.appendChild(document.adoptNode(aLocationSi));
                    pAgent.appendChild(document.adoptNode(aLocationTm));
                    pAgent.appendChild(document.adoptNode(aDist));

                    prize4.appendChild(document.adoptNode(pAgent));
                }
            }
            results.appendChild(document.adoptNode(prize4));
            
            
            
            //attributes
            Element attributes = document.createElement("attributes");
            //special 1
            for(int i =0; i <2; i++){
                //attribute
                Element att = document.createElement("attribute");           
                for(int x = 0; x<4; x++){
                    
                    String nKey = "";

                    String val1 = "";
                    String val2 = "";
                    
                    if (i == 0 && x == 0) {
                        nKey = "key";
                        val1 = "SP_" +  String.format("%,d", prizeSpecial1) + "_NO";
                    } else if (i == 1  && x == 0) {
                        nKey = "key";
                        val1 = "SP_" + String.format("%,d", prizeSpecial1) + "_COUNT";
                    }
                    else{
                        if(i == 0){
                           val1 = spcNo;
                        }
                        else if(i == 1){
                           val1 = String.valueOf(spc1Cnt);
                        }
                        
                        if(x==1){
                            nKey = "valueen";
                        }
                        else if(x==2){
                            nKey = "valuesi";
                        }
                        else if(x==3){
                            nKey = "valuetm";
                        }
                    }                       
                    
                    //keys
                    Element xx = document.createElement(nKey);
                    xx.appendChild(document.createTextNode(val1));
                    
                    att.appendChild(document.adoptNode(xx));
                }
                                
                attributes.appendChild(document.adoptNode(att));
            }
            
            //special 2
            for(int i =0; i <2; i++){
                //attribute
                Element att = document.createElement("attribute");           
                for(int x = 0; x<4; x++){
                    
                    String nKey = "";

                    String val1 = "";
                    String val2 = "";
                    
                    if (i == 0 && x == 0) {
                        nKey = "key";
                        val1 = "SP_" +  String.format("%,d", prizeSpecial2) + "_NO";
                    } else if (i == 1  && x == 0) {
                        nKey = "key";
                        val1 = "SP_" + String.format("%,d", prizeSpecial2) + "_COUNT";
                    }
                    else{
                        if(i == 0){
                           val1 = spcNo2;
                        }
                        else if(i == 1){
                           val1 = String.valueOf(spc2Cnt);
                        }
                        
                        if(x==1){
                            nKey = "valueen";
                        }
                        else if(x==2){
                            nKey = "valuesi";
                        }
                        else if(x==3){
                            nKey = "valuetm";
                        }
                    }                       
                    
                    //keys
                    Element xx = document.createElement(nKey);
                    xx.appendChild(document.createTextNode(val1));
                    
                    att.appendChild(document.adoptNode(xx));
                }
                                
                attributes.appendChild(document.adoptNode(att));
            }
            
            //results.appendChild(document.adoptNode(attributes));
            
            
            
            
            root.appendChild(code);
            root.appendChild(name);
            root.appendChild(number);
            root.appendChild(date);
            root.appendChild(color);
            root.appendChild(super_);
            root.appendChild(balls);
            root.appendChild(total);
            root.appendChild(count);
            root.appendChild(next);
            root.appendChild(results);
            //root.appendChild(attributes);

            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer();
            
            // Set the formatting properties
            transformer.setOutputProperty(OutputKeys.INDENT, "yes");
            transformer.setOutputProperty("{http://xml.apache.org/xslt}indent-amount", "2");

//            String filePath = outPath + "\\" + ticketCode + "_XML_" + drawDate.replace("/", "-") + "_" + drawNo + ".xml";
//            DOMSource source = new DOMSource(document);
//            StreamResult result = new StreamResult(filePath);
//            transformer.transform(source, result);

            Path baseDir = Paths.get(outPath).toRealPath();
            String fileName = ticketCode + "_XML_" +drawDate.replace("/", "-") + "_" + drawNo + ".xml";
            Path xmlPath = baseDir.resolve(fileName).normalize();
            
            if (!xmlPath.startsWith(baseDir)) {
                throw new SecurityException("Invalid output path: " + xmlPath);
            }

            String filePath = xmlPath.toString();

            DOMSource source = new DOMSource(document);
            StreamResult result = new StreamResult(filePath);
            transformer.transform(source, result);

            log.info("XML file created!");
        } 
        catch (Exception e) {
            log.error("Error ", e);
        }
    }
}
