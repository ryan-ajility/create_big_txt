use clap::Parser;
use std::fs::File;
use std::io::{self, Write};
use std::path::PathBuf;

/// A CLI tool to create text files of a specified size
#[derive(Parser, Debug)]
#[command(author, version, about, long_about = None)]
struct Args {
    /// Size of the file to create in bytes
    #[arg(short, long)]
    size: u64,

    /// Output file path
    #[arg(short, long, default_value = "output.txt")]
    output: PathBuf,

    /// Pattern to repeat in the file (default: "Lorem ipsum ")
    #[arg(short, long, default_value = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. ")]
    pattern: String,
}

fn main() -> io::Result<()> {
    let args = Args::parse();

    println!("Creating file: {:?}", args.output);
    println!("Target size: {} bytes ({:.2} MB)", args.size, args.size as f64 / 1_048_576.0);

    let mut file = File::create(&args.output)?;
    let pattern_bytes = args.pattern.as_bytes();
    let pattern_len = pattern_bytes.len();

    if pattern_len == 0 {
        eprintln!("Error: Pattern cannot be empty");
        std::process::exit(1);
    }

    let mut bytes_written = 0u64;
    let chunk_size = 8192; // Write in 8KB chunks for efficiency
    let mut buffer = Vec::with_capacity(chunk_size);

    while bytes_written < args.size {
        buffer.clear();
        
        // Fill buffer up to chunk_size or remaining bytes
        let bytes_to_write = std::cmp::min(chunk_size, (args.size - bytes_written) as usize);
        let mut buffer_pos = 0;
        
        while buffer_pos < bytes_to_write {
            let pattern_offset = (bytes_written + buffer_pos as u64) as usize % pattern_len;
            let bytes_from_pattern = std::cmp::min(
                pattern_len - pattern_offset,
                bytes_to_write - buffer_pos
            );
            
            buffer.extend_from_slice(&pattern_bytes[pattern_offset..pattern_offset + bytes_from_pattern]);
            buffer_pos += bytes_from_pattern;
        }
        
        file.write_all(&buffer)?;
        bytes_written += buffer.len() as u64;
        
        // Progress indicator for large files
        if bytes_written % (100 * 1_048_576) == 0 || bytes_written == args.size {
            let progress = (bytes_written as f64 / args.size as f64) * 100.0;
            print!("\rProgress: {:.1}% ({} / {} bytes)", progress, bytes_written, args.size);
            io::stdout().flush()?;
        }
    }
    
    println!("\nFile created successfully: {:?}", args.output);
    println!("Final size: {} bytes", bytes_written);

    Ok(())
}
