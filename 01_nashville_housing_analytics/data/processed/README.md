# Processed Data: Nashville Housing

All three files hold the same 56,373 cleaned sales.

| File | Columns | Use it for |
| --- | ---: | --- |
| `nashville_housing_cleaned.parquet` | 21 | Python and SQL (keeps data types) |
| `nashville_housing_cleaned.csv` | 21 | Excel, Tableau and sharing |
| `nashville_housing_powerbi.csv` | 26 | The Power BI dashboard |

**Extra Power BI columns:** `PriceToValue_Ratio`, `PropertyAge` (as of 2024), `SaleYear`, `SaleMonth`, `SaleQuarter`.

**Missing values:** owner, assessed value and building details are blank for more than half of the sales, as in the source. Sale price, date and property address are complete.

## Columns

| Column | Meaning |
| --- | --- |
| `UniqueID`, `ParcelID`, `LegalReference` | Row ID, tax parcel and deed reference |
| `SaleDate`, `SalePrice` | Date and price of the sale |
| `SoldAsVacant` | Yes or No |
| `PropertyStreet`, `PropertyCity` | Split from the property address |
| `OwnerName`, `OwnerStreet`, `OwnerCity`, `OwnerState` | Owner details, split from the owner address |
| `Acreage`, `TaxDistrict` | Lot size and tax area |
| `LandValue`, `BuildingValue`, `TotalValue` | Assessed values in dollars |
| `YearBuilt`, `Bedrooms`, `FullBath`, `HalfBath` | Building details |

[Back to data](../README.md)
