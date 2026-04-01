# Database Class Diagram

This Mermaid diagram maps out the structure of the SQLite database tables implemented in `database_schema.sql` based on the 6 validated UI screens.

```mermaid
classDiagram
    direction TB

    class app_config {
        +INTEGER config_id [PK]
        +VARCHAR key_name
        +VARCHAR key_value
        +TIMESTAMP last_updated
    }
    
    class users {
        +INTEGER user_id [PK]
        +VARCHAR mobile_number
        +VARCHAR pan_number
        +VARCHAR full_name
        +TIMESTAMP created_at
    }
    
    class upi_accounts {
        +INTEGER upi_id [PK]
        +INTEGER user_id [FK]
        +VARCHAR upi_address
        +VARCHAR linked_phone
        +VARCHAR bank_name
        +BOOLEAN is_verified
        +TIMESTAMP linked_at
    }
    
    class spend_categories {
        +INTEGER category_id [PK]
        +VARCHAR name
        +VARCHAR icon_name
        +VARCHAR color_hex
        +INTEGER display_order
    }
    
    class transactions {
        +INTEGER txn_id [PK]
        +INTEGER user_id [FK]
        +VARCHAR merchant_name
        +INTEGER category_id [FK]
        +DECIMAL amount
        +DATE txn_date
        +TEXT description
    }
    
    class credit_scores {
        +INTEGER score_id [PK]
        +INTEGER user_id [FK]
        +INTEGER score_value
        +VARCHAR bureau_name
        +TIMESTAMP fetched_at
    }
    
    class ai_health_reports {
        +INTEGER report_id [PK]
        +INTEGER user_id [FK]
        +INTEGER score_id [FK]
        +INTEGER report_week
        +DECIMAL utilisation_pct
        +INTEGER on_time_payments
        +TIMESTAMP generated_at
    }
    
    class ai_coach_tips {
        +INTEGER tip_id [PK]
        +INTEGER report_id [FK]
        +VARCHAR title
        +TEXT description
        +INTEGER impact_points
    }

    %% Relationships
    users "1" -- "0..*" upi_accounts : has
    users "1" -- "0..*" transactions : makes
    spend_categories "1" -- "0..*" transactions : categorizes
    users "1" -- "0..*" credit_scores : possesses
    users "1" -- "0..*" ai_health_reports : owns
    credit_scores "1" -- "0..*" ai_health_reports : generates
    ai_health_reports "1" -- "0..*" ai_coach_tips : provides
```
