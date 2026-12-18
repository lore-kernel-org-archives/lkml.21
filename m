Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556993;
	b=WEncMBUWTyYNN1LcYpdTkalJAl8X//ACOOUPX5OQeAdoe1RzrP12ThlTJ2xFrkLRQwZV
	 cLYd5WSMg9yoz8g1rXU7zlJYW69dVD65qswsuneujvXRbzCu1IZn3//SId4HX8Tn1hay5
	 fH6jZeJvVh0MtTu6hQlbOn1U6/J7JBvcQspl6FUQL0SFqrfHveRj2tsxMJtl831DokAph
	 X1WYk2q+kYuGX+Oe1QJr8SNXEA9WvCvqgdiPrCUCzEo2lIGTEQLHaLkT/4rv9PSReNj1o
	 BXgnAPe0STUFL9kSPl6alWRbr9aPrqYzIMUe2rcQldkF3JI+5EwOf3ApIFPkuMFmtBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9/1cF4YT2BmNdaepxGo9gIU7NWU1/6s/9Q6muorDKHo=;
	b=bzGNpM7CeKX6VfH3c38AKolNSMpDRHmWtKh8QZi+6j2+pEnMRX/OsnqYP05vvqbyJJG1
	 WB4zTtl1CTJmtVQLEQKQ4iqk6LpfqEZInAZijl75sYmxgroCkU5R6puIYzvs8FyZ9FZM2
	 PtVmi4h8Xjc9r8XDBk5cidpkyz4KuV9TqitS/CePXKQcdnRUFa6+xPt5OXB2I8MuQSzpD
	 3vXwvFVj+YAKIfdKACah0U5OnEiidW0D1qvGHOUvcxTgeyRiArtzJaQ4GD9Xbkau8fAs8
	 /3EqcTeE2pEhzpjH5jzZ0L0CyPqS8FvGE9d7G8b3w15it7WWBAftf+rc6dX68YiF4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1AocIrH;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619FB606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619FB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1AocIrH
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f533bc59c2so9174795ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556993; x=1798161793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/1cF4YT2BmNdaepxGo9gIU7NWU1/6s/9Q6muorDKHo=;
        b=Q1AocIrHw2/XXrGzhCi/ozFcG4HkSNMS6wCC4E4rDXbWsXWJspRnp4qDQuR8Bm5VQp
         PWxvD7fAsPjHoV2nHYfBw7FeL3vLYfKnwfhBNcRu5VZyq4bXJ2ZkQsCBC8N5pL06fLjf
         81lHQ9JwiUoh4MwExSjUL4ESQWVNiOHaGNZZxAO84qNrPLcXYBrexm6ds9udI51p2Bd3
         r+zFFGxlgce2dV6u63OECYkIfdrplH+a6RXthqjEoDZL6DwMK0gPGeF3CMalNEgFlZqQ
         WZHQlArKcXq6qKB6wu4G6jzZv5tg6HgKWLl6fjfOhOP96n3UOFbTeAatnOf5xNuk5JAg
         rQyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556993; x=1798161793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/1cF4YT2BmNdaepxGo9gIU7NWU1/6s/9Q6muorDKHo=;
        b=yeKwqZiWPkahxZ8wPatEGf/b+RKwtxk7hcJDxkVOd9Xz/4Gg9nG+Kh302hA6ukNMYO
         NanJmKvqxR/AJAPqc7U5ImVA0IchgPFlvGJO9mRK0Ph6YUuSP1fmm9pH8UUhAGac3OV3
         rQFC37CXJehxEeDe+k17M9sTTOkWygiooZ+G3/e5V55IpIX5ElX57sxDExYFH3xktX6b
         HDkwJyOAYzELoUYLMUOD9buuGXThhr3ShsmuWvklI0YHdGx87Ejrsg+a7jULLR7+3lqt
         caooEysl0O/WXhMWPdp5t0JfGkHz4Lgt1uHyqIMCALqUKd2NsuVEeiVt+RSYIkU4rkpW
         zMhg==
