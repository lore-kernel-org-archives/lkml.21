Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419110;
	b=MZtx5ORnpyLnco/l5zNQfoqKVjeVExca7fxB1qrtl3Bcvr21nmnk0j1KY0WEevEQVqq0
	 DG6g6PQ0UYWossM0UDHKSbPnIf2haNRfgV/DYA/tnbupWNqCFp8nNEq+hY7XI0/2z+HuC
	 C59R+tVfDmZUUaXIGmnUcIpPLhyqXL8+x/4UCJ6pzmI1VJDS9JAFbJj3Q30ToD3AjVwS/
	 MGNKKRGKOQZliIPCuN/sCUZeA9dvyVegBsTsn9b6lsGSd72JyDcSfFBGHdqvJVG9sAD2j
	 y0l4NRv5IkKwjrOy116Xkwt0bSI3G1Jr0rjXSgZHiVmWvGYc8Becth2sJGUJy1LUe6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419110;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=v0VW/LrirTHX85Y+kwY75AzDGr4gZHnUoXFXnVsTdyU=;
	b=DSZdm09EBWVoAhsmgZ2wXPhk/5EnfABYBGZ9FxZ3JkLTuQM7ZjoqvIU1ObPS8sWeXlrl
	 bYxBM9EZjKVrEn5LY5vRuCnIpMe6xzgYx0OItipHwd7i0Q6fcd36u32iCWx4gwKeEdE12
	 QdV9Y9cORztktsHbU5v7sV9KVkpIRhjjxttkvkhsOrZHd7IdgdX44za1KjtfpknGgCL7U
	 O1qML2Hmknh0jiq7LDFAcALsY2QXOgkisQirpzcqO7975jYtlrI0eb3ffAMM2nIoNhWIL
	 CwQ29GG/LY9mw53YMue2xx6/n5TDsrdXd19v9gu1BWQnKufxyAA9ZtfM14So4hq8+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=qVTppffb;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E9A606A32D;
	Fri,  4 Dec 2026 21:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=qVTppffb
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F01AEA4B5A;
	Fri, 04 Dec 2026 22:18:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796419107; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=v0VW/LrirTHX85Y+kwY75AzDGr4gZHnUoXFXnVsTdyU=;
	b=qVTppffbqmDIP2Tw7ICldohhydca5DpDEDac5m/+m2YBl6IR0fFvVlrbwUxdwFnAJiqs4n
	Ih5CW1j7l89dXS1KYc79q7uxSgMfsi9Hyht8l774GHW40vthDhvt3X+xuEYmpSRSdVrxHi
	Liw/RVtWP5tgcbTM2obKeYbZ04vGOdN7NHh8jTIDvXKP7c6Mal9HQ0R5vuiQGbzeRO4xCB
	6bqV8xFv4umwaSBx8T1qbEidXuzch0Fwy+4XaFE8hrZMNdK3VOciX9itvC2NIq5o3TPFH9
	RbXeinR68P0xTIeD55rAT6auw2k61bYlAtZ110quecr6Pnp7brX3bEPMf/cpgQ==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Fri, 04 Dec 2026 22:18:22 +0100
Subject: [PATCH v2 2/3] irqchip/bcm2712-mip: Support multiple MSI ranges
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-nb-bcm2712-mip-msi-ranges-v2-2-d3f31e52429d@tipi-net.de>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
single msi-ranges entry can only describe part of a MIP. Accept one
entry per contiguous run, in output order, and look up the SPI for each
message.

brcm,msi-offset keeps its meaning for the existing single range and is
rejected when more than one range is given.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 drivers/irqchip/irq-bcm2712-mip.c | 126 ++++++++++++++++++++++++--------------
 1 file changed, 79 insertions(+), 47 deletions(-)

diff --git a/drivers/irqchip/irq-bcm2712-mip.c b/drivers/irqchip/irq-bcm2712-mip.c
index 5a13bb4c18f6..be2630d20cf7 100644
--- a/drivers/irqchip/irq-bcm2712-mip.c
+++ b/drivers/irqchip/irq-bcm2712-mip.c
@@ -26,23 +26,25 @@
 #define MIP_INT_STATUSL_VPU	0xa0
 #define MIP_INT_STATUSH_VPU	0xb0
 
