These are some notes for the future developers of LinkedMusic.

### Community
- The open source support is great. If you have any problems, post your questions here: [openlink/virtuoso-opensource](https://github.com/openlink/virtuoso-opensource).

### Versions and compatibility
- There exists an enterprise version of Virtuoso; however, it does not seem to offer additional functionalities useful to the LinkedMusic project.
- There is a MusicBrainz Cartridge for Virtuoso. There is no documentation of it and it seems like it's deprecated, but it might be a possible direction to import MusicBrainz onto Virtuoso.

### Quirks
- Documentations on their website might be outdated or incomplete. If you come into a road block, make sure to ask the developers on their GitHub. 
- I also came across deprecated Virtuoso add-ons, or a problem they said they fix in a release but actually did not. Again, ask them.
- Role-less users can only log in via isql (command line). So, when making new users, make sure to assign them a role.

### Common Issues
- Virtuoso Conductor 502 Bad Gateway: See [#292](https://github.com/DDMAL/linkedmusic-datalake/issues/292#issuecomment-2910200383)