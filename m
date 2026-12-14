Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254977;
	b=csbik4KZiThoL3npmpA3X9ZG/icxib1S7BZ4FyKCoS1HR472k++iXDkCs5/BfSqzo+fp
	 YW9xolY6EGw3Qp03ByC2Bj27eZYSKaYbAmPuI8hW159Tz0bSCXclL7wP/l1W+t6DLVb9Y
	 51rx/TSySOZoqBNA/Mbwedhx5d7nGpvRtyCVkccmHZOzP4P5QUYjLlRvJqBIP81FTS5xT
	 BPkUpQjhPWbV9vNzCNGWyVDLQazYe1silNcqLWq27jcQV8aFYGQ/7N2MGH8UI6oFKYoRx
	 88NwhkkKK2imircQ6RDOoXTr4+1LdhtxL/RB98a+h3+OGYMV/L8/8ZSEXv/9lyYgOYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254977;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cd0OxoO+OHnUrGQ41s0+LWV9xGDXSqf5tGSsiWRzcRo=;
	b=mI/C3W2sFedNUKLh401BL8ZX0qVDSEDAiLHkXG3GR5SXrUxZ+ti2I8A2rLqYcGE4bOOW
	 Tw9t9mjxVdMndAhGJZTG4UFYCXSeu9D5r+j80ITPuB0GZpxLbEd3bammD8WkghJ30w89P
	 pFShJBVlkObQzDxux3Z6t9DXk60zRnqo/pc7ZB916Mtnt7D7voAhdVH7KxEQsaVfjmKuH
	 WCocFWP/LmUshihp1nRSURrezs9H/lvMN4GiRZfbpdzXtssHpNXKV9b56qlMMVdin5lRZ
	 /F/M/eAuv3Jmzx5vWYzVgwmDsn1yZQ0swZwcXnDl1YYFCsv+Ob15HpBdZ7WSPDVplhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rHgDYX1p;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A115E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A115E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rHgDYX1p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797254974; x=1797514174;
	bh=cd0OxoO+OHnUrGQ41s0+LWV9xGDXSqf5tGSsiWRzcRo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rHgDYX1pcoI8czaHHofrwMxnq2d4agcFymH3BGhiGzSsO9z1YovavKpCDm2IiDAvw
	 455JbQbjMqQdUw3j8EW2oXp2qJ52EV93NjBBld+FrhW9ZBenC3nhWUac6jJ+14AzXP
	 5IzfP/CxLzaEql/c6TjFn+O/QEIJc4XK4/QbJk5Y2/Is6/f9YoCVtwgLbAS9AGSCVJ
	 jcUINiGIxNYw6q5UjaLs15l7Iokk/oGSLIlMw8yHcmabE48OPf2gSjXnWf9aFk/cUG
	 Qcfq28hsoAWvzULMilIb0YhS99ajl272L57eyzMweYOFOFEyDIR4vlUWOunUgN4pNy
	 zrOBfgkV8njjQ==
Date: Mon, 14 Dec 2026 13:29:28 +0000
To: "srinivas.pandruvada@linux.intel.com" <srinivas.pandruvada@linux.intel.com>
From: contectforbusiness@proton.me
Cc: "jikos@kernel.org" <jikos@kernel.org>, "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] HID: intel-ish-hid: ipc: reject non-memory BAR 0 in probe
Message-ID: <pWLer51gGhfHin9fsN57ZMkUr4FStnHJdJ7DWOQYXDhaFuodn1_AJ5Et1_NhZ0mKgNcB3dT0TvpYq0zWYI9YG6NuW3xolbtAPK-MTc1vC9A=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 351bbc886cf845d5c6af4d565593b49bebf97503
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ish_probe() maps BAR 0 with pcim_iomap_regions() intohw->mem_addr and later=
 accesses it with raw readl()/
writel() via ish_reg_read()/ish_reg_write(); the first
access during probe init is readl() of IPC_REG_HOST_COMM.
If BAR 0 is an I/O port BAR, pci_iomap() returns a port
cookie rather than an MMIO mapping, and readl()
dereferences that tiny cookie instead of issuing port I/O,
faulting in probe.

Normal PCI ID matching never binds this driver to such a
device, but driver_override can force it: the dummy
override id gives ent->driver_data =3D=3D 0, which merely
selects the zeroed ISHTP_DRIVER_DATA_NONE entry, and the
BAR type is never validated, so probe still proceeds.

Reject the device with -ENODEV unless BAR 0 is
IORESOURCE_MEM, checked after pcim_enable_device() and
before pci_set_master() and before the BAR is mapped,
well before pci_alloc_irq_vectors() and any raw register
access. This mirrors the existing validation in
xillybus_pcie and the analogous ioat fix (ioat/xillybus
pattern), which place the same check between enabling the
device and mapping its BAR.

No Fixes tag: this driver never validated the BAR type, and
no introducing commit is claimed. No syzbot report exists for
this driver; this is a proactive fix for the same pattern.

Testing: reproduced in QEMU (GitHub Actions run
https://github.com/thisisforlearn/kproof/actions/runs/48752598298):
force-binding intel_ish_ipc via driver_override to the
ne2k_pci device 0000:00:03.0 (I/O-port BAR 0 at port 0xc000)
page-faults in ish_hw_start (readl of IPC_REG_HOST_COMM on
the port cookie; CR2=3D0x1c038 =3D 0xc000 + PIO_OFFSET 0x10000 +
0x38); with this patch the probe rejects the device with
-ENODEV and no fault. checkpatch --strict: 0 errors;
git apply --check clean. Harness:
https://github.com/thisisforlearn/kproof

Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
=C2=A0drivers/hid/intel-ish-hid/ipc/pci-ish.c | 5 +++++
=C2=A01 file changed, 5 insertions(+)

diff --git a/drivers/hid/intel-ish-hid/ipc/pci-ish.c b/drivers/hid/intel-is=
h-hid/ipc/pci-ish.c
index e7196e4..031bc5d 100644
--- a/drivers/hid/intel-ish-hid/ipc/pci-ish.c
+++ b/drivers/hid/intel-ish-hid/ipc/pci-ish.c
@@ -196,6 +196,11 @@ static int ish_probe(struct pci_dev *pdev, const struc=
t pci_device_id *ent)
=C2=A0 return ret;
=C2=A0 }

+ if (!(pci_resource_flags(pdev, 0) & IORESOURCE_MEM)) {
+ dev_err(dev, "ISH: BAR 0 is not IORESOURCE_MEM\n");
+ return -ENODEV;
+ }
+
=C2=A0 /* set PCI host mastering */
=C2=A0 pci_set_master(pdev);
