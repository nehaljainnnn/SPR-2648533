js
use Insurancedb
1. insertOne
js
db.customers.insertOne({
    customer_id : 1,
    name        : "Ananya Roy",
    dob         : "1995-04-12",
    address     : "12 Park St, Bengaluru",
    phone       : "9111222333",
    email       : "ananya@gmail.com",
    agent_id    : 1,
    nominees    : ["Rahul Roy", "Meena Roy"]
})
2. insertMany
js
db.customers.insertMany([
    { customer_id: 2, name: "Rohan Das",      phone: "9222333444", email: "rohan@gmail.com",    agent_id: 3 },
    { customer_id: 3, name: "Meera Iyer",     phone: "9333444555", email: "meera@gmail.com",    agent_id: 5 },
    { customer_id: 4, name: "Karan Malhotra", phone: "9444555666", email: "karan@gmail.com",    agent_id: 4 },
    { customer_id: 5, name: "Pooja Verma",    phone: "9555666777", email: "pooja@gmail.com",    agent_id: 6 }
])
3. insertMany claims
js
db.claims.insertMany([
    { claim_id: 1, claim_date: "2023-06-15", claim_amount: 45000,  claim_status: "Approved", policy_id: 1 },
    { claim_id: 2, claim_date: "2023-08-20", claim_amount: 120000, claim_status: "Pending",  policy_id: 2 },
    { claim_id: 3, claim_date: "2023-10-05", claim_amount: 75000,  claim_status: "Approved", policy_id: 3 },
    { claim_id: 4, claim_date: "2024-01-12", claim_amount: 200000, claim_status: "Rejected", policy_id: 4 },
    { claim_id: 5, claim_date: "2024-04-22", claim_amount: 90000,  claim_status: "Approved", policy_id: 5 }
])
4. find
js
db.customers.find().pretty()
5. findOne
js
db.customers.findOne({ customer_id: 1 })
6. Logical Operators
js
// $and
db.claims.find({ $and: [{ claim_status: "Approved" }, { claim_amount: { $gt: 50000 } }] })

// $or
db.claims.find({ $or: [{ claim_status: "Approved" }, { claim_status: "Pending" }] })

// $not
db.claims.find({ claim_status: { $not: { $eq: "Rejected" } } })

// $nor
db.claims.find({ $nor: [{ claim_status: "Rejected" }, { claim_status: "Pending" }] })
7. Relational Operators
js
// $gt
db.claims.find({ claim_amount: { $gt: 50000 } })

// $lt
db.claims.find({ claim_amount: { $lt: 100000 } })

// $eq
db.claims.find({ claim_status: { $eq: "Approved" } })

// $ne
db.claims.find({ claim_status: { $ne: "Rejected" } })

// $gte
db.claims.find({ claim_amount: { $gte: 75000 } })

// $lte
db.claims.find({ claim_amount: { $lte: 90000 } })

// $in
db.claims.find({ claim_status: { $in: ["Approved", "Pending"] } })

// $nin
db.claims.find({ claim_status: { $nin: ["Rejected"] } })
8. updateOne
js
db.claims.updateOne(
    { claim_id: 2 },
    { $set: { claim_status: "Approved" } }
)
9. updateMany
js
db.claims.updateMany(
    { claim_status: "Rejected" },
    { $set: { claim_status: "Under Review" } }
)
10. deleteOne
js
db.customers.deleteOne({ customer_id: 5 })
11. deleteMany
js
db.claims.deleteMany({ claim_status: "Under Review" })
12. Aggregation
js
// $match
db.claims.aggregate([{ $match: { claim_status: "Approved" } }])

// $sort
db.claims.aggregate([{ $sort: { claim_amount: -1 } }])

// $project
db.claims.aggregate([{ $project: { claim_id: 1, claim_amount: 1, claim_status: 1, _id: 0 } }])

// $count
db.claims.aggregate([{ $count: "total_claims" }])

// $group with $sum
db.claims.aggregate([{ $group: { _id: null, total_amount: { $sum: "$claim_amount" } } }])

// $group with $avg
db.claims.aggregate([{ $group: { _id: null, avg_amount: { $avg: "$claim_amount" } } }])

// $limit
db.claims.aggregate([{ $limit: 3 }])

// $skip
db.claims.aggregate([{ $skip: 2 }])

// $unwind
db.customers.aggregate([{ $unwind: "$nominees" }])

// $lookup
db.claims.aggregate([{
    $lookup: {
        from         : "customers",
        localField   : "policy_id",
        foreignField : "customer_id",
        as           : "customer_info"
    }
}])
