Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115839;
	b=ySIWskaiPKQWmBFUBITOPQJ4ob8fRP6crSJ277SLRL6l4pWacEpDHp6Dg1fD35hfctin
	 KMDm7ximYInwisoRrB7g1IZLaHFo5CVhUjluqowikNEn58BEQFqcGbL0mcvIT7xfUl6yB
	 qyZMsf7cKtBu2JNM2f3KHmshn6c29rlo5xKWKgh/mTBAzgIc1zSuh1trv8GmOQ0uGV7HE
	 9fUl2cYAQaVVvZHklydLxW97XTsNlzfndhm76JxXd1OZvQ0Sgb3meScAQRUI1t0DI5BYK
	 9SO20sNYgdEgfgyUiD2kZvkcMeFzocMzhFXdD2mNRaIh5JPQSjksS/j0WnxB+Fp5dGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115839;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=wJczuKWh+ZrWnbq7RZP4nbnEz9+WZPsYZDNnPdR4EQU=;
	b=jmRuTxBiSEN2zz5WkTyjQBpaPqiUq51VfehTcnY3gSHW3H/MzHBfmi+JAwZ29yqFCAK5
	 boTVjJe8p7TTomDxdWF73y1oMr7qjqfDVy0FzA4QJ0GG8adTOt/sodyY85jB+Q/JUJcWN
	 VVs+WPa7SOkbtBosvC+tUE6aGUJnMUY8MXIJ3M/rKON7yz7SRVeRc+dr1Yr8AxdOv6hHn
	 9Q9rGxsCD69uTrlIAQx/3i2Imf+78FcgxwVs7xSUwhqGdk1564uTWy90i6L4/XFfva7cy
	 HWpOl/qkBJ+t42DuWE2jVgIafDAEo1ffya7kWAYpPVkcrC62J94EJb9vj98WEChdtbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="mh5t8qi/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=p5WyZW67;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A688606A31A;
	Tue,  1 Dec 2026 09:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A688606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mh5t8qi/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=p5WyZW67
Date: Tue, 01 Dec 2026 09:03:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796115834;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wJczuKWh+ZrWnbq7RZP4nbnEz9+WZPsYZDNnPdR4EQU=;
	b=mh5t8qi/MxlHRCq/G6PH+WfKYGmFQrE0ofx+CPImg5c9HthtSQuw+6yLYoOjjglVn67CGi
	n9NnEwgtZvRlo87WVnKMKjBDRTKth1RN2Twr5fET1v5X3C+Q9GZTfoO8WtYBVY82BaUD9i
	pEXvPb6L6nsveA+DG+nT93kSoCk200+skmFFIi+GuTmoelQK8erfPzhaJmNbtr0Td8w4KP
	BT7TNCwrhFrVr3liIeEmxuimrIBpkA5Rig0X/e/FvgvdOBKW6BjVmuEOUT488YUPx2mC13
	c5CLbgCwza8+3Ztbz4U+k3zxFYezqYRi0AI8I2I1CfnFafL+VJbStAOlhjsXSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796115834;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wJczuKWh+ZrWnbq7RZP4nbnEz9+WZPsYZDNnPdR4EQU=;
	b=p5WyZW67DoxXk5GjHLpGV40YGYqb2Wnlne/J8RVxZWsEuT5oSsMVz2bKS/PEpPcJrkSnNr
	WVEtzNQrSsm3LyDA==
From: "tip-bot2 for Peng Fan" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] irqchip: Convert chained handlers to guard_chained_irq()
Cc: Peng Fan <peng.fan@nxp.com>, Thomas Gleixner <tglx@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Changhuang Liang <changhuang.liang@starfivetech.com>,
 Linus Walleij <linusw@kernel.org>, "Chen-Yu Tsai" <wens@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
References: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179611583254.1190409.1297256781338835109.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     3af18400d623f812ba1e893500739f6df9c9f302
Gitweb:        https://git.kernel.org/tip/3af18400d623f812ba1e893500739f6df9c=
9f302
Author:        Peng Fan <peng.fan@nxp.com>
AuthorDate:    Sat, 14 Nov 2026 23:06:15 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 10:00:17 +01:00

irqchip: Convert chained handlers to guard_chained_irq()

Use the scope-based guard_chained_irq() helper in all chained handlers
under drivers/irqchip/ so that chained_irq_exit() is always invoked when
the handler returns. Handlers that duplicated the exit call on an error
path or jumped to a common exit label simply return now and rely on the
guard.

No functional changes.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Reviewed-by: Herve Codina <herve.codina@bootlin.com> # irq-lan966x-oic.c
Reviewed-by: Changhuang Liang <changhuang.liang@starfivetech.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Chen-Yu Tsai <wens@kernel.org> # sunxi-nmi
Link: https://patch.msgid.link/20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb=
@nxp.com
---
 drivers/irqchip/exynos-combiner.c          | 7 ++-----
 drivers/irqchip/irq-aclint-sswi.c          | 4 +---
 drivers/irqchip/irq-armada-370-xp.c        | 4 +---
 drivers/irqchip/irq-aspeed-i2c-ic.c        | 4 +---
 drivers/irqchip/irq-aspeed-scu-ic.c        | 8 ++------
 drivers/irqchip/irq-ast2700-intc1.c        | 4 +---
 drivers/irqchip/irq-ath79-misc.c           | 5 +----
 drivers/irqchip/irq-bcm2836.c              | 4 +---
 drivers/irqchip/irq-bcm6345-l1.c           | 4 +---
 drivers/irqchip/irq-bcm7038-l1.c           | 4 +---
 drivers/irqchip/irq-bcm7120-l2.c           | 4 +---
 drivers/irqchip/irq-brcmstb-l2.c           | 4 +---
 drivers/irqchip/irq-dw-apb-ictl.c          | 4 +---
 drivers/irqchip/irq-econet-en751221.c      | 4 +---
 drivers/irqchip/irq-gic.c                  | 6 ++----
 drivers/irqchip/irq-goldfish-pic.c         | 4 +---
 drivers/irqchip/irq-idt3243x.c             | 4 +---
 drivers/irqchip/irq-imx-intmux.c           | 4 +---
 drivers/irqchip/irq-imx-irqsteer.c         | 7 ++-----
 drivers/irqchip/irq-imx-mu-msi.c           | 3 +--
 drivers/irqchip/irq-ingenic-tcu.c          | 4 +---
 drivers/irqchip/irq-lan966x-oic.c          | 3 +--
 drivers/irqchip/irq-loongarch-avec.c       | 4 +---
 drivers/irqchip/irq-loongson-eiointc.c     | 4 +---
 drivers/irqchip/irq-loongson-htpic.c       | 3 +--
 drivers/irqchip/irq-loongson-htvec.c       | 4 +---
 drivers/irqchip/irq-loongson-liointc.c     | 4 +---
 drivers/irqchip/irq-loongson-pch-lpc.c     | 3 +--
 drivers/irqchip/irq-lpc32xx.c              | 4 +---
 drivers/irqchip/irq-ls-scfg-msi.c          | 4 +---
 drivers/irqchip/irq-ls1x.c                 | 4 +---
 drivers/irqchip/irq-mmp.c                  | 7 ++-----
 drivers/irqchip/irq-mscc-ocelot.c          | 4 +---
 drivers/irqchip/irq-mvebu-pic.c            | 4 +---
 drivers/irqchip/irq-mvebu-sei.c            | 4 +---
 drivers/irqchip/irq-pruss-intc.c           | 4 +---
 drivers/irqchip/irq-realtek-rtl.c          | 7 ++-----
 drivers/irqchip/irq-riscv-aplic-direct.c   | 4 +---
 drivers/irqchip/irq-riscv-imsic-early.c    | 4 +---
 drivers/irqchip/irq-sifive-plic.c          | 8 ++------
 drivers/irqchip/irq-sp7021-intc.c          | 4 +---
 drivers/irqchip/irq-starfive-jhb100-intc.c | 4 +---
 drivers/irqchip/irq-stm32-exti.c           | 4 +---
 drivers/irqchip/irq-sunxi-nmi.c            | 3 +--
 drivers/irqchip/irq-ti-sci-inta.c          | 4 +---
 drivers/irqchip/irq-ts4800.c               | 7 ++-----
 drivers/irqchip/irq-versatile-fpga.c       | 7 ++-----
 drivers/irqchip/irq-vic.c                  | 4 +---
 drivers/irqchip/irq-vt8500.c               | 3 +--
 drivers/irqchip/irq-xilinx-intc.c          | 3 +--
 drivers/irqchip/irq-xilinx-smmu-csr.c      | 4 +---
 drivers/irqchip/qcom-irq-combiner.c        | 4 +---
 52 files changed, 61 insertions(+), 169 deletions(-)