X-Forwarded-Encrypted: i=1; AL+hErFM30kQ2GUy7BwMyFGzSuoTat77LAcuBQeToRgwQxPM3F9PVT8tOuXNLdqW86W/tYoo8tFiq0rPCL2N01k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsEBMMzQrj3y1uKLNeMeRD9vMLk7AixVZrTv2mMt5Btl7sMCUd
	aaaiScgFM+Z2clFhBIXzdD716Ez5WPzyxtajCn4fVM7XHsMDMBiUsTGG
X-Gm-Gg: AZFdTZdYTDB7Lvl4GNTFECwMztpuMJzRI2c2HxlWmY1/dVW3mXuWJjr/rIs5bUuFruo
	6aJeg2x1GKJk+jRvD06XEImF2ADZmLRWzUgIQXtBTYsVGdhRhGeXEemCVNaXXBG8MRaGxj35Ewl
	tJQbXn2QZO4sXKoNFa/z+aQznY7u4uLcz3IjuTUihTP4DfP7mxOhye47v677rfTjtLySfPtrwMa
	ybrMDMqHmnt8wuTnIUfpl4ccwN9xbdwLV2X4IzFvKTOLY5NiCC14mdioQfLoPpA9EpQZXbND/97
	NV6WvwygYjszgAl0l4V5zsm4R25BTMRnWgZeiGWYWUtmBeA96m4A2hNCI3eVQ+pZXbSS6vpNW0V
	W2sXqX4b9HKNTitk2HGvPa5pp3KXVPc1nnbyc2cAVxPdrVvPYaEYJggMqzQ02imsg5EsaGCn553
	/vtihii/WDDdSMb44zUs/cFkzCua+9F9UEYH17aEUxzgHXF7v1vdJVg8bLcfsXK4w2MG71vWXEG
	wnH0Qt6KJexUY0lUA0dU39horsrkGkJn2Vs4Vp/wgWteU3SZGV/GGubxS0IqluzMkJrGv9U+TpM
	p9iZ6w/nFVKRdm5DDmGoahghzA2bjLszkg0CtA45EJ7vZVKg
X-Received: by 2002:a17:903:2285:b0:2f4:1e89:522b with SMTP id d9443c01a7336-2f56b684e2amr4628865ad.50.1797556992417;
        Thu, 17 Dec 2026 17:23:12 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52bf8788esm52894885ad.11.2026.12.17.17.23.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:23:12 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Anup Patel <anup@brainfault.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	"GUO Ren (XuanTie)" <guoren@kernel.org>,
	Hui Wang <hui.wang@canonical.com>,
	Deepak Gupta <debug@rivosinc.com>,
	Drew Fustini <fustini@kernel.org>,
	Jisheng Zhang <jszhang@kernel.org>,
	Charles Mirabile <cmirabil@redhat.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Rui Qi <qirui.001@bytedance.com>,
	Osama Abdelkader <osama.abdelkader@gmail.com>
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>,
	Guodong Xu <guodong.xu@oss.qualcomm.com>
Subject: [RFC PATCH] RISC-V: Add priority check to IPI device
Date: Fri, 18 Dec 2026 09:22:40 +0800
Message-ID: <20261218012242.105521-1-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When a SoC both uses IMSIC and ACLINT SSWI device, the used IPI device
depends on which device appears first in the devicetree. It will cause
undesired behavior like the closed link mentioned.

Add a priority to each IPI device, so every interrupt controller can
register its own IPI device, and the architecture can decide which
one to used.

Reported-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
Closes: https://lore.kernel.org/all/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com/
Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 arch/riscv/include/asm/smp.h            |  33 ++++++-
 arch/riscv/kernel/Makefile              |   1 +
 arch/riscv/kernel/ipi.c                 | 103 ++++++++++++++++++++++
 arch/riscv/kernel/irq.c                 |   1 +
 arch/riscv/kernel/sbi-ipi.c             |  75 +++++++---------
 drivers/irqchip/irq-aclint-sswi.c       |  71 +++++----------
 drivers/irqchip/irq-riscv-imsic-early.c | 109 ++++++++++++++----------
 include/linux/cpuhotplug.h              |   3 +-
 8 files changed, 257 insertions(+), 139 deletions(-)
 create mode 100644 arch/riscv/kernel/ipi.c

