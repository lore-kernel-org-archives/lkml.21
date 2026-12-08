Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689666;
	b=ZHPqd0Kyp6VEl4/X5h+FtutoPHoFQ7UNepoXVVl1CD8/Doz1fHTzP2v8hZZ/kJ/WgV1V
	 3APq96g9Jx3MS+svfs8A3lJSQM5bMAaaAR8UiM63OC69OAB7NP19T7jgTAKygYNQmmWuU
	 8cvRnU9UfCA6IVxulUxfi3glnYV/Eo3sE44OH7PAzvSTHzG1+KTcZmi3VdHiT24KMWFNM
	 JOPgp7cChcYQ8Y93UKj4kKgtblxoT5X5c1AAPWZ0tCK+QuDs7VMEBDKs0+QC0b3GWEMFR
	 ivaknESRMkiFowCTsbtB5dwcotRUZsSLswpNgR+4Wg4myTve0JnQX2JtQslLSU2TXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kExFi0OEs06A+BY5B3lB9VhDRGb8UHz5lfLQOYb52go=;
	b=gm3QQeQs2ORhJfY6/eYeUCqG3iEKGpsEKBfmFQv8LJvO8Eu+ipFUpF8tUbVB6rr18+C4
	 bBFWBQtxjneZW8sZzjFKSMSfQuXKRGtjtjkx4WlWJyD1KXrW4kKx22TTVjG5FWzrP2LQq
	 8MdRvwe6HOIHgtGmE/9BGnMzknXan/ngvCHE8WaeIJROM3bx0LBqOPHIhRuR1vonzcmF3
	 HOmY1btdoCyU5xcju89eMGDYoSYQlc3BV34LRUX/7RHYoxPeQ/eNcHt0gh8GLMbKexQ2i
	 QoB1uqwEv+HZ85eswsDLLsEcKct2RoVHl//ufjCJR60vjr1diRujCwtANm3LpHJNA3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="pEvnl/Ye";
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D02606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEvnl/Ye
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4eddb5e483fso220208fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689664; x=1797294464; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kExFi0OEs06A+BY5B3lB9VhDRGb8UHz5lfLQOYb52go=;
        b=pEvnl/YeA2yCQgqAy3xaTsV6L4BNtND07LqeD9Od9wKYD69vPjUeT3HYuLqixYrL1p
         irthkiCP7Opc1PsRIPt4mnPLjIpmEFAYhQOjHAsYMWu7ineCnDIEqssGuUfoPjtemy2Q
         Hi9UuZ9BzTmNlLhJvVC5uPMtyDaY2je5/79ZpDmX/CKc65d7y9FEkLgBoTVhp8lXRDRn
         lXCIHoCbRiQq8Xd2rWjpwaOIx+vN69e8oWPzh4QKlJdt5l3L+7Ax7ViNPtWx1mQKB/9R
         6as6eknBF06f07MI0GxGi1tmyA92/zATs7Q1JJz5Nt4SyhDffGqdmlDwtwj1eyeuUei4
         bwPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689664; x=1797294464;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kExFi0OEs06A+BY5B3lB9VhDRGb8UHz5lfLQOYb52go=;
        b=Hw+4usHxZYpP4OrwWR5sxHmoFVan6C6sMtkIeLLccgBuDs6BNqrvPADKi4A1QgOSmv
         QafvOPHpkxJyjovh7UHE85j+K8jcjGPBWEcLPafYWGYwRkraLYO45U1INEBVylAT2evw
         VfhUxvccx8ZwO+tSNuxBjC+y5RUzmMD0h9YGM6an88GrJg4HlIi8Vhv2PYL7rDWmFsTq
         Jsrg3iko93kLwwgoAHXCHESEBvgP8VZb3U5Hq9EAitLM5PnNOYN9CQyuMBIJgRxkKHFQ
         GSdo5j2i1GpPae0C/f4PgpJC9VaFjhH+jnhvIvTE70a34D38KX7Blu3fQLBJ9zZ5e9f+
         yEVw==
