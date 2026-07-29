# Asynchronous Apex

## Queable Apex
- Created by implementing **`Queable`** Interface.
- Can have **`Minimum Delay`** & **`Maximum Stack Depth`**. There's no limit for Maximum Stack Depth though
- Can prevent duplicate jobs using **`AsyncOptions.DuplicateSignature`**. Can add Ids, Strings ,etc to define the signature.

## Batch Apex
### Database.Stateful
- Instance variables retain their state across all executions.

## Additional Resources
- [Cursor with Queable Jobs](https://developer.salesforce.com/docs/atlas.en-us.apexcode.meta/apexcode/apex_cursors.htm)
- [Queable Jobs - Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.apexcode.meta/apexcode/apex_queueing_jobs.htm)