diff --git a/arch/riscv/include/asm/smp.h b/arch/riscv/include/asm/smp.h
index bed39fff1f8a..7b92989a7051 100644
--- a/arch/riscv/include/asm/smp.h
+++ b/arch/riscv/include/asm/smp.h
@@ -12,6 +12,7 @@
 
 #define INVALID_HARTID ULONG_MAX
 
+struct irq_desc;
 struct seq_file;
 extern unsigned long boot_cpu_hartid;
 
@@ -27,6 +28,25 @@ enum ipi_message_type {
 	IPI_MAX
 };
 
+struct riscv_ipi_device {
+	struct hlist_node node;
+	const char *name;
+
+	int priority;
+
+	unsigned int nr_ipi;
+	unsigned int irq;
+
+	void (*mux_send)(unsigned int cpu);
+
+	void (*handle)(struct irq_desc *desc);
+
+	int (*startup)(unsigned int cpu, int irq);
+	int (*teardown)(unsigned int cpu, int irq);
+
+	void (*post_setup)(bool selected);
+};
+
 #ifdef CONFIG_SMP
 
 #include <linux/jump_label.h>
@@ -60,7 +80,10 @@ void riscv_ipi_disable(void);
 /* Check if IPI interrupt numbers are available */
 bool riscv_ipi_have_virq_range(void);
 
-/* Set the IPI interrupt numbers for arch (called by irqchip drivers) */
+void riscv_ipi_register(struct riscv_ipi_device *dev);
+void ipi_init(void);
+
+/* Set the IPI interrupt numbers for arch */
 void riscv_ipi_set_virq_range(int virq, int nr);
 
 /* Check other CPUs stop or not */
@@ -111,6 +134,14 @@ static inline bool riscv_ipi_have_virq_range(void)
 	return false;
 }
 
+static inline void riscv_ipi_register(struct riscv_ipi_device *dev)
+{
+}
+
+static inline void ipi_init(void)
+{
+}
+
 static inline void riscv_ipi_set_virq_range(int virq, int nr)
 {
 }
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547..7f92ef39d5b3 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -86,6 +86,7 @@ obj-$(CONFIG_RISCV_ISA_V)	+= vector.o
 obj-$(CONFIG_RISCV_ISA_V)	+= kernel_mode_vector.o
 obj-$(CONFIG_SMP)		+= smpboot.o
 obj-$(CONFIG_SMP)		+= smp.o
+obj-$(CONFIG_SMP)		+= ipi.o
 obj-$(CONFIG_SMP)		+= cpu_ops.o
 
 obj-$(CONFIG_RISCV_BOOT_SPINWAIT) += cpu_ops_spinwait.o
