package lk.tfc.dlblotterydraw.classes;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.FileVisitResult;
import java.nio.file.FileVisitor;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import net.lingala.zip4j.ZipFile;
import net.lingala.zip4j.model.ZipParameters;
import net.lingala.zip4j.model.enums.CompressionLevel;
import net.lingala.zip4j.model.enums.CompressionMethod;
import net.lingala.zip4j.model.enums.EncryptionMethod;

public class FolderToZip {

    public void zipFolderBkp(String sourceFolderPath, String zipPath){
        try{
            ZipOutputStream zos = new ZipOutputStream(new FileOutputStream(Paths.get(zipPath).toFile()));
                    
            Files.walkFileTree(Paths.get(sourceFolderPath), new FileVisitor<Path>() {
                @Override
                public FileVisitResult preVisitDirectory(Path dir, BasicFileAttributes attrs) throws IOException {
                    if (!sourceFolderPath.equals(dir)) {
                        String zipEntryName = Paths.get(sourceFolderPath).relativize(dir).toString() + "/";
                        zos.putNextEntry(new ZipEntry(zipEntryName));
                        zos.closeEntry();
                    }
                    return FileVisitResult.CONTINUE;
                }

                @Override
                public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
                    String zipEntryName = Paths.get(sourceFolderPath).relativize(file).toString();
                    zos.putNextEntry(new ZipEntry(zipEntryName));
                    Files.copy(file, zos);
                    zos.closeEntry();
                    return FileVisitResult.CONTINUE;
                }

                @Override
                public FileVisitResult visitFileFailed(Path file, IOException exc) throws IOException {
                    return FileVisitResult.CONTINUE;
                }

                @Override
                public FileVisitResult postVisitDirectory(Path dir, IOException exc) throws IOException {
                    return FileVisitResult.CONTINUE;
                }
            });

            System.out.println("Folder successfully compressed into ZIP file.");
        }
        catch(Exception e){
            e.printStackTrace();
        }
    }
    
    public void zipFolder(String sourceFolderPath, String zipPath) {

        try {
            File directory = new File(sourceFolderPath);
            File[] files = directory.listFiles();

            if (files != null) {
                for (File fileToAdd : files) {
                    Path path = fileToAdd.toPath();
                    String fName = path.getFileName().toString();
                    
                    if (!fName.contains("_SalesTickets")) {
                        ZipFile zipFile = new ZipFile(zipPath);

                        // Set zip parameters
                        ZipParameters zipParameters = new ZipParameters();
                        zipParameters.setCompressionMethod(CompressionMethod.DEFLATE); // set compression method
                        zipParameters.setCompressionLevel(CompressionLevel.NORMAL); // set compression level
                        //zipParameters.setEncryptFiles(true); // enable encryption
                        zipParameters.setEncryptionMethod(EncryptionMethod.ZIP_STANDARD); // set encryption method

                        // Add the text file to the zip file
                        zipFile.addFile(fileToAdd, zipParameters);

                        System.out.println("ZIP file created successfully.");
                    }
                }
            }
        } catch (IOException ex) {
            Logger.getLogger(FolderToZip.class.getName()).log(Level.SEVERE, null, ex);
        }

    }
}
