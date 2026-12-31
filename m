Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701698;
	b=x3iMUtS9HlOXRXK84Oh+VW2RnnWgDLDRAkYeEp5hMISg4Nkdq5v5isIhlIflPh802uR1
	 ZPz960uxA7F/+f1AAocWu2W4gEO+bKU03C6mN/8wx8Cd0/PuNSVeuKqCqUFZC7e0Ur56b
	 aw9YAse5ifNR05HCY4rI0pKDMuRgVOgBfaPVhsnzOYgZ3C1lmcfIFaxMaOfqZSzKazdFL
	 g+5Z4FD/lbEOOUJZL/pQwqsQgn8YxrT0d5sNVzUySv5R1fyMUMzaGDyGVIyfzaPkVnhkP
	 E8jyco2cme4W+RI4Rn9sgJrYcRR6Uq/ca45UYBHCJ17RPScA/1XSZBimZ9+N24ijn6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
	b=wYNFOF5y3J0HGeda3chzeHu2E6Ofldvr0A6mGrUpLRt/NO/hsZ1/lokhyrZkW4ZzzLTw
	 4d/ku2C6G6UumcCV/zmvNsQO6y0yU19+iXflRo8qbbp+XM36/4KRlLYIPbcwD2sJb09VR
	 OVxu2E2kjhmKiSxc3YtvL1BPkFA5L0qiOBMPd5x/jFTbAHwo+MisJp/Wjy62pnrHYMwcs
	 1q0fZtp7xi5NgdA3Ej2sMLIjXu17RinWnb4KmUp4ja32Wa/V5cvMzsHF4iO4dZG23MLtf
	 Kb6Ck8ZDVXz7Rrbc6/UdZJWOd1V5e8eRUZi07jdsHBkF3p/Yhpgz12iABApw3eGleow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=I6DfKNQs;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D32606A695
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D32606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=I6DfKNQs
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adaf3b69aso8581014eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798701697; x=1799306497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=I6DfKNQsdPL3yVhRqFx5fXTMco5Wr3SeW+YOBnC+TQdVbQQ6WUMBXAEZE4B5ZLhiGP
         29dtR0OTJd2QpMxDtZLSzIzL42aq2dWcJwoWw8hz5Cp9xOIYqh8NKtxH8FkTO/ql7t80
         8IsXeiyHxjh3zid86pJnM/a73pkY3ZwYHlpYWjDnIAushtYOdFlnaGwagdJNX7wyMwQR
         mLgmZMjVqdtFzqMo+r38lV4krHHbTxWqsIbHyWDkoz6f5xjH0d6U2SBqUOEN60LYzr47
         8a4X8FjSvsQ8cLFr1PISiA3xBM6lrQR5mcOhtGZHsyELB525Rflh4fNd+V8u/eqsZZjw
         aZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701697; x=1799306497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=e1abzusV/8vu/r/52edBBuGfYaujTBh41mql2GBkFk9wrwDsmpHqXxidByiVE6gBuh
         GN4wGTCE47+OvyfIgnNo7wd6U51i/vaSyJzXWYvLabzezdDi7O0Ru30CRYmR+a2AMhSa
         5Q+JZi2ZXhcVyqerq+J/yNPcuoA/XvUKzDHF6hanJSYNWlGmsGH/cbzJq8yeqTxnTVvt
         rg0OYj0ShLvhJpqqd3d8SoaXqMjRHZcBSh03SpzcXvf2qdhDCjTdeP/sBBEXNa9dXcgU
         D6ekOJquZgHv3dAtFlRRVRlucujZ8QrUOeu3fy3zEAqDnTJ9IFq//+PrHLKU4VfmVn8C
         5now==
X-Forwarded-Encrypted: i=1; AL+hErGosqZgInf8PrZ9mHfGvEPM+QjkaECMI5k1NwzYRXtgdzlofeai+yA64k1uFNtiZip/X/4oZAQJ6hB8EzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXAu9y5ApTmRYX2u4WKzHpfQeDWOQoDrgqM7JSZO1UdZ+jH6VI
	LnT4xXo2onFCvVU2BY6q2StEYx7a3sjoSqDtaCmvwBbQMzBIFJ6T7EPsEXhdoDotIJg=
