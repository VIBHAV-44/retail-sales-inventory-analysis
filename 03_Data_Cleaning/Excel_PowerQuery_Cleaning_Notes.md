# Data Cleaning Checklist

## Excel / Power Query Steps

1. Import the CSV.
2. Promote the first row as headers.
3. Standardize column names.
4. Set correct data types:
   - Order Date and Ship Date: Date
   - Sales, Quantity, Discount, Profit: Numeric
5. Trim and clean text columns.
6. Check missing values.
7. Check duplicate Order ID + Product Name combinations.
8. Review negative sales and profit values as possible returns or adjustments.
9. Create Year and Quarter columns.
10. Validate totals before and after transformation.
11. Export or load the cleaned table into Power BI or SQL.

## Calculated Columns

### Year

```excel
=YEAR([@[Order Date]])
```

### Quarter

```excel
="Q"&ROUNDUP(MONTH([@[Order Date]])/3,0)
```

### Profit Margin

```excel
=IFERROR([@Profit]/[@Sales],0)
```

### Delivery Days

```excel
=[@[Ship Date]]-[@[Order Date]]
```

## Data Quality Checks

- Are all required columns present?
- Are dates valid?
- Are sales and profit numeric?
- Are there blank regions or categories?
- Are duplicate rows genuine duplicates or separate line items?
- Are negative values documented?
