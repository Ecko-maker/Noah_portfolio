# Entity Relationship Diagram

The final database has seven tables. PK marks a primary key and FK a foreign key.

```mermaid
erDiagram
    AUTHORS ||--o{ BOOKS : writes
    GENRES ||--o{ BOOKS : classifies
    BOOKS ||--o{ LOANS : "is borrowed in"
    MEMBERS ||--o{ LOANS : takes
    STAFF ||--o{ LOANS : processes
    LOANS ||--o{ FINES : "can lead to"

    AUTHORS {
        int Id PK
        varchar AuthorName
        varchar Status
        varchar Nationality
    }
    GENRES {
        int Id PK
        varchar Name
        varchar Description
        varchar CategoryCode
    }
    BOOKS {
        int Id PK
        varchar Title
        varchar Isbn
        varchar ShelfLocation
        varchar Language
        int GenreId FK
        int AuthorId FK
        decimal Price
    }
    MEMBERS {
        int Id PK
        varchar Name
        varchar Email
        varchar Phone
        date MembershipDate
        varchar MembershipLevel
        date DateOfBirth
        varchar City
    }
    STAFF {
        int Id PK
        varchar Name
        varchar Role
        varchar Department
        date HireDate
    }
    LOANS {
        int Id PK
        int BookId FK
        int MemberId FK
        int StaffId FK
        date LoanDate
        date DueDate
        date ReturnDate
    }
    FINES {
        int Id PK
        int LoanId FK
        decimal Amount
        boolean PaidStatus
        date IssueDate
        datetime PaidDate
    }
```

A loan can have more than one fine.

[Back to project](../README.md)