+#define MIP_NUM_IRQS		64
+
 /**
  * struct mip_priv - MSI-X interrupt controller data
- * @lock:	Used to protect bitmap alloc/free
- * @base:	Base address of MMIO area
- * @msg_addr:	PCIe MSI-X address
- * @msi_base:	MSI base
- * @num_msis:	Count of MSIs
- * @msi_offset:	MSI offset
- * @bitmap:	A bitmap for hwirqs
- * @parent:	Parent domain (GIC)
- * @dev:	A device pointer
+ * @lock:		Used to protect bitmap alloc/free
+ * @base:		Base address of MMIO area
+ * @msg_addr:		PCIe MSI-X address
+ * @parent_irqs:	GIC SPI numbers indexed by MIP message data
+ * @num_msis:		Count of MSIs
+ * @msi_offset:		MSI offset
+ * @bitmap:		A bitmap for hwirqs
+ * @parent:		Parent domain (GIC)
+ * @dev:		A device pointer
  */
 struct mip_priv {
 	spinlock_t		lock;
 	void __iomem		*base;
 	u64			msg_addr;
-	u32			msi_base;
+	u32			parent_irqs[MIP_NUM_IRQS];
 	u32			num_msis;
 	u32			msi_offset;
 	unsigned long		*bitmap;
@@ -74,10 +76,9 @@ static int mip_alloc_hwirq(struct mip_priv *mip, unsigned int nr_irqs)
 	unsigned long hwirq;
 
 	guard(spinlock)(&mip->lock);
-	hwirq = bitmap_find_next_zero_area_off(mip->bitmap, mip->num_msis, 0,
-					       nr_irqs, roundup_pow_of_two(nr_irqs) - 1,
-					       mip->msi_offset);
-	if (hwirq >= mip->num_msis)
+	hwirq = bitmap_find_next_zero_area(mip->bitmap, MIP_NUM_IRQS, 0, nr_irqs,
+					   roundup_pow_of_two(nr_irqs) - 1);
+	if (hwirq >= MIP_NUM_IRQS)
 		return -ENOSPC;
 
 	bitmap_set(mip->bitmap, hwirq, nr_irqs);
@@ -95,8 +96,8 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
 				   unsigned int nr_irqs, void *arg)
 {
 	struct mip_priv *mip = domain->host_data;
+	unsigned int hwirq, i, allocated = 0;
 	struct irq_fwspec fwspec = {0};
-	unsigned int hwirq, i;
 	struct irq_data *irqd;
 	int irq, ret;
 
@@ -104,21 +105,24 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
 	if (irq < 0)
 		return irq;
 
-	hwirq = irq + mip->msi_offset;
+	hwirq = irq;
 
 	fwspec.fwnode = domain->parent->fwnode;
 	fwspec.param_count = 3;
 	fwspec.param[0] = 0;
-	fwspec.param[1] = hwirq + mip->msi_base;
 	fwspec.param[2] = IRQ_TYPE_EDGE_RISING;
 
-	ret = irq_domain_alloc_irqs_parent(domain, virq, nr_irqs, &fwspec);
-	if (ret)
-		goto err_free_hwirq;
-
 	for (i = 0; i < nr_irqs; i++) {
+		fwspec.param[1] = mip->parent_irqs[hwirq + i];
+		ret = irq_domain_alloc_irqs_parent(domain, virq + i, 1, &fwspec);
+		if (ret)
+			goto err_free;
+		allocated++;
+
 		irqd = irq_domain_get_irq_data(domain->parent, virq + i);
-		irqd->chip->irq_set_type(irqd, IRQ_TYPE_EDGE_RISING);
+		ret = irqd->chip->irq_set_type(irqd, IRQ_TYPE_EDGE_RISING);
+		if (ret)
+			goto err_free;
 
 		ret = irq_domain_set_hwirq_and_chip(domain, virq + i, hwirq + i,
 						    &mip_middle_irq_chip, mip);
@@ -133,8 +137,8 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
 	return 0;
 
 err_free:
-	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
-err_free_hwirq:
+	if (allocated)
+		irq_domain_free_irqs_parent(domain, virq, allocated);
 	mip_free_hwirq(mip, irq, nr_irqs);
 	return ret;
 }
@@ -152,7 +156,7 @@ static void mip_middle_domain_free(struct irq_domain *domain, unsigned int virq,
 	mip = irq_data_get_irq_chip_data(irqd);
 	hwirq = irqd_to_hwirq(irqd);
 	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
-	mip_free_hwirq(mip, hwirq - mip->msi_offset, nr_irqs);
+	mip_free_hwirq(mip, hwirq, nr_irqs);
 }
 
 static const struct irq_domain_ops mip_middle_domain_ops = {
@@ -185,7 +189,7 @@ static int mip_init_domains(struct mip_priv *mip, struct device_node *np)
 		.fwnode		= of_fwnode_handle(np),
 		.ops		= &mip_middle_domain_ops,
 		.host_data	= mip,
-		.size		= mip->num_msis,
+		.size		= MIP_NUM_IRQS,
 		.parent		= mip->parent,
 		.dev		= mip->dev,
 	};
@@ -208,37 +212,59 @@ static int mip_init_domains(struct mip_priv *mip, struct device_node *np)
 
 static int mip_parse_dt(struct mip_priv *mip, struct device_node *np)
 {
-	struct of_phandle_args args;
+	int ret, count;
+	u32 first;
 	u64 size;
-	int ret;
 
 	ret = of_property_read_u32(np, "brcm,msi-offset", &mip->msi_offset);
 	if (ret)
 		mip->msi_offset = 0;
+	if (mip->msi_offset >= MIP_NUM_IRQS)
+		return -EINVAL;
 
-	ret = of_parse_phandle_with_args(np, "msi-ranges", "#interrupt-cells",
-					 0, &args);
+	ret = of_property_read_reg(np, 1, &mip->msg_addr, &size);
 	if (ret)
 		return ret;
 
-	ret = of_property_read_u32_index(np, "msi-ranges", args.args_count + 1,
-					 &mip->num_msis);
-	if (ret)
-		goto err_put;
+	/* <&gic type spi flags span> per range */
+	count = of_property_count_u32_elems(np, "msi-ranges");
+	if (count <= 0 || count % 5)
+		return -EINVAL;
+	if (count > 5 && of_property_present(np, "brcm,msi-offset"))
+		return -EINVAL;
 
-	ret = of_property_read_reg(np, 1, &mip->msg_addr, &size);
-	if (ret)
-		goto err_put;
+	first = mip->msi_offset;
+	for (int range = 0; range < count / 5; range++) {
+		struct of_phandle_args args;
+		struct irq_domain *parent;
+		u32 span, cells;
+
+		ret = of_parse_phandle_with_fixed_args(np, "msi-ranges", 4, range, &args);
+		if (ret)
+			return ret;
 
-	mip->msi_base = args.args[1];
+		ret = of_property_read_u32(args.np, "#interrupt-cells", &cells);
+		parent = irq_find_host(args.np);
+		of_node_put(args.np);
+		if (ret)
+			return ret;
 
-	mip->parent = irq_find_host(args.np);
-	if (!mip->parent)
-		ret = -EINVAL;
+		span = args.args[3];
+		if (cells != 3 || args.args[0] != 0 || args.args[2] != IRQ_TYPE_EDGE_RISING ||
+		    !span || span > MIP_NUM_IRQS - first)
+			return -EINVAL;
 
-err_put:
-	of_node_put(args.np);
-	return ret;
+		if (!parent || (mip->parent && parent != mip->parent))
+			return -EINVAL;
+		mip->parent = parent;
+
+		/* The legacy offset shifts the SPI as well as the message data */
+		for (unsigned int i = 0; i < span; i++)
+			mip->parent_irqs[first + i] = args.args[1] + mip->msi_offset + i;
+		first += span;
+	}
+	mip->num_msis = first - mip->msi_offset;
+	return 0;
 }
 
 static int mip_msi_probe(struct platform_device *pdev, struct device_node *parent)
@@ -264,18 +290,24 @@ static int mip_msi_probe(struct platform_device *pdev, struct device_node *paren
 		goto err_priv;
 	}
 
-	mip->bitmap = bitmap_zalloc(mip->num_msis, GFP_KERNEL);
+	mip->bitmap = bitmap_alloc(MIP_NUM_IRQS, GFP_KERNEL);
 	if (!mip->bitmap) {
 		ret = -ENOMEM;
 		goto err_base;
 	}
+	/*
+	 * The bitmap is indexed by message data. Mark everything outside the
+	 * outputs described in DT as allocated, so it is never handed out.
+	 */
+	bitmap_fill(mip->bitmap, MIP_NUM_IRQS);
+	bitmap_clear(mip->bitmap, mip->msi_offset, mip->num_msis);
 
 	ret = mip_init_domains(mip, node);
 	if (ret)
 		goto err_map;
 
-	dev_dbg(&pdev->dev, "MIP: MSI-X count: %u, base: %u, offset: %u, msg_addr: %llx\n",
-		mip->num_msis, mip->msi_base, mip->msi_offset, mip->msg_addr);
+	dev_dbg(&pdev->dev, "MIP: MSI-X count: %u, offset: %u, msg_addr: %llx\n",
+		mip->num_msis, mip->msi_offset, mip->msg_addr);
 
 	return 0;
 

-- 
2.53.0