X-Forwarded-Encrypted: i=1; AL+hErGu3hDDlsUT2a7fSLkXsRxnMwz2C9Gx2B1VsAqPOfUerLibByPIfnlu2WlaYyhTutxn25c0iQo+6FmJzOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs8+aR8AFvZHe2JX1gkQO7VA+jrhMok6PyGivKb1NWnBxxBs19
	ucOlI/nyLOizGX5qP0BnsCvLWqJm6t47Svuo9LFBGJEfGg9hi2PzI44A9QsLhDWhZICYyn0dRI9
	2QpvR743a6xnvZx6jOqi+OymmuEsLMg==
X-Received: from oapb10.prod.google.com ([2002:a05:6870:390a:b0:49d:ce0f:a25d])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:9f0e:b0:4a6:dc31:5301 with SMTP id 586e51a60fabf-4e3d5e2bf0cmr11003940fac.15.1796689663801;
 Mon, 07 Dec 2026 16:27:43 -0800 (PST)
Date: Tue,  8 Dec 2026 00:27:00 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208002704.2542659-1-samagazaryan@google.com>
Subject: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Sam Agazaryan <samagazaryan@google.com>, Frank Li <Frank.Li@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series adds i3cdev, an I3C device driver that gives userspace
access to selected I3C targets through character devices, along with
documentation and a small test utility.

v6 reworks the binding as discussed on v5. i3cdev is now an ordinary
struct i3c_driver that binds only to the device classes in its ID
table, starting with OCP Secure Firmware Recovery targets (DCR 0xBD).
It no longer attaches to unbound targets, and the bus notifier and
v5's first two patches are gone.

Why userspace
-------------

OCP Secure Firmware Recovery [1] defines how a management controller,
typically a BMC, recovers a device whose firmware is missing or
corrupted. The device's ROM exposes a register interface over I3C,
which must use DCR 0xBD, and a recovery agent drives it: it reads
PROT_CAP, DEVICE_ID and DEVICE_STATUS, resets the device into recovery
or flashless boot, pushes images through the indirect memory window or
the FIFO, and activates them in one or more stages. Which of these an
agent uses, when it triggers recovery and which image goes with each
stage all vary by platform, and the BMC's userspace already makes those
decisions. An in-kernel driver would need a new sysfs ABI that grows
with the spec; v1.1 alone added multi-stage activation, flashless boot
and the FIFO interface.

Andy suggested building such a driver step by step. The same command
set also runs over SMBus and USB, where recovery agents already use
i2c-dev and usbfs, so an agent implements the protocol once for every
transport. The images, and the vendor commands that go with them,
differ per device, so a kernel driver would mostly relay opaque data.

Other subsystems already split the work this way:

- MCTP over I3C: mctp-i3c binds by DCR (0xCC) and provides the
  transport as a network device. PLDM, SPDM and PLDM firmware update
  run in userspace over AF_MCTP sockets.
- NVMe: the nvme driver owns the controller and the I/O path. nvme-cli
  downloads and commits firmware, and sends vendor commands, through
  the admin passthrough ioctl.
- fwupd updates many kinds of devices from userspace over generic
  kernel interfaces such as hidraw, usbfs and drm_dp_aux_dev. The
  kernel only provides the transport.

In each case the kernel owns discovery and transport, and the
device-specific protocol and policy live in userspace. i3cdev does the
same for I3C: the kernel provides transfers to explicitly bound
targets, and the recovery agent implements the protocol.

OCP recovery is not the only user. Meagan Lloyd described accelerator
cards that plug into different server SKUs, where the I3C hubs and
devices on the bus differ per SKU, so the hub setup has to be
discovered and programmed from userspace at runtime instead of being
fixed in devicetree [2]. Supporting that would mean adding the
relevant IDs to i3cdev's table, with their own justification.

How it differs from i2c-dev
---------------------------

I3C targets identify themselves. During dynamic address assignment
(DAA), each target reports a 48-bit Provisioned ID (PID), a Bus
Characteristics Register (BCR) and a Device Characteristics Register
(DCR), and the I3C core matches drivers on the DCR or the PID. i3cdev
uses that model instead of exposing the bus:

- It binds only to targets that match its ID table, so a node exists
  only for device classes someone added on purpose.
- Userspace never picks an address and cannot reach other targets, the
  controller, CCCs or DAA.
- Targets bound to other drivers are never touched. Drivers for other
  device classes don't compete with i3cdev, so load order doesn't
  matter (Frank asked about built-in vs module ordering on v4).
- The module loads automatically through MODULE_DEVICE_TABLE when a
  matching target appears.

Andy asked for this to be a debug-only feature. Its main users are
production recovery agents, which can't rely on debugfs, so v6
instead limits what i3cdev can reach: only device classes in its ID
table, and never the controller, CCCs or DAA. I haven't made
CONFIG_I3CDEV depend on EXPERT, but I can if the maintainers prefer.

Interface
---------

Each bound target gets /dev/bus/i3c/<bus>-<pid>, documented in
Documentation/userspace-api/i3c/i3cdev.rst:

- read() and write(): one private SDR transfer each.
- I3C_IOC_XFER(N): N SDR or HDR transfers in one sequence, with
  actual_len reported for reads. OCP recovery reads registers with a
  write and a read separated by a repeated START.
- I3C_IOC_GET_CAPS: Alexandre asked on v5 for a way to discover what
  the interface supports. It fills in a size-prefixed, extensible
  structure with i3cdev's features, the transfer modes usable with the
  target, the limits of one I3C_IOC_XFER call (64 transfers, 64 KiB)
  and the longest SDR write and read the target and its controller
  allow: the target's MWL and MRL, which OCP recovery targets are
  required to report, capped by the controller's buffers. Reporting
  the limits lets them be raised later without an ABI change.

The ioctls use magic 0x07 with numbers 0x40 and 0x41, registered in
ioctl-number.rst. They differ on purpose from the out-of-tree
I3C_IOC_PRIV_XFER, so binaries built for out-of-tree versions of this
driver get -ENOTTY instead of having their transfers misread. Both
are matched by number, so I3C_IOC_XFER(N) can carry N in its size
field and struct i3c_ioc_caps can grow.

Not in this series
------------------

- new_id: it can be added later if needed, as Alexandre agreed.
- IBI delivery to userspace: not in this series. IBIs are per-target,
  so they could be added later, but that needs a design discussion,
  real use cases and the maintainers' view on handing IBIs to
  userspace. Bus-wide events such as hot-join stay in the kernel.
- CCCs: not exposed. The core owns bus management such as DAA and
  SETMWL. Direct CCCs to a bound target could be discussed given a
  concrete need.
- HDR through read() and write(): Frank asked for it on v4, and I
  suggested an I3C_IOC_SET_MODE ioctl. It is not added: read() and
  write() stay SDR, and HDR transfers go through I3C_IOC_XFER's mode
  field. It could be added later behind a GET_CAPS feature bit.
- Tainting the kernel on use, which Armin Wolf suggested on Meagan's
  series: not done. i3cdev binds only to device classes in its ID
  table and is meant for production protocols such as OCP recovery,
  not as a debug back door.
- Exclusive open: not added. Programs that share a target can
  coordinate with flock(2), as the documentation describes.

Testing
-------

Runtime-tested in QEMU 11.1 on ast2600-evb, whose I3C controllers use
the DesignWare driver, against QEMU's mock-i3c-target, with lockdep,
KASAN, UBSAN and kmemleak enabled and i3cdev both built in and as a
module. Covered: binding to a DCR 0xBD target and not to a DCR 0x00
one, I3C_IOC_GET_CAPS, write-then-read with a repeated START, short
reads reporting actual_len, the per-call limits, the read and write
length limits, the documented error codes, removing the target with
its node open, module load and unload, and four processes issuing
transfers while the target was unbound and rebound. There were no
lockdep, KASAN, UBSAN or kmemleak reports.

