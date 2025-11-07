;; title: vegetation-manager
;; version: 1.0.0
;; summary: Power line maintenance platform scheduling tree trimming, tracking easement rights, and preventing power outages
;; description: Schedule tree trimming, track easement access, coordinate crews, prevent outages, and maintain clearance standards

;; constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-unauthorized (err u103))
(define-constant err-invalid-status (err u104))
(define-constant err-crew-unavailable (err u105))
(define-constant err-invalid-priority (err u106))
(define-constant err-access-denied (err u107))
(define-constant err-incomplete-work (err u108))
(define-constant err-invalid-clearance (err u109))

;; Priority levels
(define-constant priority-emergency u1)
(define-constant priority-high u2)
(define-constant priority-medium u3)
(define-constant priority-low u4)

;; Work order status
(define-constant status-scheduled u1)
(define-constant status-in-progress u2)
(define-constant status-completed u3)
(define-constant status-cancelled u4)

;; data vars
(define-data-var work-order-counter uint u0)
(define-data-var easement-counter uint u0)
(define-data-var crew-counter uint u0)
(define-data-var risk-report-counter uint u0)
(define-data-var total-outages-prevented uint u0)
(define-data-var minimum-clearance-distance uint u120) ;; in inches (10 feet)

;; data maps
;; Work order management
(define-map work-orders
  { order-id: uint }
  {
    location: (string-ascii 200),
    description: (string-ascii 500),
    scheduled-block: uint,
    priority: uint,
    status: uint,
    assigned-crew: uint,
    estimated-hours: uint,
    actual-hours: uint,
    created-by: principal,
    completed-block: uint,
    clearance-achieved: uint
  }
)

;; Easement rights registry
(define-map easements
  { easement-id: uint }
  {
    property-address: (string-ascii 200),
    landowner: principal,
    access-granted: bool,
    easement-type: (string-ascii 50),
    expiration-block: uint,
    contact-hash: (string-ascii 64),
    last-access-block: uint,
    total-accesses: uint,
    registered-block: uint
  }
)

;; Crew management
(define-map crews
  { crew-id: uint }
  {
    crew-name: (string-ascii 100),
    crew-lead: principal,
    crew-size: uint,
    available: bool,
    current-work-order: uint,
    total-completed: uint,
    total-hours-worked: uint,
    equipment-list: (string-ascii 200),
    certification-level: uint
  }
)

;; Risk assessments
(define-map risk-reports
  { report-id: uint }
  {
    location: (string-ascii 200),
    risk-level: uint,
    vegetation-type: (string-ascii 50),
    current-clearance: uint,
    required-clearance: uint,
    reported-by: principal,
    reported-block: uint,
    work-order-created: uint,
    resolved: bool,
    resolution-block: uint
  }
)

;; Clearance compliance records
(define-map clearance-inspections
  { inspection-id: uint }
  {
    work-order-id: uint,
    inspector: principal,
    inspection-block: uint,
    clearance-distance: uint,
    compliant: bool,
    notes-hash: (string-ascii 64),
    follow-up-required: bool
  }
)

;; Access request log
(define-map access-requests
  { request-id: uint, easement-id: uint }
  {
    requestor: principal,
    requested-block: uint,
    approved: bool,
    approval-block: uint,
    purpose: (string-ascii 200)
  }
)

;; Outage incident tracking
(define-map outage-incidents
  { incident-id: uint }
  {
    location: (string-ascii 200),
    cause: (string-ascii 200),
    incident-block: uint,
    resolved-block: uint,
    affected-customers: uint,
    vegetation-related: bool,
    preventable: bool,
    work-order-id: uint
  }
)

;; public functions

;; Create a new work order for tree trimming
(define-public (create-work-order (location (string-ascii 200)) (description (string-ascii 500)) (scheduled-block uint) (priority uint) (estimated-hours uint))
  (let
    (
      (order-id (+ (var-get work-order-counter) u1))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (<= priority priority-low) err-invalid-priority)
    (asserts! (>= priority priority-emergency) err-invalid-priority)
    (asserts! (> scheduled-block block-height) err-invalid-status)
    
    (map-set work-orders
      { order-id: order-id }
      {
        location: location,
        description: description,
        scheduled-block: scheduled-block,
        priority: priority,
        status: status-scheduled,
        assigned-crew: u0,
        estimated-hours: estimated-hours,
        actual-hours: u0,
        created-by: tx-sender,
        completed-block: u0,
        clearance-achieved: u0
      }
    )
    (var-set work-order-counter order-id)
    (ok order-id)
  )
)