X-Gm-Gg: AZFdTZd1N6LzPzLFPEhCD+tSqTxoIrrAf8yW+90+XohbRGK4EGrgoVVBAGBYmrEun+G
	2hdZFPXkqvmnVr0NIuhPcx5jSRjBmwhA+C/4OXDHSfVbKQRHqDvhfcuXh9PgmPdyRwVfxkiSXFP
	zr1S1ObbkxtIYjMsED4liRFaJ3RrgMkf9cg9LpJL0nHjYzBZ4W1n6Z0IaBrCWbTH3fmghMXAbjj
	k0b9bm1aZc4EmLptnvtbFzLN8+ykjdL1g/eqBF+UtMoEET43qkM4UWAa/es15A1TQY2pwJO+Ijg
	ok9rNI5y/logC/CatCa8FAbSxiIGRHvlYDwODfZpLz+htzVDUimUY8JsyYYb8VaBWRSaKqDvdJx
	JR/vpM2u5rFm66MKMQx+4EnohDgr8fHWANRb7HiENUFOhbv1ZK7BrLotdTNbKIcOY23VvhymHP0
	y2Vl3l+52KrWiC9L8cXW9ZlXmYxUD9uaEhR37+ZcFahmboV3PUYXiuB7bIfZmpa32ShlsE5DIN2
	+yVR0m7cuuTy5hRKVxhGZTirTGa/bN71IDLdVgi42TngrcPNytABWBcEdpjTeweOhg2lwYfZplb
	4ndJ3Cf4C4uRSErAnG/bcRra5mqR/vSBmzOgrtHq1gIS2QDqPpmdMzMXJGbATWQWP6R6+QD/56E
	gXohxQ5FT
X-Received: by 2002:a05:7300:1481:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38b23e5c3dfmr42143203eec.27.1798701697208;
        Wed, 30 Dec 2026 23:21:37 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm58938324eec.9.2026.12.30.23.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:21:36 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Fangyu Yu <fangyu.yu@linux.alibaba.com>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH v21 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Wed, 30 Dec 2026 23:21:30 -0800
Message-ID: <20261231072132.3408333-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261231072132.3408333-1-zong.li@sifive.com>
References: <20261231072132.3408333-1-zong.li@sifive.com>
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

Create an auxiliary device for HPM when the IOMMU supports a hardware
performance monitor.

Quiesce the HPM on every probe. A previous kernel which does not know
about the HPM can switch DDTP off and still leave ipsr.pmip latched.

Make riscv_iommu_disable() inhibit the HPM counters and clear ipsr.pmip.
Shutdown, kexec and kdump only go through it, and a latched ipsr.pmip
would otherwise interrupt the next kernel, on a vector it may share with
the queues, before any PMU driver is there to handle it.

Acked-by: Joerg Roedel <joerg.roedel@amd.com>
Tested-by: Chen Pei <cp0613@linux.alibaba.com>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Guo Ren <guoren@kernel.org>
Reviewed-by: Yicong Yang <yang.yicong@picoheart.com>
Suggested-by: Samuel Holland <samuel.holland@sifive.com>
Signed-off-by: Zong Li <zong.li@sifive.com>
---
 drivers/iommu/riscv/Kconfig |  1 +
 drivers/iommu/riscv/iommu.c | 80 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 ++
 3 files changed, 85 insertions(+)

diff --git a/drivers/iommu/riscv/Kconfig b/drivers/iommu/riscv/Kconfig
index b86e5ab94183..8025bf0fb67f 100644
--- a/drivers/iommu/riscv/Kconfig
+++ b/drivers/iommu/riscv/Kconfig
@@ -10,6 +10,7 @@ config RISCV_IOMMU
 	select GENERIC_PT
 	select IOMMU_PT
 	select IOMMU_PT_RISCV64
+	select AUXILIARY_BUS
 	help
 	  Support for implementations of the RISC-V IOMMU architecture that
 	  complements the RISC-V MMU capabilities, providing similar address
diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
index fbdca69c436e..bb0abecc1c3d 100644
--- a/drivers/iommu/riscv/iommu.c
+++ b/drivers/iommu/riscv/iommu.c
@@ -14,6 +14,7 @@
 
 #include <linux/acpi.h>
 #include <linux/acpi_rimt.h>
+#include <linux/auxiliary_bus.h>
 #include <linux/compiler.h>
 #include <linux/crash_dump.h>
 #include <linux/dma-map-ops.h>
@@ -49,6 +50,9 @@
 static DEFINE_IDA(riscv_iommu_pscids);
 #define RISCV_IOMMU_MAX_PSCID		(BIT(20) - 1)
 
+/* IOMMU PMU auxiliary device id allocation namespace. */
+static DEFINE_IDA(riscv_iommu_pmu_ida);
+
 /* Device resource-managed allocations */
 struct riscv_iommu_devres {
 	void *addr;
@@ -588,6 +592,59 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+
+/*
+ * Stop all counters and clear ipsr.pmip. Counters left running, or ipsr.pmip
+ * left latched, would raise performance monitoring interrupts as soon as the
+ * queue interrupts are enabled, which may share the vector, before the PMU
+ * driver (if any) is there to handle them.
+ */
+static void riscv_iommu_hpm_quiesce(struct riscv_iommu_device *iommu)
+{
+	if (!(iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM))
+		return;
+
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev) {
+		ida_free(&riscv_iommu_pmu_ida, id);
+		return -ENODEV;
+	}
+
+	iommu->pmu_dev = auxdev;
+
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	int id;
+
+	if (!iommu->pmu_dev)
+		return;
+
+	id = iommu->pmu_dev->id;
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+	ida_free(&riscv_iommu_pmu_ida, id);
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -689,6 +746,9 @@ void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
+
+	/* Shutdown and kexec only go through here, so stop the HPM as well */
+	riscv_iommu_hpm_quiesce(iommu);
 }
 
 #define riscv_iommu_read_ddtp(iommu) ({ \
@@ -1546,6 +1606,12 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 		riscv_iommu_disable(iommu);
 	}
 
+	/*
+	 * The HPM state is independent of the DDTP mode: a previous kernel can
+	 * have switched translation off and still left ipsr.pmip latched.
+	 */
+	riscv_iommu_hpm_quiesce(iommu);
+
 	/* Configure accesses to in-memory data structures for CPU-native byte order. */
 	if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN) !=
 	    !!(iommu->fctl & RISCV_IOMMU_FCTL_BE)) {
@@ -1582,6 +1648,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1715,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
 		goto err_remove_sysfs;
 	}
 
+	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
+		/*
+		 * The IOMMU is fully functional without the PMU, so keep it
+		 * operational if the HPM device cannot be created - but do not
+		 * leave the failure unreported either.
+		 */
+		rc = riscv_iommu_hpm_enable(iommu);
+		if (rc)
+			dev_warn(iommu->dev,
+				 "cannot create HPM device, PMU unavailable: %d\n",
+				 rc);
+	}
+
 	return 0;
 
 err_remove_sysfs:
diff --git a/drivers/iommu/riscv/iommu.h b/drivers/iommu/riscv/iommu.h
index 5676001548cc..7fcd79fa47c8 100644
--- a/drivers/iommu/riscv/iommu.h
+++ b/drivers/iommu/riscv/iommu.h
@@ -19,6 +19,7 @@
 #include "iommu-bits.h"
 
 struct riscv_iommu_device;
+struct auxiliary_device;
 
 struct riscv_iommu_queue {
 	atomic_t prod;				/* unbounded producer allocation index */
@@ -62,6 +63,9 @@ struct riscv_iommu_device {
 	unsigned int ddt_mode;
 	dma_addr_t ddt_phys;
 	u64 *ddt_root;
+
+	/* PMU auxiliary device; torn down explicitly before MSI teardown */
+	struct auxiliary_device *pmu_dev;
 };
 
 int riscv_iommu_init(struct riscv_iommu_device *iommu);
-- 
2.43.7

