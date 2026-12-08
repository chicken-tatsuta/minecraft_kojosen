function stateful:team/count
tellraw @a [{"text":"STATEFUL state="},{"score":{"name":"#state","objective":"sf1_rt"}},{"text":" epoch="},{"score":{"name":"#epoch","objective":"sf1_rt"}},{"text":" RED="},{"score":{"name":"stateful:RED","objective":"sf1_tickets"}},{"text":" BLUE="},{"score":{"name":"stateful:BLUE","objective":"sf1_tickets"}},{"text":" winner="},{"score":{"name":"#winner","objective":"sf1_rt"}}]
tellraw @a [{"text":"Registered online RED="},{"score":{"name":"#red_count","objective":"sf1_rt"}},{"text":" BLUE="},{"score":{"name":"#blue_count","objective":"sf1_rt"}}]
