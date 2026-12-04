Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413868;
	b=tl2TkZOoPkqcMoxW+NGJocIcBUVVlD+kldmhiHeKyb8e0iyfdwnRqmjU2LXSptZDo6u6
	 ZTnMjLv8Zh2i6ZP76FkMZjBRmOedPup52QzPnS3u/j0U95TshhGp0Rj7H0s2aj4xBFqbB
	 c0Sj8xGPu6sMr7nUSNWQWcBcD0qRFTL5hc2Hh0/zke1YmC62Dlw/jhuI9wtrNceBqSjoc
	 frofhn3I9jUxqMt5GrwXZ2AW4J3rGuQDzUubtvcgA69WvYzwRt13aW8LlyMRGhRM/Tmnf
	 nubr7hv033GV99/ahB1O3wW1muwocPFsv0YSn07c84EE7CQ/UoKlySg20r8/NnG3ecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413868;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=mN/UJzVZvIVZRgx1/En2cdC8dGPxNAHTZ+xa7DE7sgg=;
	b=wAqTMBSwJ670BiTgJ8mF077FCvHzhOFy6EqqY1VUeT6ROQJMjgudL0FSHmpn9YSR3O8s
	 rZ1zinLC/ojUFwN/HarUyBRWGZajmRUYRi4oHUi5Nnb98Yq5aa53/b0vfIVz43o6POIhU
	 +QKB3+n4tEUEy6AQD9Nw3CVpLVihLEI5omxVG+ckspSNhQxI51MYBH7WUJ+n7af9HtDBu
	 JFOQn/fdntvVDf9GBYkcDl66fhj1fkzdnoA1o53U3B4awdqEcONver5N5/hSTpQbQVySl
	 Gy4XIGYmnrEGwNKczCfIjXqBuw7MBjFO1xGO4udgyYk1UUExaE/HdTKDBwFxx7SAGNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hxGLVNHq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Vy67VhcI;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CE0606A322;
	Fri,  4 Dec 2026 19:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hxGLVNHq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Vy67VhcI
Date: Fri, 04 Dec 2026 19:51:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796413865;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mN/UJzVZvIVZRgx1/En2cdC8dGPxNAHTZ+xa7DE7sgg=;
	b=hxGLVNHqhirvFJHfZ5x8r9/VETck738hf4kTPIvzUbXkOca55mBr1X573DsLw+NB65nB0A
	gKbLQ2oiktwekRtzhRes7VY7ID1oRDw+MCBrqCq7BW4GJhrpzm5Nt8uwB2DiVHrq0OKmUk
	vuQ/gD+iA3KDd0bAbbMxS9mdVc2LdOKvCBctv2BaTkJZcWsfIDN0vbm0H++Vn4KoEpGZen
	BGf55t5sSzUONmMyTSkau5dhfpZkV8dNVgsKUMmM8EXwJcF5jkErkNv3Fhhky6LefVLTxW
	3sAoLYCqJuGjdlffHL5nnm8hnzTmGMRZ08w7fGzeivIcHH7gfoAZMHiA7d/Zog==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796413865;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mN/UJzVZvIVZRgx1/En2cdC8dGPxNAHTZ+xa7DE7sgg=;
	b=Vy67VhcIiM7sIu09pf7Ooi/msbNom63jS1lw54Nmbwtl/QeFEmm8KPH9qssbDD2HLtGzyu
	6cT+aPMSeFqcBxDw==
From: "tip-bot2 for Lorenzo Pieralisi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v3: Rename nmi to pseudo_nmi
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, Mark Brown <broonie@kernel.org>,
 Ada Couprie Diaz <ada.coupriediaz@arm.com>,
 Vladimir Murzin <vladimir.murzin@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Jinjie Ruan <ruanjinjie@huawei.com>, Marc Zyngier <maz@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261203095224.110598-1-vladimir.murzin@arm.com>
References: <20261203095224.110598-1-vladimir.murzin@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641386344.2082270.258811557780805610.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     0b1f3ec94340d91f1328bee164a7fb302d9de266
Gitweb:        https://git.kernel.org/tip/0b1f3ec94340d91f1328bee164a7fb302d9=
de266
Author:        Lorenzo Pieralisi <lpieralisi@kernel.org>
AuthorDate:    Thu, 03 Dec 2026 09:52:24=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 20:47:48 +01:00

irqchip/gic-v3: Rename nmi to pseudo_nmi

Currently, the terms "NMI" and "pseudo-NMI" are used
interchangeably. That creates confusion with upcoming FEAT_GICv3_NMI
support. Rename helper functions and variables related to pseudo-NMI
to make the code paths clearer and more explicit.

Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
Acked-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261203095224.110598-1-vladimir.murzin@arm.com
---
 drivers/irqchip/irq-gic-v3.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
index 9487364..d9049c0 100644
--- a/drivers/irqchip/irq-gic-v3.c
+++ b/drivers/irqchip/irq-gic-v3.c
@@ -87,7 +87,7 @@ static DEFINE_STATIC_KEY_TRUE(supports_deactivate_key);
 #define GIC_LINE_NR	min(GICD_TYPER_SPIS(gic_data.rdists.gicd_typer), 1020U)
 #define GIC_ESPI_NR	GICD_TYPER_ESPIS(gic_data.rdists.gicd_typer)
