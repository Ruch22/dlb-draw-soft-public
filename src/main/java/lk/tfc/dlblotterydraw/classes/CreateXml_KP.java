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

public class CreateXml_KP {
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(CreateXml_KP.class);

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
    String cn_let = "";
    
    public void createXml(String ticketCode, String drawNo, String drawDate, String outPath) {
        try {
            List<String[]> rsMain = utils.getXmlMainData(ticketCode, drawNo);
            List<String[]> rsWinBase = utils.getKPXmlWinnersExceptSpecialAndMain(ticketCode, drawNo);
            List<String[]> rsWinT1 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "1");
            List<String[]> rsWinT2 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "2");
            List<String[]> rsWinT3 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "3");
            List<String[]> rsWinT4 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "4");
            List<String[]> rsWinT5 = utils.getKPXmlWinnersT5(ticketCode, drawNo);
            List<String[]> rsPrize = utils.getXmlAllPrizeTiers(ticketCode);
            
            String prizeT1 = "0";
            String prizeT2 = "0";
            String prizeT3 = "0";
            String prizeT4 = "0";
            String prizeT5 = "0";
            
            String supNo = "";
            String engLet = "";
            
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
                cn_let = row[18];
            }
            
            for(String[] row : rsPrize){
                switch (row[0]) {
                    case "1":
                        prizeT1 = String.format("%,.2f", Double.parseDouble(row[1]));
                        break;
                    case "2":
                        prizeT2 = String.format("%,.2f", Double.parseDouble(row[1]));
                        break;
                    case "3":
                        prizeT3 = String.format("%,.2f", Double.parseDouble(row[1]));
                    case "4":
                        prizeT4 = String.format("%,.2f", Double.parseDouble(row[1]));
                    case "5":
                        prizeT5 = String.format("%,.2f", Double.parseDouble(row[1]));
                    case "19":
                        prizeT5 = String.format("%,.2f", Double.parseDouble(row[1]));
                        break;
                    default:
                        break;
                }
            }
            
            supNo = cn_special_no;
            engLet = cn_let;
            
            String nDrawDate = drawDate.replace("/", "-") + " " + new SimpleDateFormat("HH:mm:ss").format(new Date());
            int noCount = 6;
            
            int winT1Cnt =0;
            for(String[] row : rsWinT1)
            {
                winT1Cnt++;
            }
            
            int winT2Cnt =0;
            for(String[] row : rsWinT2)
            {
                winT2Cnt++;
            }
            
            int winT3Cnt =0;
            for(String[] row : rsWinT3)
            {
                winT3Cnt++;
            }
            
            int winT4Cnt =0;
            for(String[] row : rsWinT4) 
            {
                winT4Cnt++;
            }
            
            int winT5Cnt =0;
            for(String[] row : rsWinT5) 
            {
                winT5Cnt++;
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
                if (i == noCount){//bonus_no
                    val = cn_special_no;
                }
                else if (i == 5 ){//letter
                    val = cn_let;
                }
                else if (i == 4 ){
                    val = cn_no_4;
                }
                else if (i == 3 ){
                    val = cn_no_3;
                }
                else if (i == 2 ){
                    val = cn_no_2;
                }
                else if (i == 1 ){
                    val = cn_no_1;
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
            //power
            Element power = document.createElement("power");
            power.appendChild(document.createTextNode(prizeT2.replace(",", "")));
            //grand
            Element grand = document.createElement("grand");
            grand.appendChild(document.createTextNode(prizeT3.replace(",", "")));
            
            next.appendChild(document.adoptNode(nDate));
            next.appendChild(document.adoptNode(nColor));
            next.appendChild(document.adoptNode(nSuper));
            next.appendChild(document.adoptNode(power));
            next.appendChild(document.adoptNode(grand));
            
            //results
            Element results = document.createElement("results");
            //win prize 1 - base tiers
            Element prize1 = document.createElement("prize");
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
            
            
            //win prize - t5
            Element prize2 = document.createElement("prize");
            //code
            Element pCode2 = document.createElement("code");
            pCode2.appendChild(document.createTextNode("5"));
            //index
            Element pIndex2 = document.createElement("index");
            pIndex2.appendChild(document.createTextNode("5"));     //HC           
            //value
            Element pValue2 = document.createElement("value");
            pValue2.appendChild(document.createTextNode(prizeT5));
            //count
            Element pCount2 = document.createElement("count");
            pCount2.appendChild(document.createTextNode(String.valueOf(winT5Cnt)));

            prize2.appendChild(document.adoptNode(pCode2));
            prize2.appendChild(document.adoptNode(pIndex2));
            prize2.appendChild(document.adoptNode(pValue2));
            prize2.appendChild(document.adoptNode(pCount2));

            //agents            
            if (winT5Cnt > 0) {
                for(String[] row : rsWinT5) {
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

                    prize2.appendChild(document.adoptNode(pAgent));
                }
            }
            results.appendChild(document.adoptNode(prize2));
            
            
            
            //win prize - t4
            Element prize3 = document.createElement("prize");
            //code
            Element pCode3 = document.createElement("code");
            pCode3.appendChild(document.createTextNode("4"));
            //index
            Element pIndex3 = document.createElement("index");
            pIndex3.appendChild(document.createTextNode("4"));     //HC           
            //value
            Element pValue3 = document.createElement("value");
            pValue3.appendChild(document.createTextNode(prizeT4));
            //count
            Element pCount3 = document.createElement("count");
            pCount3.appendChild(document.createTextNode(String.valueOf(winT4Cnt)));

            prize3.appendChild(document.adoptNode(pCode3));
            prize3.appendChild(document.adoptNode(pIndex3));
            prize3.appendChild(document.adoptNode(pValue3));
            prize3.appendChild(document.adoptNode(pCount3));

            //agents            
            if (winT4Cnt > 0) {
                for(String[] row : rsWinT4) {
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
            
            
            
            //win prize - t3
            Element prize4 = document.createElement("prize");
            //code
            Element pCode4 = document.createElement("code");
            pCode4.appendChild(document.createTextNode("3"));
            //index
            Element pIndex4 = document.createElement("index");
            pIndex4.appendChild(document.createTextNode("3"));     //HC           
            //value
            Element pValue4 = document.createElement("value");
            pValue4.appendChild(document.createTextNode(prizeT3));
            //count
            Element pCount4 = document.createElement("count");
            pCount4.appendChild(document.createTextNode(String.valueOf(winT3Cnt)));

            prize4.appendChild(document.adoptNode(pCode4));
            prize4.appendChild(document.adoptNode(pIndex4));
            prize4.appendChild(document.adoptNode(pValue4));
            prize4.appendChild(document.adoptNode(pCount4));

            //agents            
            if (winT3Cnt > 0) {
                for(String[] row : rsWinT3) {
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
            
            
            
            //win prize - t2
            Element prize5 = document.createElement("prize");
            //code
            Element pCode5 = document.createElement("code");
            pCode5.appendChild(document.createTextNode("2"));
            //index
            Element pIndex5 = document.createElement("index");
            pIndex5.appendChild(document.createTextNode("2"));     //HC           
            //value
            Element pValue5 = document.createElement("value");
            pValue5.appendChild(document.createTextNode(prizeT2));
            //count
            Element pCount5 = document.createElement("count");
            pCount5.appendChild(document.createTextNode(String.valueOf(winT2Cnt)));

            prize5.appendChild(document.adoptNode(pCode5));
            prize5.appendChild(document.adoptNode(pIndex5));
            prize5.appendChild(document.adoptNode(pValue5));
            prize5.appendChild(document.adoptNode(pCount5));

            //agents            
            if (winT2Cnt > 0) {
                for(String[] row : rsWinT2) {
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

                    prize5.appendChild(document.adoptNode(pAgent));
                }
            }
            results.appendChild(document.adoptNode(prize5));
            
            
            
            //win prize - t1
            Element prize6 = document.createElement("prize");
            //code
            Element pCode6 = document.createElement("code");
            pCode6.appendChild(document.createTextNode("1"));
            //index
            Element pIndex6 = document.createElement("index");
            pIndex6.appendChild(document.createTextNode("1"));     //HC           
            //value
            Element pValue6 = document.createElement("value");
            pValue6.appendChild(document.createTextNode(prizeT1));
            //count
            Element pCount6 = document.createElement("count");
            pCount6.appendChild(document.createTextNode(String.valueOf(winT1Cnt)));

            prize6.appendChild(document.adoptNode(pCode6));
            prize6.appendChild(document.adoptNode(pIndex6));
            prize6.appendChild(document.adoptNode(pValue6));
            prize6.appendChild(document.adoptNode(pCount6));

            //agents            
            if (winT1Cnt > 0) {
                for(String[] row : rsWinT1) {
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

                    prize6.appendChild(document.adoptNode(pAgent));
                }
            }
            results.appendChild(document.adoptNode(prize6));            
            
            
            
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
