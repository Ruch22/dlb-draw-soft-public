package lk.tfc.dlblotterydraw.classes;

import java.awt.Dimension;
import java.awt.Image;
import java.awt.Toolkit;
import java.awt.image.RenderedImage;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.imageio.ImageIO;
import javax.print.attribute.HashPrintRequestAttributeSet;
import javax.print.attribute.HashPrintServiceAttributeSet;
import javax.print.attribute.PrintRequestAttributeSet;
import javax.print.attribute.PrintServiceAttributeSet;
import javax.print.attribute.standard.Copies;
import javax.print.attribute.standard.PrinterName;
import javax.swing.JFrame;
import javax.swing.JOptionPane;
import net.sf.jasperreports.engine.JRException;
import net.sf.jasperreports.engine.JRResultSetDataSource;
import net.sf.jasperreports.engine.JasperCompileManager;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperPrintManager;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.export.JRPrintServiceExporter;
import net.sf.jasperreports.export.SimpleExporterInput;
import net.sf.jasperreports.export.SimpleOutputStreamExporterOutput;
import net.sf.jasperreports.view.JasperViewer;

public class Reports {
    ReportUtils utils = new ReportUtils();
    
    public void compileReport (String reportName, String outFolder, String outName, ResultSet rs, HashMap<String, Object> parameters, boolean isView, boolean isAsPdf, boolean isAsImage){
        String reportTemplate = "/reports/" + reportName + ".jrxml";
        InputStream is = null;
        String pdfPath = outFolder + "\\" + outName.replace(".pdf", "").replace(".PDF", "") + ".PDF";
        String imgPath = outFolder + "\\" + outName.replace(".png", "").replace(".PNG", "") + ".PNG";
        try {
            is = getClass().getResourceAsStream(reportTemplate);
            if (is == null) {
                throw new IllegalArgumentException("Template not found at " + reportTemplate);
            }
            Connection con = DbConfig.getConnection();
            JRResultSetDataSource rsDs = new JRResultSetDataSource(rs);
            
            JasperReport jasperReport = JasperCompileManager.compileReport(is);
            JasperPrint jasperPrint;
            
            if (reportName.toUpperCase().contains("WINNER")){
                jasperPrint = JasperFillManager.fillReport(jasperReport, parameters, con);
            }
            else{
                jasperPrint = JasperFillManager.fillReport(jasperReport, parameters, rsDs);
            }

            if (isAsPdf){
                saveAsPdf(jasperPrint, pdfPath);
            }
            
            if (isView){
                viewReport(jasperPrint, reportName);
            }
            
            if (isAsImage){
                saveAsImage(jasperPrint, imgPath);
            }
            
        } 
        catch (IllegalArgumentException e) {
            JOptionPane.showMessageDialog(null, "Could not load the report template.\n\n--Error--\n" + e.getMessage(), "File not found", JOptionPane.ERROR_MESSAGE);
            e.printStackTrace();
        } 
        catch (JRException e) {
            JOptionPane.showMessageDialog(null, "Unable to load the report template.\n\n--Error--\n" + e.getMessage(), "Error", JOptionPane.ERROR_MESSAGE);
            e.printStackTrace();
        } catch (SQLException ex) {
            Logger.getLogger(Reports.class.getName()).log(Level.SEVERE, null, ex);
        } 
        finally {
            if (is != null) {
                try {
                    is.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        }
    }
    
    public void compileReportWithDataSource (String reportName, String outFolder, String outName, ResultSet rs, HashMap<String, Object> parameters, boolean isView, boolean isAsPdf, boolean isAsImage){
        String reportTemplate = "/reports/" + reportName + ".jrxml";
        InputStream is = null;
        String pdfPath = outFolder + "\\" + outName.replace(".pdf", "").replace(".PDF", "") + ".PDF";
        String imgPath = outFolder + "\\" + outName.replace(".png", "").replace(".PNG", "") + ".PNG";
        try {
            HashMap<String, Object> passParam = new HashMap<>();
            is = getClass().getResourceAsStream(reportTemplate);
            if (is == null) {
                throw new IllegalArgumentException("Template not found at " + reportTemplate);
            }
            JRResultSetDataSource rsDs = new JRResultSetDataSource(rs);
            
            JasperReport jasperReport = JasperCompileManager.compileReport(is);
            JasperPrint jasperPrint = JasperFillManager.fillReport(jasperReport, parameters, rsDs);

            if (isAsPdf){
                saveAsPdf(jasperPrint, pdfPath);
            }
            
            if (isView){
                viewReport(jasperPrint, reportName);
            }
            
            if (isAsImage){
                saveAsImage(jasperPrint, imgPath);
            }
            
        } 
        catch (IllegalArgumentException e) {
            JOptionPane.showMessageDialog(null, "Could not load the report template.\n\n--Error--\n" + e.getMessage(), "File not found", JOptionPane.ERROR_MESSAGE);
            e.printStackTrace();
        } 
        catch (JRException e) {
            JOptionPane.showMessageDialog(null, "Unable to load the report template.\n\n--Error--\n" + e.getMessage(), "Error", JOptionPane.ERROR_MESSAGE);
            e.printStackTrace();
        } 
        finally {
            if (is != null) {
                try {
                    is.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        }
    }
    
    private void viewReport(JasperPrint jasperPrint, String titleName){
        try{
            JasperViewer viewer = new JasperViewer(jasperPrint, false);
            Dimension screenSize = Toolkit.getDefaultToolkit().getScreenSize();
            viewer.setSize(screenSize.width, screenSize.height);
            viewer.setExtendedState(JFrame.MAXIMIZED_BOTH);
            viewer.setTitle(titleName);

            viewer.setVisible(true);
        }
        catch(Exception e){
            e.printStackTrace();
        }
    }
    
    private void saveAsPdf(JasperPrint jasperPrint, String pdfPath){
        try{
            JasperExportManager.exportReportToPdfFile(jasperPrint, pdfPath);
            System.out.println("Report saved as pdf.");
        }
        catch(Exception e){
            e.printStackTrace();
        }
    }
    
    private void printToPdf(JasperPrint jasperPrint, String pdfPath){
        try{
            PrintRequestAttributeSet printRequestAttributeSet = new HashPrintRequestAttributeSet();
            
            // printRequestAttributeSet.add(MediaSizeName.ISO_A4); //setting page size
            printRequestAttributeSet.add(new Copies(1));

            PrinterName printerName = new PrinterName("Microsoft Print to PDF", null); //gets printer 

            PrintServiceAttributeSet printServiceAttributeSet = new HashPrintServiceAttributeSet();
            printServiceAttributeSet.add(printerName);

            JRPrintServiceExporter exporter = new JRPrintServiceExporter();

            /*
            exporter.setParameter(JRExporterParameter.JASPER_PRINT, jasperPrint);
            exporter.setParameter(JRPrintServiceExporterParameter.PRINT_REQUEST_ATTRIBUTE_SET, printRequestAttributeSet);
            exporter.setParameter(JRPrintServiceExporterParameter.PRINT_SERVICE_ATTRIBUTE_SET, printServiceAttributeSet);
            exporter.setParameter(JRPrintServiceExporterParameter.DISPLAY_PAGE_DIALOG, Boolean.FALSE);
            exporter.setParameter(JRPrintServiceExporterParameter.DISPLAY_PRINT_DIALOG, Boolean.FALSE);*/

            File pdfFile = new File(pdfPath);
            exporter.setExporterInput(new SimpleExporterInput(jasperPrint));
            exporter.setExporterOutput(new SimpleOutputStreamExporterOutput(pdfFile));
            exporter.exportReport();
        }
        catch(Exception e){
            e.printStackTrace();
        }
    }
    
    private void saveAsImage(JasperPrint jasperPrint, String imgPath){
        try{
            Image image = JasperPrintManager.printPageToImage(jasperPrint, 0, 2.0f);
            
            File outputfile = new File(imgPath);
            ImageIO.write((RenderedImage) image, "png", outputfile);
            System.out.println("Report saved as image.");
        }
        catch(Exception e){
            e.printStackTrace();
        }
    }
}
