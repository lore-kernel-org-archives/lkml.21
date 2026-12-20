Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781459;
	b=HL+6uyi+wzi2iUrfiUUtMRGXeH8ubfRkhs75uWa4n00fnLKzaJz06mb4ZHHvdcnjnmkY
	 2ZfwVkOasCrHbb2fBpOTiERf7UXaab0zk0ad5TAaPcrTBkU+K1rTOOR6Vyc1iafMJ1lcq
	 sCpjL334dCwYi2KA193xpM43c6mM9dMkoSjX4ckvZ1ZLwgzXlm73yGAYHnNpoqENufs0R
	 26hbtiJWiXBslTN9wKJD76Wa1manFuWQqWTyE36tOAyRf9S2kKVu8taBmCsIwV6tmnpr3
	 pVv+9SARKYMC4JL+UBeICkazhXRUsQtWtaDs0p/1BqmTnX25dF/dqMgF6OpUKHI2XSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781459;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=0WmTKxX3Ioc68+3Alqhqom6KqJ/ghBkAvNlhwp/gy5E=;
	b=sAVD107mJAGLCkRPxaNefRlWvli7xGHi5exUhZ8NRDXGB1V7pf/VtpZEKhJ8Vmizi+Kb
	 lGmgrH2NINHkhrB0tFoeHC4Npw5eJ3n+jf9ewTMfkV38W3577aWHj6lOtJoGe5c+oxQhc
	 Nzdu2ADq9q8X7toHTVP7PWyKmUlyTFl+puTQNRxS8iZy7ATXc9e1avGwwqhTz3O/f82wG
	 uhaAmiDw/jelBPHGmyqui1j51vQjiZMkIIMXixmtxeIh2dzj0aztV6nfGZKCmJC1sh0aM
	 AWngP800ZdNe0+yz9yiQIUmq6eVkByrqlME33B0H51Dx10gbAUK6euA7Kjt8vwETp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mg4vZpAK;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91429606A32F;
	Sun, 20 Dec 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91429606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mg4vZpAK
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BKFi8Vq94057693, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797781449; bh=0WmTKxX3Ioc68+3Alqhqom6KqJ/ghBkAvNlhwp/gy5E=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=mg4vZpAKQMfOOVlSIFSy31+flnB3+q5Ja1F8G3Nh+o7wd1LzroPuwsz31cu+5GDVK
	 /j7eIEN1C6nRMqd7Ky1JV1uMaVzPiFgXN0Rt7KyX8Yb8Zi1yFHXIhXn/cRpzlFcV6L
	 KVFscp74VAc5AlBjVkxKopYgRkMBv0XTsd82uYUxvTlBlPnOUkbVMAtzf1drJMyZRW
	 Mj2+G7CD2PSpAnH6J4OzO6xeouJENJzDATkd5NIJIB/wcwH2tRc2sT5qcxukfYBH8S
	 NrcWFbwMrfDGhwa+u04pRF4oAzdhec6NEEtQ+R1DwbhOIfVhEGEU+yb0/nhs8jBWFd
	 T6jdqWd3LjTKg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BKFi8Vq94057693
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 23:44:09 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 23:44:09 +0800
Received: from cn1dhc-k02 (172.21.252.101) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Sun, 20 Dec 2026 23:44:09 +0800
From: Yu-Chun Lin <eleanor.lin@realtek.com>
To: <lee@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <tglx@kernel.org>, <radu@rendec.net>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.tai@realtek.com>,
	<cy.huang@realtek.com>, <stanley_chang@realtek.com>,
	<eleanor.lin@realtek.com>
Subject: [PATCH v6 2/6] irqchip/realtek-intc-common: Add basic support for Realtek DHC SoCs
Date: Sun, 20 Dec 2026 23:44:04 +0800
Message-ID: <20261220154408.2351892-3-eleanor.lin@realtek.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220154408.2351892-1-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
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
Content-Type: text/plain

From: James Tai <james.tai@realtek.com>

