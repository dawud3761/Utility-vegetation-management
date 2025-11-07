## Description

This PR implements the vegetation-manager smart contract for utility vegetation management, providing comprehensive power line maintenance, tree trimming scheduling, easement tracking, crew coordination, and outage prevention capabilities.

## Core Features Implemented

### Work Order System
- **Tree Trimming Scheduling**: Create prioritized work orders with location, description, and estimated hours
- **Status Tracking**: Monitor work orders through scheduled, in-progress, completed, and cancelled states
- **Priority Management**: Four priority levels from emergency to low priority
- **Completion Logging**: Track actual hours worked and clearance achieved

### Easement Rights Registry
- **Property Access Tracking**: Maintain records of utility easements and property access rights
- **Landowner Information**: Store landowner principals and contact information (encrypted)
- **Access Permission Management**: Grant and track property access approvals
- **Expiration Tracking**: Monitor easement validity with block-based expiration
- **Access History**: Log all property access requests and approvals

### Crew Coordination
- **Crew Registration**: Register crews with leads, size, equipment, and certification levels
- **Work Assignment**: Assign crews to work orders with availability checks
- **Performance Tracking**: Monitor total completed work orders and hours worked
- **Availability Management**: Real-time crew availability status updates
- **Equipment Tracking**: Store equipment lists for each crew

### Risk Assessment & Outage Prevention
- **Risk Reporting**: Report vegetation hazards with risk levels and clearance measurements
- **Automatic Work Order Creation**: High-risk reports trigger automatic work order generation
- **Resolution Tracking**: Monitor risk report resolution and associated work orders
- **Outage Prevention Metrics**: Track total outages prevented through proactive maintenance

### Clearance Standards Compliance
- **Minimum Clearance Standards**: Configurable minimum clearance distance (default 120 inches/10 feet)
- **Compliance Verification**: Validate clearance achieved meets or exceeds standards
- **Inspection Records**: Store clearance inspection data
- **Regulatory Tracking**: Ensure compliance with power line safety regulations

## Technical Implementation

### Data Structures

**Maps Implemented:**
- `work-orders`: Complete work order lifecycle management
- `easements`: Property access rights registry
- `crews`: Crew profiles and statistics
- `risk-reports`: Vegetation hazard tracking
- `clearance-inspections`: Compliance verification records
- `access-requests`: Property access request log
- `outage-incidents`: Outage tracking and analysis

**Counters:**
- Work order, easement, crew, and risk report ID generators
- Total outages prevented tracker
- Minimum clearance distance standard

### Key Functions

**Administrative:**
- `create-work-order`: Schedule tree trimming operations
- `register-easement`: Record property access rights
- `register-crew`: Add crews to the system
- `assign-crew`: Dispatch crews to work orders
- `update-clearance-standard`: Modify compliance requirements
- `resolve-risk`: Mark risk reports as resolved

**Operational:**
- `log-work-completion`: Record completed work with clearance verification
- `report-risk`: Flag vegetation hazards
- `request-access`: Coordinate property entry
- `update-crew-status`: Manage crew availability

**Read-Only:**
- `get-work-order-details`: Retrieve work order information
- `get-easement-info`: Access property rights data
- `get-crew-details`: View crew profiles
- `get-risk-report`: Access risk assessments
- `get-crew-assignments`: Check crew schedules
- `get-compliance-status`: Verify clearance compliance
- `is-crew-available`: Check crew availability
- Plus counters and statistics getters

### Security Features

- **Access Controls**: Owner-only administrative functions
- **Authorization Checks**: Crew leads can complete their own work orders
- **Validation Logic**: Comprehensive input validation for priorities, dates, and clearances
- **Error Handling**: 10 distinct error codes for precise error reporting
- **Clearance Verification**: Mandatory minimum clearance validation on work completion

### Smart Contract Statistics

- **Total Lines**: 522 lines of Clarity code
- **Public Functions**: 11
- **Read-Only Functions**: 14
- **Error Codes**: 10 distinct error types
- **Data Maps**: 7
- **Data Vars**: 6
- **Priority Levels**: 4 (emergency to low)
- **Work Statuses**: 4 (scheduled to cancelled)

## Testing & Validation

✅ Contract passed `clarinet check` with no syntax errors
✅ All data structures properly defined
✅ Comprehensive error handling implemented
✅ Priority and status constants defined
✅ Clearance validation logic implemented

## Business Logic Highlights

1. **Auto-Work Order Creation**: High and emergency priority risk reports automatically generate work orders
2. **Crew Availability**: System prevents assignment of unavailable crews
3. **Dual Authorization**: Crew leads can complete their own work, owner can complete any work
4. **Compliance Enforcement**: Work completion requires meeting minimum clearance standards
5. **Access Tracking**: Complete audit trail of property access requests
6. **Performance Metrics**: Crews accumulate statistics for total hours and completions

## Real-World Applications

### Utility Companies
- Streamline vegetation management operations
- Ensure regulatory compliance
- Optimize crew utilization
- Reduce outage incidents

### Property Owners
- Track easement agreements
- Coordinate scheduled access
- Monitor maintenance history

### Regulatory Bodies
- Audit compliance records
- Verify clearance standards
- Review incident reports

## Safety & Compliance

- Default 10-foot minimum clearance standard
- Regulatory compliance enforcement
- Clearance verification on work completion
- Risk assessment and prioritization
- Outage prevention tracking

## Next Steps

- Implement comprehensive unit tests
- Add integration tests for multi-crew scenarios
- Deploy to testnet for validation
- Conduct security audit
- Add event emissions for off-chain monitoring

## Contract Location

`contracts/vegetation-manager.clar`

## Dependencies

- Clarity Version: 2
- Epoch: 2.5
- No external contract dependencies
- No trait implementations required
