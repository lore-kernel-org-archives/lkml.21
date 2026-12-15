Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321226;
	b=0e415E+wqUW3h9NQ1oX/buadSUSnlIFvut4m+5dFPiqzNtNY/aJPBtoktnhQPeh+bcrC
	 DuCPk/abAzR26a1RSmMa5NIbW4ccU20jr0YnMuhpdxXPcJu32yc5CJ4hzsndkTdgqxMPV
	 pC6DoEhbCV7i/EJSTt1FmgF50Sggsxai7aG84wM2UW0QjGRt7PGKyrVLSmpd8AEgApi53
	 rdfYbCi4uQjGDFfZg1N70KR0zMfBSi+sX3DkHJGR8GmzVcDfMx83s9R2Ax+u3/qS8tvTQ
	 6xrQO2dG/n/1jwZh4R1LOAiUxvvOV3JbwlykICaz/0CEChm0dvyHi6I7HxdeuQ0BUpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321226;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yMiy5vk1CuKmlIhblA0niD9LngQdu2te65N3qAdRCYc=;
	b=x9DbK4dw5DBftxtUp/bOXNbzYcb0uqhzoe5gVk9+wNxAIIB0B1pO/TyPAQA4Llzu4M+V
	 nh+Ld44Pz4sGKmNgS/OsfoC7gYM8T4g+d1vji+zLpn5791aL3vNcJqUdQRH6a/0s5wBtE
	 1eIghNk0XUU3yHp6oOW3+08l1ePSXbdj0oTewwJqdPTYvzccLFMGJ3+dZN7VyJ8M11Smg
	 FhZdHG3XH5uDeKsd86F0tjsV/Ld1Zd0LIvObP3kcZ0AmszhD5gtMVDGod5IQ8K5Ge0cNb
	 gvbiOsqg7z0IQv3Cz1GehuqNMyGSk+RX5cIjkynzYv5hb/B6CBSPW6Jv0JBallWUc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="zO0d/bhu";
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630F6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zO0d/bhu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797321222; x=1797580422;
	bh=yMiy5vk1CuKmlIhblA0niD9LngQdu2te65N3qAdRCYc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zO0d/bhu6dvnsS6ZFEpErPJbWk6IOhLwcbt91ugcb3D3wn2B5covhJ9xlrNmHbMKJ
	 ZJ+vH/TaOgTTeijoyoWqlenjGq1kJknkTaN1TxdDWJAOPROn0nbnxU6wupDF5gEIzT
	 WY0yzYLQY6TcUIKFzcNBo92ke9gu9h+PLz+KOU180KC1PvJ8m3fndOiBdFpsOdw3KQ
	 Ekh5SJ5BLnPPwb4ERv+OARcxi0BugoBsczZv66b3u4mOFKcqq5zA5ZVMnNfew+KvQa
	 ItlQ7Y46fspDsn2SWXwb/DJxkYcmEL5qs9sIURTGxlTO0dlc2OdCenAOWKgvH3DIFu
	 nu7UQDu1tTYJQ==
Date: Tue, 15 Dec 2026 07:53:39 +0000
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
From: Vaibhav Agarwal <nekosite@proton.me>
Cc: Jiri Kosina <jikos@kernel.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, contectforbusiness@proton.me
Subject: [PATCH] HID: intel-ish-hid: ipc: reject non-memory BAR 0 in probe
Message-ID: <20261215075325.1404-1-nekosite@proton.me>
Feedback-ID: 226871521:user:proton
X-Pm-Message-ID: c6f2df9823237880e8039521cd008546938890af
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

From: Vaibhav Agarwal <contectforbusiness@proton.me>

ish_probe() maps BAR 0 with pcim_iomap_regions() into
hw->mem_addr and later accesses it with raw readl()/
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
 drivers/hid/intel-ish-hid/ipc/pci-ish.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/hid/intel-ish-hid/ipc/pci-ish.c b/drivers/hid/intel-is=
h-hid/ipc/pci-ish.c
index e7196e4..031bc5d 100644
--- a/drivers/hid/intel-ish-hid/ipc/pci-ish.c
+++ b/drivers/hid/intel-ish-hid/ipc/pci-ish.c
@@ -196,6 +196,11 @@ static int ish_probe(struct pci_dev *pdev, const struc=
t pci_device_id *ent)
 =09=09return ret;
 =09}
=20
+=09if (!(pci_resource_flags(pdev, 0) & IORESOURCE_MEM)) {
+=09=09dev_err(dev, "ISH: BAR 0 is not IORESOURCE_MEM\n");
+=09=09return -ENODEV;
+=09}
+
 =09/* set PCI host mastering */
 =09pci_set_master(pdev);
=20

