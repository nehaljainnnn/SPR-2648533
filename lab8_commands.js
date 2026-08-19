// ================================================
// Lab 8_c - MongoDB Import, Export, Dump and Restore
// Domain: Insurance Management System
// ================================================


// ================================================
// STEP 1: IMPORT MAIN DATASET
// Run in Command Prompt (not MongoDB Shell)
// mongoimport loads data from a JSON file into a
// MongoDB collection in bulk without manual inserts
// ================================================

"D:\msc\adbt\mongodb-database-tools-windows-x86_64-100.17.0\mongodb-database-tools-windows-x86_64-100.17.0\bin\mongoimport" --db Insurancedb --collection claims --file "D:\msc\adbt\claims.json" --jsonArray

// Expected Output:
// 8 document(s) imported successfully


// ================================================
// STEP 2: APPEND ADDITIONAL RECORDS
// Run in Command Prompt
// importing a second file into the same collection
// appends new records without disturbing existing ones
// ================================================

"D:\msc\adbt\mongodb-database-tools-windows-x86_64-100.17.0\mongodb-database-tools-windows-x86_64-100.17.0\bin\mongoimport" --db Insurancedb --collection claims --file "D:\msc\adbt\claims_additional.json" --jsonArray

// Expected Output:
// 5 document(s) imported successfully


// ================================================
// STEP 3: VERIFY DATA
// Run in MongoDB Shell
// ================================================

// Select the database
use Insurancedb

// a. countDocuments() counts total number of documents
//    in the collection after both imports
db.claims.countDocuments()
// Expected Output: 13

// b. findOne() retrieves first document as a sample
//    to verify data was loaded correctly
db.claims.findOne()

// c. find() with $gte filter shows only the 5 newly
//    added records with claim_id 9 and above
db.claims.find({ claim_id: { $gte: 9 } }).pretty()


// ================================================
// STEP 4: EXPORT OPERATION
// Run in Command Prompt
// mongoexport extracts all documents from a collection
// and saves them into a JSON file on your local system
// ================================================

"D:\msc\adbt\mongodb-database-tools-windows-x86_64-100.17.0\mongodb-database-tools-windows-x86_64-100.17.0\bin\mongoexport" --db Insurancedb --collection claims --out "D:\msc\adbt\claims_export.json" --jsonArray

// Expected Output:
// 13 document(s) exported successfully


// ================================================
// STEP 5: DUMP OPERATION (FULL BACKUP)
// Run in Command Prompt
// mongodump creates a complete binary backup of the
// entire database including all collections at once
// stored in BSON format in a backup folder
// ================================================

"D:\msc\adbt\mongodb-database-tools-windows-x86_64-100.17.0\mongodb-database-tools-windows-x86_64-100.17.0\bin\mongodump" --db Insurancedb --out "D:\msc\adbt\backup"

// Expected Output:
// dumping Insurancedb.claims
// 13 document(s) dumped
// Backup saved at D:\msc\adbt\backup\Insurancedb\


// ================================================
// STEP 6: DELETE DATA (SIMULATE DATA LOSS)
// Run in MongoDB Shell
// We delete and drop the collection to demonstrate
// why backups are important and show the need
// for the restore operation
// ================================================

// deleteMany() removes all documents matching condition
db.claims.deleteMany({ claim_status: "Rejected" })

// Verify count reduced after deletion
db.claims.countDocuments()

// drop() permanently removes the entire collection
// including all its documents
db.claims.drop()

// Verify collection is gone
// claims should not appear in the list
db.getCollectionNames()


// ================================================
// STEP 7: RESTORE OPERATION
// Run in Command Prompt
// mongorestore reads the binary backup created by
// mongodump and restores the complete database with
// all collections and documents back to original state
// ================================================

"D:\msc\adbt\mongodb-database-tools-windows-x86_64-100.17.0\mongodb-database-tools-windows-x86_64-100.17.0\bin\mongorestore" --db Insurancedb "D:\msc\adbt\backup\Insurancedb"

// Expected Output:
// restoring Insurancedb.claims
// 13 document(s) restored successfully


// ================================================
// STEP 8: VERIFY RESTORATION
// Run in MongoDB Shell
// After restoring we confirm database collections
// and all documents have been fully recovered
// ================================================

// a. show dbs lists all databases in MongoDB
//    Insurancedb should appear in the list
show dbs

// b. Switch to restored database
use Insurancedb

// c. show collections lists all collections
//    claims should appear in the list
show collections

// d. countDocuments() confirms all 13 records restored
db.claims.countDocuments()
// Expected Output: 13

// e. findOne() confirms data is intact and readable
db.claims.findOne()


// ================================================
// STEP 9: CREATE INDEX AND VERIFY
// Run in MongoDB Shell
// Index created on claim_status because most queries
// in Insurance domain filter by claim status
// Index makes these lookups significantly faster
// ================================================

// createIndex() creates ascending index on claim_status
// 1 means ascending order
db.claims.createIndex({ claim_status: 1 })
// Output: claim_status_1

// Run a query that directly benefits from this index
// MongoDB will use the index instead of scanning
// all documents one by one
db.claims.find({ claim_status: "Approved" }).pretty()

// explain() shows execution plan of the query
// Look for IXSCAN in winningPlan
// IXSCAN = Index Scan = index is being used (fast)
// COLLSCAN = Collection Scan = no index (slow)
db.claims.find({ claim_status: "Approved" }).explain()

// getIndexes() lists all indexes on the collection
// Shows default _id index and our claim_status index
db.claims.getIndexes()