=20
-static bool nmi_support_forbidden;
+static bool pseudo_nmi_support_forbidden;
=20
 /*
  * There are 16 SGIs, though we only actually use 8 in Linux. The other 8 SG=
Is
@@ -117,7 +117,7 @@ static bool nmi_support_forbidden;
  * - Figure 4-7 Secure read of the priority field for a Non-secure Group 1
  *   interrupt.
  */
-static DEFINE_STATIC_KEY_FALSE(supports_pseudo_nmis);
+static DEFINE_STATIC_KEY_FALSE(supports_pseudo_nmi);
=20
 static u32 gic_get_pribits(void)
 {
@@ -187,7 +187,7 @@ static void __init gic_prio_init(void)
 				pr_warn("Broken GIC integration, security disabled\n");
 		} else {
 			pr_warn("Broken GIC integration, pNMI forbidden\n");
-			nmi_support_forbidden =3D true;
+			pseudo_nmi_support_forbidden =3D true;
 		}
 	}
=20
@@ -514,10 +514,10 @@ static void gic_unmask_irq(struct irq_data *d)
 	gic_poke_irq(d, GICD_ISENABLER);
 }
=20
-static inline bool gic_supports_nmi(void)
+static inline bool gic_supports_pseudo_nmi(void)
 {
 	return IS_ENABLED(CONFIG_ARM64_PSEUDO_NMI) &&
-	       static_branch_likely(&supports_pseudo_nmis);
+	       static_branch_likely(&supports_pseudo_nmi);
 }
=20
 static int gic_irq_set_irqchip_state(struct irq_data *d,
@@ -600,7 +600,7 @@ static int gic_irq_nmi_setup(struct irq_data *d)
 {
 	struct irq_desc *desc =3D irq_to_desc(d->irq);
=20
-	if (!gic_supports_nmi())
+	if (!gic_supports_pseudo_nmi())
 		return -EINVAL;
=20
 	if (gic_peek_irq(d, GICD_ISENABLER)) {
@@ -628,7 +628,7 @@ static void gic_irq_nmi_teardown(struct irq_data *d)
 {
 	struct irq_desc *desc =3D irq_to_desc(d->irq);
=20
-	if (WARN_ON(!gic_supports_nmi()))
+	if (WARN_ON(!gic_supports_pseudo_nmi()))
 		return;
=20
 	if (gic_peek_irq(d, GICD_ISENABLER)) {
@@ -806,7 +806,7 @@ static inline void gic_complete_ack(u32 irqnr)
=20
 static bool gic_rpr_is_nmi_prio(void)
 {
-	if (!gic_supports_nmi())
+	if (!gic_supports_pseudo_nmi())
 		return false;
=20
 	return unlikely(gic_read_rpr() =3D=3D GICV3_PRIO_NMI);
@@ -913,7 +913,7 @@ static void __gic_handle_irq_from_irqsoff(struct pt_regs =
*regs)
=20
 static void __exception_irq_entry gic_handle_irq(struct pt_regs *regs)
 {
-	if (unlikely(gic_supports_nmi() && !interrupts_enabled(regs)))
+	if (unlikely(gic_supports_pseudo_nmi() && !interrupts_enabled(regs)))
 		__gic_handle_irq_from_irqsoff(regs);
 	else
 		__gic_handle_irq_from_irqson(regs);
@@ -1164,7 +1164,7 @@ static void gic_cpu_sys_reg_init(void)
 	/* Set priority mask register */
 	if (!gic_prio_masking_enabled()) {
 		write_gicreg(DEFAULT_PMR_VALUE, ICC_PMR_EL1);
-	} else if (gic_supports_nmi()) {
+	} else if (gic_supports_pseudo_nmi()) {
 		/*
 		 * Check that all CPUs use the same priority space.
 		 *
@@ -1958,15 +1958,15 @@ static const struct gic_quirk gic_quirks[] =3D {
 	}
 };
=20
-static void gic_enable_nmi_support(void)
+static void gic_enable_pseudo_nmi(void)
 {
-	if (!gic_prio_masking_enabled() || nmi_support_forbidden)
+	if (!gic_prio_masking_enabled() || pseudo_nmi_support_forbidden)
 		return;
=20
 	pr_info("Pseudo-NMIs enabled using %s ICC_PMR_EL1 synchronisation\n",
 		gic_has_relaxed_pmr_sync() ? "relaxed" : "forced");
=20
-	static_branch_enable(&supports_pseudo_nmis);
+	static_branch_enable(&supports_pseudo_nmi);
=20
 	if (static_branch_likely(&supports_deactivate_key))
 		gic_eoimode1_chip.flags |=3D IRQCHIP_SUPPORTS_NMI;
@@ -2050,7 +2050,7 @@ static int __init gic_init_bases(phys_addr_t dist_phys_=
base,
 	gic_prio_init();
 	gic_dist_init();
 	gic_cpu_init();
-	gic_enable_nmi_support();
+	gic_enable_pseudo_nmi();
 	gic_smp_init();
 	gic_cpu_pm_init();
=20
