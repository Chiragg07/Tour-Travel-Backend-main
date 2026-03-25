package com.anandaholidays.service;

import com.anandaholidays.config.FileStorageProperties;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;

@Service
@Slf4j
public class FileStorageService {

    private final Path fileStorageLocation;
    private static final List<String> ALLOWED_EXTENSIONS = Arrays.asList(".jpg", ".jpeg", ".png", ".gif",".webp");
    private static final long MAX_FILE_SIZE = 5 * 1024 * 1024; // 5MB

    public FileStorageService(FileStorageProperties fileStorageProperties) throws IOException {
        this.fileStorageLocation = Paths.get(fileStorageProperties.getUploadDir()).toAbsolutePath().normalize();
        Files.createDirectories(this.fileStorageLocation);
        
        
        System.out.println("=============================");
        System.out.println("UPLOAD DIR = " + this.fileStorageLocation);
        System.out.println("FILES IN DIR = " + java.util.Arrays.toString(
            this.fileStorageLocation.toFile().list()
        ));
        System.out.println("=============================");
        
        
        
        
        
        log.info("File storage location initialized: {}", this.fileStorageLocation);
    }

    public String storeFile(MultipartFile file) throws IOException {
    	
    	
    	
    	
    	
    	   System.out.println("==== FILE UPLOAD DEBUG ====");
    	    if (file != null) {
    	        System.out.println("Original Name: " + file.getOriginalFilename());
    	        System.out.println("Size: " + file.getSize());
    	    } else {
    	        System.out.println("File is NULL ❌");
    	    }
    	    System.out.println("===========================");
    	
        if (file == null || file.isEmpty()) {
            return null;
        }
    

        // Validate file size
        if (file.getSize() > MAX_FILE_SIZE) {
            throw new IOException("File size exceeds maximum limit of 5MB");
        }

        // Get original filename and clean it
        String originalFileName = StringUtils.cleanPath(file.getOriginalFilename());

        // Validate file type
        String fileExtension = "";
        if (originalFileName.contains(".")) {
            fileExtension = originalFileName.substring(originalFileName.lastIndexOf(".")).toLowerCase();
        }

        if (!ALLOWED_EXTENSIONS.contains(fileExtension)) {
            throw new IOException("Invalid file type. Allowed types: " + ALLOWED_EXTENSIONS);
        }

        // Generate unique filename to avoid conflicts
        String fileName = UUID.randomUUID().toString() + fileExtension;
        
        System.out.println("Saving File As: " + fileName);

        // Copy file to target location
        Path targetLocation = this.fileStorageLocation.resolve(fileName);
        
        System.out.println("Saving To Path: " + targetLocation.toAbsolutePath());
        Files.copy(file.getInputStream(), targetLocation, StandardCopyOption.REPLACE_EXISTING);

        log.info("File stored successfully: {} (original: {})", fileName, originalFileName);
        return fileName;
    }

    public void deleteFile(String fileName) throws IOException {
        if (fileName != null && !fileName.isEmpty()) {
            Path filePath = this.fileStorageLocation.resolve(fileName);
            boolean deleted = Files.deleteIfExists(filePath);
            if (deleted) {
                log.info("File deleted successfully: {}", fileName);
            } else {
                log.warn("File not found for deletion: {}", fileName);
            }
        }
    }

    public byte[] loadFile(String fileName) throws IOException {
        Path filePath = this.fileStorageLocation.resolve(fileName);
        
        
     // DEBUG - remove after fixing
        System.out.println("LOOKING FOR: " + filePath.toAbsolutePath());
        System.out.println("EXISTS: " + Files.exists(filePath));
        
        
        if (!Files.exists(filePath)) {
            throw new IOException("File not found: " + fileName);
        }
        return Files.readAllBytes(filePath);
    }

    public boolean fileExists(String fileName) {
        if (fileName == null || fileName.isEmpty()) {
            return false;
        }
        Path filePath = this.fileStorageLocation.resolve(fileName);
        return Files.exists(filePath);
    }
}