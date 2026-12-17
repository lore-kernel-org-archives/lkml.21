Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550334;
	b=crA2muKzmRQ1gjYHHTeJU8a8PvUaJeWwF4qHbFVpGgxt1U2QkQajgT+DfuY8pMT4Qc/z
	 MxRvBZMftEvztWEU2tQrD4MPiqEPTSqXSzEju4N4Naz5Owiok5sSJ2rxLunrdCo9EzX38
	 n/f+4ttjQw2QaX7VUsuq/r/1gQX+R1UxZDMZAOhuqIKYu7iOZQbvHpAj19E5uLeQtYbYS
	 FsYsy0Wb6QhqQDHyFKiIBQ+9AbEu0YrrE/ES+oa9NpdZokCizmqKVtY8GFxsrUN9AWmPi
	 FTh2OKKHhHEXz+cRHbCQdb92SiFTRxzpHXErQGyqSRVMRocQT1qvQ2kUOQIQI4kBlDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
	b=EqNU8/AHiGhlHCa2K+D4zMRcVEF+oauIXV1J/i+FkhxUmBar6GQGmvfYs5KMNUtNVJrT
	 DHEnEEk/cQXWg9/gmJPAZ9dUblujsgsPYa0Yzxju/LAX+eYkVntYhJPsZu3Np/mN/IGvM
	 6+esS7oeyAFYOqfyYRbDyBUqr6Ilq4gs8W/hksa2eNoDRVJ+lmy5JLZ6sEsCq5MMaO9qV
	 IgDK2f/bzCAWwhWyCOEh4oy3e+A046AxZjgCoGbDyJh9AFW+Q4kUsqIIjN+Wmakgufy4W
	 21OeewmcR9WMb0IPhpJsZT5QNsCZr6/vSzPh6rTuc2OLz/csCwt6893N7nWGmTG8XZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O1Z+43Jd;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E79606A683
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E79606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O1Z+43Jd
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so2725f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550332; x=1798155132; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
        b=O1Z+43Jd0Rf0qrtV+CCgdYs+QF3TOiwNqATjnFiDAC3sD8skbFcUQZ4Bcfsdz/zbpO
         u7i0nIBHaw2D60cvcJeBWFqF6nVL2dKFWiIEObBBJ9Lh1W8X+PmxAzYhHMNQEORIPMrG
         KCirfcfxtg3iEsu5ufKnHWze2vHLmgFqE/iySbwY81nJRYT7TrC7Rmra3sMHo9+7g4TT
         ZwSjsarIqh838rOHJgjYCtXdlHpezXH3X1ghxC+KWGudvPLR5TvmR8p9W4cT3CA7kN9y
         53xqQtsLKTW6XjbU6BiOwE4LR3xF+V3AmgEqwTxDYgTr2eRQ6+xKvL6oCYiP4joaM2NX
         UTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550332; x=1798155132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
        b=mYeq1ltnczAvcqLs/aL+TlVPKhIMGDoekafLB9rgg1CGuEzxeF/lSTpDrfO4C8mEdP
         n+GtOF1/RRcfVU6aOxsohHX+lOWxh6EV3qT8Jf4k7/THDjmyLlXxwDDznAgflxkau1dI
         aAymJ9bK3wSP0RlfInJwMVvpljQdmMl/iA99EfFw//0v/Ri3+/dua4jNjUL5Jw4bFjzk
         RdbzAv91wAdoCTBre8gEV9A/HdJ3U+OTSDvqR9y11v2qseoXHKeS3800G780n1bKH27z
         HzTsppl3NBi6kc3tArbL9k1t5Z/K7Gddf6eMHOoSt7CzOccTZIWBbL1lawHcn2KkSkwd
         FA2g==
X-Forwarded-Encrypted: i=1; AL+hErGWA9CDh+TbThaCmiAjN+eC42/Wtin9cfBGGL0Qxk9RWSAO1CdRSzJ+zTWndDSne38d+3JakGpcKv4mn50=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXe8nOyIHNcgdbbDs3x4hGF9XEWLjAOHs1ALYm9Ma6opELp9g4
	bMYdXUkoM/dqLbUU7zLMmuchwA95IBOb1+G90rJnLs+JCVrsw3sejR0gp3ov/+hGLyQ=
X-Gm-Gg: AZFdTZeRJ/VJiTjqRDW6lHsrbZzUlWild39DFrGoEP0ov16kHLNJHUz1iwr3uo7HMTJ
	Q5JfVUnosDPn9T2ufcRpyMabHhMI7EuBTZJ6bTox7TxmETWvuuLvQmJAZCqBJClx7bvlA9ry+mv
	EeDeeXVQ+EHKKVMlVMgB/cJbRwq+1k20sIeB/OukmJmKeTl15ywk4U721HyXc6RLMkz6oMeMGMR
	970/ggfj/NwHFR4lxh0GnUq7LzSzampphzSgrSfcL6+XtD3kfYUaTPjFdWZAL9s5YWQyFBsaCLd
	SmJv0TdoJdkRBH95PaYprecE1FR8O9nXncDk6RgJGfUTPFxR3yT5ERijz2N4ZWqtba2IYBmkM6y
	l32zG4ozoy+zMtsjMUFvqvPA+7j5gGztawsR+Oc+N+qpIkMmqrQPvhTsSv9zgtdSa99xLTvDwRe
	R2BNwi8gcmtjZqqk1/ca82LT1hcoSsR0bQjhDe8zbEj/nz19khLtWyJOC2QvMHWb+JaiX9HpGWz
	6DutUbj/ipFy21IXkx+ddQ/4IghAf6LzVT4UuE8my/569ncNtmWSd7sVUu20UCvxXS3YFsjvOaG
	T1nzTBjW50ajxGVy9tlwAkVHjpNpVDV6iwL94zLcsR9e8zMv7WZazD28UNgw2xNcbOXwD+blylb
	jXg==
