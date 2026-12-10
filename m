Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886880;
	b=28Y/1ZOCkpNXP8xLmqnBdtVdTHlJxD+Ym51RYt7Nc6eNc88oAbZk0jp2tpUycZv9L3Xw
	 0Fe2/rXOoKNbrSB8yzaSZfBWp4emsKUg8Ky/O4+ZK4+vkhQJwDCuyXSevdppW63tS3sbI
	 Ny7B+yu6k/1xaLyWo3/5XSJpvuEVT3IyBy05E2bxsguzZIf9LCYSca8+l+cxrft/bwb42
	 TSklh7ZEsHOoNqb21qI5FvQia7GbzGqc2FPzb8Nl5qZnbBxHj5HfwrTx1cFVyvOMwnPPw
	 oLcnhcJohRr/piMsoVdT3IpdrJOrsDQyoQbn03t53N+FhV9ByiimPjCi18sxVVyE7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tDuOD0ZpyDAzYbj0aTV/+a/bNzPsZlxzWCmjqUqCGfY=;
	b=Piv7Kcem8zX2yJtOBNPc6qUYG/7t0pbcnBkcce7EtrbLjTPk18rs5gSqDzqtIHHyeAnW
	 eYLIdidfD1pE0TPajMYd4Bx7JGcEk21Lf+KjwpNJkGk80/qwX1LDU55HARavig+5+Hm+8
	 FpVeda1Q2Y/vSzX/Nycg8pVdpe3IAmFt0Roaj9hmsUW2qoalNPqFL/pL5x2hX8uMaD67M
	 ptvXPBqaRPtLz9Ukjb2dHoLdcTHTKMvXsjSPr7WOyJiNz5lizB7+u6DGKZM/EUPreMe9u
	 HjZuFFNfFHQRXE9g4n0VrLLQMBgmYorcC8cWRlKS9h1Zj5J8vPh/U4J43PTACOZiR3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvPj8aHZ;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665E2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvPj8aHZ
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so478516a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886880; x=1797491680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDuOD0ZpyDAzYbj0aTV/+a/bNzPsZlxzWCmjqUqCGfY=;
        b=LvPj8aHZJ30MaCp0y4CjBpirBpYfdTCeLDNfX3oRIsXaIBdDiIzoyfSY8/A6aChPay
         bEy3wQ2dCo0sfVhA33+QoIhYf5UCLdxWGdXhMEQWJuugM8fS2FOV/B1+5VqsDTIzvrDv
         rzFDdFeK43grYP+Tg8THSyMtgtb9GuevoLbGsqT26KN+ITbQbUjB+l3A0m3k30AAcn9F
         Glb8XrF95BscRadLAm5gMll9WU4PYNjXs6eLya60C/At/LUWRP2s+qWI5JS11b2X+ZFa
         vZ5MtiYh8YdKm9rouD++3/pF6YHMAZohch3UzfocNhQpnwBhoOd+ZgWrZYoErI8uLPk9
         k+Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886880; x=1797491680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tDuOD0ZpyDAzYbj0aTV/+a/bNzPsZlxzWCmjqUqCGfY=;
        b=1C4K4JDQXdJUEZkIiFCXgKqmSyZJJnFonxCJn3YO3T6AwCEwy9xf/LEoolKyAGV5ae
         00wCO5Ypj7HB4GzSlk9zpMDXiereErDBb8OcyyeqDqL1su+mDL6BNIsP/gGJOLK6NcBP
         hKoF3RNntDEpfootloOU/7sIjHWIGRI7uivR025EFi11NV21+Iq4T/wH7cGZr2xVln+8
         DqYDSywPbpDK/PZt/kTU3YXu4mACM1lVeayuXKL8e8C4ry+5syQCn3rccAqEZ5n9Tt2p
         2xfJ5737xgY8z4VuAlq7V80ZFZXZLqiP+QT1pZgB0OUC2totLfRg3rfNFHN1hkowU+DJ
         uGlQ==
