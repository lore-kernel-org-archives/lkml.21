Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587560;
	b=t4PpqC2bzltS/9yeND0MIh+R6s9fytmfLfdmzR2p0UxWEKvRtKBw4IdJTWvDRLaljYhR
	 unLi7XatO7HdfE4geZWYHqhkW/f+Gomksh5JRxQEh0pFKblJ3OpCy6INlnQcgx6bDS6MX
	 kieKXke3deGx6jePQrbdqVMNVf7Oh7VUW9nlst3nLgs31VEZ0+k5KCjWnKMWuzrWv2DPx
	 5AWYBpGL5jgWHrPSF1nPvLrJ61Myxu+pFGx3Kkf+GJccugOY37O1kxQ/rp/WtFutufMr+
	 KskTg/jU7SnDKYN5KxowRgI5m9hk5YIfxO+qHvnQ/nNHNBeP+qYEVBqAuUZO/aTGrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587560;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=39Ae+WkTlVOb/cy3LwA47YP80m4nOduX0wpZgaf9bFg=;
	b=dEurZ+TAqUCYwdtXvwcl6dErSSRA93HUD7iFEyFlzlZSMvevmmaAomuzfMd5Vxx4V4Ow
	 JgUfemgiURwBoqITr/0SmbDLlJJ8QmeAlJjMYuN1FVYzeUvlkWPQU2G1UF9n8BwVX1Uki
	 1ZiVgWmJTEoguU5yHL4qkL/ogxWVObnZ9bvmEAgAq8IhMMLZGAswmMa72WJggbd8tiSDz
	 mF/N28XT9Sc57W6T9oAtdOwqbeDp5GUanK/pW/pZ2alhEAl/jvV0CTCwYRfch8oviwbWc
	 u5kK8VqoL2QOan/jGmTKjT6wIMd/qE0jWH1Mw+6mAXl1A0KcPmIxbGw+lPVdp+H6tHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=v6Os7Tv6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="yt93k/Yd";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D0C606A32E;
	Fri, 18 Dec 2026 09:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D0C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=v6Os7Tv6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yt93k/Yd
Date: Fri, 18 Dec 2026 09:52:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797587556;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=39Ae+WkTlVOb/cy3LwA47YP80m4nOduX0wpZgaf9bFg=;
	b=v6Os7Tv6Dh8G0l51v8bB4+MrTeAcDQQshKy5xEWzL+5onc66S9FEwxD46XbsplPL1AVAg+
	4Rzz4z56ca22b2Y2SbTWG617cCUCBmjwEMZx3KCwwKy2J12NErHvM3Vf9qrDi55IHklcNr
	AX4pCXlUrun5zJ+85+XnmDP/KthGvMJwhN+eWn9jfGJjemiScQwB2/+VNkE2Sey+RrAJYN
	MR6GQDQhOA3iemcc3L3gNuskvzPBV++Q4qZ/24S0+ygNJgs7fqhtqg7vouX5C+BCO02ItO
	dX6vwQzZYOfZ4fg35KyvOTaRysg4BtuOd7eFQVVd4vm+xWx+G+pWMdGsQ5/tfA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797587556;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=39Ae+WkTlVOb/cy3LwA47YP80m4nOduX0wpZgaf9bFg=;
	b=yt93k/Yd2OuDCkRmBqkKM9kk9BzWXAd+o95lkXS3HvJ3eA+eQN7VYCxDUYDeAGzH+IPaiT
	gPVO4AkOx1PRx9DA==
From: "tip-bot2 for Jia He" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v3-its: Work around GIC-700/700T/720AE
 VMAPP errata
Cc: Marc Zyngier <maz@kernel.org>, Jia He <justin.he@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Zenghui Yu <zenghui.yu@linux.dev>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215124701.3374208-1-justin.he@arm.com>
References: <20261215124701.3374208-1-justin.he@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179758755650.3929465.16173465605477147618.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     527c02bde3d3e646201e0b1b5115b65c0698ecb7
Gitweb:        https://git.kernel.org/tip/527c02bde3d3e646201e0b1b5115b65c069=
8ecb7
Author:        Jia He <justin.he@arm.com>
AuthorDate:    Tue, 15 Dec 2026 12:47:01=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 18 Dec 2026 10:39:23 +01:00

irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP errata

GICv4.1 defines VMAPP {V=3D0} as self-synchronising, so the driver does
not follow it with a VSYNC. On GIC-700 (erratum 4850137), GIC-700T
(erratum 4860755) and GIC-720AE (erratum 4860751), the ITS advances
GITS_CREADR without waiting for the Distributor to complete the unmap.
As a result:

  - the virtual pending table can still be read or written for some time
    after a VMAPP {V=3D0, Alloc=3D1};

  - a VMAPP {V=3D0, Alloc=3D0} and a VMAPP {V=3D0, Alloc=3D1} issued on diffe=
rent
    ITSs can be reordered, leading to spurious VMAPP_NO_MAP errors.