X-Received: by 2002:a05:6000:240e:b0:4eb:8af3:f44b with SMTP id ffacd0b85a97d-4ec1d0dd4d6mr6314059f8f.6.1797550332010;
        Thu, 17 Dec 2026 15:32:12 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:11 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Thu, 17 Dec 2026 23:31:59 +0000
Subject: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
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
Message-Id: <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com>
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
In-Reply-To: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

On MT8196, each interrupt of the multimedia SMMUv3 must be acknowledged in
a MediaTek wrapper, which otherwise keeps its GIC line asserted.

Add a driver for the wrapper as a chained interrupt controller. Each source
is masked through the IRQ_DIS register of the wrapper, which drops the
occurrences that come while the source is masked.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/irqchip/Kconfig           |  11 +++
 drivers/irqchip/Makefile          |   1 +
 drivers/irqchip/irq-mtk-smmu-wp.c | 175 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 187 insertions(+)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 2edf121c7841..9825745d4535 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -807,6 +807,17 @@ config MTK_IRQ
 	  system suspend and resume when the primary interrupt controller
 	  is powered down.
 
+config MTK_SMMU_WP
+	bool "MediaTek SMMU wrapper interrupt controller"
+	depends on (ARCH_MEDIATEK && ARM64) || COMPILE_TEST
+	default ARCH_MEDIATEK && ARM64
+	select IRQ_DOMAIN
+	help
+	  Support for the wrapper block that MediaTek integrates
+	  with the multimedia SMMUv3 of MT8196.
+	  The interrupts of that SMMU do not work without this
+	  driver.
+
 config WPCM450_AIC
 	bool "Nuvoton WPCM450 Advanced Interrupt Controller"
 	depends on ARCH_WPCM450
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index eb539d41251e..573b6c06fe06 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -73,6 +73,7 @@ obj-$(CONFIG_BRCMSTB_L2_IRQ)		+= irq-brcmstb-l2.o
 obj-$(CONFIG_KEYSTONE_IRQ)		+= irq-keystone.o
 obj-$(CONFIG_MIPS_GIC)			+= irq-mips-gic.o
 obj-$(CONFIG_MTK_IRQ)			+= irq-mtk-sysirq.o irq-mtk-cirq.o
+obj-$(CONFIG_MTK_SMMU_WP)		+= irq-mtk-smmu-wp.o
 obj-$(CONFIG_ARCH_DIGICOLOR)		+= irq-digicolor.o
 obj-$(CONFIG_ARCH_SA1100)		+= irq-sa11x0.o
 obj-$(CONFIG_INGENIC_IRQ)		+= irq-ingenic.o
