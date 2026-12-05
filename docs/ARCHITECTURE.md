# Architecture

## Project scope

Atlas OS is an AOSP-derived software distribution, not a new kernel or a universal
driver implementation. Its main abstraction is a **hardware-neutral Android system**
with platform-specific boot and vendor interfaces supplied by compatible hosts.

```text
                      Atlas OS shared product layer
                                  |
               +------------------+------------------+
               |                                     |
     AOSP Cuttlefish product                  AOSP ARM64 GSI product
      (virtual validation)                  (generic system image)
               |                                     |
     Cuttlefish virtual HALs                 Stock device vendor HALs
     Cuttlefish kernel                       Stock device kernel
               |                                     |
       Virtual-machine boot                  Physical device (unverified)
```

## Design contracts

- The common product file must contain no kernel, vendor, SoC or board configuration.
- Virtual device targets inherit upstream Cuttlefish products.
- The GSI target inherits the upstream ARM64 reference GSI product.
- No physical device tree, drivers, boot image or vendor blobs are bundled here.
- Physical compatibility depends on VINTF, API level, kernel/driver compatibility,
  partition topology, AVB policy, and permitted installation procedures.

## Scope of build verification

Offline tests check only local file consistency and policy rules. AOSP build-graph
validation requires the upstream Android checkout. VM boot validation requires a
compatible KVM host. Physical-device compatibility requires separate, authorized
on-device testing and cannot be deduced from Cuttlefish.

## Production hardening

Before distributable images: review SELinux/property namespaces, update dependencies,
set up authenticated OTA delivery, migrate from development to separately maintained
release keys, evaluate rollback protection, verify the legal status of redistributed
third-party components, and create a tested recovery procedure.
