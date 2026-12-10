import { createStation } from '../../lib/station.mjs'

const station = createStation()
station.server.listen(Number(process.env.PORT ?? 8787))