diff --git a/arch/riscv/kernel/ipi.c b/arch/riscv/kernel/ipi.c
new file mode 100644
index 000000000000..7d491d81eca4
--- /dev/null
+++ b/arch/riscv/kernel/ipi.c
@@ -0,0 +1,103 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Multiplex several IPIs over a single HW IPI.
+ *
+ * Copyright (c) 2022 Ventana Micro Systems Inc.
+ */
+
+#define pr_fmt(fmt) "riscv: ipi: " fmt
+#include <linux/cpu.h>
+#include <linux/init.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
+#include <linux/list.h>
+#include <asm/smp.h>
+
+static __ro_after_init HLIST_HEAD(ipi_devices);
+static struct riscv_ipi_device *ipi_candidate __initdata;
+static const struct riscv_ipi_device *device __ro_after_init;
+static int ipi_virq __ro_after_init;
+
+void __init riscv_ipi_register(struct riscv_ipi_device *ipi_device)
+{
+	if (!hlist_unhashed(&ipi_device->node))
+		return;
+
+	hlist_add_head(&ipi_device->node, &ipi_devices);
+	if (!ipi_candidate || ipi_device->priority > ipi_candidate->priority)
+		ipi_candidate = ipi_device;
+}
+
+static int ipi_starting_cpu(unsigned int cpu)
+{
+	return device->startup(cpu, ipi_virq);
+}
+
+static int ipi_dying_cpu(unsigned int cpu)
+{
+	return device->teardown(cpu, ipi_virq);
+}
+
+void __init ipi_init(void)
+{
+	struct riscv_ipi_device *ipi_device = ipi_candidate;
+	struct irq_domain *domain;
+	int virq = 0, ret;
+
+	if (!ipi_device) {
+		/* At least CLINT is always registered in M mode */
+		if (!IS_ENABLED(CONFIG_RISCV_M_MODE))
+			pr_err("unable to find available IPI devices\n");
+		return;
+	}
+
+	/* Find parent domain and register chained handler */
+	domain = irq_find_matching_fwnode(riscv_get_intc_hwnode(), DOMAIN_BUS_ANY);
+	if (!domain) {
+		pr_err("unable to find INTC IRQ domain\n");
+		goto notify;
+	}
+
+	ipi_virq = irq_create_mapping(domain, ipi_device->irq);
+	if (!ipi_virq) {
+		pr_err("unable to create INTC IRQ mapping\n");
+		goto notify;
+	}
+
+	virq = ipi_mux_create(ipi_device->nr_ipi, ipi_device->mux_send);
+	if (virq <= 0) {
+		pr_err("unable to create muxed IPIs\n");
+		goto notify;
+	}
+
+	device = ipi_device;
+
+	/* Setup chained handler to the parent domain interrupt */
+	irq_set_chained_handler(ipi_virq, ipi_device->handle);
+
+notify:
+	hlist_for_each_entry(ipi_device, &ipi_devices, node) {
+		if (ipi_device->post_setup)
+			ipi_device->post_setup(ipi_device == device);
+	}
+
+	if (!device)
+		return;
+
+	ret = cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IPI_MUX_STARTING,
+				"irqchip/riscv-ipi-mux:starting", ipi_starting_cpu,
+				device->teardown ? ipi_dying_cpu : NULL);
+	if (ret) {
+		pr_err("failed to register IPI hotplug callbacks: %d\n", ret);
+		irq_set_chained_handler(ipi_virq, NULL);
+		device = NULL;
+		return;
+	}
+
+	/* Set vIRQ range */
+	riscv_ipi_set_virq_range(virq, device->nr_ipi);
+
+	/* Announce which device is providing IPIs */
+	pr_info("providing IPIs using interrupt %d with device %s (priority %d)\n",
+		device->irq, device->name, device->priority);
+}
diff --git a/arch/riscv/kernel/irq.c b/arch/riscv/kernel/irq.c
index 017d42e778be..b843f9f3957f 100644
--- a/arch/riscv/kernel/irq.c
+++ b/arch/riscv/kernel/irq.c
@@ -153,4 +153,5 @@ void __init init_IRQ(void)
 	if (!handle_arch_irq)
 		panic("No interrupt controller found.");
 	sbi_ipi_init();
+	ipi_init();
 }
diff --git a/arch/riscv/kernel/sbi-ipi.c b/arch/riscv/kernel/sbi-ipi.c
index eeec178a9b95..76343fafce3b 100644
--- a/arch/riscv/kernel/sbi-ipi.c
+++ b/arch/riscv/kernel/sbi-ipi.c
@@ -10,14 +10,12 @@
 #include <linux/init.h>
 #include <linux/irq.h>
 #include <linux/irqchip/chained_irq.h>
-#include <linux/irqdomain.h>
 #include <asm/sbi.h>
+#include <asm/smp.h>
 
 DEFINE_STATIC_KEY_FALSE(riscv_sbi_for_rfence);
 EXPORT_SYMBOL_GPL(riscv_sbi_for_rfence);
 