Realtek DHC (Digital Home Center) SoCs share a common interrupt controller
design. Introduce a universal interrupt controller driver to provide
support for various variants within the Realtek DHC SoC family.

The common code introduces 'struct realtek_intc_desc' to describe one or
more sets of interrupt status and enable registers and allow the common
code to support both single- and multi-bank interrupt controllers.

There is a hardware routing quirk to be aware of:
Some peripherals have their interrupt lines routed directly to the GIC but
still share the same status register within this IRQ MUX. To prevent the
MUX handler from clearing and stealing these interrupts from the direct
GIC handler, the driver employs a mask mapping array
('isr_to_scpu_int_en_mask').

In addition, to handle wire-OR shared interrupts, this driver introduces a
'shared_irq_mask' in 'struct realtek_intc_desc'. It allows the driver to
dynamically register shared lines using devm_request_irq() with
'IRQF_SHARED | IRQF_NO_THREAD'.

Signed-off-by: James Tai <james.tai@realtek.com>
Co-developed-by: Yu-Chun Lin <eleanor.lin@realtek.com>
Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
---
Changes in v6:
- Access the registers through a local regmap with use_raw_spinlock
  (devm_regmap_init_mmio()) instead of syscon_node_to_regmap().
- Clear the ISR bit in ->irq_ack so dispatched interrupts are acked by the
  core flow handler, and clear ISR bits that cannot be dispatched in the
  demux loop.
- Use guard_chained_irq(), generic_handle_demux_domain_irq()
  and devm_irq_domain_create_linear().
- Add SMP interrupt affinity support via ->irq_pre_redirect and
  irq_chip_redirect_set_affinity(). The parent line is released on
  the CPU that took it before the handler is redirected.
- Add ->irq_set_wake() and keep the enable bits of wakeup sources set
  across suspend instead of gating the whole bank.  The wakeup itself
  is performed by the always-on PCPU.
- Don't clear the ISR status register in resume, so a wakeup
  event latched during suspend is still dispatched and acked afterwards.
- Add write-enable (scpu_int_en_we) handling to all enable-register
  updates.
---
 MAINTAINERS                               |   1 +
 drivers/irqchip/Kconfig                   |   5 +
 drivers/irqchip/Makefile                  |   1 +
 drivers/irqchip/irq-realtek-intc-common.c | 429 ++++++++++++++++++++++
 drivers/irqchip/irq-realtek-intc-common.h | 106 ++++++
 5 files changed, 542 insertions(+)
 create mode 100644 drivers/irqchip/irq-realtek-intc-common.c
 create mode 100644 drivers/irqchip/irq-realtek-intc-common.h

diff --git a/MAINTAINERS b/MAINTAINERS
index f6175355444c..72820d45bc64 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3566,6 +3566,7 @@ F:	Documentation/devicetree/bindings/arm/realtek.yaml
 F:	arch/arm/boot/dts/realtek/
 F:	arch/arm/mach-realtek/
 F:	arch/arm64/boot/dts/realtek/
+F:	drivers/irqchip/irq-realtek-intc-common.*
 F:	drivers/pinctrl/realtek/
 
 ARM/RISC-V/RENESAS ARCHITECTURE
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 1620a57d3e14..e3021d12db29 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -282,6 +282,11 @@ config RDA_INTC
 	bool
 	select IRQ_DOMAIN
 
+config REALTEK_DHC_INTC
+	tristate
+	select IRQ_DOMAIN
+	select REGMAP_MMIO
+
 config RENESAS_INTC_IRQPIN
 	bool "Renesas INTC External IRQ Pin Support" if COMPILE_TEST
 	select IRQ_DOMAIN
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index 16a5fd126c9a..c049def2afec 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -48,6 +48,7 @@ obj-$(CONFIG_IRQ_MIPS_CPU)		+= irq-mips-cpu.o
 obj-$(CONFIG_IXP4XX_IRQ)		+= irq-ixp4xx.o
 obj-$(CONFIG_JCORE_AIC)			+= irq-jcore-aic.o
 obj-$(CONFIG_RDA_INTC)			+= irq-rda-intc.o
