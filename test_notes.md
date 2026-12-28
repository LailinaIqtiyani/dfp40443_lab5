# MK05 - Database Integrity Test Notes

## Database: lab_loan

### Test 1: UNIQUE Constraint

**SQL Query:**
```sql
INSERT INTO categories (name)
VALUES ('Multimedia');
```

**Expected Result:** Error #1062 - Duplicate entry 'Multimedia' for key 'name'.

**Actual Result:** PASS

**Explanation:** The UNIQUE constraint prevents duplicate category names from being inserted into the categories table.

---

### Test 2: CHECK Constraint

**SQL Query:**
```sql
UPDATE equipment
SET quantity = -1
WHERE id = 1;
```

**Expected Result:** Error #4025 - CONSTRAINT failed.

**Actual Result:** PASS

**Explanation:** The CHECK constraint prevents equipment quantity from having a negative value.

---

### Test 3: FOREIGN KEY RESTRICT

**SQL Query:**
```sql
DELETE FROM categories
WHERE id = 1;
```

**Expected Result:** Error #1451 - Foreign key constraint fails.

**Actual Result:** PASS

**Explanation:** ON DELETE RESTRICT prevents a category from being deleted while related equipment records still exist.

---

## Conclusion

All three database integrity tests passed successfully. The UNIQUE, CHECK, and FOREIGN KEY constraints are working as expected.