-static int sbi_ipi_virq;
-
 static void sbi_ipi_handle(struct irq_desc *desc)
 {
 	struct irq_chip *chip = irq_desc_get_chip(desc);
@@ -30,57 +28,46 @@ static void sbi_ipi_handle(struct irq_desc *desc)
 	chained_irq_exit(chip, desc);
 }
 
-static int sbi_ipi_starting_cpu(unsigned int cpu)
+static int sbi_ipi_starting_cpu(unsigned int cpu, int irq)
 {
-	enable_percpu_irq(sbi_ipi_virq, irq_get_trigger_type(sbi_ipi_virq));
+	enable_percpu_irq(irq, irq_get_trigger_type(irq));
 	return 0;
 }
 
-void __init sbi_ipi_init(void)
+static void __init sbi_ipi_post_setup(bool selected)
 {
-	int virq;
-	struct irq_domain *domain;
-
-	if (riscv_ipi_have_virq_range())
+	if (!selected)
 		return;
 
-	domain = irq_find_matching_fwnode(riscv_get_intc_hwnode(),
-					  DOMAIN_BUS_ANY);
-	if (!domain) {
-		pr_err("unable to find INTC IRQ domain\n");
-		return;
-	}
-
-	sbi_ipi_virq = irq_create_mapping(domain, RV_IRQ_SOFT);
-	if (!sbi_ipi_virq) {
-		pr_err("unable to create INTC IRQ mapping\n");
-		return;
-	}
-
-	virq = ipi_mux_create(IPI_MAX, sbi_send_ipi);
-	if (virq <= 0) {
-		pr_err("unable to create muxed IPIs\n");
-		irq_dispose_mapping(sbi_ipi_virq);
-		return;
-	}
-
-	irq_set_chained_handler(sbi_ipi_virq, sbi_ipi_handle);
-
-	/*
-	 * Don't disable IPI when CPU goes offline because
-	 * the masking/unmasking of virtual IPIs is done
-	 * via generic IPI-Mux
-	 */
-	cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_SBI_IPI_STARTING,
-			  "irqchip/sbi-ipi:starting",
-			  sbi_ipi_starting_cpu, NULL);
-
-	riscv_ipi_set_virq_range(virq, IPI_MAX);
-	pr_info("providing IPIs using SBI IPI extension\n");
-
 	/*
 	 * Use the SBI remote fence extension to avoid
 	 * the extra context switch needed to handle IPIs.
 	 */
 	static_branch_enable(&riscv_sbi_for_rfence);
 }
+
+static struct riscv_ipi_device sbi_ipi_device __ro_after_init = {
+	.name		= "SBI IPI",
+	.priority	= 0,
+	.nr_ipi		= IPI_MAX,
+	.irq		= RV_IRQ_SOFT,
+	.startup	= sbi_ipi_starting_cpu,
+	.mux_send	= sbi_send_ipi,
+	/*
+	 * Don't disable IPI when CPU goes offline because
+	 * the masking/unmasking of virtual IPIs is done
+	 * via generic IPI-Mux
+	 */
+	.teardown	= NULL,
+	.handle		= sbi_ipi_handle,
+	.post_setup	= sbi_ipi_post_setup,
+};
+
+void __init sbi_ipi_init(void)
+{
+	if (IS_ENABLED(CONFIG_RISCV_SBI_V01) ||
+	    (!sbi_spec_is_0_1() && sbi_probe_extension(SBI_EXT_IPI))) {
+		riscv_ipi_register(&sbi_ipi_device);
+		pr_info("Register SBI IPI device\n");
+	}
+}
diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-aclint-sswi.c
index 34572db94f3d..11206bfff158 100644
--- a/drivers/irqchip/irq-aclint-sswi.c
+++ b/drivers/irqchip/irq-aclint-sswi.c
@@ -16,7 +16,6 @@
 #include <asm/sbi.h>
 #include <asm/vendorid_list.h>
 
-static int sswi_ipi_virq __ro_after_init;
 static DEFINE_PER_CPU(void __iomem *, sswi_cpu_regs);
 
 static void aclint_sswi_ipi_send(unsigned int cpu)
