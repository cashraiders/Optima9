# Redline Cab Co. dispatch

The station transmits simulated traffic bulletins for eight Port Mercer districts. Each report carries its district, issue ID, fare bonus and delay. The iPhone subscribes to its current district. Reports change every 90 seconds, and all drivers tuned to the same district hear the same report. Player progress stays on the iPhone.

## Publish from this project

Use Node.js 24 or later and a Netlify account with access to Netlify Server. On a Mac, double-click `Publish.command` in this folder. Alternatively, from the directory containing the Xcode project, run

```sh
npm --prefix Backend run deploy
```

The command installs the pinned WebSocket dependency, starts the Netlify login flow if needed, and publishes the station. A new project receives a generated name. For an existing deployment, the command reuses the linked project or the site ID in `NETLIFY_SITE_ID`. On first publication, choose the team that will own the station. In unattended builds, set `NETLIFY_AUTH_TOKEN` and either `NETLIFY_SITE_ID` for an existing project or `NETLIFY_TEAM_SLUG` for a new one. The script opens a real production WebSocket, checks its first bulletin, and saves the stable WSS address in `TaxiLife/RadioEndpoint.plist`. Build the iPhone app after this step. Players need no account, URL or settings.

Netlify discovers the server during a CLI or Git build. Netlify Drop uploads static files and skips this build step. Netlify Server is in Early Access and is available on credit-based plans. [Netlify Server deployment](https://docs.netlify.com/build/server/get-started/) · [Netlify Drop](https://docs.netlify.com/deploy/create-deploys/) · [Plan eligibility](https://docs.netlify.com/build/server/)

## Local operation

Before production deployment, the app automatically starts an on-device WebSocket station restricted to loopback. It uses the same schedule and bulletin format as the hosted service. If a hosted station becomes unavailable, dispatch continues locally and periodically retries the hosted service.

To run the Node station independently, enter this directory and run

```sh
npm ci
npm start
```

The local HTTP health endpoint is `http://127.0.0.1:8787/health`. The WebSocket endpoint is `ws://127.0.0.1:8787/radio/v1`. Production uses TLS. The Netlify homepage shows the currently broadcast Downtown report. If publishing through Git instead of the release script, use this directory as the site base and put the site's production WSS address in the plist before distributing a build.

## Wire format

Send a UTF-8 text frame such as `{"version":1,"type":"tune","district":"docks"}`. The server immediately returns the current bulletin and pushes subsequent changes. Repeating the subscription requests the latest bulletin. Unknown districts or malformed subscriptions close the socket. The public station accepts district selections only.