diff --git a/drivers/irqchip/exynos-combiner.c b/drivers/irqchip/exynos-combi=
ner.c
index d9d408c..9927116 100644
--- a/drivers/irqchip/exynos-combiner.c
+++ b/drivers/irqchip/exynos-combiner.c
@@ -68,21 +68,18 @@ static void combiner_handle_cascade_irq(struct irq_desc *=
desc)
 	unsigned long status;
 	int ret;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D readl_relaxed(chip_data->base + COMBINER_INT_STATUS);
 	status &=3D chip_data->irq_mask;
=20
 	if (status =3D=3D 0)
-		goto out;
+		return;
=20
 	combiner_irq =3D chip_data->hwirq_offset + __ffs(status);
 	ret =3D generic_handle_domain_irq(combiner_irq_domain, combiner_irq);
 	if (unlikely(ret))
 		handle_bad_irq(desc);
-
- out:
-	chained_irq_exit(chip, desc);
 }
=20
 #ifdef CONFIG_SMP
diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-s=
swi.c
index 34572db..db3d1c6 100644
--- a/drivers/irqchip/irq-aclint-sswi.c
+++ b/drivers/irqchip/irq-aclint-sswi.c
@@ -33,14 +33,12 @@ static void aclint_sswi_ipi_handle(struct irq_desc *desc)
 {
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	csr_clear(CSR_IP, IE_SIE);
 	aclint_sswi_ipi_clear();
=20
 	ipi_mux_process();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int aclint_sswi_starting_cpu(unsigned int cpu)
diff --git a/drivers/irqchip/irq-armada-370-xp.c b/drivers/irqchip/irq-armada=
-370-xp.c
index 1ba82ac..c643ce1 100644
--- a/drivers/irqchip/irq-armada-370-xp.c
+++ b/drivers/irqchip/irq-armada-370-xp.c
@@ -675,7 +675,7 @@ static void mpic_handle_cascade_irq(struct irq_desc *desc)
 	u32 irqsrc, cpuid;
 	irq_hw_number_t i;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	cause =3D readl_relaxed(mpic->per_cpu + MPIC_PPI_CAUSE);
 	cpuid =3D cpu_logical_map(smp_processor_id());
@@ -696,8 +696,6 @@ static void mpic_handle_cascade_irq(struct irq_desc *desc)
=20
 		generic_handle_domain_irq(mpic->domain, i);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void __exception_irq_entry mpic_handle_irq(struct pt_regs *regs)
diff --git a/drivers/irqchip/irq-aspeed-i2c-ic.c b/drivers/irqchip/irq-aspeed=
-i2c-ic.c
index 7996fd5..0598d35 100644
--- a/drivers/irqchip/irq-aspeed-i2c-ic.c
+++ b/drivers/irqchip/irq-aspeed-i2c-ic.c
@@ -35,12 +35,10 @@ static void aspeed_i2c_ic_irq_handler(struct irq_desc *de=
sc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned long bit, status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	status =3D readl(i2c_ic->base);
 	for_each_set_bit(bit, &status, ASPEED_I2C_IC_NUM_BUS)
 		generic_handle_domain_irq(i2c_ic->irq_domain, bit);
-
-	chained_irq_exit(chip, desc);
 }
=20
 /*
diff --git a/drivers/irqchip/irq-aspeed-scu-ic.c b/drivers/irqchip/irq-aspeed=
-scu-ic.c
index 097cf45..44b51f1 100644
--- a/drivers/irqchip/irq-aspeed-scu-ic.c
+++ b/drivers/irqchip/irq-aspeed-scu-ic.c
@@ -70,7 +70,7 @@ static void aspeed_scu_ic_irq_handler_combined(struct irq_d=
esc *desc)
 	unsigned long bit, enabled, max, status;
 	unsigned int sts, mask;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	mask =3D scu_ic->irq_enable << ASPEED_SCU_IC_STATUS_SHIFT;
 	/*
@@ -95,8 +95,6 @@ static void aspeed_scu_ic_irq_handler_combined(struct irq_d=
esc *desc)
 		writel((readl(scu_ic->base) & ~mask) | BIT(bit + ASPEED_SCU_IC_STATUS_SHIF=
T),
 		       scu_ic->base);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aspeed_scu_ic_irq_handler_split(struct irq_desc *desc)
@@ -106,7 +104,7 @@ static void aspeed_scu_ic_irq_handler_split(struct irq_de=
sc *desc)
 	unsigned long bit, enabled, max, status;
 	unsigned int sts;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	sts =3D readl(scu_ic->base + scu_ic->isr);
 	enabled =3D sts & scu_ic->irq_enable;
@@ -121,8 +119,6 @@ static void aspeed_scu_ic_irq_handler_split(struct irq_de=
sc *desc)
 		/* Clear interrupt */
 		writel(BIT(bit), scu_ic->base + scu_ic->isr);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aspeed_scu_ic_irq_mask_combined(struct irq_data *data)
diff --git a/drivers/irqchip/irq-ast2700-intc1.c b/drivers/irqchip/irq-ast270=
0-intc1.c
index df6acba..f27ca46 100644
--- a/drivers/irqchip/irq-ast2700-intc1.c
+++ b/drivers/irqchip/irq-ast2700-intc1.c
@@ -54,7 +54,7 @@ static void aspeed_intc1_irq_handler(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned long bit, status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (int bank =3D 0; bank < INTC1_BANK_NUM; bank++) {
 		status =3D readl(intc1->base + INTC1_ISR + (INTC1_BANK_SIZE * bank));
@@ -66,8 +66,6 @@ static void aspeed_intc1_irq_handler(struct irq_desc *desc)
 			writel(BIT(bit), intc1->base + INTC1_ISR + (INTC1_BANK_SIZE * bank));
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aspeed_intc1_irq_mask(struct irq_data *data)
diff --git a/drivers/irqchip/irq-ath79-misc.c b/drivers/irqchip/irq-ath79-mis=
c.c
index 258b8e9..dac0c69 100644
--- a/drivers/irqchip/irq-ath79-misc.c
+++ b/drivers/irqchip/irq-ath79-misc.c
@@ -38,14 +38,13 @@ static void ath79_misc_irq_handler(struct irq_desc *desc)
 	void __iomem *base =3D domain->host_data;
 	u32 pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending =3D __raw_readl(base + AR71XX_RESET_REG_MISC_INT_STATUS) &
 		  __raw_readl(base + AR71XX_RESET_REG_MISC_INT_ENABLE);
=20
 	if (!pending) {
 		spurious_interrupt();
-		chained_irq_exit(chip, desc);
 		return;
 	}
=20
@@ -55,8 +54,6 @@ static void ath79_misc_irq_handler(struct irq_desc *desc)
 		generic_handle_domain_irq(domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void ar71xx_misc_irq_unmask(struct irq_data *d)
diff --git a/drivers/irqchip/irq-bcm2836.c b/drivers/irqchip/irq-bcm2836.c
index fafd1f7..2837ce0 100644
--- a/drivers/irqchip/irq-bcm2836.c
+++ b/drivers/irqchip/irq-bcm2836.c
@@ -159,15 +159,13 @@ static void bcm2836_arm_irqchip_handle_ipi(struct irq_d=
esc *desc)
 	int cpu =3D smp_processor_id();
 	u32 mbox_val;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	mbox_val =3D readl_relaxed(intc.base + LOCAL_MAILBOX0_CLR0 + 16 * cpu);
 	if (mbox_val) {
 		int hwirq =3D ffs(mbox_val) - 1;
 		generic_handle_domain_irq(ipi_domain, hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void bcm2836_arm_irqchip_ipi_ack(struct irq_data *d)
diff --git a/drivers/irqchip/irq-bcm6345-l1.c b/drivers/irqchip/irq-bcm6345-l=
1.c
index d446d81..e9a337c 100644
--- a/drivers/irqchip/irq-bcm6345-l1.c
+++ b/drivers/irqchip/irq-bcm6345-l1.c
@@ -120,7 +120,7 @@ static void bcm6345_l1_irq_handle(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned int idx;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < intc->n_words; idx++) {
 		int base =3D idx * IRQS_PER_WORD;
@@ -135,8 +135,6 @@ static void bcm6345_l1_irq_handle(struct irq_desc *desc)
 				spurious_interrupt();
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static inline void __bcm6345_l1_unmask(struct irq_data *d)
diff --git a/drivers/irqchip/irq-bcm7038-l1.c b/drivers/irqchip/irq-bcm7038-l=
1.c
index 54a8557..3b24a25 100644
--- a/drivers/irqchip/irq-bcm7038-l1.c
+++ b/drivers/irqchip/irq-bcm7038-l1.c
@@ -123,7 +123,7 @@ static void bcm7038_l1_irq_handle(struct irq_desc *desc)
 	cpu =3D intc->cpus[0];
 #endif
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < intc->n_words; idx++) {
 		int base =3D idx * IRQS_PER_WORD;
@@ -138,8 +138,6 @@ static void bcm7038_l1_irq_handle(struct irq_desc *desc)
 		for_each_set_bit(hwirq, &pending, IRQS_PER_WORD)
 			generic_handle_domain_irq(intc->domain, base + hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void __bcm7038_l1_unmask(struct irq_data *d, unsigned int cpu_idx)
diff --git a/drivers/irqchip/irq-bcm7120-l2.c b/drivers/irqchip/irq-bcm7120-l=
2.c
index a98f0ee..3428b5f 100644
--- a/drivers/irqchip/irq-bcm7120-l2.c
+++ b/drivers/irqchip/irq-bcm7120-l2.c
@@ -59,7 +59,7 @@ static void bcm7120_l2_intc_irq_handle(struct irq_desc *des=
c)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	unsigned int idx;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < b->n_words; idx++) {
 		int base =3D idx * IRQS_PER_WORD;
@@ -76,8 +76,6 @@ static void bcm7120_l2_intc_irq_handle(struct irq_desc *des=
c)
 		for_each_set_bit(hwirq, &pending, IRQS_PER_WORD)
 			generic_handle_domain_irq(b->domain, base + hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void bcm7120_l2_intc_suspend(struct irq_chip_generic *gc)
diff --git a/drivers/irqchip/irq-brcmstb-l2.c b/drivers/irqchip/irq-brcmstb-l=
2.c
index d336ac8..cb53653 100644
--- a/drivers/irqchip/irq-brcmstb-l2.c
+++ b/drivers/irqchip/irq-brcmstb-l2.c
@@ -68,7 +68,7 @@ static void brcmstb_l2_intc_irq_handle(struct irq_desc *des=
c)
 	unsigned int irq;
 	u32 status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D irq_reg_readl(b->gc, b->status_offset) &
 		~(irq_reg_readl(b->gc, b->mask_offset));
@@ -88,8 +88,6 @@ static void brcmstb_l2_intc_irq_handle(struct irq_desc *des=
c)
 out:
 	/* Don't ack parent before all device writes are done */
 	wmb();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void __brcmstb_l2_intc_suspend(struct irq_data *d, bool save)
diff --git a/drivers/irqchip/irq-dw-apb-ictl.c b/drivers/irqchip/irq-dw-apb-i=
ctl.c
index 4240a0d..b3673bc 100644
--- a/drivers/irqchip/irq-dw-apb-ictl.c
+++ b/drivers/irqchip/irq-dw-apb-ictl.c
@@ -54,7 +54,7 @@ static void dw_apb_ictl_handle_irq_cascaded(struct irq_desc=
 *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	int n;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (n =3D 0; n < d->revmap_size; n +=3D 32) {
 		struct irq_chip_generic *gc =3D irq_get_domain_generic_chip(d, n);
@@ -67,8 +67,6 @@ static void dw_apb_ictl_handle_irq_cascaded(struct irq_desc=
 *desc)
 			stat &=3D ~BIT(hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int dw_apb_ictl_irq_domain_alloc(struct irq_domain *domain, unsigned =
int virq,
diff --git a/drivers/irqchip/irq-econet-en751221.c b/drivers/irqchip/irq-econ=
et-en751221.c
index 2ca5d90..3372676 100644
--- a/drivers/irqchip/irq-econet-en751221.c
+++ b/drivers/irqchip/irq-econet-en751221.c
@@ -140,7 +140,7 @@ static void econet_intc_from_parent(struct irq_desc *desc)
 	struct irq_domain *domain;
 	u32 pending0, pending1;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending0 =3D ioread32(econet_intc.membase + REG_PENDING0);
 	pending1 =3D ioread32(econet_intc.membase + REG_PENDING1);
@@ -152,8 +152,6 @@ static void econet_intc_from_parent(struct irq_desc *desc)
 		econet_intc_handle_pending(domain, pending0, 0);
 		econet_intc_handle_pending(domain, pending1, 32);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 /*
diff --git a/drivers/irqchip/irq-gic.c b/drivers/irqchip/irq-gic.c
index a5ca04e..97d3984 100644
--- a/drivers/irqchip/irq-gic.c
+++ b/drivers/irqchip/irq-gic.c
@@ -379,20 +379,18 @@ static void gic_handle_cascade_irq(struct irq_desc *des=
c)
 	unsigned long status;
 	int ret;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D readl_relaxed(gic_data_cpu_base(chip_data) + GIC_CPU_INTACK);
=20
 	gic_irq =3D (status & GICC_IAR_INT_ID_MASK);
 	if (gic_irq =3D=3D GICC_INT_SPURIOUS)
-		goto out;
+		return;
=20
 	isb();
 	ret =3D generic_handle_domain_irq(chip_data->domain, gic_irq);
 	if (unlikely(ret))
 		handle_bad_irq(desc);
- out:
-	chained_irq_exit(chip, desc);
 }
=20
 static void gic_irq_print_chip(struct irq_data *d, struct seq_file *p)
diff --git a/drivers/irqchip/irq-goldfish-pic.c b/drivers/irqchip/irq-goldfis=
h-pic.c
index d458cf8..6aa4acd 100644
--- a/drivers/irqchip/irq-goldfish-pic.c
+++ b/drivers/irqchip/irq-goldfish-pic.c
@@ -36,7 +36,7 @@ static void goldfish_pic_cascade(struct irq_desc *desc)
 	struct irq_chip *host_chip =3D irq_desc_get_chip(desc);
 	u32 pending, hwirq;
=20
-	chained_irq_enter(host_chip, desc);
+	guard_chained_irq(host_chip, desc);
=20
 	pending =3D readl(gfpic->base + GFPIC_REG_IRQ_PENDING);
 	while (pending) {
@@ -44,8 +44,6 @@ static void goldfish_pic_cascade(struct irq_desc *desc)
 		generic_handle_domain_irq(gfpic->irq_domain, hwirq);
 		pending &=3D ~(1 << hwirq);
 	}
-
-	chained_irq_exit(host_chip, desc);
 }
=20
 static const struct irq_domain_ops goldfish_irq_domain_ops =3D {
diff --git a/drivers/irqchip/irq-idt3243x.c b/drivers/irqchip/irq-idt3243x.c
index 8b150c7..6af1ddf 100644
--- a/drivers/irqchip/irq-idt3243x.c
+++ b/drivers/irqchip/irq-idt3243x.c
@@ -30,7 +30,7 @@ static void idt_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *host_chip =3D irq_desc_get_chip(desc);
 	u32 pending, hwirq;
=20
-	chained_irq_enter(host_chip, desc);
+	guard_chained_irq(host_chip, desc);
=20
 	pending =3D irq_reg_readl(idtpic->gc, IDT_PIC_IRQ_PEND);
 	pending &=3D ~idtpic->gc->mask_cache;
@@ -39,8 +39,6 @@ static void idt_irq_dispatch(struct irq_desc *desc)
 		generic_handle_domain_irq(idtpic->irq_domain, hwirq);
 		pending &=3D ~(1 << hwirq);
 	}
-
-	chained_irq_exit(host_chip, desc);
 }
=20
 static int idt_pic_init(struct device_node *of_node, struct device_node *par=
ent)
diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmu=
x.c
index de2a8f9..a363ddd 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -187,15 +187,13 @@ static void imx_intmux_irq_handler(struct irq_desc *des=
c)
 	unsigned long irqstat;
 	int pos;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	/* read the interrupt source pending status of this channel */
 	irqstat =3D readl_relaxed(data->regs + CHANIPR(idx));
=20
 	for_each_set_bit(pos, &irqstat, 32)
 		generic_handle_domain_irq(irqchip_data->domain, pos);
-
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 static int imx_intmux_probe(struct platform_device *pdev)
diff --git a/drivers/irqchip/irq-imx-irqsteer.c b/drivers/irqchip/irq-imx-irq=
steer.c
index e5a579c..d005edf 100644
--- a/drivers/irqchip/irq-imx-irqsteer.c
+++ b/drivers/irqchip/irq-imx-irqsteer.c
@@ -148,14 +148,14 @@ static void imx_irqsteer_irq_handler(struct irq_desc *d=
esc)
 	int hwirq;
 	int irq, i;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	irq =3D irq_desc_get_irq(desc);
 	hwirq =3D imx_irqsteer_get_hwirq_base(data, irq);
 	if (hwirq < 0) {
 		pr_warn("%s: unable to get hwirq base for irq %d\n",
 			__func__, irq);
-		goto out;
+		return;
 	}
=20
 	for (i =3D 0; i < 2; i++, hwirq +=3D 32) {
@@ -172,9 +172,6 @@ static void imx_irqsteer_irq_handler(struct irq_desc *des=
c)
 		for_each_set_bit(pos, &irqmap, 32)
 			generic_handle_domain_irq(data->domain, pos + hwirq);
 	}
-
-out:
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 static int imx_irqsteer_probe(struct platform_device *pdev)
diff --git a/drivers/irqchip/irq-imx-mu-msi.c b/drivers/irqchip/irq-imx-mu-ms=
i.c
index c598f2f..54e8d15 100644
--- a/drivers/irqchip/irq-imx-mu-msi.c
+++ b/drivers/irqchip/irq-imx-mu-msi.c
@@ -197,12 +197,11 @@ static void imx_mu_msi_irq_handler(struct irq_desc *des=
c)
=20
 	status =3D imx_mu_read(msi_data, msi_data->cfg->xSR[IMX_MU_RSR]);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	for (i =3D 0; i < IMX_MU_CHANS; i++) {
 		if (status & IMX_MU_xSR_RFn(msi_data, i))
 			generic_handle_domain_irq(msi_data->msi_domain, i);
 	}
-	chained_irq_exit(chip, desc);
 }
=20
 #define IMX_MU_MSI_FLAGS_REQUIRED	(MSI_FLAG_USE_DEF_DOM_OPS |	\
diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-=
tcu.c
index eebfdf1..0cd0c74 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -34,15 +34,13 @@ static void ingenic_tcu_intc_cascade(struct irq_desc *des=
c)
 	regmap_read(map, TCU_REG_TFR, &irq_reg);
 	regmap_read(map, TCU_REG_TMR, &irq_mask);
=20
-	chained_irq_enter(irq_chip, desc);
+	guard_chained_irq(irq_chip, desc);
=20
 	irq_reg &=3D ~irq_mask;
 	bits =3D irq_reg;
=20
 	for_each_set_bit(i, &bits, 32)
 		generic_handle_domain_irq(domain, i);
-
-	chained_irq_exit(irq_chip, desc);
 }
=20
 static void ingenic_tcu_gc_unmask_enable_reg(struct irq_data *d)
diff --git a/drivers/irqchip/irq-lan966x-oic.c b/drivers/irqchip/irq-lan966x-=
oic.c
index 5122f3f..81fa81f 100644
--- a/drivers/irqchip/irq-lan966x-oic.c
+++ b/drivers/irqchip/irq-lan966x-oic.c
@@ -131,11 +131,10 @@ static void lan966x_oic_irq_handler(struct irq_desc *de=
sc)
 	struct irq_domain *d =3D irq_desc_get_handler_data(desc);
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	lan966x_oic_irq_handler_domain(d, 0);
 	lan966x_oic_irq_handler_domain(d, 32);
 	lan966x_oic_irq_handler_domain(d, 64);
-	chained_irq_exit(chip, desc);
 }
=20
 static struct lan966x_oic_chip_regs lan966x_oic_chip_regs[3] =3D {
diff --git a/drivers/irqchip/irq-loongarch-avec.c b/drivers/irqchip/irq-loong=
arch-avec.c
index 53d7d23..8c7316f 100644
--- a/drivers/irqchip/irq-loongarch-avec.c
+++ b/drivers/irqchip/irq-loongarch-avec.c
@@ -224,7 +224,7 @@ static void avecintc_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct irq_desc *d;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (true) {
 		unsigned long vector =3D csr_read(LOONGARCH_CSR_IRR);
@@ -241,8 +241,6 @@ static void avecintc_irq_dispatch(struct irq_desc *desc)
 			pr_warn("Unexpected IRQ occurs on CPU#%d [vector %ld]\n", smp_processor_i=
d(), vector);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int avecintc_alloc_vector(struct irq_data *irqd, struct avecintc_data=
 *adata)
diff --git a/drivers/irqchip/irq-loongson-eiointc.c b/drivers/irqchip/irq-loo=
ngson-eiointc.c
index ba6e848..93f5aba 100644
--- a/drivers/irqchip/irq-loongson-eiointc.c
+++ b/drivers/irqchip/irq-loongson-eiointc.c
@@ -313,7 +313,7 @@ static void eiointc_irq_dispatch(struct irq_desc *desc)
 	bool handled =3D false;
 	int i;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	/*
 	 * If EIOINTC_ROUTE_MULT_IP is set, every 64 interrupt vectors in
@@ -343,8 +343,6 @@ static void eiointc_irq_dispatch(struct irq_desc *desc)
=20
 	if (!handled)
 		spurious_interrupt();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void eiointc_ack_irq(struct irq_data *d)
diff --git a/drivers/irqchip/irq-loongson-htpic.c b/drivers/irqchip/irq-loong=
son-htpic.c
index 2d78112..896fa1d 100644
--- a/drivers/irqchip/irq-loongson-htpic.c
+++ b/drivers/irqchip/irq-loongson-htpic.c
@@ -32,7 +32,7 @@ static void htpic_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	uint32_t pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	pending =3D readl(priv->base);
 	/* Ack all IRQs at once, otherwise IRQ flood might happen */
 	writel(pending, priv->base);
@@ -51,7 +51,6 @@ static void htpic_irq_dispatch(struct irq_desc *desc)
 		generic_handle_domain_irq(priv->domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-	chained_irq_exit(chip, desc);
 }
=20
 static void htpic_reg_init(void)
diff --git a/drivers/irqchip/irq-loongson-htvec.c b/drivers/irqchip/irq-loong=
son-htvec.c
index 75e40ba..9c23ab2 100644
--- a/drivers/irqchip/irq-loongson-htvec.c
+++ b/drivers/irqchip/irq-loongson-htvec.c
@@ -44,7 +44,7 @@ static void htvec_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct htvec *priv =3D irq_desc_get_handler_data(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (i =3D 0; i < priv->num_parents; i++) {
 		pending =3D readl(priv->base + 4 * i);
@@ -60,8 +60,6 @@ static void htvec_irq_dispatch(struct irq_desc *desc)
=20
 	if (!handled)
 		spurious_interrupt();
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void htvec_ack_irq(struct irq_data *d)
diff --git a/drivers/irqchip/irq-loongson-liointc.c b/drivers/irqchip/irq-loo=
ngson-liointc.c
index cf44a33..a8eac6d 100644
--- a/drivers/irqchip/irq-loongson-liointc.c
+++ b/drivers/irqchip/irq-loongson-liointc.c
@@ -76,7 +76,7 @@ static void liointc_chained_handle_irq(struct irq_desc *des=
c)
 	int core =3D liointc_core_id % LIOINTC_NUM_CORES;
 	u32 pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending =3D readl(handler->priv->core_isr[core]);
=20
@@ -96,8 +96,6 @@ static void liointc_chained_handle_irq(struct irq_desc *des=
c)
 		generic_handle_domain_irq(gc->domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void liointc_set_bit(struct irq_chip_generic *gc,
diff --git a/drivers/irqchip/irq-loongson-pch-lpc.c b/drivers/irqchip/irq-loo=
ngson-pch-lpc.c
index 7117ca6..9bcd106 100644
--- a/drivers/irqchip/irq-loongson-pch-lpc.c
+++ b/drivers/irqchip/irq-loongson-pch-lpc.c
@@ -110,7 +110,7 @@ static void lpc_irq_dispatch(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct pch_lpc *priv =3D irq_desc_get_handler_data(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	pending =3D readl(priv->base + LPC_INT_ENA);
 	pending &=3D readl(priv->base + LPC_INT_STS);
@@ -123,7 +123,6 @@ static void lpc_irq_dispatch(struct irq_desc *desc)
 		generic_handle_domain_irq(priv->lpc_domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-	chained_irq_exit(chip, desc);
 }
=20
 static int pch_lpc_map(struct irq_domain *d, unsigned int irq,
diff --git a/drivers/irqchip/irq-lpc32xx.c b/drivers/irqchip/irq-lpc32xx.c
index 6ff93df..52e790a 100644
--- a/drivers/irqchip/irq-lpc32xx.c
+++ b/drivers/irqchip/irq-lpc32xx.c
@@ -155,15 +155,13 @@ static void lpc32xx_sic_handler(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 hwirq =3D lpc32xx_ic_read(ic, LPC32XX_INTC_STAT), irq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (hwirq) {
 		irq =3D __ffs(hwirq);
 		hwirq &=3D ~BIT(irq);
 		generic_handle_domain_irq(ic->domain, irq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int lpc32xx_irq_domain_map(struct irq_domain *id, unsigned int virq,
diff --git a/drivers/irqchip/irq-ls-scfg-msi.c b/drivers/irqchip/irq-ls-scfg-=
msi.c
index 4910f36..0692f6c 100644
--- a/drivers/irqchip/irq-ls-scfg-msi.c
+++ b/drivers/irqchip/irq-ls-scfg-msi.c
@@ -198,7 +198,7 @@ static void ls_scfg_msi_irq_handler(struct irq_desc *desc)
 	unsigned long val;
 	int pos, size, hwirq;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	val =3D ioread32be(msir->reg);
=20
@@ -210,8 +210,6 @@ static void ls_scfg_msi_irq_handler(struct irq_desc *desc)
 			msir->srs;
 		generic_handle_domain_irq(msi_data->parent, hwirq);
 	}
-
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 static int ls_scfg_msi_domains_init(struct ls_scfg_msi *msi_data)
diff --git a/drivers/irqchip/irq-ls1x.c b/drivers/irqchip/irq-ls1x.c
index 208f9d4..9c3a894 100644
--- a/drivers/irqchip/irq-ls1x.c
+++ b/drivers/irqchip/irq-ls1x.c
@@ -40,7 +40,7 @@ static void ls1x_chained_handle_irq(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 pending;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	pending =3D readl(priv->intc_base + LS_REG_INTC_STATUS) &
 			readl(priv->intc_base + LS_REG_INTC_EN);
=20
@@ -53,8 +53,6 @@ static void ls1x_chained_handle_irq(struct irq_desc *desc)
 		generic_handle_domain_irq(priv->domain, bit);
 		pending &=3D ~BIT(bit);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void ls_intc_set_bit(struct irq_chip_generic *gc,
diff --git a/drivers/irqchip/irq-mmp.c b/drivers/irqchip/irq-mmp.c
index 8e210cb..9fe0085 100644
--- a/drivers/irqchip/irq-mmp.c
+++ b/drivers/irqchip/irq-mmp.c
@@ -152,7 +152,7 @@ static void icu_mux_irq_demux(struct irq_desc *desc)
 	int i;
 	unsigned long mask, status, n;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (i =3D 1; i < max_icu_nr; i++) {
 		if (irq =3D=3D icu_data[i].cascade_irq) {
@@ -163,7 +163,7 @@ static void icu_mux_irq_demux(struct irq_desc *desc)
 	}
 	if (i >=3D max_icu_nr) {
 		pr_err("Spurious irq %d in MMP INTC\n", irq);
-		goto out;
+		return;
 	}
=20
 	mask =3D readl_relaxed(data->reg_mask);
@@ -175,9 +175,6 @@ static void icu_mux_irq_demux(struct irq_desc *desc)
 			generic_handle_irq(icu_data[i].virq_base + n);
 		}
 	}
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 static int mmp_irq_domain_map(struct irq_domain *d, unsigned int irq,
diff --git a/drivers/irqchip/irq-mscc-ocelot.c b/drivers/irqchip/irq-mscc-oce=
lot.c
index 8cbc191..ced7800 100644
--- a/drivers/irqchip/irq-mscc-ocelot.c
+++ b/drivers/irqchip/irq-mscc-ocelot.c
@@ -107,7 +107,7 @@ static void ocelot_irq_handler(struct irq_desc *desc)
 	struct irq_chip_generic *gc =3D irq_get_domain_generic_chip(d, 0);
 	u32 reg =3D irq_reg_readl(gc, ICPU_CFG_INTR_DST_INTR_IDENT(p, 0));
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (reg) {
 		u32 hwirq =3D __fls(reg);
@@ -115,8 +115,6 @@ static void ocelot_irq_handler(struct irq_desc *desc)
 		generic_handle_domain_irq(d, hwirq);
 		reg &=3D ~(BIT(hwirq));
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int __init vcoreiii_irq_init(struct device_node *node,
diff --git a/drivers/irqchip/irq-mvebu-pic.c b/drivers/irqchip/irq-mvebu-pic.c
index 10b8512..da02b69 100644
--- a/drivers/irqchip/irq-mvebu-pic.c
+++ b/drivers/irqchip/irq-mvebu-pic.c
@@ -107,12 +107,10 @@ static void mvebu_pic_handle_cascade_irq(struct irq_des=
c *desc)
 	unsigned long irqmap, irqn;
=20
 	irqmap =3D readl_relaxed(pic->base + PIC_CAUSE);
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for_each_set_bit(irqn, &irqmap, BITS_PER_LONG)
 		generic_handle_domain_irq(pic->domain, irqn);
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void mvebu_pic_enable_percpu_irq(void *data)
diff --git a/drivers/irqchip/irq-mvebu-sei.c b/drivers/irqchip/irq-mvebu-sei.c
index 5822ea8..ed1b67b 100644
--- a/drivers/irqchip/irq-mvebu-sei.c
+++ b/drivers/irqchip/irq-mvebu-sei.c
@@ -316,7 +316,7 @@ static void mvebu_sei_handle_cascade_irq(struct irq_desc =
*desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 idx;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (idx =3D 0; idx < SEI_IRQ_REG_COUNT; idx++) {
 		unsigned long irqmap;
@@ -333,8 +333,6 @@ static void mvebu_sei_handle_cascade_irq(struct irq_desc =
*desc)
 				dev_warn(sei->dev, "Spurious IRQ detected (hwirq %lu)\n", hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void mvebu_sei_reset(struct mvebu_sei *sei)
diff --git a/drivers/irqchip/irq-pruss-intc.c b/drivers/irqchip/irq-pruss-int=
c.c
index 5a3e9e5..51c66d5 100644
--- a/drivers/irqchip/irq-pruss-intc.c
+++ b/drivers/irqchip/irq-pruss-intc.c
@@ -475,7 +475,7 @@ static void pruss_intc_irq_handler(struct irq_desc *desc)
 	struct pruss_intc *intc =3D host_irq_data->intc;
 	u8 host_irq =3D host_irq_data->host_irq + FIRST_PRU_HOST_INT;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while (true) {
 		u32 hipir;
@@ -496,8 +496,6 @@ static void pruss_intc_irq_handler(struct irq_desc *desc)
 		if (WARN_ON_ONCE(err))
 			pruss_intc_write_reg(intc, PRU_INTC_SICR, hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static const char * const irq_names[MAX_NUM_HOST_IRQS] =3D {
diff --git a/drivers/irqchip/irq-realtek-rtl.c b/drivers/irqchip/irq-realtek-=
rtl.c
index f1ab5a7..556c878 100644
--- a/drivers/irqchip/irq-realtek-rtl.c
+++ b/drivers/irqchip/irq-realtek-rtl.c
@@ -163,20 +163,17 @@ static void realtek_irq_dispatch(struct irq_desc *desc)
 	unsigned long pending;
 	unsigned int hw_irq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	pending =3D readl_be(REG(cpu, RTL_ICTL_GIMR)) &
 		  readl_be(REG(cpu, RTL_ICTL_GISR)) & output->mask;
=20
 	if (unlikely(!pending)) {
 		spurious_interrupt();
-		goto out;
+		return;
 	}
=20
 	for_each_set_bit(hw_irq, &pending, RTL_ICTL_NUM_INPUTS)
 		generic_handle_domain_irq(output->domain, hw_irq);
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 static int __init realtek_setup_parents(struct device_node *node)
diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/irq-r=
iscv-aplic-direct.c
index 5a96502..d7f2d50 100644
--- a/drivers/irqchip/irq-riscv-aplic-direct.c
+++ b/drivers/irqchip/irq-riscv-aplic-direct.c
@@ -143,7 +143,7 @@ static void aplic_direct_handle_irq(struct irq_desc *desc)
 	irq_hw_number_t hw_irq;
 	int irq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hw_irq =3D readl(idc->regs + APLIC_IDC_CLAIMI))) {
 		hw_irq =3D hw_irq >> APLIC_IDC_TOPI_ID_SHIFT;
@@ -156,8 +156,6 @@ static void aplic_direct_handle_irq(struct irq_desc *desc)
 			generic_handle_irq(irq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void aplic_idc_set_delivery(struct aplic_idc *idc, bool en)
diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-ri=
scv-imsic-early.c
index 06726a0..f16c8d4 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -102,7 +102,7 @@ static void imsic_handle_irq(struct irq_desc *desc)
 	 */
 	imsic_local_sync_all(false);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((local_id =3D csr_swap(CSR_TOPEI, 0))) {
 		local_id >>=3D TOPEI_ID_SHIFT;
@@ -120,8 +120,6 @@ static void imsic_handle_irq(struct irq_desc *desc)
=20
 		generic_handle_irq(lpriv->vectors[local_id].irq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void imsic_hw_states_init(void)
diff --git a/drivers/irqchip/irq-sifive-plic.c b/drivers/irqchip/irq-sifive-p=
lic.c
index 55d94c4..85d1755 100644
--- a/drivers/irqchip/irq-sifive-plic.c
+++ b/drivers/irqchip/irq-sifive-plic.c
@@ -388,7 +388,7 @@ static void plic_handle_irq(struct irq_desc *desc)
=20
 	WARN_ON_ONCE(!handler->present);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hwirq =3D readl(claim))) {
 		int err =3D generic_handle_domain_irq(handler->priv->irqdomain,
@@ -398,8 +398,6 @@ static void plic_handle_irq(struct irq_desc *desc)
 					    handler->priv->fwnode, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static u32 cp100_isolate_pending_irq(int nr_irq_groups, struct plic_handler =
*handler)
@@ -480,7 +478,7 @@ static void plic_handle_irq_cp100(struct irq_desc *desc)
=20
 	WARN_ON_ONCE(!handler->present);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hwirq =3D cp100_get_hwirq(handler, claim))) {
 		int err =3D generic_handle_domain_irq(handler->priv->irqdomain, hwirq);
@@ -490,8 +488,6 @@ static void plic_handle_irq_cp100(struct irq_desc *desc)
 					    handler->priv->fwnode, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void plic_set_threshold(struct plic_handler *handler, u32 threshold)
diff --git a/drivers/irqchip/irq-sp7021-intc.c b/drivers/irqchip/irq-sp7021-i=
ntc.c
index 2a6eda9..d6b271c 100644
--- a/drivers/irqchip/irq-sp7021-intc.c
+++ b/drivers/irqchip/irq-sp7021-intc.c
@@ -170,7 +170,7 @@ static void sp_intc_handle_ext_cascaded(struct irq_desc *=
desc)
 	int ext_num =3D (uintptr_t)irq_desc_get_handler_data(desc);
 	int hwirq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	while ((hwirq =3D sp_intc_get_ext_irq(ext_num)) >=3D 0) {
 		if (unlikely(IS_GPIO_INT(hwirq) && TEST_STATE(hwirq, _IS_ACTIVE))) { // WO=
RKAROUND
@@ -180,8 +180,6 @@ static void sp_intc_handle_ext_cascaded(struct irq_desc *=
desc)
 			generic_handle_domain_irq(sp_intc.domain, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static struct irq_chip sp_intc_chip =3D {
diff --git a/drivers/irqchip/irq-starfive-jhb100-intc.c b/drivers/irqchip/irq=
-starfive-jhb100-intc.c
index 838885b..f08247f 100644
--- a/drivers/irqchip/irq-starfive-jhb100-intc.c
+++ b/drivers/irqchip/irq-starfive-jhb100-intc.c
@@ -176,7 +176,7 @@ static void starfive_intc_irq_handler(struct irq_desc *de=
sc)
 	unsigned long value;
 	int hwirq;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (int i =3D 0; i < STARFIVE_INTC_NUM; i++) {
 		value =3D ioread32(irqc->base + STARFIVE_INTC_SRC_INT(i));
@@ -192,8 +192,6 @@ static void starfive_intc_irq_handler(struct irq_desc *de=
sc)
 			__clear_bit(hwirq, &value);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int starfive_intc_probe(struct platform_device *pdev, struct device_n=
ode *parent)
diff --git a/drivers/irqchip/irq-stm32-exti.c b/drivers/irqchip/irq-stm32-ext=
i.c
index 5fdf335..1a1d9fd 100644
--- a/drivers/irqchip/irq-stm32-exti.c
+++ b/drivers/irqchip/irq-stm32-exti.c
@@ -122,7 +122,7 @@ static void stm32_irq_handler(struct irq_desc *desc)
 	unsigned long pending;
 	int n, i, irq_base =3D 0;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (i =3D 0; i < nbanks; i++, irq_base +=3D IRQS_PER_BANK) {
 		gc =3D irq_get_domain_generic_chip(domain, irq_base);
@@ -132,8 +132,6 @@ static void stm32_irq_handler(struct irq_desc *desc)
 				generic_handle_domain_irq(domain, irq_base + n);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int stm32_exti_set_type(struct irq_data *d,
diff --git a/drivers/irqchip/irq-sunxi-nmi.c b/drivers/irqchip/irq-sunxi-nmi.c
index fe32dfd..3a5e81d 100644
--- a/drivers/irqchip/irq-sunxi-nmi.c
+++ b/drivers/irqchip/irq-sunxi-nmi.c
@@ -97,9 +97,8 @@ static void sunxi_sc_nmi_handle_irq(struct irq_desc *desc)
 	struct irq_domain *domain =3D irq_desc_get_handler_data(desc);
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	generic_handle_domain_irq(domain, 0);
-	chained_irq_exit(chip, desc);
 }
=20
 static int sunxi_sc_nmi_set_type(struct irq_data *data, unsigned int flow_ty=
pe)
diff --git a/drivers/irqchip/irq-ti-sci-inta.c b/drivers/irqchip/irq-ti-sci-i=
nta.c
index f1eb2f9..0deda28 100644
--- a/drivers/irqchip/irq-ti-sci-inta.c
+++ b/drivers/irqchip/irq-ti-sci-inta.c
@@ -154,15 +154,13 @@ static void ti_sci_inta_irq_handler(struct irq_desc *de=
sc)
 	domain =3D vint_desc->domain;
 	inta =3D domain->host_data;
=20
-	chained_irq_enter(irq_desc_get_chip(desc), desc);
+	guard_chained_irq(irq_desc_get_chip(desc), desc);
=20
 	val =3D readq_relaxed(inta->base + vint_desc->vint_id * 0x1000 +
 			    VINT_STATUS_MASKED_OFFSET);
=20
 	for_each_set_bit(bit, &val, MAX_EVENTS_PER_VINT)
 		generic_handle_domain_irq(domain, vint_desc->events[bit].hwirq);
-
-	chained_irq_exit(irq_desc_get_chip(desc), desc);
 }
=20
 /**
diff --git a/drivers/irqchip/irq-ts4800.c b/drivers/irqchip/irq-ts4800.c
index c7c0b15..af4b40f 100644
--- a/drivers/irqchip/irq-ts4800.c
+++ b/drivers/irqchip/irq-ts4800.c
@@ -85,11 +85,11 @@ static void ts4800_ic_chained_handle_irq(struct irq_desc =
*desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u16 status =3D readw(data->base + IRQ_STATUS);
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	if (unlikely(status =3D=3D 0)) {
 		handle_bad_irq(desc);
-		goto out;
+		return;
 	}
=20
 	do {
@@ -98,9 +98,6 @@ static void ts4800_ic_chained_handle_irq(struct irq_desc *d=
esc)
 		generic_handle_domain_irq(data->domain, bit);
 		status &=3D ~(1 << bit);
 	} while (status);
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 static int ts4800_ic_probe(struct platform_device *pdev)
diff --git a/drivers/irqchip/irq-versatile-fpga.c b/drivers/irqchip/irq-versa=
tile-fpga.c
index 6eaad83..e78ac0f 100644
--- a/drivers/irqchip/irq-versatile-fpga.c
+++ b/drivers/irqchip/irq-versatile-fpga.c
@@ -85,12 +85,12 @@ static void fpga_irq_handle(struct irq_desc *desc)
 	struct fpga_irq_data *f =3D irq_desc_get_handler_data(desc);
 	u32 status;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	status =3D readl(f->base + IRQ_STATUS);
 	if (status =3D=3D 0) {
 		handle_bad_irq(desc);
-		goto out;
+		return;
 	}
=20
 	do {
@@ -99,9 +99,6 @@ static void fpga_irq_handle(struct irq_desc *desc)
 		status &=3D ~(1 << irq);
 		generic_handle_domain_irq(f->domain, irq);
 	} while (status);
-
-out:
-	chained_irq_exit(chip, desc);
 }
=20
 /*
diff --git a/drivers/irqchip/irq-vic.c b/drivers/irqchip/irq-vic.c
index 607e328..78779b3 100644
--- a/drivers/irqchip/irq-vic.c
+++ b/drivers/irqchip/irq-vic.c
@@ -224,14 +224,12 @@ static void vic_handle_irq_cascaded(struct irq_desc *de=
sc)
 	struct irq_chip *host_chip =3D irq_desc_get_chip(desc);
 	struct vic_device *vic =3D irq_desc_get_handler_data(desc);
=20
-	chained_irq_enter(host_chip, desc);
+	guard_chained_irq(host_chip, desc);
=20
 	while ((stat =3D readl_relaxed(vic->base + VIC_IRQ_STATUS))) {
 		hwirq =3D ffs(stat) - 1;
 		generic_handle_domain_irq(vic->domain, hwirq);
 	}
-
-	chained_irq_exit(host_chip, desc);
 }
=20
 /*
diff --git a/drivers/irqchip/irq-vt8500.c b/drivers/irqchip/irq-vt8500.c
index b159e17..ca548a3 100644
--- a/drivers/irqchip/irq-vt8500.c
+++ b/drivers/irqchip/irq-vt8500.c
@@ -192,9 +192,8 @@ static void vt8500_handle_irq_chained(struct irq_desc *de=
sc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	struct vt8500_irq_data *intc =3D d->host_data;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	vt8500_handle_irq_common(intc);
-	chained_irq_exit(chip, desc);
 }
=20
 static int __init vt8500_irq_init(struct device_node *node,
diff --git a/drivers/irqchip/irq-xilinx-intc.c b/drivers/irqchip/irq-xilinx-i=
ntc.c
index bba6f6d..56246da 100644
--- a/drivers/irqchip/irq-xilinx-intc.c
+++ b/drivers/irqchip/irq-xilinx-intc.c
@@ -140,7 +140,7 @@ static void xil_intc_irq_handler(struct irq_desc *desc)
 	struct xintc_irq_chip *irqc;
=20
 	irqc =3D irq_data_get_irq_handler_data(&desc->irq_data);
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
 	do {
 		u32 hwirq =3D xintc_read(irqc, IVR);
=20
@@ -149,7 +149,6 @@ static void xil_intc_irq_handler(struct irq_desc *desc)
=20
 		generic_handle_domain_irq(irqc->root_domain, hwirq);
 	} while (true);
-	chained_irq_exit(chip, desc);
 }
=20
 static void xil_intc_handle_irq(struct pt_regs *regs)
diff --git a/drivers/irqchip/irq-xilinx-smmu-csr.c b/drivers/irqchip/irq-xili=
nx-smmu-csr.c
index 9bb6255..cc6303a 100644
--- a/drivers/irqchip/irq-xilinx-smmu-csr.c
+++ b/drivers/irqchip/irq-xilinx-smmu-csr.c
@@ -115,7 +115,7 @@ static void xilinx_smmu_csr_irq_handler(struct irq_desc *=
desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 status, mask, active, pending, spurious;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	/*
 	 * SMMU_CSR_ISR latches raw, pre-mask status, so gate it with the mask
@@ -152,8 +152,6 @@ static void xilinx_smmu_csr_irq_handler(struct irq_desc *=
desc)
=20
 		pending &=3D ~BIT(hwirq);
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static int xilinx_smmu_csr_domain_map(struct irq_domain *d, unsigned int vir=
q,
diff --git a/drivers/irqchip/qcom-irq-combiner.c b/drivers/irqchip/qcom-irq-c=
ombiner.c
index 6d83e1e..0da47f5 100644
--- a/drivers/irqchip/qcom-irq-combiner.c
+++ b/drivers/irqchip/qcom-irq-combiner.c
@@ -50,7 +50,7 @@ static void combiner_handle_irq(struct irq_desc *desc)
 	struct irq_chip *chip =3D irq_desc_get_chip(desc);
 	u32 reg;
=20
-	chained_irq_enter(chip, desc);
+	guard_chained_irq(chip, desc);
=20
 	for (reg =3D 0; reg < combiner->nregs; reg++) {
 		int hwirq;
@@ -72,8 +72,6 @@ static void combiner_handle_irq(struct irq_desc *desc)
 			generic_handle_domain_irq(combiner->domain, hwirq);
 		}
 	}
-
-	chained_irq_exit(chip, desc);
 }
=20
 static void combiner_irq_chip_mask_irq(struct irq_data *data)
