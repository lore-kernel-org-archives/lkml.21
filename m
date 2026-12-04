Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414529;
	b=ombV5JBjK2fj6blIPt+hmxadoJBC0vequImzBp/9AKIIM19yR+9vqsSR/daruIUoc6Qf
	 d1Jmy0AeB0RvPpNCvm3V5g7fjEfXde4Tr9O06imt83FWGkaSNWXya5G958LHuTCiEukMo
	 WNNeEzDAwqkdMtLx5WEhXhsfYFnIXkn4Fhsm+vntsAq4vFr9tqKLYrmfdopEYHA/O9uI1
	 wXDjvBu9p+PScg9IlvBf4tNBuZdgfRJmJTVFYxKsGgml7juiiqv4Ee2I77zIsetycwNft
	 RxvSTdnikINSPM0R26Uzx2wG+ZNjCgky4y8mqt7bYEQs/KCTWSPsWcUA2EEnqez4L+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414529;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Sp5SQZtvw1MZs2wg1KvomuYvQAGX69W7/09l6t+uKAA=;
	b=yprNL3pEGEuRNLBVJt5uY04t19GxE9LX0vF5UHG8bZQ7jaxpQnFPYJQdq7VGLGdFU02Y
	 RXJJCJvYgRVDm3UDUYj5dtLU23smljrh20JHLgMIopmi0OnTVDJSWL0SfVEadL8UAUdBe
	 pJ+EzueWjI6/q04aGY+3YcVw70dUILle2EBGYhCeOVqR3XtuCFaiufQ2YeQUpDlLxSx63
	 FlUrzd+Obc1/g5kNYdPDBWjsqhZOEa2fNjhKpwGbDC8+qyyHaS6JJENg+QbRno6CNTm3O
	 ZvExm2Tz1iHAZBvmCRtMdvqNV67AOKQMcrv9mCZcMCjOmrC0l3ZRB6aJ71r4gKTFMjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pYRcbdy9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+FxvoP72;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F007D606A322;
	Fri,  4 Dec 2026 20:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F007D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pYRcbdy9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+FxvoP72
Date: Fri, 04 Dec 2026 20:02:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796414527;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sp5SQZtvw1MZs2wg1KvomuYvQAGX69W7/09l6t+uKAA=;
	b=pYRcbdy9KwZrxMhloJD6xtiL+ylGkRamEsKLLv0rV8CYwFTdhwG1B2SwUngnAZIfEvsso2
	2CbNtKCGpiIErLWKtlc3oPTqBThyVF7TE3R7pMDoyR6mpTEGcIIWzHMTpDbvFhietadCbF
	GHdsb4Ih/eweysfdebdWFu0vW+w0+DPPb6NL7tpi1qVGxK3zUqVgACRroeY0pnHP/ntx+Z
	Y8desLe67FfPnFwkP8NN1BxdvYjTlUzWADfkM5ehpp+iQKuXWMjvRSzq3q5p+nVoUzfbAF
	q333+dpbJnmdGE6dwzaofr1XksWP7BvnkJ2fLA6O7CzwCd2qLQr3VRQbgtrlOw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796414527;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sp5SQZtvw1MZs2wg1KvomuYvQAGX69W7/09l6t+uKAA=;
	b=+FxvoP721QYZI/Rp4GnfrbUfr/bja/6XcB+s4MwkKlL/lUFf/UzXTy1rXurYGNjeOBVXkh
	EFe20WGOTpNYnlAQ==
From: "tip-bot2 for Vladimir Murzin" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Rename gicv5_hwirq_init() to
 gicv5_hwirq_set_priority()
Cc: Vladimir Murzin <vladimir.murzin@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Marc Zyngier <maz@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203134319.126071-1-vladimir.murzin@arm.com>
References: <20261203134319.126071-1-vladimir.murzin@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641452496.2082270.16396468605307563832.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     645e24b8905ef7548201ab8262def82a3434d466
Gitweb:        https://git.kernel.org/tip/645e24b8905ef7548201ab8262def82a343=
4d466
Author:        Vladimir Murzin <vladimir.murzin@arm.com>
AuthorDate:    Thu, 03 Dec 2026 13:43:19=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 20:48:55 +01:00

irqchip/gic-v5: Rename gicv5_hwirq_init() to gicv5_hwirq_set_priority()

Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
priority. Rename it to reflect its actual functionality.

Once here add compile time check to prevent accidental misuse.

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: Marc Zyngier <maz@kernel.org>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Link: https://patch.msgid.link/20261203134319.126071-1-vladimir.murzin@arm.com
---
 drivers/irqchip/irq-gic-v5.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index 8c0303a..f51e94f 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -85,16 +85,17 @@ static void gicv5_ppi_priority_init(void)
 	isb();
 }
=20
-static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_ty=
pe)
+static __always_inline void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, =
u8 priority, u8 hwirq_type)
 {
 	u64 cdpri;
=20
-	if (hwirq_type =3D=3D GICV5_HWIRQ_TYPE_LPI || hwirq_type =3D=3D GICV5_HWIRQ=
_TYPE_SPI) {
-		cdpri =3D FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
-		gic_insn(cdpri, CDPRI);
-	}
+	BUILD_BUG_ON(hwirq_type !=3D GICV5_HWIRQ_TYPE_LPI && hwirq_type !=3D GICV5_=
HWIRQ_TYPE_SPI);
+
+	cdpri =3D FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
+
+	gic_insn(cdpri, CDPRI);
 }
=20
 static void gicv5_ppi_irq_mask(struct irq_data *d)
@@ -733,7 +734,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *=
domain, unsigned int vi
 	irq_set_probe(virq);
 	irqd_set_single_target(irqd);
=20
-	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
+	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
=20
 	return 0;
 }
@@ -824,7 +825,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *=
domain, unsigned int vi
 				    NULL, handle_fasteoi_irq, NULL, NULL);
 		irqd_set_single_target(irqd);
=20
-		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
+		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
 		gicv5_lpi_config_reset(irqd);
 	}
=20
