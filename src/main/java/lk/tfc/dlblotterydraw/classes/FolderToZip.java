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
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(FolderToZip.class);

    public void zipFolderBkp(String sourceFolderPath, String zipPath) throws IOException {
        Path sourcePath = Paths.get(sourceFolderPath).toRealPath(); // canonical
        Path zipFilePath = Paths.get(zipPath).toAbsolutePath();

        log.info("Zipping folder: {} -> {}", sourcePath, zipFilePath);

        try (ZipOutputStream zos = new ZipOutputStream(Files.newOutputStream(zipFilePath))) {

            Files.walkFileTree(sourcePath, new FileVisitor<Path>() {

                @Override
                public FileVisitResult preVisitDirectory(Path dir, BasicFileAttributes attrs) throws IOException {

                    if (!sourcePath.equals(dir)) {
                        String entryName = sourcePath.relativize(dir).toString().replace("\\", "/") + "/";
                        zos.putNextEntry(new ZipEntry(entryName));
                        zos.closeEntry();
                    }
                    return FileVisitResult.CONTINUE;
                }

                @Override
                public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {

                    String entryName = sourcePath.relativize(file).toString().replace("\\", "/");

                    zos.putNextEntry(new ZipEntry(entryName));
                    Files.copy(file, zos);
                    zos.closeEntry();

                    return FileVisitResult.CONTINUE;
                }

                @Override
                public FileVisitResult visitFileFailed(Path file, IOException exc) throws IOException {
                    log.warn("Failed to access file: {}", file, exc);
                    return FileVisitResult.CONTINUE;
                }

                @Override
                public FileVisitResult postVisitDirectory(Path dir, IOException exc) throws IOException {
                    return FileVisitResult.CONTINUE;
                }
            });

            log.info("Folder successfully compressed into ZIP file: {}", zipFilePath);

        } catch (IOException e) {
            log.error("Error while zipping folder: {}", sourceFolderPath, e);
            throw e;
        }
    }
    
    public void zipFolder(String sourceFolderPath, String zipPath) throws IOException {
        Path sourcePath = Paths.get(sourceFolderPath).toRealPath(); // canonical
        Path zipFilePath = Paths.get(zipPath).toAbsolutePath();

        log.info("Creating ZIP from folder: {} -> {}", sourcePath, zipFilePath);

        File directory = sourcePath.toFile();
        File[] files = directory.listFiles();

        if (files == null || files.length == 0) {
            log.warn("No files found in directory: {}", sourceFolderPath);
            return;
        }

        try (net.lingala.zip4j.ZipFile zipFile = new net.lingala.zip4j.ZipFile(zipFilePath.toFile())) {

            // Common ZIP parameters
            net.lingala.zip4j.model.ZipParameters zipParameters = new net.lingala.zip4j.model.ZipParameters();
            zipParameters.setCompressionMethod(net.lingala.zip4j.model.enums.CompressionMethod.DEFLATE);
            zipParameters.setCompressionLevel(net.lingala.zip4j.model.enums.CompressionLevel.NORMAL);

            // encryption (enable only if needed)
            // zipParameters.setEncryptFiles(true);
            // zipParameters.setEncryptionMethod(net.lingala.zip4j.model.enums.EncryptionMethod.ZIP_STANDARD);

            for (File fileToAdd : files) {

                Path filePath = fileToAdd.toPath().toRealPath(); // canonical
                String fileName = filePath.getFileName().toString();

                // skip unwanted files
                if (fileName.contains("_SalesTickets")) {
                    log.debug("Skipping file: {}", fileName);
                    continue;
                }

                // safety check (if source path could be manipulated)
                if (!filePath.startsWith(sourcePath)) {
                    throw new SecurityException("File outside source directory: " + filePath);
                }

                try {
                    zipFile.addFile(fileToAdd, zipParameters);
                    log.debug("Added to ZIP: {}", fileName);
                } catch (Exception e) {
                    log.error("Failed to add file to ZIP: {}", fileName, e);
                    throw e;
                }
            }

            log.info("ZIP file created successfully: {}", zipFilePath);

        } catch (IOException e) {
            log.error("Error creating ZIP file: {}", zipPath, e);
            throw e;
        }
    }
}
