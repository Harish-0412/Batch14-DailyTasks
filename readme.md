# Smart Community Health Monitoring & Early Warning System (SIH25001)

> **SIH Problem Statement ID:** SIH25001  
> **Organization:** Ministry of Development of North Eastern Region (MoDoNER)  
> **Category:** Software  
> **Theme:** MedTech / BioTech / HealthTech  
> **Tech Stack:** React (Frontend) + Spring Boot (Backend) + PostgreSQL / MySQL

---

## 1. Problem Statement & Background

Rural and semi-urban communities across Northeast India experience recurring seasonal outbreaks of water-borne diseases—including **Acute Diarrheal Disease (ADD), Cholera, Typhoid, and Hepatitis A**—intensified by heavy monsoon rainfall, flash flooding, contamination of shared drinking water sources (wells, natural springs, handpumps), and limited rural diagnostic infrastructure.

### The Core Gap
* **Delayed Reporting:** Health data from remote villages relies on manual logs or phone calls, reaching block and district health authorities days after initial cases emerge.
* **Lagging Indicators Only:** Relying solely on hospital case counts is inherently reactive—by the time patients arrive at clinics, exposure has already occurred across the community.
* **Disconnected Data Streams:** Clinical case trends and environmental water-quality reports are tracked in silos, preventing authorities from linking a contaminated water source to an emerging symptom cluster in time.

---

## 2. Proposed Solution

A **full-stack public health surveillance and early-warning web platform** that combines **environmental water-source monitoring** (leading indicators) with **clinic/hospital syndromic case reporting** (early cluster detection) to alert health authorities before an isolated incident escalates into a widespread outbreak.

### How Prevention & Early Prediction Work Together
1. **Before Illness Spreads (Proactive Prevention):**  
   When field workers or villagers log contaminated water indicators (high turbidity, positive fecal coliform field tests, sewage seepage, or flood damage) at a shared water source, the system immediately issues a **Preventive Watch** so authorities can chlorinate the source or broadcast a boil-water advisory *before* residents fall sick.
2. **At the First Spark (Early Cluster Containment):**  
   When local hospitals, PHCs (Primary Health Centres), or ASHA workers log initial syndromic cases (diarrhea, vomiting, fever, jaundice) tied to a specific village or water source, a **Multi-Factor Risk Engine** detects abnormal 24–48 hour case velocity and cross-matches it with water-quality logs to trigger a **Critical Outbreak Alert**.

---

## 3. User Roles & Workflows

| Role | Responsibilities & Permissions |
| :--- | :--- |
| **Field Worker / ASHA Volunteer** | Submits village-level water source inspections, contamination flags, and community symptom observations via mobile-friendly forms. |
| **Hospital / PHC Staff** | Logs daily outpatient/inpatient syndromic cases tagged by village/ward, suspected disease category, and shared water source. |
| **Block / District Health Officer** | Monitors live regional risk dashboards, investigates automated alerts, dispatches Rapid Response Teams (RRTs), and updates containment status. |
| **System Administrator** | Manages administrative hierarchies (District → Block → Village → Water Source), user roles, and alert threshold configurations. |

---

## 4. Core Features (MVP Scope)

### A. Ground-Level Data Ingestion
* **Syndromic Case Reporting:** Structured form capturing village/ward, primary water source used, symptom group (`Diarrhea`, `Vomiting`, `Typhoid Fever`, `Jaundice`), patient age group, and severity.
* **Water Source Health Logs:** Tracks shared sources (springs, wells, tube wells, pipelines) with parameters such as `Turbidity`, `pH`, `Chlorine Residual`, `Coliform Presence`, and `Flood/Sewage Exposure`.

### B. Multi-Factor Early-Warning & Risk Scoring Engine (Spring Boot)
Evaluates incoming reports per village and water source on a rolling 24-hour and 72-hour window to compute a **Risk Level** (`LOW`, `MODERATE`, `HIGH`, `CRITICAL`):
* **Water Contamination Alone (0 cases):** `MODERATE` — Triggers preventive water treatment & community advisory.
* **Abnormal Case Spike Alone (clean water):** `HIGH` — Triggers clinical/epidemiological investigation (checks non-water transmission).
* **Contaminated Water + Rising Cases in Same Locality:** `CRITICAL` — Immediate escalation to District Health Officer for RRT deployment.

### C. Alert Management & Action Lifecycle
* Automated alert generation with full audit trail (`OPEN` → `ACKNOWLEDGED` → `TEAM_DISPATCHED` → `RESOLVED`).
* Action logs recording field interventions (e.g., well chlorination completed, ORS/medical kits distributed, boil-water notice issued).

### D. Analytics & Regional Surveillance Dashboard (React)
* KPI summary cards (Active Critical Alerts, 7-Day Case Trend, Flagged Water Sources, Avg. Response Time).
* Interactive time-series charts comparing disease incidence against water contamination events.
* Filterable village/block risk table and alert triage queue.

---

## 5. High-Level System Architecture

```text
+-----------------------------------+
|         React Frontend            |
|  - Role-Based Dashboards          |
|  - Case & Water Reporting Forms   |
|  - Alert Triage & Trend Charts    |
+-----------------+-----------------+
                  | REST API (JSON + JWT Auth)
                  v
+-----------------------------------+
|       Spring Boot Backend         |
|  - Spring Security (RBAC + JWT)   |
|  - Report Ingestion Service       |
|  - Risk Scoring & Alert Engine    |
|  - Scheduled Anomaly Evaluator    |
+-----------------+-----------------+
                  | JPA / Hibernate
                  v
+-----------------------------------+
|      PostgreSQL / MySQL DB        |
|  - Locations & Water Sources      |
|  - CaseReports & WaterQualityLogs |
|  - Alerts & InterventionLogs      |
+-----------------------------------+
```

---

## 6. Suggested Database Entities

* **`User`**: `id`, `name`, `email`, `passwordHash`, `role` (`FIELD_WORKER`, `CLINIC_STAFF`, `HEALTH_OFFICER`, `ADMIN`), `assignedBlockId`
* **`Location`**: `id`, `district`, `block`, `villageName`, `population`, `latitude`, `longitude`
* **`WaterSource`**: `id`, `locationId`, `sourceName`, `sourceType` (`WELL`, `SPRING`, `HANDPUMP`, `PIPELINE`), `currentStatus` (`SAFE`, `CONTAMINATED`, `UNDER_TREATMENT`)
* **`CaseReport`**: `id`, `locationId`, `waterSourceId`, `reportedByUserId`, `symptomCategory`, `caseCount`, `severity`, `reportedAt`
* **`WaterQualityReport`**: `id`, `waterSourceId`, `reportedByUserId`, `isContaminated`, `turbidityLevel`, `coliformDetected`, `notes`, `reportedAt`
* **`OutbreakAlert`**: `id`, `locationId`, `waterSourceId`, `riskLevel`, `triggerReason`, `status`, `assignedOfficerId`, `createdAt`, `resolvedAt`

---

## 7. Implementation Roadmap

* **Phase 1 — Foundation:** Set up Spring Boot project, JWT role-based authentication, Location/WaterSource master data, and React layout shell.
* **Phase 2 — Core Reporting:** Build Clinic Case Report and Water Quality Report APIs + React submission forms with validation.
* **Phase 3 — Early-Warning Engine:** Implement automated risk scoring on report submission and scheduled 24h/72h rolling window checks to generate alerts.
* **Phase 4 — Officer Dashboard & Polish:** Build alert workflow transitions (`Acknowledge` → `Dispatch` → `Resolve`), Recharts/Chart.js visualizations, and seed realistic Northeast India block/village demo data.