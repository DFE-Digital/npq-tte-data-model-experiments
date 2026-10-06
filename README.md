# NPQ + TTE data modelling

This repo just contains some basic database modelling scripts to test out a possible new structure for combining NPQ and TTE data.

```mermaid
erDiagram
    Declaration ||--o| Statement  :  "made"
    Declaration ||--o| Statement  :  "clawed back"
    Milestone  ||--|{ Declaration : ""
    Schedule ||--|{ Milestone : ""
    Schedule ||--|{ Course : ""
    Course ||--|{  ContractCourse : ""
    Contract ||--|{ ContractCourse  : ""
    LeadProvider ||--|{ Contract  : "signs with DfE"
    LeadProvider ||--|{ Partnership : "forms"
    DeliveryPartner ||--|{ Partnership : "forms"
    Partnership ||--|{ Declaration : ""
    ContractCourse ||--|{ RegistrationPeriod :  ""
    RegistrationPeriod ||--|{ Application :  "is made within"
    Teacher ||--|{ Application : "applies for"
    Teacher ||--|{ Account : "has many"
    Institution ||--|{ Teacher : "works at"
    Application ||--|{ Declaration : "made by lead provider"

    RegistrationPeriod {
        start_date date
        end_date date
    }

    Teacher {
        trn string
    }

    Account  {
        email string
        provider provider
    }
```
