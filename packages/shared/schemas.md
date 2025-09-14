# JSON Contracts (Rails ⇄ Flask)

## POST /parse_video → missions with legs
Request

```json
{"cloudinary_url":"https://res.cloudinary.com/.../clip.mp4","patch":"Alpha 3.x"}
```

Response

```json
{
  "missions":[{
    "title":"Medical Supplies Delivery",
    "payout_auec":54000,
    "expires_at":null,
    "confidence":0.91,
    "legs":[
      {"sku":"stims","scu":8,"pickup_location_id":"area18_tdd","dropoff_location_id":"hmc_l15","sequence_hint":1,"confidence":0.94},
      {"sku":"stims","scu":8,"pickup_location_id":"area18_tdd","dropoff_location_id":"shubin_s71","sequence_hint":2,"confidence":0.92}
    ]
  }]
}
```

## POST /optimize → route plan
Request

```json
{
  "ship_id":"constellation_taurus",
  "missions":[{
    "id":1,"title":"Medical Supplies Delivery","payout_auec":54000,
    "legs":[
      {"id":11,"sku":"stims","scu":8,"pickup_location_id":"area18_tdd","dropoff_location_id":"hmc_l15"},
      {"id":12,"sku":"stims","scu":8,"pickup_location_id":"area18_tdd","dropoff_location_id":"shubin_s71"}
    ]
  }]
}
```

Response

```json
{
  "ship_id":"constellation_taurus",
  "total_time_sec":4200,
  "total_profit":140000,
  "profit_per_min":2000,
  "ordered_stops":[
    {"location_id":"area18_tdd","load_scu":16,"unload_scu":0,"legs":[{"mission_id":1,"leg_id":11,"scu":8},{"mission_id":1,"leg_id":12,"scu":8}],"eta_sec":0},
    {"location_id":"hmc_l15","load_scu":0,"unload_scu":8,"legs":[{"mission_id":1,"leg_id":11,"scu":8}],"eta_sec":900},
    {"location_id":"shubin_s71","load_scu":0,"unload_scu":8,"legs":[{"mission_id":1,"leg_id":12,"scu":8}],"eta_sec":1600}
  ],
  "compartments":{"A":{"rect":{"x":0,"y":0,"w":4,"h":4},"mission_ids":[1]}}
}
```

