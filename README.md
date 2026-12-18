# KAT CPR Timer

Arma 3 addon for [KAT - Advanced Medical](https://steamcommunity.com/sharedfiles/filedetails/?id=2020940806).
While you perform KAT CPR, it shows you how long you have been going, once per KAT CPR pass:

> You have been doing CPR for 15 seconds
> You have been doing CPR for 30 seconds
> ...
> You have been doing CPR for 1 minute and 15 seconds

- Interval follows KAT's server setting `CPR Chance Interval` (default 15 s).
- Messages fire on KAT's actual pass ticks and use the same zero point as the
  duration KAT writes to the activity log.
- Stopping CPR resets the timer; starting again begins at 0.
- Client-side only. Only the medic sees the message.

## Requirements

CBA_A3, ACE3, KAT - Advanced Medical.

## Settings

Addon Options -> **KAT CPR Timer**: `Enabled`, `Message size`.

## Building

```
hemtt build      # dev build in .hemttout/build
hemtt release    # signed release in releases/
```

Servers with signature verification need the `.bikey` from the release `keys/` folder.

## License

APL-SA. See [LICENSE.md](LICENSE.md).