X-Forwarded-Encrypted: i=1; AL+hErFmDa5gIN0jLPh0wR/pdEqrlQ50k40S6z0VlhW2B4VR7FeO//pmriCGU8q0qUjGc5EnJ39Ioz9HWncf1VY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3I3EepyBhfcjr08FGWUktURsIEpTbxbKbrmpVtKcvPuCS0yG/
	hY+UicO2LusYgbCh+cxN0scPnMmTZiip9SDX9TdQagy1XjMxV7A/gV9L
X-Gm-Gg: AZFdTZfpxXKR8SN5coT46ejz2mMQIympVwFuLkHkzfndnDXPheKfGIejSQDco6t6/f2
	rvjYhqmooWJSETt6uXHekwPNIA9wu7V0oib9XVyIdiiTqt9Vm5Py3pyOP6DGT04jS7wjEaWadT8
	ZDrDRGzkwcXPhBsEuNyi5DhjqfVgT7lqyhZwqtd0mwy0JCaIfG86fGHSsgwI0llJrB1dBXB/0LU
	5jWqXaMpprDIAJKFdW5RxSwuGWy1s0DI3ySOHPXG1gIk6iD8VhiSUXY5WAMT3D1gRMjCLztiCcE
	tpsH3AkO8fl6r6e02zn+tQI40F+TU4l7dKDE56/X4c+jFS2wN9SHk9TC3ivv1wczPZZfmRSlIhF
	XXI4yWn6cO/Tc8EHaeKEBKzJUUeFKTOf8CEOKognpb1nSuFVaLaOnAnC6As68TJ3QGaICscAhqX
	5p0OnEyiI/+ak6h50VT3ttHZeBQn9nZDkNJU/9kycrB8o7sbq5ihWh4+skUMZqclCJWS/JHHd9j
	zevSQtV3lbpN2ssT9c7bHMjKYWX9mioyzhKVPR8XSMQfQRbBxb8hzG3axSbqg0B7b33VtHVUPNj
	8YpXrLQFB4rvWUDwU7bDrT5uYN6f6pX33YF/37K9Y4FeXdzvbx7Mn9vsFOY8Ddz3K1Jf5wsbDjk
	bGTlz/DCKzyVdiWoVsb8=
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr4868833a91.12.1796886879574;
        Wed, 09 Dec 2026 23:14:39 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05433c3sm1986369a91.7.2026.12.09.23.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:14:39 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] irqchip/ingenic-tcu: Use direct MMIO access in IRQ path
Date: Thu, 10 Dec 2026 15:14:17 +0800
Message-ID: <20261210071417.370348-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87ecbqi0cl.ffs@fw13>
References: <87ecbqi0cl.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The TCU IRQ cascade handler runs under the parent IRQ descriptor lock,
and the generic irq_chip callbacks run under the generic chip raw
spinlock. They currently access the TCU registers through a regmap
returned by device_node_to_regmap().

The TCU device node is shared with other drivers, so this regmap may
already have been created as a generic syscon regmap backed by
spinlock_t, which sleeps under PREEMPT_RT. Map the TCU registers
directly and use the generic chip MMIO accessors instead. This avoids
the sleeping lock access and does not create or register a second
regmap for the shared node.

Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v3:
- Use the proper irqchip/ingenic-tcu subject prefix.
- Capitalize the subject description per tip-tree rules.

Changes in v2:
- Do not create or publish a second regmap for the shared TCU node.
- Use direct generic-chip MMIO accessors in the IRQ path.

Link: https://lore.kernel.org/all/20261209120316.301331-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209125743.328465-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209161729.t3R-ysvn@linutronix.de/
Link: https://lore.kernel.org/all/87ecbqi0cl.ffs@fw13/
---
 drivers/irqchip/irq-ingenic-tcu.c | 43 ++++++++++++++-----------------
 1 file changed, 19 insertions(+), 24 deletions(-)

diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index eebfdf107bd9..e9ab234486de 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -9,12 +9,10 @@
 #include <linux/irqchip.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/mfd/ingenic-tcu.h>
-#include <linux/mfd/syscon.h>
+#include <linux/of_address.h>
 #include <linux/of_irq.h>
-#include <linux/regmap.h>
 
 struct ingenic_tcu {
-	struct regmap *map;
 	struct clk *clk;
 	struct irq_domain *domain;
 	unsigned int nb_parent_irqs;
@@ -26,13 +24,12 @@ static void ingenic_tcu_intc_cascade(struct irq_desc *desc)
 	struct irq_chip *irq_chip = irq_data_get_irq_chip(&desc->irq_data);
 	struct irq_domain *domain = irq_desc_get_handler_data(desc);
 	struct irq_chip_generic *gc = irq_get_domain_generic_chip(domain, 0);
-	struct regmap *map = gc->private;
-	uint32_t irq_reg, irq_mask;
+	u32 irq_reg, irq_mask;
 	unsigned long bits;
 	unsigned int i;
 
-	regmap_read(map, TCU_REG_TFR, &irq_reg);
-	regmap_read(map, TCU_REG_TMR, &irq_mask);
+	irq_reg = irq_reg_readl(gc, TCU_REG_TFR);
+	irq_mask = irq_reg_readl(gc, TCU_REG_TMR);
 
 	chained_irq_enter(irq_chip, desc);
 
@@ -49,12 +46,11 @@ static void ingenic_tcu_gc_unmask_enable_reg(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.enable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.enable);
 	*ct->mask_cache |= mask;
 }
 
@@ -62,11 +58,10 @@ static void ingenic_tcu_gc_mask_disable_reg(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.disable, mask);
+	irq_reg_writel(gc, mask, ct->regs.disable);
 	*ct->mask_cache &= ~mask;
 }
 
@@ -74,12 +69,11 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.disable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.disable);
 }
 
 static int __init ingenic_tcu_irq_init(struct device_node *np,
@@ -88,19 +82,19 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	struct ingenic_tcu *tcu;
-	struct regmap *map;
+	void __iomem *base;
 	unsigned int i;
 	int ret, irqs;
 
-	map = device_node_to_regmap(np);
-	if (IS_ERR(map))
-		return PTR_ERR(map);
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
 
 	tcu = kzalloc_obj(*tcu);
-	if (!tcu)
+	if (!tcu) {
+		iounmap(base);
 		return -ENOMEM;
-
-	tcu->map = map;
+	}
 
 	irqs = of_property_count_elems_of_size(np, "interrupts", sizeof(u32));
 	if (irqs < 0 || irqs > ARRAY_SIZE(tcu->parent_irqs)) {
@@ -129,8 +123,8 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	gc = irq_get_domain_generic_chip(tcu->domain, 0);
 	ct = gc->chip_types;
 
+	gc->reg_base = base;
 	gc->wake_enabled = IRQ_MSK(32);
-	gc->private = tcu->map;
 
 	ct->regs.disable = TCU_REG_TMSR;
 	ct->regs.enable = TCU_REG_TMCR;
@@ -141,7 +135,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	ct->chip.flags = IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_SKIP_SET_WAKE;
 
 	/* Mask all IRQs by default */
-	regmap_write(tcu->map, TCU_REG_TMSR, IRQ_MSK(32));
+	irq_reg_writel(gc, IRQ_MSK(32), TCU_REG_TMSR);
 
 	/*
 	 * On JZ4740, timer 0 and timer 1 have their own interrupt line;
@@ -174,6 +168,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	irq_domain_remove(tcu->domain);
 err_free_tcu:
 	kfree(tcu);
+	iounmap(base);
 	return ret;
 }
 IRQCHIP_DECLARE(jz4740_tcu_irq, "ingenic,jz4740-tcu", ingenic_tcu_irq_init);
-- 
2.43.0

