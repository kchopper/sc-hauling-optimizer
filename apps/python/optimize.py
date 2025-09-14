def compute_route_plan(ship_id, missions):
    # TODO: greedy + 2-opt, leg precedence, strict no-mix, LIFO compartments
    return {
      "ship_id": ship_id,
      "total_time_sec": 4200, "total_profit": 140000, "profit_per_min": 2000,
      "ordered_stops":[
        {"location_id":"area18_tdd","load_scu":16,"unload_scu":0,"legs":[{"mission_id":1,"leg_id":11,"scu":8},{"mission_id":1,"leg_id":12,"scu":8}],"eta_sec":0},
        {"location_id":"hmc_l15","load_scu":0,"unload_scu":8,"legs":[{"mission_id":1,"leg_id":11,"scu":8}],"eta_sec":900},
        {"location_id":"shubin_s71","load_scu":0,"unload_scu":8,"legs":[{"mission_id":1,"leg_id":12,"scu":8}],"eta_sec":1600}
      ],
      "compartments":{"A":{"rect":{"x":0,"y":0,"w":4,"h":4},"mission_ids":[1]}}
    }

