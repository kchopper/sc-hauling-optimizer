def parse_missions_from_frames(frames, patch=None):
    # TODO: anchor matching + percent-based crops + tesseract per field
    return [{
        "title":"Medical Supplies Delivery","payout_auec":54000,"expires_at":None,"confidence":0.91,
        "legs":[
            {"sku":"stims","scu":8,"pickup_location_id":"area18_tdd","dropoff_location_id":"hmc_l15","sequence_hint":1,"confidence":0.94},
            {"sku":"stims","scu":8,"pickup_location_id":"area18_tdd","dropoff_location_id":"shubin_s71","sequence_hint":2,"confidence":0.92}
        ]
    }]

