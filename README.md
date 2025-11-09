System Maintenance Suite

A comprehensive Bash scripting suite designed for automated system maintenance on macOS. This project serves as a capstone demonstration of shell scripting principles adapted from traditional Linux environments to the macOS ecosystem.

## Overview

Originally conceived as a Linux-based maintenance toolkit, this suite has been thoughtfully ported to macOS, showcasing the adaptability of shell scripts across different UNIX-like operating systems. The project emphasizes practical system administration tasks while maintaining clean, readable code.

## Key Features

Centralized Control Panel
The main menu script (`maintenance_suite.sh`) provides an intuitive interface for accessing all maintenance tasks from a single location.

Intelligent Backup System
The backup script (`backup.sh`) automatically creates compressed `.tar.gz` archives of your Documents folder, complete with timestamps for easy version tracking.

macOS Package Management
The cleanup script (`cleanup.sh`) has been specifically adapted for macOS, utilizing Homebrew instead of apt-get. It handles package updates, upgrades, and cleanup of outdated versions.

System Log Analysis
The log monitoring script (`log_monitor.sh`) scans macOS system logs (located at `/var/log/system.log`) for specific keywords, helping you stay on top of system events and potential issues.

## Getting Started

### Prerequisites

- macOS operating system (tested on recent versions)
- Homebrew package manager installed
- Basic terminal/command line familiarity

### Installation

Clone the repository to your local machine:

```bash
git clone https://github.com/Rakesh-Kumar-op/linux-maintenance-suite.git
cd linux-maintenance-suite
```

Make all scripts executable:

```bash
chmod +x *.sh
```

### Usage

Launch the maintenance suite:

```bash
./maintenance_suite.sh
```

**Note:** Some operations, particularly log monitoring, may require elevated privileges. If you encounter permission issues, run with sudo:

```bash
sudo ./maintenance_suite.sh
```

## Project Structure

```
linux-maintenance-suite/
├── maintenance_suite.sh    # Main menu interface
├── backup.sh              # Backup automation script
├── cleanup.sh             # System cleanup script
└── log_monitor.sh         # Log analysis script
```

## What I Learned

This project taught me how to adapt shell scripts between different UNIX environments. The biggest challenge was understanding the differences between Linux and macOS system administration—things like switching from apt-get to Homebrew, and finding the equivalent log files on macOS. It really helped me appreciate how similar yet different these systems can be.

## Future Enhancements

- Add support for custom backup locations
- Implement email notifications for log alerts
- Create scheduling options for automated runs
- Add system health checks and diagnostics

## Contributing

Found a bug or have a suggestion? Feel free to open an issue or submit a pull request. I'm always looking to improve this project!

## License

This project is open source and available under the MIT License.

## Acknowledgments

Special thanks to the open-source community and the various online resources that helped me understand macOS system administration and Bash scripting best practices.

---

**Author:** Rakesh Kumar  
**Project Type:** Educational/Capstone Project  
**Last Updated:** November 2025
