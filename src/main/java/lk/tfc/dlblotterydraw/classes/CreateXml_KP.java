package lk.tfc.dlblotterydraw.classes;

import java.sql.ResultSet;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.util.Date;
import javax.xml.parsers.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.*;

public class CreateXml_KP {

    DbUtils utils = new DbUtils();
    
    public void createXml(String ticketCode, String drawNo, String drawDate, String outPath) {
        try {
            ResultSet rsMain = utils.getXmlMainData(ticketCode, drawNo);
            ResultSet rsWinBase = utils.getKPXmlWinnersExceptSpecialAndMain(ticketCode, drawNo);
            ResultSet rsWinT1 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "1");
            ResultSet rsWinT2 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "2");
            ResultSet rsWinT3 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "3");
            ResultSet rsWinT4 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "4");
            ResultSet rsWinT5 = utils.getKPXmlWinnersT5(ticketCode, drawNo);
            ResultSet rsPrize = utils.getXmlAllPrizeTiers(ticketCode);
            
            ResultSet rsCntMain = utils.getXmlMainData(ticketCode, drawNo);
            ResultSet rsCntWinT1 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "1");
            ResultSet rsCntWinT2 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "2");
            ResultSet rsCntWinT3 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "3");
            ResultSet rsCntWinT4 = utils.getKPXmlWinnersByTier(ticketCode, drawNo, "4");
            ResultSet rsCntWinT5 = utils.getKPXmlWinnersT5(ticketCode, drawNo);
            
            String prizeT1 = "0";
            String prizeT2 = "0";
            String prizeT3 = "0";
            String prizeT4 = "0";
            String prizeT5 = "0";
            
            String supNo = "";
            String engLet = "";
            
            while(rsPrize != null && rsPrize.next()){
                switch (rsPrize.getString("org_prize_code")) {
                    case "1":
                        prizeT1 = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                        break;
                    case "2":
                        prizeT2 = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                        break;
                    case "3":
                        prizeT3 = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                    case "4":
                        prizeT4 = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                    case "5":
                        prizeT5 = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                    case "19":
                        prizeT5 = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                        break;
                    default:
                        break;
                }
            }
            
            while(rsCntMain != null && rsCntMain.next()){
                supNo = rsCntMain.getString("special_no");
                engLet = rsCntMain.getString("super_no");
            }
            
            String nDrawDate = drawDate.replace("/", "-") + " " + new SimpleDateFormat("HH:mm:ss").format(new Date());
            int noCount = 6;
            rsMain.next();
            
            int winT1Cnt =0;
            while (rsCntWinT1 != null && rsCntWinT1.next()) 
            {
                winT1Cnt++;
            }
            
            int winT2Cnt =0;
            while (rsCntWinT2 != null && rsCntWinT2.next()) 
            {
                winT2Cnt++;
            }
            
            int winT3Cnt =0;
            while (rsCntWinT3 != null && rsCntWinT3.next()) 
            {
                winT3Cnt++;
            }
            
            int winT4Cnt =0;
            while (rsCntWinT4 != null && rsCntWinT4.next()) 
            {
                winT4Cnt++;
            }
            
            int winT5Cnt =0;
            while (rsCntWinT5 != null && rsCntWinT5.next()) 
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
            name.appendChild(document.createTextNode(rsMain.getString("known_name").toUpperCase()));
            //number
            Element number = document.createElement("number");
            number.appendChild(document.createTextNode(rsMain.getString("draw_no")));
            //date
            Element date = document.createElement("date");
            date.appendChild(document.createTextNode(nDrawDate));
            //color
            Element color = document.createElement("color");
            color.appendChild(document.createTextNode(rsMain.getString("day_color")));
            //super
            Element super_ = document.createElement("super");
            super_.appendChild(document.createTextNode(String.format("%,.2f", rsMain.getDouble("today_super")).replace(",", "")));
            //balls
            Element balls = document.createElement("balls");            
            for(int i = 1; i <= noCount; i++){
                String val = "";
                if (i == noCount){//bonus_no
                    val = rsMain.getString("special_no");
                }
                else if (i == noCount-1 ){//letter
                    val = rsMain.getString("super_no");
                }
                else{
                    val = rsMain.getString("no" + i);
                }
                
                Element ball = document.createElement("ball");
                ball.appendChild(document.createTextNode(val));
                balls.appendChild(document.adoptNode(ball));
            }
            //total
            Element total = document.createElement("total");
            total.appendChild(document.createTextNode(String.format("%,.2f", rsMain.getDouble("total_price"))));
            //count
            Element count = document.createElement("count");
            count.appendChild(document.createTextNode(rsMain.getString("total_winners")));
            //next
            Element next = document.createElement("next");
            Element nDate = document. createElement("date");
            nDate.appendChild(document.createTextNode(rsMain.getString("next_draw_date")));
            Element nColor = document. createElement("color");
            nColor.appendChild(document.createTextNode(rsMain.getString("next_day_color")));
            Element nSuper = document. createElement("super");
            nSuper.appendChild(document.createTextNode(String.format("%,.2f", rsMain.getDouble("next_super"))));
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
            while(rsWinBase != null && rsWinBase.next()){
                Element prize = document.createElement("prize");
                //code
                Element pCode = document.createElement("code");
                pCode.appendChild(document.createTextNode(rsWinBase.getString("prize_code")));                
                //index
                Element pIndex = document.createElement("index");
                pIndex.appendChild(document.createTextNode(rsWinBase.getString("prize_code")));                
                //value
                Element pValue = document.createElement("value");
                pValue.appendChild(document.createTextNode(rsWinBase.getString("prize_value")));                
                //count
                Element pCount = document.createElement("count");
                pCount.appendChild(document.createTextNode(rsWinBase.getString("winner_count")));
                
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
                while (rsWinT5 != null && rsWinT5.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinT5.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinT5.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinT5.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinT5.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinT5.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinT5.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinT5.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinT5.getString("district")));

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
                while (rsWinT4 != null && rsWinT4.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinT4.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinT4.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinT4.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinT4.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinT4.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinT4.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinT4.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinT4.getString("district")));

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
                while (rsWinT3 != null && rsWinT3.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinT3.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinT3.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinT3.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinT3.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinT3.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinT3.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinT3.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinT3.getString("district")));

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
                while (rsWinT2 != null && rsWinT2.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinT2.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinT2.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinT2.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinT2.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinT2.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinT2.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinT2.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinT2.getString("district")));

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
                while (rsWinT1 != null && rsWinT1.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinT1.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinT1.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinT1.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinT1.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinT1.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinT1.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinT1.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinT1.getString("district")));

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

            String filePath = outPath + "\\" + ticketCode + "_XML_" + drawDate.replace("/", "-") + "_" + drawNo + ".xml";
            DOMSource source = new DOMSource(document);
            StreamResult result = new StreamResult(filePath);
            transformer.transform(source, result);

            System.out.println("XML file created!");
        } 
        catch (Exception e) {
            e.printStackTrace();
        }
    }
}