Patch 1 was also tested on hardware: an AST2750 BMC (MIPI I3C HCI,
DMA mode) running a 6.18-based vendor kernel with the patch
backported, exchanging MCTP traffic with an I3C endpoint through
mctp-i3c. The endpoint reports DCR 0x00, so it was bound with a local
I3C_DEVICE() entry. All 4541 MCTP control and PLDM request/response
exchanges completed. Each read was issued for the endpoint's MRL of
255 bytes and ended early, at 11 to 126 bytes. rx_length_errors and
rx_crc_errors stayed at zero, and the interface's rx_bytes equalled
the sum of the read lengths, less the PEC byte, exactly.

On an AST2600 BMC (DesignWare controller, 6.18-based vendor kernel),
the DesignWare change was exercised through a downstream MCTP-over-I3C
driver converted to actual_len, over six cold boots each with and
without the patch. With the patch, about 550,000 reads were issued for
256 bytes and all but one ended early, and steady-state MCTP traffic
had no errors with either kernel.

i3cdev itself has so far been tested only in QEMU. Testing against an
OCP recovery target on hardware is in progress.

Build-tested on arm64 (W=1, each patch) and 32-bit ARM (W=1), plus
sparse, kernel-doc, UAPI header tests, htmldocs and tools/i3c.

Tool use
--------

I used AI coding assistants (Claude and Gemini models) for parts of
v6: the struct i3c_driver conversion, the GET_CAPS and transfer-limit
code, the documentation, drafts of the commit messages and this cover
letter, the QEMU test setup, reviewing the series, and running the
checks listed above. I reviewed, edited and tested all of it, and I'm
responsible for it. Issues sashiko-bot found in v4 and v5 are credited
in the changelog below.

Note to Vitor: the original i3ctransfer commit in i3c-tools has no
Signed-off-by. If you're OK with it, could you reply with your
Signed-off-by or Acked-by for patch 4?