@@ -43,22 +42,33 @@ static void aclint_sswi_ipi_handle(struct irq_desc *desc)
 	chained_irq_exit(chip, desc);
 }
 
-static int aclint_sswi_starting_cpu(unsigned int cpu)
+static int aclint_sswi_starting_cpu(unsigned int cpu, int irq)
 {
-	enable_percpu_irq(sswi_ipi_virq, irq_get_trigger_type(sswi_ipi_virq));
+	enable_percpu_irq(irq, irq_get_trigger_type(irq));
 
 	return 0;
 }
 
-static int aclint_sswi_dying_cpu(unsigned int cpu)
+static int aclint_sswi_dying_cpu(unsigned int cpu, int irq)
 {
 	aclint_sswi_ipi_clear();
 
-	disable_percpu_irq(sswi_ipi_virq);
+	disable_percpu_irq(irq);
 
 	return 0;
 }
 
+static struct riscv_ipi_device sswi_ipi_device __ro_after_init = {
+	.name		= "ACLINT SSWI",
+	.priority	= 10,
+	.nr_ipi		= IPI_MAX,
+	.irq		= RV_IRQ_SOFT,
+	.mux_send	= aclint_sswi_ipi_send,
+	.startup	= aclint_sswi_starting_cpu,
+	.teardown	= aclint_sswi_dying_cpu,
+	.handle		= aclint_sswi_ipi_handle,
+};
+
 static int __init aclint_sswi_parse_irq(struct fwnode_handle *fwnode, void __iomem *reg)
 {
 	u32 contexts = of_irq_count(to_of_node(fwnode));
@@ -102,9 +112,7 @@ static int __init aclint_sswi_parse_irq(struct fwnode_handle *fwnode, void __iom
 
 static int __init aclint_sswi_probe(struct fwnode_handle *fwnode)
 {
-	struct irq_domain *domain;
 	void __iomem *reg;
-	int virq, rc;
 
 	if (!is_of_node(fwnode))
 		return -EINVAL;
@@ -116,45 +124,7 @@ static int __init aclint_sswi_probe(struct fwnode_handle *fwnode)
 	}
 
 	/* Parse SSWI setting */
-	rc = aclint_sswi_parse_irq(fwnode, reg);
-	if (rc < 0)
-		return rc;
-
-	/* If mulitple SSWI devices are present, do not register irq again */
-	if (sswi_ipi_virq)
-		return 0;
-
-	/* Find riscv intc domain and create IPI irq mapping */
-	domain = irq_find_matching_fwnode(riscv_get_intc_hwnode(), DOMAIN_BUS_ANY);
-	if (!domain) {
-		pr_err("%pfwP: Failed to find INTC domain\n", fwnode);
-		return -ENOENT;
-	}
-
-	sswi_ipi_virq = irq_create_mapping(domain, RV_IRQ_SOFT);
-	if (!sswi_ipi_virq) {
-		pr_err("unable to create ACLINT SSWI IRQ mapping\n");
-		return -ENOMEM;
-	}
-
-	/* Register SSWI irq and handler */
-	virq = ipi_mux_create(IPI_MAX, aclint_sswi_ipi_send);
-	if (virq <= 0) {
-		pr_err("unable to create muxed IPIs\n");
-		irq_dispose_mapping(sswi_ipi_virq);
-		return virq < 0 ? virq : -ENOMEM;
-	}
-
-	irq_set_chained_handler(sswi_ipi_virq, aclint_sswi_ipi_handle);
-
-	cpuhp_setup_state(CPUHP_AP_IRQ_ACLINT_SSWI_STARTING,
-			  "irqchip/aclint-sswi:starting",
-			  aclint_sswi_starting_cpu,
-			  aclint_sswi_dying_cpu);
-
-	riscv_ipi_set_virq_range(virq, IPI_MAX);
-
-	return 0;
+	return aclint_sswi_parse_irq(fwnode, reg);
 }
 
 /* generic/MIPS variant */
@@ -166,8 +136,9 @@ static int __init generic_aclint_sswi_probe(struct fwnode_handle *fwnode)
 	if (rc)
 		return rc;
 
-	/* Announce that SSWI is providing IPIs */
-	pr_info("providing IPIs using ACLINT SSWI\n");
+	pr_info("%pfwP: Register ACLINT SSWI IPI device\n", fwnode);
+
+	riscv_ipi_register(&sswi_ipi_device);
 
 	return 0;
 }