diff --git a/drivers/irqchip/irq-mtk-smmu-wp.c b/drivers/irqchip/irq-mtk-smmu-wp.c
new file mode 100644
index 000000000000..3de2ba428c63
--- /dev/null
+++ b/drivers/irqchip/irq-mtk-smmu-wp.c
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek SMMU wrapper interrupt controller
+ *
+ * Copyright (C) 2026 BayLibre, SAS
+ * Author: Alexandre Mergnat <amergnat@baylibre.com>
+ *
+ * The wrapper latches each SMMUv3 interrupt source in IRQ_STA and keeps its
+ * single output line asserted while a latched source is not acknowledged.
+ * An acknowledgment clears every pending occurrence of the source, so each
+ * source is handled as an edge, acknowledged before its handler reads the
+ * SMMU state. IRQ_DIS masks a source before it is latched, so an occurrence
+ * that comes while the source is masked is lost.
+ */
+
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/irq.h>
+#include <linux/irqchip.h>
+#include <linux/irqchip/chained_irq.h>
+#include <linux/irqdomain.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+
+#define MTK_SMMU_WP_IRQ_STA		0x80
+#define MTK_SMMU_WP_IRQ_ACK		0x84
+#define MTK_SMMU_WP_IRQ_ACK_CNT		0x88
+#define MTK_SMMU_WP_IRQ_ACK_CNT_MASK	GENMASK(7, 0)
+#define MTK_SMMU_WP_IRQ_DIS		0x8c
+
+#define MTK_SMMU_WP_NR_IRQS		8
+
+struct mtk_smmu_wp {
+	struct device		*dev;
+	void __iomem		*base;
+	struct irq_domain	*domain;
+	raw_spinlock_t		lock;
+};
+
+static void mtk_smmu_wp_ack_source(struct mtk_smmu_wp *wp, unsigned int src)
+{
+	writel_relaxed(BIT(src), wp->base + MTK_SMMU_WP_IRQ_ACK);
+	/* Flush the posted ACK before the SMMU is read */
+	readl(wp->base + MTK_SMMU_WP_IRQ_STA);
+}
+
+static void mtk_smmu_wp_irq_ack(struct irq_data *d)
+{
+	mtk_smmu_wp_ack_source(irq_data_get_irq_chip_data(d), d->hwirq);
+}
+
+static void mtk_smmu_wp_irq_mask(struct irq_data *d)
+{
+	struct mtk_smmu_wp *wp = irq_data_get_irq_chip_data(d);
+	u32 val;
+
+	guard(raw_spinlock)(&wp->lock);
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
+	writel_relaxed(val | BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
+}
+
+static void mtk_smmu_wp_irq_unmask(struct irq_data *d)
+{
+	struct mtk_smmu_wp *wp = irq_data_get_irq_chip_data(d);
+	u32 val;
+
+	guard(raw_spinlock)(&wp->lock);
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
+	writel_relaxed(val & ~BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
+}
+
+static const struct irq_chip mtk_smmu_wp_chip = {
+	.name		= "mtk-smmu-wp",
+	.irq_ack	= mtk_smmu_wp_irq_ack,
+	.irq_mask	= mtk_smmu_wp_irq_mask,
+	.irq_unmask	= mtk_smmu_wp_irq_unmask,
+};
+
+static void mtk_smmu_wp_handler(struct irq_desc *desc)
+{
+	struct mtk_smmu_wp *wp = irq_desc_get_handler_data(desc);
+	struct irq_chip *chip = irq_desc_get_chip(desc);
+	unsigned long pending;
+	unsigned int src;
+
+	guard_chained_irq(chip, desc);
+
+	pending = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
+	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS) {
+		if (generic_handle_domain_irq(wp->domain, src)) {
+			/* Release an unused source, which would hold the line */
+			mtk_smmu_wp_ack_source(wp, src);
+			dev_warn_ratelimited(wp->dev, "unexpected source %u\n", src);
+		}
+	}
+}
+
+static int mtk_smmu_wp_map(struct irq_domain *d, unsigned int virq, irq_hw_number_t hwirq)
+{
+	irq_set_chip_and_handler(virq, &mtk_smmu_wp_chip, handle_edge_irq);
+	irq_set_chip_data(virq, d->host_data);
+	return 0;
+}
+
+static const struct irq_domain_ops mtk_smmu_wp_domain_ops = {
+	.map	= mtk_smmu_wp_map,
+	.xlate	= irq_domain_xlate_onecell,
+};
+
+static void mtk_smmu_wp_setup(struct mtk_smmu_wp *wp)
+{
+	u32 val;
+
+	/* Mask every source: they are unmasked at reset */
+	writel_relaxed(~0U, wp->base + MTK_SMMU_WP_IRQ_DIS);
+
+	/* Make each IRQ_ACK write clear every pending occurrence */
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_ACK_CNT);
+	val |= MTK_SMMU_WP_IRQ_ACK_CNT_MASK;
+	writel_relaxed(val, wp->base + MTK_SMMU_WP_IRQ_ACK_CNT);
+}
+
+static int mtk_smmu_wp_probe(struct platform_device *pdev, struct device_node *parent)
+{
+	struct irq_domain_info info = {
+		.fwnode		= dev_fwnode(&pdev->dev),
+		.size		= MTK_SMMU_WP_NR_IRQS,
+		.hwirq_max	= MTK_SMMU_WP_NR_IRQS,
+		.ops		= &mtk_smmu_wp_domain_ops,
+	};
+	struct device *dev = &pdev->dev;
+	struct mtk_smmu_wp *wp;
+	unsigned long pending;
+	unsigned int src;
+	int parent_irq;
+
+	wp = devm_kzalloc_obj(dev, *wp);
+	if (!wp)
+		return -ENOMEM;
+
+	wp->dev = dev;
+	raw_spin_lock_init(&wp->lock);
+
+	wp->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(wp->base))
+		return PTR_ERR(wp->base);
+
+	parent_irq = platform_get_irq(pdev, 0);
+	if (parent_irq < 0)
+		return parent_irq;
+
+	mtk_smmu_wp_setup(wp);
+
+	/* Release the sources that an earlier boot stage left latched */
+	pending = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
+	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS)
+		mtk_smmu_wp_ack_source(wp, src);
+
+	info.host_data = wp;
+	wp->domain = devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(wp->domain))
+		return PTR_ERR(wp->domain);
+
+	irq_set_chained_handler_and_data(parent_irq, mtk_smmu_wp_handler, wp);
+
+	return 0;
+}
+
+IRQCHIP_PLATFORM_DRIVER_BEGIN(mtk_smmu_wp)
+IRQCHIP_MATCH("mediatek,mt8196-mm-smmu-wp", mtk_smmu_wp_probe)
+IRQCHIP_PLATFORM_DRIVER_END(mtk_smmu_wp)

-- 
2.43.0

