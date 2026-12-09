Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821076;
	b=U/59geaoHhDlgkpYxZ+Jt3Sie9RA1BwJpiZGA0MoeVS9vI1RrMCypztDOfg/21Lgt1Sg
	 DRHmBY/NB/6Mt0EG8B2SnkuoE/TzG6VELJGO2Vk6M9hogQhxDMnx9ucxwpgPIlKyE1yY0
	 kOD4mVMA7eD0VbBPi558XyxVQ3dQlhQBlNZCY8ilgSPCEVTlw72l9brDysKqNwtDMAMF6
	 F6XyAcXS2VjCLZ9sBfRFRUDHGmFX1ay+dNe9yAqYMogJs+TTBj4Y7yudDyAgvtR1jUm7I
	 smEXWOQBfnrserk+bC3C4FdDxaIXbrrqfOtLRUIYV621OeXj7eNzO2hSUdrNmXKPb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+Ei+nA8nCt7X1HegYP/FBkwHZjj7YUaUie/GAKspXI=;
	b=sAaOZEJj3ZMBKl10eNddwoBKxij6Fu9sRsb7/+WRkbby6buV6lfjC0CyNs+ZOluyhYQz
	 7QNmra6TnanBdxqtgkhLJigdN7zBq+wWutGW9+mWfOOC91ux9hWSohTT4Ohu5zJF6EWpM
	 xstQ2eukspnO84s2lRxpKjRnEvdWjh7dcjxi3Gjwa5g6brkWNBFyWC9Xu3OVhMs/VFHpU
	 j4Q69B5o1Uu7GabppPeHIzT8IEPAQJ6i3hKD4zQRHk9yDNROwaUfhV+JO58M9riZOGVnV
	 e0bnTXZk6sQxGF3CnoszRsvcYU5MvpYJEuSFgeup6I981yxeTW1t/3FbmIdCGiamGWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLodXSQS;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3B6606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLodXSQS
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so5966355ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821075; x=1797425875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+Ei+nA8nCt7X1HegYP/FBkwHZjj7YUaUie/GAKspXI=;
        b=jLodXSQSK/8eL+oz/9bC7ipgR4e6kjRiMy7zqmlcMfIb0hVk4ADcJt5Kbc/LhMTClg
         u6xBBHEtl8cfVgdp4dshimEMq4VqahGcguu7dN6s0eW/d5TpsaVpb9AcsNIftDdku8nU
         1oGuMf+/D5DHLIX+a5FpIqTBJ6nidGFYYKSAlQQrLC+NWZ4J4yhrpW8+Q5FLzKFVz9MD
         lAhmeN0PhVUVxEVbolMaCz2pqAjD/ZqGYxOGUd0334/0tlcPRm1c3Dfvf4pMpHUoT4kg
         Bhk5Vol6I9NqD0+pBVIHwJegpzq5z+GalIWF57fA48jp7sTVvrc2NUQ48MbXcMyGWWis
         Jz/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821075; x=1797425875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+Ei+nA8nCt7X1HegYP/FBkwHZjj7YUaUie/GAKspXI=;
        b=B2lr+Rtpot/TiI7iiE3FXab++DdlB9EnXHffWjhBuoi7AXCsK/8TcLX/vP/iGUsIdw
         ZDG/e3G1a0LRmpxOKr78m+tRP1KFyrrNueNfIKnM17zpqJWpLsEiHEorfB+qM98/lzuS
         zL3+Gg6DhiKgX4nBXrC3PL+G337en6jca+wF/+Gf52Gn1naqZ1bRKjm805owmIfa26Uv
         agAzpNcD4JFOlr0hMnSp/71OYDhZ51fEpWuOSRsw6igbvCTOVa0A0gy9ksxWDmVMKbOj
         8FKTQZ0AdbjbLu8FwHWJsvEf2vOfurfn9FmhsvjSJHfRSkU7OEUVPlUHIDZOu3jNkrOS
         xlug==
X-Forwarded-Encrypted: i=1; AL+hErHwo2njDz+FhZYCOJkDJ+Inwc2VnAl6M0fCAupicIGvpmVZV0LA3MSCrY5HvLYbSE4uLMhlu6rpt+cNTlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1BaK3GaB15ZeumOs7HFjJ2j9k0ZEWjrwIO5imTRgYjk3rjdek
	1cHs51kya5emymliKzI3W31GJHitq2yo8BLS5W79gCMSCCjs64t+N1l8
X-Gm-Gg: AZFdTZf43SlvqaZcBQeZPryMJu+aVOOW59u57tIVKPuEvByR5lxU5d81waoAZjTueWQ
	AkhfkmT8q12A3eBKQcR66MBAY8ZKVvPOKgWeuG+U8hcRjHuRxpX+38w79/Z06YKyz/u7bqbHX7I
	eLv4RX5+huus6E+sn6r0bNRp46uDBuIxRFhSeddKH2VKcyyMcthd6K5NfjkuYW8CZn0XyKTCxoy
	KndJoWAh+5RzU69XmOt/GLnuQn4kVQ4NLzx68344WFu03Gy2b+Ee7lKrUflbxrGbKvQayaLfeMp
	Hzn4xosO4Io1LqxIgMhTugF850AgdYJnE9YyRwS+kNMMrB2kHT95Af8nPbJx8/gmfW6a2YNcB8O
	66hOlqk14cczs/Q1oLXLGgS0zdeNBqKlgxDn7KWJp1AkyIGRoV/m+gMkP/bfLt+8KnKl3nZ1wsZ
	1Jhc6+VnYoLvxv84+NYbLo3gzKTfUlhADE9DTymodo+ZH/+HB+Yxzhs7ITr+JYop0sdGVcN/fdT
	/vNXh7/zW5tuAmuBcz63hZtDf9kjCKywkYTaVwrpKUmouzFcvkw4XF7Yg2GU9giMUANarpajhvu
	mhAdRoJpuUx05Uq85qoSOdcSq2OsXpeYHlKKAh0=
X-Received: by 2002:a17:903:388b:b0:2ed:379:159f with SMTP id d9443c01a7336-2f42c3ebd8fmr28379195ad.20.1796821074753;
        Wed, 09 Dec 2026 04:57:54 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.36])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58fdsm16291435ad.27.2026.12.09.04.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:57:53 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Marc Zyngier <maz@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] irqchip: ingenic-tcu: use direct MMIO access in IRQ path
Date: Wed,  9 Dec 2026 20:57:43 +0800
Message-ID: <20261209125743.328465-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
References: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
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
Changes in v2:
- Do not create or publish a second regmap for the shared TCU node.
- Use direct generic-chip MMIO accessors in the IRQ path.

Link: https://lore.kernel.org/all/20261209120316.301331-1-shanshanzhang711@gmail.com/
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