@@ -198,8 +169,10 @@ static int __init thead_aclint_sswi_probe(struct fwnode_handle *fwnode)
 	if (rc)
 		return rc;
 
+	riscv_ipi_register(&sswi_ipi_device);
+
 	/* Announce that SSWI is providing IPIs */
-	pr_info("providing IPIs using THEAD ACLINT SSWI\n");
+	pr_info("%pfwP: Register THEAD ACLINT SSWI IPI device\n", fwnode);
 
 	return 0;
 }
diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062b75..b668ee64ddbf 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -58,31 +58,10 @@ static void imsic_ipi_dying_cpu(void)
 	/* Disable IPIs for current CPU. */
 	__imsic_id_clear_enable(IMSIC_IPI_ID);
 }
-
-static int __init imsic_ipi_domain_init(void)
-{
-	int virq;
-
-	if (imsic_noipi)
-		return 0;
-
-	/* Create IMSIC IPI multiplexing */
-	virq = ipi_mux_create(IPI_MAX, imsic_ipi_send);
-	if (virq <= 0)
-		return virq < 0 ? virq : -ENOMEM;
-
-	/* Set vIRQ range */
-	riscv_ipi_set_virq_range(virq, IPI_MAX);
-
-	/* Announce that IMSIC is providing IPIs */
-	pr_info("%pfwP: providing IPIs using interrupt %d\n", imsic->global.fwnode, IMSIC_IPI_ID);
-
-	return 0;
-}
 #else
+static void imsic_ipi_send(unsigned int cpu) { }
 static void imsic_ipi_starting_cpu(void) { }
 static void imsic_ipi_dying_cpu(void) { }
-static int __init imsic_ipi_domain_init(void) { return 0; }
 #endif
 
 /*
@@ -139,13 +118,13 @@ static void imsic_hw_states_init(void)
 	imsic_local_delivery(true);
 }
 
-static int imsic_starting_cpu(unsigned int cpu)
+static int imsic_starting_cpu(unsigned int cpu, int irq)
 {
 	/* Mark per-CPU IMSIC state as online */
 	imsic_state_online();
 
 	/* Enable per-CPU parent interrupt */
-	enable_percpu_irq(imsic_parent_irq, irq_get_trigger_type(imsic_parent_irq));
+	enable_percpu_irq(irq, irq_get_trigger_type(irq));
 
 	/* Initialize the IMSIC registers to enable the interrupt delivery */
 	imsic_hw_states_init();
@@ -153,7 +132,7 @@ static int imsic_starting_cpu(unsigned int cpu)
 	return 0;
 }
 
-static int imsic_dying_cpu(unsigned int cpu)
+static int imsic_dying_cpu(unsigned int cpu, int irq)
 {
 	/* Cleanup IPIs */
 	imsic_ipi_dying_cpu();
@@ -166,6 +145,59 @@ static int imsic_dying_cpu(unsigned int cpu)
 	return 0;
 }
 
