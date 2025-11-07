# Utility Vegetation Management

## Overview

The Utility Vegetation Management platform is a blockchain-based power line maintenance system that schedules tree trimming, tracks easement rights, and prevents power outages through proactive vegetation control.

## Purpose

This platform modernizes utility vegetation management by:

- **Scheduling Tree Trimming**: Automate crew scheduling and work order management
- **Tracking Easement Access**: Maintain records of property access rights
- **Coordinating Crews**: Optimize crew assignments and resource allocation
- **Preventing Outages**: Proactive maintenance to minimize power disruptions
- **Maintaining Standards**: Ensure compliance with clearance regulations

## Key Features

### Tree Trimming Management
- Create and schedule trimming work orders
- Track vegetation growth cycles
- Priority-based scheduling system
- Completion verification

### Easement Rights Tracking
- Property access rights registry
- Landowner contact information
- Access permission management
- Historical access records

### Crew Coordination
- Crew assignment and dispatch
- Equipment tracking
- Work hour logging
- Performance metrics

### Outage Prevention
- Risk assessment tracking
- Clearance standard compliance
- Emergency priority routing
- Incident reporting

### Clearance Standards
- Regulatory compliance monitoring
- Distance measurement records
- Inspection scheduling
- Violation tracking

## Smart Contract Architecture

### Vegetation Manager Contract

The core `vegetation-manager` contract manages:

- **Work Order System**: Scheduling and tracking trimming operations
- **Easement Registry**: Property access rights and permissions
- **Crew Management**: Resource allocation and coordination
- **Compliance Tracking**: Clearance standards and regulations
- **Risk Assessment**: Outage prevention and priority management

## Use Cases

### Utility Companies
- Streamline vegetation management operations
- Ensure regulatory compliance
- Optimize crew utilization
- Reduce outage incidents

### Property Owners
- Track easement agreements
- Schedule access coordination
- Receive maintenance notifications

### Regulatory Bodies
- Monitor compliance standards
- Audit maintenance records
- Verify clearance requirements

## Getting Started

### Prerequisites
- Clarinet CLI installed
- Stacks wallet for testing
- Basic understanding of Clarity smart contracts

### Installation

```bash
# Clone the repository
git clone https://github.com/dawud3761/Utility-vegetation-management.git

# Navigate to project directory
cd Utility-vegetation-management

# Install dependencies
npm install

# Run tests
clarinet test

# Check contract syntax
clarinet check
```

## Contract Functions

### Administrative Functions
- `create-work-order`: Schedule trimming operations
- `register-easement`: Record property access rights
- `assign-crew`: Dispatch crews to work orders
- `update-clearance-standard`: Set compliance requirements

### Operational Functions
- `log-work-completion`: Record completed trimming
- `report-risk`: Flag high-risk vegetation
- `request-access`: Coordinate property entry
- `update-crew-status`: Track crew availability

### Query Functions
- `get-work-order-details`: Retrieve work order information
- `get-easement-info`: Access property rights data
- `get-crew-assignments`: View crew schedules
- `get-compliance-status`: Check clearance standards

## License

MIT License - See LICENSE file for details

## Support

For questions or issues:
- Open a GitHub issue
- Contact: dawud3761@gmail.com

## Acknowledgments

Built with Clarity smart contracts on the Stacks blockchain for transparent and efficient utility vegetation management.