Changes in v6:
- Rebased onto i3c/next (7e0cef0dcbe0: v7.4-rc1 plus 17 commits,
  including Shubham Patil's transfer-limit helpers).
- Dropped v5 patches 1/5 and 2/5 (exporting i3c_masterdev_type and
  adding i3c_for_each_dev()), which i3cdev no longer needs.
- Patch 1/4 "i3c: use actual_len for read transfers" (was 3/5):
  - In i3c_dev_do_xfers_locked(), zero actual_len before the transfer
    and clamp it to len afterwards (Adrian Hunter asked for the clamp).
  - Document actual_len as valid only if the transfer succeeded, and
    have renesas set it only for reads that completed without an
    error, since that driver returns 0 when a transfer fails.
  - Count mctp-i3c rx_bytes from actual_len (sashiko-bot).
  - Add a Fixes tag (Frank Li).
  - Keep the mctp-i3c change in this patch, since it depends on the
    controller changes (Adrian Hunter), and explain in the commit
    message why i3cdev needs this patch (Jonathan Cameron asked the
    same of Meagan's version).
- Patch 2/4 "i3c: add i3cdev module to expose i3c dev in /dev" (was
  4/5):
  - Convert the bus notifier into a struct i3c_driver that binds only
    to targets in its ID table, starting with the OCP recovery DCR
    (0xBD), and autoloads through MODULE_DEVICE_TABLE. Nodes no longer
    appear for every unbound target or on unbind, and the global device
    list and attach lock are gone (Alexandre Belloni, Andy Shevchenko,
    Frank Li, Greg Kroah-Hartman). The per-target state now lives in
    drvdata, since i3cdev is the bound driver.
  - Rename the SDR direction field from rnw to direction (Greg
    Kroah-Hartman).
  - Add I3C_IOC_GET_CAPS (Alexandre Belloni).
  - Change the I3C_IOC_XFER number from 30, which collided with the
    out-of-tree I3C_IOC_PRIV_XFER, to 0x40. Use 0x41 for
    I3C_IOC_GET_CAPS, and register both in ioctl-number.rst.
  - Limit one I3C_IOC_XFER call to 64 transfers and 64 KiB of data, as
    Meagan Lloyd's series did. Reject SDR writes, and SDR reads in
    I3C_IOC_XFER, that are longer than the target and its controller
    allow, using Shubham Patil's i3c_device_get_max_write_xfer_bytes()
    and i3c_device_get_max_read_xfer_bytes(). Meagan's series rejected
    writes over the MWL. read() caps its request at the read limit,
    since it may return fewer bytes anyway, and write() rejects more
    than 65535 bytes instead of truncating. GET_CAPS reports the same
    limits.
  - Share enum i3c_xfer_mode between the kernel and the UAPI header,
    replacing the I3C_XFER_MODE_* macros (Frank Li), and keep it in
    the I3C driver API documentation.
  - Validate the transfer mode before using it, don't touch user memory
    while holding xfer_lock, rely on the core's new actual_len clamp
    (patch 1) so copy_to_user() can't read past the buffer, and don't
    mix goto with __free() cleanup (sashiko-bot).
  - Declare __free() variables where they are allocated (Frank Li),
    use unsigned loop indices, and include only the headers the driver
    uses.
  - Zero-length read() and write() return 0 without a transfer, and
    the node is opened with stream_open(), so pread() and pwrite()
    fail with ESPIPE.
  - Name the class device after the target and create
    /dev/bus/i3c/<bus>-<pid> from a devnode callback, instead of
    putting '!' in the device name.
  - Drop internals.h and use only the public device API. GET_CAPS
    takes the transfer modes from i3c_device_get_supported_xfer_mode(),
    so they follow the bus-mode restrictions added in 7.4.
  - Rewrite the commit message and the Kconfig help text.
- New patch 3/4 "docs: userspace-api: i3c: document the i3cdev
  interface". v3 had one, and so did Meagan's series.
- Patch 4/4 "tools: i3c: add i3ctransfer utility" (was 5/5):
  - Follow the UAPI changes (rnw to direction, I3C_XFER_MODE_* to
    enum i3c_xfer_mode) and add -C/--caps for I3C_IOC_GET_CAPS.
  - Parse the mode per message, reject write blocks longer than 256
    bytes instead of truncating them, and bound print_rx_data() by the
    buffer length (sashiko-bot).
  - Reject empty arguments and consecutive commas, use override CFLAGS
    in tools/i3c/Makefile, add tools/i3c/.gitignore, and drop unused
    headers.

Changes in v5:
- Updated Patch 2/5 ("i3c: master: add i3c_for_each_dev helper"):
  - Dropped mutex_lock(&i3c_core_lock) around bus_for_each_dev() to
    avoid lock inversion and deadlock with external callbacks
    (sashiko-bot).
- Added Patch 3/5 ("i3c: use actual_len for read transfers"):
  - Clarified @actual_len kerneldoc in <linux/i3c/device.h>
    (Adrian Hunter).
  - Incorporated Meagan Lloyd's controller updates (adi, dw, cdns,
    mipi-i3c-hci, renesas) so all I3C controller drivers populate
    xfer->actual_len on reads without mutating xfer->len
    (Adrian Hunter, Meagan Lloyd).
  - Updated mctp-i3c to read xfer.actual_len instead of xfer.len
    (Adrian Hunter).
- Updated Patch 4/5 ("i3c: add i3cdev module to expose i3c dev in
  /dev"):
  - Unified the UAPI around struct i3c_ioc_xfer and I3C_IOC_XFER(N) in
    <uapi/linux/i3c/i3cdev.h>, supporting both SDR and HDR modes via a
    mode field and union { __u8 rnw; __u8 cmd; } (Frank Li).
  - Added __u16 actual_len to struct i3c_ioc_xfer and updated
    i3cdev_do_xfer() to copy actual_len bytes to userspace and write
    actual_len back to userspace via put_user() on read transfers
    (Adrian Hunter, Frank Li).
  - Tracked active i3cdev instances in a private list (i3cdev_list)
    instead of using i3cdev_set_drvdata()/i3cdev_get_drvdata() so i3cdev
    never clobbers client drivers' dev->driver_data (Meagan Lloyd).
  - Validated direction field and verified that reserved padding
    pad[2] is zeroed (Greg KH).
  - Clamped read()/write() byte count to type_max(xfers.len) (u16) to
    prevent silent integer truncation and unbounded kernel allocations
    (sashiko-bot).
  - Used ida_alloc_max() capped to MINORMASK to prevent minor number
    overflow (sashiko-bot).
  - Added i3cdev_attach_lock mutex and idempotency check in
    i3cdev_attach()/i3cdev_detach() to serialize concurrent
    attach/detach calls (sashiko-bot).
  - Updated bus notifier to handle BUS_NOTIFY_DRIVER_NOT_BOUND and
    return NOTIFY_OK instead of raw errno values (sashiko-bot).
- Added Patch 5/5 ("tools: i3c: add i3ctransfer utility"):
  - Added tools/i3c/i3ctransfer.c (adapted from Vitor Soares's
    i3c-tools) updated for struct i3c_ioc_xfer, supporting SDR and HDR
    (-m, -c) modes and reporting actual_len bytes on reads
    (Wolfram Sang).

Changes in v4:
- Dropped dev_open count tracking and used cdev_device_add/del with
  mutex locking to prevent use-after-free on detach
  (Greg KH, Wolfram Sang).
- Fixed 32/64-bit UAPI alignment and added compat_ptr_ioctl.
- Switched to dynamic minor allocation via IDA.

[1] https://www.opencompute.org/documents/ocp-recovery-document-1p1-final-pdf
[2] https://lore.kernel.org/linux-i3c/20260924-86692413bdae0e78a12c1425@linux.microsoft.com/

v5: https://lore.kernel.org/linux-i3c/20260921230603.2518652-1-samagazaryan@google.com/
v4: https://lore.kernel.org/linux-i3c/20260906202747.4041389-2-samagazaryan@google.com/
v3: https://lore.kernel.org/all/cover.1582069402.git.vitor.soares@synopsys.com/
RFC v2: https://lore.kernel.org/all/cover.1580299067.git.vitor.soares@synopsys.com/

Sam Agazaryan (3):
  i3c: use actual_len for read transfers
  docs: userspace-api: i3c: document the i3cdev interface
  tools: i3c: add i3ctransfer utility

Vitor Soares (1):
  i3c: add i3cdev module to expose i3c dev in /dev

 .../driver-api/i3c/device-driver-api.rst      |   3 +
 Documentation/userspace-api/i3c/i3cdev.rst    | 257 ++++++++
 Documentation/userspace-api/i3c/index.rst     |  10 +
 Documentation/userspace-api/index.rst         |   1 +
 .../userspace-api/ioctl/ioctl-number.rst      |   1 +
 MAINTAINERS                                   |   3 +
 drivers/i3c/Kconfig                           |  16 +
 drivers/i3c/Makefile                          |   1 +
 drivers/i3c/i3cdev.c                          | 550 ++++++++++++++++++
 drivers/i3c/master.c                          |  16 +-
 drivers/i3c/master/adi-i3c-master.c           |   5 +-
 drivers/i3c/master/dw-i3c-master.c            |   2 +-
 drivers/i3c/master/i3c-master-cdns.c          |   5 +-
 drivers/i3c/master/mipi-i3c-hci/core.c        |   2 +-
 drivers/i3c/master/renesas-i3c.c              |   3 +
 drivers/net/mctp/mctp-i3c.c                   |  12 +-
 include/linux/i3c/device.h                    |  21 +-
 include/uapi/linux/i3c/i3cdev.h               | 112 ++++
 tools/Makefile                                |  13 +-
 tools/i3c/.gitignore                          |   3 +
 tools/i3c/Build                               |   1 +
 tools/i3c/Makefile                            |  58 ++
 tools/i3c/i3ctransfer.c                       | 385 ++++++++++++
 23 files changed, 1446 insertions(+), 34 deletions(-)
 create mode 100644 Documentation/userspace-api/i3c/i3cdev.rst
 create mode 100644 Documentation/userspace-api/i3c/index.rst
 create mode 100644 drivers/i3c/i3cdev.c
 create mode 100644 include/uapi/linux/i3c/i3cdev.h
 create mode 100644 tools/i3c/.gitignore
 create mode 100644 tools/i3c/Build
 create mode 100644 tools/i3c/Makefile
 create mode 100644 tools/i3c/i3ctransfer.c


base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
-- 
2.56.1.987.g2ec0ab4260-goog