;; Register property easement rights
(define-public (register-easement (property-address (string-ascii 200)) (landowner principal) (easement-type (string-ascii 50)) (expiration-block uint) (contact-hash (string-ascii 64)))
  (let
    (
      (easement-id (+ (var-get easement-counter) u1))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (> expiration-block block-height) err-invalid-status)
    
    (map-set easements
      { easement-id: easement-id }
      {
        property-address: property-address,
        landowner: landowner,
        access-granted: true,
        easement-type: easement-type,
        expiration-block: expiration-block,
        contact-hash: contact-hash,
        last-access-block: u0,
        total-accesses: u0,
        registered-block: block-height
      }
    )
    (var-set easement-counter easement-id)
    (ok easement-id)
  )
)

;; Register a new crew
(define-public (register-crew (crew-name (string-ascii 100)) (crew-lead principal) (crew-size uint) (equipment-list (string-ascii 200)) (certification-level uint))
  (let
    (
      (crew-id (+ (var-get crew-counter) u1))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    
    (map-set crews
      { crew-id: crew-id }
      {
        crew-name: crew-name,
        crew-lead: crew-lead,
        crew-size: crew-size,
        available: true,
        current-work-order: u0,
        total-completed: u0,
        total-hours-worked: u0,
        equipment-list: equipment-list,
        certification-level: certification-level
      }
    )
    (var-set crew-counter crew-id)
    (ok crew-id)
  )
)

;; Assign crew to work order
(define-public (assign-crew (order-id uint) (crew-id uint))
  (let
    (
      (work-order (unwrap! (map-get? work-orders { order-id: order-id }) err-not-found))
      (crew (unwrap! (map-get? crews { crew-id: crew-id }) err-not-found))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (get available crew) err-crew-unavailable)
    (asserts! (is-eq (get status work-order) status-scheduled) err-invalid-status)
    
    ;; Update work order
    (map-set work-orders
      { order-id: order-id }
      (merge work-order { assigned-crew: crew-id, status: status-in-progress })
    )
    
    ;; Update crew
    (map-set crews
      { crew-id: crew-id }
      (merge crew { available: false, current-work-order: order-id })
    )
    
    (ok true)
  )
)

;; Log work completion
(define-public (log-work-completion (order-id uint) (actual-hours uint) (clearance-achieved uint))
  (let
    (
      (work-order (unwrap! (map-get? work-orders { order-id: order-id }) err-not-found))
      (crew-id (get assigned-crew work-order))
      (crew (unwrap! (map-get? crews { crew-id: crew-id }) err-not-found))
    )
    (asserts! (or (is-eq tx-sender contract-owner) (is-eq tx-sender (get crew-lead crew))) err-unauthorized)
    (asserts! (is-eq (get status work-order) status-in-progress) err-invalid-status)
    (asserts! (>= clearance-achieved (var-get minimum-clearance-distance)) err-invalid-clearance)
    
    ;; Update work order
    (map-set work-orders
      { order-id: order-id }
      (merge work-order 
        { 
          status: status-completed,
          actual-hours: actual-hours,
          completed-block: block-height,
          clearance-achieved: clearance-achieved
        }
      )
    )
    
    ;; Update crew stats
    (map-set crews
      { crew-id: crew-id }
      (merge crew 
        { 
          available: true,
          current-work-order: u0,
          total-completed: (+ (get total-completed crew) u1),
          total-hours-worked: (+ (get total-hours-worked crew) actual-hours)
        }
      )
    )
    
    (ok true)
  )
)

;; Report vegetation risk
(define-public (report-risk (location (string-ascii 200)) (risk-level uint) (vegetation-type (string-ascii 50)) (current-clearance uint))
  (let
    (
      (report-id (+ (var-get risk-report-counter) u1))
      (required-clearance (var-get minimum-clearance-distance))
    )
    (asserts! (<= risk-level priority-low) err-invalid-priority)
    (asserts! (>= risk-level priority-emergency) err-invalid-priority)
    
    (map-set risk-reports
      { report-id: report-id }
      {
        location: location,
        risk-level: risk-level,
        vegetation-type: vegetation-type,
        current-clearance: current-clearance,
        required-clearance: required-clearance,
        reported-by: tx-sender,
        reported-block: block-height,
        work-order-created: u0,
        resolved: false,
        resolution-block: u0
      }
    )
    (var-set risk-report-counter report-id)
    
    ;; Auto-create work order for high-risk reports
    (if (or (is-eq risk-level priority-emergency) (is-eq risk-level priority-high))
      (try! (create-work-order 
        location
        "High-risk vegetation reported"
        (+ block-height u100)
        risk-level
        u8
      ))
      u0
    )
    
    (ok report-id)
  )
)

;; Request property access
(define-public (request-access (easement-id uint) (purpose (string-ascii 200)))
  (let
    (
      (easement (unwrap! (map-get? easements { easement-id: easement-id }) err-not-found))
      (request-id (+ u1 (get total-accesses easement)))
    )
    (asserts! (get access-granted easement) err-access-denied)
    (asserts! (> (get expiration-block easement) block-height) err-access-denied)
    
    (map-set access-requests
      { request-id: request-id, easement-id: easement-id }
      {
        requestor: tx-sender,
        requested-block: block-height,
        approved: true,
        approval-block: block-height,
        purpose: purpose
      }
    )
    
    ;; Update easement access tracking
    (map-set easements
      { easement-id: easement-id }
      (merge easement 
        { 
          last-access-block: block-height,
          total-accesses: (+ (get total-accesses easement) u1)
        }
      )
    )
    
    (ok request-id)
  )
)

;; Update crew availability status
(define-public (update-crew-status (crew-id uint) (available bool))
  (let
    (
      (crew (unwrap! (map-get? crews { crew-id: crew-id }) err-not-found))
    )
    (asserts! (or (is-eq tx-sender contract-owner) (is-eq tx-sender (get crew-lead crew))) err-unauthorized)
    
    (map-set crews
      { crew-id: crew-id }
      (merge crew { available: available })
    )
    (ok true)
  )
)

;; Update minimum clearance standard
(define-public (update-clearance-standard (new-minimum uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (var-set minimum-clearance-distance new-minimum)
    (ok true)
  )
)

;; Mark risk as resolved
(define-public (resolve-risk (report-id uint) (work-order-id uint))
  (let
    (
      (risk (unwrap! (map-get? risk-reports { report-id: report-id }) err-not-found))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (not (get resolved risk)) err-invalid-status)
    
    (map-set risk-reports
      { report-id: report-id }
      (merge risk 
        { 
          resolved: true,
          resolution-block: block-height,
          work-order-created: work-order-id
        }
      )
    )
    (var-set total-outages-prevented (+ (var-get total-outages-prevented) u1))
    (ok true)
  )
)

;; read only functions

;; Get work order details
(define-read-only (get-work-order-details (order-id uint))
  (ok (map-get? work-orders { order-id: order-id }))
)

;; Get easement information
(define-read-only (get-easement-info (easement-id uint))
  (ok (map-get? easements { easement-id: easement-id }))
)

;; Get crew details
(define-read-only (get-crew-details (crew-id uint))
  (ok (map-get? crews { crew-id: crew-id }))
)

;; Get risk report
(define-read-only (get-risk-report (report-id uint))
  (ok (map-get? risk-reports { report-id: report-id }))
)

;; Get access request
(define-read-only (get-access-request (request-id uint) (easement-id uint))
  (ok (map-get? access-requests { request-id: request-id, easement-id: easement-id }))
)

;; Get minimum clearance distance
(define-read-only (get-minimum-clearance)
  (ok (var-get minimum-clearance-distance))
)

;; Get total outages prevented
(define-read-only (get-outages-prevented)
  (ok (var-get total-outages-prevented))
)

;; Get work order counter
(define-read-only (get-work-order-counter)
  (ok (var-get work-order-counter))
)

;; Get crew counter
(define-read-only (get-crew-counter)
  (ok (var-get crew-counter))
)

;; Get easement counter
(define-read-only (get-easement-counter)
  (ok (var-get easement-counter))
)

;; Get risk report counter
(define-read-only (get-risk-report-counter)
  (ok (var-get risk-report-counter))
)

;; Check if crew is available
(define-read-only (is-crew-available (crew-id uint))
  (match (map-get? crews { crew-id: crew-id })
    crew (ok (get available crew))
    (err err-not-found)
  )
)

;; Get crew assignments
(define-read-only (get-crew-assignments (crew-id uint))
  (match (map-get? crews { crew-id: crew-id })
    crew (ok { 
      current-work-order: (get current-work-order crew),
      total-completed: (get total-completed crew),
      available: (get available crew)
    })
    (err err-not-found)
  )
)

;; Get compliance status for work order
(define-read-only (get-compliance-status (order-id uint))
  (match (map-get? work-orders { order-id: order-id })
    work-order (ok {
      clearance-achieved: (get clearance-achieved work-order),
      minimum-required: (var-get minimum-clearance-distance),
      compliant: (>= (get clearance-achieved work-order) (var-get minimum-clearance-distance)),
      status: (get status work-order)
    })
    (err err-not-found)
  )
)

