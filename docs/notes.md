# Research Notes: Player Identification & Joining

## 🔍 The "Hardest Part": Joining MiLB and MLB Datasets
The primary challenge identified is that there is no universal unique ID that exists across both Minor League and Major League data sources.

### 1. Identifier Fragmentation
- **MLB Stats API (MLBAM) IDs:** The standard for MLB data, but not consistently mapped to MiLB records.
- **Baseball-Reference IDs:** Very stable for MLB, but many MiLB players do not have an assigned ID until they debut in the majors.
- **FanGraphs/Retrosheet IDs:** Specific to their own platforms and often disconnected from the official MLB Stats API.

### 2. Key Findings
- **No Global ID:** Neither `pybaseball` nor `baseballr` provides a native "bridge" ID for players moving between leagues.
- **Name Consistency Issues:** Joining on name alone is unreliable due to:
    - Nicknames (e.g., "Junior," "The Kid").
    - Middle initial variations.
    - Common names (e.g., "Smith," "Garcia") leading to many-to-many errors.

### 3. Proposed Joining Strategy (Composite Key)
To accurately match players, we will use a **Composite Join Key** for the initial mapping:
`[Last_Name] + [First_Name] + [Team_Abbreviation] + [Season_Year]`

**Execution Plan:**
1.  **Extract** unique players from the MiLB dataset.
2.  **Query** the MLB Stats API for all players in corresponding years/teams.
3.  **Join** on the Composite Key to identify the "Promotion Match."
4.  **Assign** a primary MLBAM ID to the MiLB records once a match is found. This "Cross-Walk" table will serve as our source of truth for all subsequent modeling.

## 📝 Next Steps
- Implement the R scripts to pull the initial MiLB batting stats.
- Test the `pybaseball` module to verify the columns available in the 2015-2024 MLB stats.
- Begin building the "Master Player Table" in the `notebooks/` directory.
