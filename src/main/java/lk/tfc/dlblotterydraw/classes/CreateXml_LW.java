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

public class CreateXml_LW {

    DbUtils utils = new DbUtils();
    
    public void createXml(String ticketCode, String drawNo, String drawDate, String outPath) {
        try {
            ResultSet rsMain = utils.getXmlMainData(ticketCode, drawNo);
            ResultSet rsWinBase = utils.getLWXmlWinnersExceptSpecialAndMain(ticketCode, drawNo);
            ResultSet rsWinSpc1 = utils.getLWXmlWinnersOnlySpecial1(ticketCode, drawNo);
            ResultSet rsWinSpc2 = utils.getLWXmlWinnersOnlySpecial2(ticketCode, drawNo);
            ResultSet rsWinJack = utils.getLWXmlWinnersOnlyJackpots(ticketCode, drawNo);
            ResultSet rsWinSup = utils.getLWXmlWinnersOnlySuperJackpot(ticketCode, drawNo);
            ResultSet rsPrize = utils.getXmlAllPrizeTiers(ticketCode);
            
            ResultSet rsCntMain = utils.getXmlMainData(ticketCode, drawNo);
            ResultSet rsCntMain2 = utils.getXmlMainData(ticketCode, drawNo);
            ResultSet rsCntWinSpc1 = utils.getLWXmlWinnersOnlySpecial1(ticketCode, drawNo);
            ResultSet rsCntWinSpc2 = utils.getLWXmlWinnersOnlySpecial2(ticketCode, drawNo);
            ResultSet rsCntWinJack = utils.getLWXmlWinnersOnlyJackpots(ticketCode, drawNo);
            ResultSet rsCntWinSup = utils.getLWXmlWinnersOnlySuperJackpot(ticketCode, drawNo);
            
            //ResultSet rsSpcTemp = utils.getSecChanceTempSummary(ticketCode, drawDate, drawNo);
            
            String prizeSuperJackpot = "0";
            String prizeJackpot = "0";
            int prizeSpecial1 = 0;
            int prizeSpecial2 = 0;
            String spcNo = "0";
            String spcNo2 = "0";
            
            while(rsPrize != null && rsPrize.next()){
                switch (rsPrize.getString("org_prize_code")) {
                    case "1":
                        prizeSuperJackpot = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                        break;
                    case "2":
                        prizeJackpot = String.format("%,.2f", rsPrize.getDouble("prize_value"));
                        break;
                    case "11":
                        prizeSpecial1 = rsPrize.getInt("prize_value");
                        break;
                    case "10":
                        prizeSpecial2 = rsPrize.getInt("prize_value");
                        break;
                    default:
                        break;
                }
            }
            
            while(rsCntMain != null && rsCntMain.next()){
                spcNo = rsCntMain.getString("special_no");
                spcNo2 = rsCntMain.getString("special_no_2");
            }
            
            String nDrawDate = drawDate.replace("/", "-") + " " + new SimpleDateFormat("HH:mm:ss").format(new Date());
            int noCount = 5;
            rsMain.next();
            
            int spc1Cnt =0;
            int spc2Cnt =0;
            while (rsCntMain2 != null && rsCntMain2.next()) 
            {
                spc1Cnt = rsCntMain2.getInt("special_winner_count");
                spc2Cnt = rsCntMain2.getInt("special_winner_count_2");
            }
            
            int jkCnt = 0;
            while (rsCntWinJack != null && rsCntWinJack.next()) 
            { 
                jkCnt++;
            }
            
            int sjkCnt = 0;
            while (rsCntWinSup != null && rsCntWinSup.next()) 
            {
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
                if (i == noCount){
                    val = rsMain.getString("english");
                }else{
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
            next.appendChild(document.adoptNode(nDate));
            next.appendChild(document.adoptNode(nColor));
            next.appendChild(document.adoptNode(nSuper));
            
            //results
            Element results = document.createElement("results");
            //win prize 1 - base tiers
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
                while (rsWinJack != null && rsWinJack.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinJack.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinJack.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinJack.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinJack.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinJack.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinJack.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinJack.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinJack.getString("district")));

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
                while (rsWinSup != null && rsWinSup.next()) {
                    Element pAgent = document.createElement("agent");
                    //code
                    Element aCode = document.createElement("code");
                    aCode.appendChild(document.createTextNode(rsWinSup.getString("agent_code")));
                    //nameen
                    Element aNameEn = document.createElement("nameen");
                    aNameEn.appendChild(document.createTextNode(rsWinSup.getString("agent_name_en")));
                    //namesi
                    Element aNameSi = document.createElement("namesi");
                    aNameSi.appendChild(document.createTextNode(rsWinSup.getString("agent_name_sin_ttf")));
                    //nametm
                    Element aNameTm = document.createElement("nametm");
                    aNameTm.appendChild(document.createTextNode(rsWinSup.getString("agent_name_tm")));
                    //locen
                    Element aLocationEn = document.createElement("locationen");
                    aLocationEn.appendChild(document.createTextNode(rsWinSup.getString("agent_adrs_en").replace("\n", " ")));
                    //locsi
                    Element aLocationSi = document.createElement("locationsi");
                    aLocationSi.appendChild(document.createTextNode(rsWinSup.getString("agent_adrs_sin_ttf").replace("\n", " ")));
                    //loctm
                    Element aLocationTm = document.createElement("locationtm");
                    aLocationTm.appendChild(document.createTextNode(rsWinSup.getString("agent_adrs_tm").replace("\n", " ")));
                    //dist
                    Element aDist = document.createElement("district");
                    aDist.appendChild(document.createTextNode(rsWinSup.getString("district")));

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