+obj-$(CONFIG_REALTEK_DHC_INTC)		+= irq-realtek-intc-common.o
 obj-$(CONFIG_RENESAS_INTC_IRQPIN)	+= irq-renesas-intc-irqpin.o
 obj-$(CONFIG_RENESAS_IRQC)		+= irq-renesas-irqc.o
 obj-$(CONFIG_RENESAS_RZA1_IRQC)		+= irq-renesas-rza1.o
diff --git a/drivers/irqchip/irq-realtek-intc-common.c b/drivers/irqchip/irq-realtek-intc-common.c
new file mode 100644
index 000000000000..22b7ddbbf817
--- /dev/null
+++ b/drivers/irqchip/irq-realtek-intc-common.c
@@ -0,0 +1,429 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Realtek DHC SoCs interrupt controller driver
+ *
+ * Copyright (c) 2023-2026 Realtek Semiconductor Corporation
+ */
+
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/irqdomain.h>
+#include <linux/irqchip/chained_irq.h>
+#include <linux/module.h>
+#include <linux/atomic.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
+
+#include "irq-realtek-intc-common.h"
+
+static void realtek_intc_irq_clear(struct realtek_intc_data *data,
+				   unsigned int bank_idx, unsigned int irq_bit)
+{
+	const struct realtek_intc_info *bank_info = &data->desc->banks[bank_idx];
+
+	regmap_write(data->base, bank_info->isr_offset, BIT(irq_bit));
+}
+
+static void realtek_intc_irq_clear_data(struct irq_data *d)
+{
+	realtek_intc_irq_clear(irq_data_get_irq_chip_data(d), d->hwirq / 32, d->hwirq % 32);
+}
+
+static u32 realtek_intc_enable_mask(const struct realtek_intc_info *bank_info)
+{
+	unsigned int i;
+	u32 mask = 0;
+
+	for (i = 0; i < 32; i++) {
+		u32 enable = bank_info->isr_to_scpu_int_en_mask[i];
+
+		if (enable && enable != IRQ_ALWAYS_ENABLED)
+			mask |= enable;
+	}
+
+	return mask;
+}
+
+static int realtek_intc_update_enable(struct realtek_intc_data *data,
+				      const struct realtek_intc_info *bank_info,
+				      u32 mask, u32 value)
+{
+	u32 we = 0;
+
+	if (bank_info->scpu_int_en_we)
+		we = mask << 1;
+
+	return regmap_update_bits(data->base, bank_info->scpu_int_en_offset,
+				  mask | we, (value & mask) | we);
+}
+
+static bool realtek_intc_dispatch(struct realtek_intc_subset_data *subset_data)
+{
+	const struct realtek_intc_info *bank_info = subset_data->bank_info;
+	struct realtek_intc_data *data = subset_data->common;
+	u32 ints, inte, mask, val;
+	irq_hw_number_t hwirq;
+	bool handled = false;
+	int irq;
+
+	if (regmap_read(data->base, bank_info->isr_offset, &val))
+		return false;
+
+	ints = val & subset_data->subset_mask->ints_mask;
+	if (!ints)
+		return false;
+
+	if (regmap_read(data->base, bank_info->scpu_int_en_offset, &inte))
+		return false;
+
+	while (ints) {
+		irq = __ffs(ints);
+		ints &= ~BIT(irq);
+
+		mask = bank_info->isr_to_scpu_int_en_mask[irq];
+		if (mask != IRQ_ALWAYS_ENABLED && !(inte & mask))
+			continue;
+
+		hwirq = (subset_data->bank_idx * 32) + irq;
+
+		if (!generic_handle_demux_domain_irq(data->domain, hwirq))
+			realtek_intc_irq_clear(data, subset_data->bank_idx, irq);
+
+		handled = true;
+	}
+
+	return handled;
+}
+
+static void realtek_intc_handler(struct irq_desc *desc)
+{
+	struct realtek_intc_subset_data *subset_data = irq_desc_get_handler_data(desc);
+	struct irq_chip *chip = irq_desc_get_chip(desc);
+
+	guard_chained_irq(chip, desc);
+	realtek_intc_dispatch(subset_data);
+}
+
+static irqreturn_t realtek_intc_shared_handler(int irq, void *dev_id)
+{
+	struct realtek_intc_subset_data *subset_data = dev_id;
+
+	if (realtek_intc_dispatch(subset_data))
+		return IRQ_HANDLED;
+
+	return IRQ_NONE;
+}
+
+static void realtek_intc_irq_set_enable(struct irq_data *data, bool enable)
+{
+	struct realtek_intc_data *intc_data = irq_data_get_irq_chip_data(data);
+	const struct realtek_intc_info *bank_info;
+	unsigned int bank_idx, bit_idx;
+	u32 mask;
+
+	bank_idx = data->hwirq / 32;
+	bit_idx  = data->hwirq % 32;
+
+	bank_info = &intc_data->desc->banks[bank_idx];
+
+	mask = bank_info->isr_to_scpu_int_en_mask[bit_idx];
+	if (!mask || mask == IRQ_ALWAYS_ENABLED)
+		return;
+
+	realtek_intc_update_enable(intc_data, bank_info, mask, enable ? mask : 0);
+}
+
+static void realtek_intc_mask_irq(struct irq_data *data)
+{
+	realtek_intc_irq_set_enable(data, false);
+}
+
+static void realtek_intc_unmask_irq(struct irq_data *data)
+{
+	realtek_intc_irq_set_enable(data, true);
+}
+
+static int realtek_intc_set_wake(struct irq_data *data, unsigned int on)
+{
+	struct realtek_intc_data *intc_data = irq_data_get_irq_chip_data(data);
+	const struct realtek_intc_info *bank_info;
+	unsigned int bank_idx, bit_idx;
+	u32 mask;
+
+	bank_idx = data->hwirq / 32;
+	bit_idx  = data->hwirq % 32;
+	bank_info = &intc_data->desc->banks[bank_idx];
+
+	mask = bank_info->isr_to_scpu_int_en_mask[bit_idx];
+	if (!mask)
+		return -EINVAL;
+
+	if (mask == IRQ_ALWAYS_ENABLED)
+		return 0;
+
+	if (on)
+		atomic_or(mask, &intc_data->wake_active[bank_idx]);
+	else
+		atomic_andnot(mask, &intc_data->wake_active[bank_idx]);
+
+	return 0;
+}
+
+static const struct irq_chip realtek_intc_chip = {
+	.name			= "realtek-intc",
+	.irq_ack		= realtek_intc_irq_clear_data,
+#ifdef CONFIG_SMP
+	.irq_pre_redirect	= realtek_intc_mask_irq,
+	.irq_set_affinity	= irq_chip_redirect_set_affinity,
+#endif
+	.irq_mask		= realtek_intc_mask_irq,
+	.irq_unmask		= realtek_intc_unmask_irq,
+	.irq_set_wake		= realtek_intc_set_wake,
+};
+
+static int realtek_intc_domain_map(struct irq_domain *d, unsigned int irq, irq_hw_number_t hw)
+{
+	struct realtek_intc_data *data = d->host_data;
+
+	irq_set_chip_and_handler(irq, &realtek_intc_chip, handle_level_irq);
+	irq_set_chip_data(irq, data);
+
+	return 0;
+}
+
+static int realtek_intc_xlate(struct irq_domain *d, struct device_node *ctrlr,
+			      const u32 *intspec, unsigned int intsize,
+			      unsigned long *out_hwirq, unsigned int *out_type)
+{
+	if (intsize < 1) {
+		return -EINVAL;
+	} else if (intsize < 2) {
+		*out_hwirq = intspec[0];
+	} else {
+		if (intspec[1] >= 32)
+			return -EINVAL;
+
+		*out_hwirq = (intspec[0] * 32) + intspec[1];
+	}
+
+	*out_type = IRQ_TYPE_NONE;
+
+	return 0;
+}
+
+static const struct irq_domain_ops realtek_intc_domain_ops = {
+	.xlate = realtek_intc_xlate,
+	.map   = realtek_intc_domain_map,
+};
+
+static int realtek_intc_subset(struct platform_device *dev, struct realtek_intc_data *data,
+			       unsigned int bank_idx, unsigned int subset_idx,
+			       unsigned int parent_irq_idx)
+{
+	struct realtek_intc_subset_data *subset_data = &data->subset_data[parent_irq_idx];
+	const struct realtek_intc_info *bank_info = &data->desc->banks[bank_idx];
+	const struct realtek_intc_mask *mask = &bank_info->subset_mask[subset_idx];
+	int irq, ret;
+	bool is_shared;
+
+	irq = platform_get_irq(dev, parent_irq_idx);
+	if (irq < 0)
+		return irq;
+
+	subset_data->common = data;
+	subset_data->subset_mask = mask;
+	subset_data->bank_info = bank_info;
+	subset_data->bank_idx = bank_idx;
+	subset_data->parent_irq = irq;
+
+	is_shared = !!(data->desc->shared_irq_mask & BIT(parent_irq_idx));
+
+	if (is_shared) {
+		ret = devm_request_irq(&dev->dev, irq, realtek_intc_shared_handler,
+				       IRQF_SHARED | IRQF_NO_THREAD, dev_name(&dev->dev),
+				       subset_data);
+		if (ret)
+			dev_err(&dev->dev, "failed to request shared irq %d\n", irq);
+
+		return ret;
+	}
+
+	irq_set_chained_handler_and_data(irq, realtek_intc_handler, subset_data);
+
+	return 0;
+}
+
+int realtek_intc_suspend(struct device *dev)
+{
+	struct realtek_intc_data *data = dev_get_drvdata(dev);
+	const struct realtek_intc_desc *desc = data->desc;
+	unsigned int i = 0;
+	int ret;
+
+	for (; i < desc->bank_num; i++) {
+		const struct realtek_intc_info *info = &desc->banks[i];
+
+		ret = regmap_read(data->base, info->scpu_int_en_offset, &data->saved_en[i]);
+		if (ret) {
+			dev_err(dev, "Failed to suspend bank %u (ret = %d)\n", i, ret);
+			return ret;
+		}
+	}
+
+	for (i = 0; i < desc->bank_num; i++) {
+		const struct realtek_intc_info *info = &desc->banks[i];
+		u32 mask = realtek_intc_enable_mask(info);
+		u32 wake = atomic_read(&data->wake_active[i]);
+
+		ret = realtek_intc_update_enable(data, info, mask,
+						 data->saved_en[i] & wake);
+		if (ret)
+			dev_warn(dev, "Failed to gate bank %u (ret = %d)\n", i, ret);
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(realtek_intc_suspend);
+
+int realtek_intc_resume(struct device *dev)
+{
+	struct realtek_intc_data *data = dev_get_drvdata(dev);
+	const struct realtek_intc_desc *desc = data->desc;
+	unsigned int i = 0;
+	int ret;
+
+	for (; i < desc->bank_num; i++) {
+		const struct realtek_intc_info *info = &desc->banks[i];
+		u32 mask = realtek_intc_enable_mask(info);
+
+		ret = realtek_intc_update_enable(data, info, mask, data->saved_en[i]);
+		if (ret) {
+			dev_err(dev, "Failed to resume bank %u (ret = %d)\n", i, ret);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(realtek_intc_resume);
+
+static const struct regmap_config realtek_intc_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.fast_io = true,
+	.use_raw_spinlock = true,
+};
+
+static void realtek_intc_teardown_irqs(struct realtek_intc_data *data,
+				       struct device *dev,
+				       unsigned int count)
+{
+	for (unsigned int i = 0; i < count; i++) {
+		if (data->desc->shared_irq_mask & BIT(i)) {
+			devm_free_irq(dev, data->subset_data[i].parent_irq,
+				      &data->subset_data[i]);
+		} else {
+			irq_set_chained_handler_and_data(data->subset_data[i].parent_irq,
+							 NULL, NULL);
+		}
+	}
+}
+
+int realtek_intc_probe(struct platform_device *pdev, const struct realtek_intc_desc *desc)
+{
+	struct realtek_intc_data *data;
+	struct device *dev = &pdev->dev;
+	struct device_node *node = dev->of_node;
+	void __iomem *regs;
+	struct resource *res;
+	unsigned int total_subset_num = 0;
+	int ret, parent_irq = 0;
+
+	for (unsigned int i = 0; i < desc->bank_num; i++)
+		total_subset_num += desc->banks[i].subset_num;
+
+	data = devm_kzalloc(dev, struct_size(data, subset_data, total_subset_num),
+			    GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->saved_en = devm_kcalloc(dev, desc->bank_num, sizeof(*data->saved_en), GFP_KERNEL);
+	if (!data->saved_en)
+		return -ENOMEM;
+
+	data->wake_active = devm_kcalloc(dev, desc->bank_num, sizeof(*data->wake_active),
+					 GFP_KERNEL);
+	if (!data->wake_active)
+		return -ENOMEM;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res) {
+		dev_err(dev, "Failed to get memory resource\n");
+		return -EINVAL;
+	}
+
+	regs = devm_ioremap(dev, res->start, resource_size(res));
+	if (!regs) {
+		dev_err(dev, "Failed to ioremap shared memory\n");
+		return -ENOMEM;
+	}
+
+	data->base = devm_regmap_init_mmio(dev, regs, &realtek_intc_regmap_config);
+	if (IS_ERR(data->base)) {
+		dev_err(dev, "Failed to init regmap\n");
+		return PTR_ERR(data->base);
+	}
+
+	data->desc = desc;
+
+	data->domain = devm_irq_domain_create_linear(dev, of_fwnode_handle(node),
+						     32 * desc->bank_num,
+						     &realtek_intc_domain_ops, data);
+	if (!data->domain)
+		return -ENOMEM;
+
+	for (unsigned int i = 0; i < desc->bank_num; i++) {
+		const struct realtek_intc_info *info = &desc->banks[i];
+
+		for (unsigned int j = 0; j < info->subset_num; j++) {
+			ret = realtek_intc_subset(pdev, data, i, j, parent_irq);
+			if (ret < 0) {
+				dev_err(dev, "failed to init bank %u subset %u: %d\n",
+					i, j, ret);
+				goto irq_domain_cleanup;
+			}
+
+			parent_irq++;
+		}
+	}
+
+	platform_set_drvdata(pdev, data);
+
+	return 0;
+
+irq_domain_cleanup:
+	realtek_intc_teardown_irqs(data, dev, parent_irq);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(realtek_intc_probe);
+
+void realtek_intc_remove(struct platform_device *pdev)
+{
+	struct realtek_intc_data *data = platform_get_drvdata(pdev);
+	const struct realtek_intc_desc *desc = data->desc;
+	struct device *dev = &pdev->dev;
+	unsigned int count = 0;
+
+	for (unsigned int i = 0; i < desc->bank_num; i++)
+		count += desc->banks[i].subset_num;
+
+	realtek_intc_teardown_irqs(data, dev, count);
+}
+EXPORT_SYMBOL_GPL(realtek_intc_remove);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Realtek DHC SoC Interrupt Controller Driver");
diff --git a/drivers/irqchip/irq-realtek-intc-common.h b/drivers/irqchip/irq-realtek-intc-common.h
new file mode 100644
index 000000000000..c2db5daeee3d
--- /dev/null
+++ b/drivers/irqchip/irq-realtek-intc-common.h
@@ -0,0 +1,106 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2023-2026 Realtek Semiconductor Corporation
+ */
+
+#ifndef _IRQ_REALTEK_INTC_COMMON_H
+#define _IRQ_REALTEK_INTC_COMMON_H
+
+#include <linux/atomic.h>
+#include <linux/bits.h>
+#include <linux/limits.h>
+#include <linux/types.h>
+
+/**
+ * struct realtek_intc_mask - The mask of an interrupt subset.
+ * @ints_mask: The interrupt mask.
+ */
+struct realtek_intc_mask {
+	u32	ints_mask;
+};
+
+/**
+ * struct realtek_intc_info - Configuration information for a single interrupt bank.
+ * @subset_mask:		The masks of the interrupt subsets.
+ * @subset_num:			The number of interrupt subsets.
+ * @isr_offset:			The offset of the interrupt status register.
+ * @scpu_int_en_offset:		The offset of the interrupt enable register.
+ * @scpu_int_en_we:		Set when the SCPU interrupt enable register is
+ *				write-gated: each enable bit n needs the
+ *				adjacent write-enable bit n + 1 written as 1
+ *				in the same write, or the hardware ignores the
+ *				update. That leaves only bits 30:0 for enable
+ *				bits.
+ * @isr_to_scpu_int_en_mask:	The array mapping ISR bit indices to the SCPU interrupt
+ *				enable masks. Use IRQ_ALWAYS_ENABLED for interrupt
+ *				that do not require an enable check.
+ */
+struct realtek_intc_info {
+	const struct realtek_intc_mask	*subset_mask;
+	int				subset_num;
+	unsigned int			isr_offset;
+	unsigned int			scpu_int_en_offset;
+	bool				scpu_int_en_we;
+	const u32			*isr_to_scpu_int_en_mask;
+};
+
+/**
+ * struct realtek_intc_subset_data - The data of interrupt subset.
+ * @parent_irq:		The upstream interrupt source number.
+ * @bank_idx:		The index of the interrupt bank this subset belongs to.
+ * @bank_info:		The configuration information of the specific interrupt bank.
+ * @subset_mask:	The subset interrupt masks.
+ * @common:		The configuration data of the main interrupt controller.
+ */
+struct realtek_intc_subset_data {
+	int				parent_irq;
+	unsigned int			bank_idx;
+	const struct realtek_intc_info *bank_info;
+	const struct realtek_intc_mask	*subset_mask;
+	struct realtek_intc_data	*common;
+};
+
+/**
+ * struct realtek_intc_desc - Hardware description.
+ * @banks:		Array of interrupt bank configurations.
+ * @bank_num:		The number of interrupt banks.
+ * @shared_irq_mask:	Bitmask indicating which parent interrupts are shared.
+ *			(e.g., BIT(0) means parent IRQ index 0 is shared)
+ */
+struct realtek_intc_desc {
+	const struct realtek_intc_info	*banks;
+	unsigned int			bank_num;
+	u32				shared_irq_mask;
+};
+
+/**
+ * struct realtek_intc_data - The configuration data for interrupt controller driver.
+ * @base:		Regmap for the interrupt registers.
+ * @desc:		The hardware description of this interrupt controller instance.
+ * @domain:		Interrupt domain of the interrupt controller.
+ * @saved_en:		Array storing the state of the interrupt enable registers for each bank.
+ * @wake_active:	Per-bank masks of the SCPU interrupt enable bits which have to
+ *			stay enabled across system suspend to act as wakeup sources.
+ *			Shared by all interrupts of a bank, hence updated atomically.
+ * @subset_data:	The data for the interrupt subset.
+ */
+struct realtek_intc_data {
+	struct regmap				*base;
+	const struct realtek_intc_desc		*desc;
+	struct irq_domain			*domain;
+	unsigned int				*saved_en;
+	atomic_t				*wake_active;
+	struct realtek_intc_subset_data		subset_data[];
+};
+
+#define IRQ_ALWAYS_ENABLED	U32_MAX
+
+struct device;
+struct platform_device;
+
+int realtek_intc_probe(struct platform_device *pdev, const struct realtek_intc_desc *desc);
+void realtek_intc_remove(struct platform_device *pdev);
+int realtek_intc_suspend(struct device *dev);
+int realtek_intc_resume(struct device *dev);
+
+#endif /* _IRQ_REALTEK_INTC_COMMON_H */
-- 
2.43.0