+static int imsic_parent_starting_cpu(unsigned int cpu)
+{
+	return imsic_starting_cpu(cpu, imsic_parent_irq);
+}
+
+static int imsic_parent_dying_cpu(unsigned int cpu)
+{
+	return imsic_dying_cpu(cpu, imsic_parent_irq);
+}
+
+static void __init imsic_setup_parent_irq(void)
+{
+	int rc;
+
+	imsic_noipi = true;
+
+	/* Setup chained handler to the parent domain interrupt */
+	irq_set_chained_handler(imsic_parent_irq, imsic_handle_irq);
+
+	/*
+	 * Setup cpuhp state (must be done after setting imsic_parent_irq)
+	 *
+	 * Don't disable per-CPU IMSIC file when CPU goes offline
+	 * because this affects IPI and the masking/unmasking of
+	 * virtual IPIs is done via generic IPI-Mux
+	 */
+	rc = cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IMSIC_STARTING,
+			       "irqchip/riscv/imsic:starting",
+			       imsic_parent_starting_cpu, imsic_parent_dying_cpu);
+	if (rc) {
+		irq_set_chained_handler(imsic_parent_irq, NULL);
+		pr_err("%pfwP: failed to set up parent IRQ: %d\n", imsic->global.fwnode, rc);
+	}
+}
+
+static void __init imsic_ipi_post_setup(bool selected)
+{
+	if (!selected)
+		imsic_setup_parent_irq();
+}
+
+static struct riscv_ipi_device imsic_ipi_device __ro_after_init = {
+	.name		= "IMSIC",
+	.priority	= 100,
+	.nr_ipi		= IPI_MAX,
+	.irq		= RV_IRQ_EXT,
+	.mux_send	= imsic_ipi_send,
+	.startup	= imsic_starting_cpu,
+	.teardown	= imsic_dying_cpu,
+	.handle		= imsic_handle_irq,
+	.post_setup	= imsic_ipi_post_setup,
+};
+
 static int imsic_pm_notifier(struct notifier_block *self, unsigned long cmd, void *v)
 {
 	switch (cmd) {
@@ -199,27 +231,18 @@ static int __init imsic_early_probe(struct fwnode_handle *fwnode)
 		return -ENOENT;
 	}
 
-	/* Initialize IPI domain */
-	rc = imsic_ipi_domain_init();
-	if (rc) {
-		pr_err("%pfwP: Failed to initialize IPI domain\n", fwnode);
+	rc = cpu_pm_register_notifier(&imsic_pm_notifier_block);
+	if (rc)
 		return rc;
+
+	if (IS_ENABLED(CONFIG_SMP) && !imsic_noipi) {
+		riscv_ipi_register(&imsic_ipi_device);
+		pr_info("%pfwP: Register IMSIC IPI device\n", fwnode);
+	} else {
+		imsic_setup_parent_irq();
 	}
 
-	/* Setup chained handler to the parent domain interrupt */
-	irq_set_chained_handler(imsic_parent_irq, imsic_handle_irq);
-
-	/*
-	 * Setup cpuhp state (must be done after setting imsic_parent_irq)
-	 *
-	 * Don't disable per-CPU IMSIC file when CPU goes offline
-	 * because this affects IPI and the masking/unmasking of
-	 * virtual IPIs is done via generic IPI-Mux
-	 */
-	cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IMSIC_STARTING, "irqchip/riscv/imsic:starting",
-			  imsic_starting_cpu, imsic_dying_cpu);
-
-	return cpu_pm_register_notifier(&imsic_pm_notifier_block);
+	return 0;
 }
 
 static int __init imsic_early_dt_init(struct device_node *node, struct device_node *parent)
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..a9167e40b7b8 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -143,9 +143,8 @@ enum cpuhp_state {
 	CPUHP_AP_IRQ_EIOINTC_STARTING,
 	CPUHP_AP_IRQ_AVECINTC_STARTING,
 	CPUHP_AP_IRQ_SIFIVE_PLIC_STARTING,
-	CPUHP_AP_IRQ_ACLINT_SSWI_STARTING,
 	CPUHP_AP_IRQ_RISCV_IMSIC_STARTING,
-	CPUHP_AP_IRQ_RISCV_SBI_IPI_STARTING,
+	CPUHP_AP_IRQ_RISCV_IPI_MUX_STARTING,
 	CPUHP_AP_ARM_MVEBU_COHERENCY,
 	CPUHP_AP_PERF_X86_AMD_UNCORE_STARTING,
 	CPUHP_AP_PERF_X86_STARTING,
-- 
2.56.1

