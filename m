Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254887;
	b=i5u3zKzSJRpRXzCznkbAnKk8um3uLIRwvVewJdFUqXzu6tzw1h4MW1POeti4ZXdcwfuH
	 qUhuRLMA29klXDeMBuwkaDPMFfx/PnWFP3qnLxt9mRtZP4/A0bXVAbOZJU7hCb5yBcugO
	 F0MLYS89ttrVGSRD3FBwnC9qq4taaNUHd8fxXd5BRBCOoMQEN9be3aY1lGojeCx2slBOn
	 +IVCh8QjsZtFZugswedLNPKE4w2OA5FdEAoeCIkIqhqlWmcukjgCQ14RfHJm7ZdLtpsra
	 MJ3IvJkc58WZV96F/Y/YIT7OPzLJO6zdQM4OEBqRxVKFGGDyBMBC2/gNv0wZ86EEOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254887;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XlG/wKqqTVG7leGgA6r80CagSpd90pYOSxinKXy2pQI=;
	b=Fzbra0Awyi0ytxzUPARZB89wEPxpxp+9e6EV+3g6bH0qmVfLWty9HR+Fb6CoWqTTgzkP
	 s5/LRsAd6SOqy+aoSuAfbeX+FC2Rvf76ufYboe/rnf2rzGBY+sIbMioYKGvUNO4emkFd8
	 h7F3Gbn1QawIdmciZh3bEih2gWdKLlbwS3Kty+qEUGYLHInIAVDVY19JrADbh6uTDsBSX
	 R/+wEmzBMMT9KE19xiP/1W4Bc7GVzgUykdACi/vZ9y4hgb8zZsoXyJws7RYzg45EXpJ8i
	 viNMRiSlLSpxGNOkLBWmD4JHtzfen1aBbzEFkTogOmvzi02VvQ/P3EfF313OQKO0R5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=5zqdj7dwlnfjlku5jhrba3mdru.protonmail2 header.b=uQbagq9B;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC212606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC212606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=5zqdj7dwlnfjlku5jhrba3mdru.protonmail2 header.b=uQbagq9B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=5zqdj7dwlnfjlku5jhrba3mdru.protonmail2; t=1797254883;
	x=1797514083; bh=XlG/wKqqTVG7leGgA6r80CagSpd90pYOSxinKXy2pQI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=uQbagq9BQiNq0TDH9Nt7+k6Q7msLkQAZJ/32E5+HyN+BauV83w+yDyVLH5+OLy7u2
	 c3XuA1LlOv4EVzjXOvnxIvPB8owfO8HZUTVrmoQb6ur4IuQK9EQJrj7MUabWXog4l+
	 3C7Zjk1BuLRdGKTPPiB8x/gk/DzJfMkwOUF2JVmNREyeySm3pRfRJ3Sp1pIkjpZImg
	 7X6ndkD7hYcKqGyY6ur2ehOmoYJe4eJ4ad21usliOuZTiex47Tzlk7BD7vcRwMnGfz
	 6FRAyMHt2TcUOGregS4SAPe887dcJSlJSelZPQHO5taw+bccqr34b6Bq1PMgAdg0zK
	 ++sgsK/+FfGOA==
Date: Mon, 14 Dec 2026 13:27:58 +0000
To: "ilpo.jarvinen@linux.intel.com" <ilpo.jarvinen@linux.intel.com>
From: contectforbusiness@proton.me
Cc: "wbg@kernel.org" <wbg@kernel.org>, "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] counter: intel-qep: reject non-memory BAR 0 in probe
Message-ID: <8oFXYsSVzQsW55G_cQk82UdHJMMjSisJhYI5SsJkSk6K7I87rzc1K3zFvCpG9ntnP2sVWruczWzovF1WxnjLTwFSm0dac2lF20GWIEEclgM=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 37f1f63b410efb38c1643b3b15722332f4ff1693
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

intel_qep_probe() maps BAR 0 with pcim_iomap_region(pci, 0, ...)and then un=
conditionally calls intel_qep_init(), whose first
access is a readl() of QEPCON (offset 0x00) on the resulting
cookie. If BAR 0 is an I/O-port BAR, pci_iomap() returns a port
cookie rather than an MMIO mapping, and readl() dereferences
that tiny cookie instead of issuing port I/O, faulting in
probe.

Normal PCI ID matching never binds this driver to such a
device, but driver_override can force it: probe ignores the
device id, so the dummy override id does not stop it.

Reject the device with -ENODEV unless BAR 0 is IORESOURCE_MEM,
checked after pcim_enable_device() and before the BAR is
mapped (and before pci_set_master()). This mirrors the
existing validation in xillybus_pcie and the analogous ioat
fix, which place the same check between enabling the device
and mapping its BAR.

No Fixes tag: this driver never validated the BAR type, and
no introducing commit is claimed. No syzbot report exists for
this driver; this is a proactive fix for the same pattern.

Testing: reproduced in QEMU (GitHub Actions run
https://github.com/thisisforlearn/kproof/actions/runs/48394127917):
force-binding intel-qep via driver_override to the piix3-ide
function 0000:00:01.1 (I/O-port BAR 0 at port 0x1f0) page-faults
in intel_qep_probe (readl on the port cookie;
CR2=3D0x101f0 =3D 0x1f0 + PIO_OFFSET 0x10000 + QEPCON 0x00); with
this patch the probe rejects the device with -ENODEV and no
fault. checkpatch --strict: 0 errors; git apply --check clean.
Harness: https://github.com/thisisforlearn/kproof

Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
=C2=A0drivers/counter/intel-qep.c | 5 +++++
=C2=A01 file changed, 5 insertions(+)

diff --git a/drivers/counter/intel-qep.c b/drivers/counter/intel-qep.c
index 3181da4..d7c4c3d 100644
--- a/drivers/counter/intel-qep.c
+++ b/drivers/counter/intel-qep.c
@@ -392,6 +392,11 @@ static int intel_qep_probe(struct pci_dev *pci, const =
struct pci_device_id *id)
=C2=A0 if (ret)
=C2=A0 return ret;

+ if (!(pci_resource_flags(pci, 0) & IORESOURCE_MEM)) {
+ dev_err(dev, "BAR 0 is not IORESOURCE_MEM\n");
+ return -ENODEV;
+ }
+
=C2=A0 pci_set_master(pci);

=C2=A0 regs =3D pcim_iomap_region(pci, 0, pci_name(pci));