The erratum requires a SYNC or VSYNC on the same ITS after the VMAPP.
Use a VSYNC: on affected parts, keep the vPE as the sync object for
the unmap, so that the driver follows it with a VSYNC as on GICv4.0.
The driver waits for the VSYNC before unmapping the vPE from the next
ITS, which also takes care of the reordering.

This VSYNC was removed by commit 80e9963fb3b5 ("irqchip/gic-v3-its:
Fix VSYNC referencing an unmapped VPE on GIC v4.1"), since the
architecture allows a VSYNC to a vPE that is not mapped to generate
an SError. The affected parts do not report an error in this case.

No fixed revision is currently documented. Match by product ID and
implementer, leaving the workaround enabled for all revisions of
these products.

The additional VSYNC is only issued when unmapping a vPE; it does
not add overhead to the normal interrupt delivery or vCPU load/put
paths.

Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Jia He <justin.he@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>
Link: https://patch.msgid.link/20261215124701.3374208-1-justin.he@arm.com
---
 Documentation/arch/arm64/silicon-errata.rst |  6 ++++-
 drivers/irqchip/irq-gic-v3-its.c            | 33 ++++++++++++++++++--
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch=
/arm64/silicon-errata.rst
index afe109a..185b73b 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -281,6 +281,12 @@ stable kernels.
 +----------------+-----------------+-----------------+----------------------=
-------+
 | ARM            | GIC-700         | #2941627        | ARM64_ERRATUM_2941627=
       |
 +----------------+-----------------+-----------------+----------------------=
-------+
+| ARM            | GIC-700         | #4850137        | N/A                  =
       |
++----------------+-----------------+-----------------+----------------------=
-------+
+| ARM            | GIC-700T        | #4860755        | N/A                  =
       |
++----------------+-----------------+-----------------+----------------------=
-------+
+| ARM            | GIC-720AE       | #4860751        | N/A                  =
       |
++----------------+-----------------+-----------------+----------------------=
-------+
 | ARM            | SI L1           | #4311569        | ARM64_ERRATUM_4311569=
       |
 +----------------+-----------------+-----------------+----------------------=
-------+
 | ARM            | CMN-650         | #3642720        | N/A                  =
       |
diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-it=
s.c
index dc78214..dc269d6 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -49,6 +49,7 @@
 #define ITS_FLAGS_WORKAROUND_CAVIUM_23144	(1ULL << 2)
 #define ITS_FLAGS_FORCE_NON_SHAREABLE		(1ULL << 3)
 #define ITS_FLAGS_WORKAROUND_HISILICON_162100801	(1ULL << 4)
+#define ITS_FLAGS_VMAPP_NEEDS_VSYNC		(1ULL << 5)
=20
 #define RD_LOCAL_LPI_ENABLED                    BIT(0)
 #define RD_LOCAL_PENDTABLE_PREALLOCATED         BIT(1)
@@ -903,9 +904,11 @@ static struct its_vpe *its_build_vmapp_cmd(struct its_no=
de *its,
 			its_encode_alloc(cmd, alloc);
 			/*
 			 * Unmapping a VPE is self-synchronizing on GICv4.1,
-			 * no need to issue a VSYNC.
+			 * no need to issue a VSYNC, except on parts that can
+			 * still write to the VPT after the unmap.
 			 */
-			vpe =3D NULL;
+			if (!(its->flags & ITS_FLAGS_VMAPP_NEEDS_VSYNC))
+				vpe =3D NULL;
 		}
=20
 		goto out;
@@ -4903,6 +4906,14 @@ static bool its_set_non_coherent(void *data)
 	return true;
 }
=20
+static bool its_enable_vmapp_vsync(void *data)
+{
+	struct its_node *its =3D data;
+
+	its->flags |=3D ITS_FLAGS_VMAPP_NEEDS_VSYNC;
+	return true;
+}
+
 static bool __maybe_unused its_enable_quirk_hip09_162100801(void *data)
 {
 	struct its_node *its =3D data;
@@ -5000,6 +5011,24 @@ static const struct gic_quirk its_quirks[] =3D {
 	},
 #endif
 	{
+		.desc	=3D "ITS: GIC-700 erratum 4850137",
+		.iidr	=3D 0x0400043b,
+		.mask	=3D 0xff000fff,
+		.init	=3D its_enable_vmapp_vsync,
+	},
+	{
+		.desc	=3D "ITS: GIC-700T erratum 4860755",
+		.iidr	=3D 0x0800043b,
+		.mask	=3D 0xff000fff,
+		.init	=3D its_enable_vmapp_vsync,
+	},
+	{
+		.desc	=3D "ITS: GIC-720AE erratum 4860751",
+		.iidr	=3D 0x0700043b,
+		.mask	=3D 0xff000fff,
+		.init	=3D its_enable_vmapp_vsync,
+	},
+	{
 		.desc   =3D "ITS: non-coherent attribute",
 		.property =3D "dma-noncoherent",
 		.init   =3D its_set_non_coherent,
