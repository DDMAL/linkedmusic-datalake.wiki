[This guide](https://wiki.internal.simssa.ca/wiki/Network#SSH_Configurations) in the DDMAL Wiki provides step-by-step instructions to SSH into all of our servers. Note that you may need a [McGill VPN](https://www.mcgill.ca/it/files/it/channels/attach/working_remotely_setup_guide.pdf) to access the DDMAL Wiki **and** SSH into our servers if you are not connected to McGill Wi-Fi.

Once everything is set up, you can connect to production with:

```
ssh ddmal.prod_virtuoso
```
or to staging with:
```
ssh ddmal.staging_virtuoso
```

Note that some people configure it to `ssh ddmal.prod.virtuoso` and `ssh ddmal.stage.virtuoso`. This is just a local nickname.