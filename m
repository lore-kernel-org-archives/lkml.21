Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306723;
	b=CFSF8ZQERuQ2crP17IiARPqKcLJMDLISNFGB6xgGNfE9Lyo+FAztrgFzEis7J22Aq+2j
	 bcEGtaIuANXR2ykpJNtWLAJJchsR11FOzVBS8YoQtK6V//ML7aS+tscZNX3X6LFeBa2Su
	 giPWMJihFmy4or5NmkIfy1Zo2Ui794d2H5W+4c9Zl6OsLKEHnbFf5omx/EoOcNt70akq2
	 Z2lyBdbDGmwJOcEaV1uNLbR+uCO9CRytbPew1kAdgNkLL9q/DhsUJjH21KE0KIZL10Asq
	 OTzf1wDZZQ8Z9IbnnlzR4gNzYMwf6cpQ9WuWh3QLrR+OR5KpSzDrBaU3S5eRpc7KtDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
	b=p30mbqRoYTib7JFs4r33p8JabnI9e57xpRaQdYbt5UT+brc5cVszYOD5M6K3EQLKrQQB
	 LWhCsjeIN+yP1Ah4cgA80aSVKJ+iTtgXCibXuFqOko/moKeZTZvKf7Xi+I3W062uBr/NI
	 3y7I/3z0vRrjlaQNKFXE9iSaXo6O7FKlY5xuEggDumMCja0YrrKEGOdVpaj30VgpngF/i
	 8NbFtzmi8DxrJzF+rJcrudvr801S6Y9bBdNoRIN7Iu150M/zP5iS+SBYJ6i/vdYpEOcZc
	 eHtzYyhp2SsUyjLcmSieo6xuxFy+yClBSzzKZhOeDsabUpx3uBqf3ZCW0WbBfLXjHUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=d80t7NqH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13E7606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13E7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=d80t7NqH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so359952eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797306722; x=1797911522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=d80t7NqHnAmVD/RksZ8igCxFhWIGFPcr1LQB7FpJs/5sMWc59Lnh53W3Op5IrBu4q6
         TStWNH8CweebSBbwfyKkTynTWKjR3PKeKjqGpP8Bps+mFtBgm3ooB3uUmjZXkC4hCjNS
         Pc925sX+6iS3km2ZgdPtnyVb+kNrFojUM6kXs8Nel5VMC9qfZ8iQyvGarPwEUWUiuAc+
         CraaFKFwbX4MKKdUDQZC2JaZh4j857MpH7zVISvOjCOquFIPc5Lk2PcrtvKZwp6ESaMb
         uxaYpDThtodDPVitI/BDCo8ZgmE8Aa6DLE5OLGruF7t/xjvW3YDGzDF/AP3Nq//FDuv1
         /gJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306722; x=1797911522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=To7ed7FKb8088JKVqSUvPXAfZHlXWyMzogkUEn1hMD04TvIwc2TLAEaJjIYDVy5gBe
         Yv0TVDBbe5C6V/Uu48awu25kWiAn0z8gMCRECrvkqrHHjg1zeuMbxqF+Sdt5h/a2Ld0c
         +wYNzgrKv/NtKR3esBwNi73vtfqtYEi6Yw1tf+1KfnaruT/O+7pOB0qxZbdlMj5solLQ
         iogB58x87Gr9zhI6RwJ8YcCCXOTg1Eb09njBSv0oKcMVOYPPQiL0hcyrAytbJCuwimmn
         oxOpg8sI8vic0KIvF7lgLnB5+dWUAceduPfAZHN+4jLU5E3MqHAk7pK3HuVCqd1EdDQs
         H6PA==
X-Forwarded-Encrypted: i=1; AL+hErFj/+fYZ+mRDxHpEN+3FHA1WEljIg3L7pauDNrH1A5Z8xEOCSaYHeYysj+wVv7VM7buykNT4OwoKcj4gbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOtbiRIfxczEymO7PwblSk0c5412x8tJe82K4zsPf7Y3Z1tewK
	6LkMq/3QV7fzYfAfaXGfsrOfZ6HJtLuLh3C3fLSeLqTJmwP2k7y2hGZVCn/cFaXVt/8=
X-Gm-Gg: AZFdTZdqm4j3jKOp9W+GOtZ8LKn7LcoysSDSugCJtbfqq6P09m0w6R/CUVYdrI2pzhj
	lDuqJVDUcpkE3u/2WrRivsbqItpUDzsrL/4SDVpjEfU7ABc2dP7mZL0YApy3Ind5Q1QlryIigPh
	TBzaep8Uz+yG4beOr2mUiUg81dm3QK8uJfOStnNZi3mZauO1uvn2PYsEtYF3+zj4VLbqDM5UEt5
	EFnpK0kXU9JPywCHRTfSSRtCaQZaLKhlIfNth8oHUNeN63VYqtBqetdKidxx5fW/VjMd1ESPr/q
	jS+naD51A8d97nXbIVJN5gbhzNnahaJTwRt3iatNMy7b8MFonQbN5pTQG0uYTEdqMVWIjekzCeu
	A8qAU8UTTpWFaAu4rHT8tVRetrSi8TJ1yuTLofznv4BUGlbsQhoUSPy/LbM0q+LuMwq6hMkKKUx
	b1fe86C3GN6m4BhHuruB0XgAyidJQuKH5bh0LWkR3/Omj1/INjIiSAiLoHywfz5UjwbmzEXAcO6
	RqZby0jy4oOaE3ok+3+Ok0NgpJcy7oJhNjzFRBkqlBE4EQ5uAX8yYTp4k3DaE0QQnkIyV7GgfMa
	4Sn2UvxiWktn9eIVx3XmgVY3AbCo5Ie6VhqLl6Lbpw==
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr9622435eec.24.1797306721753;
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm1726943eec.22.2026.12.14.19.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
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
Subject: [PATCH v17 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Mon, 14 Dec 2026 19:51:54 -0800
Message-ID: <20261215035156.3008945-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261215035156.3008945-1-zong.li@sifive.com>
References: <20261215035156.3008945-1-zong.li@sifive.com>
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

Create an auxiliary device for HPM when the IOMMU supports a
hardware performance monitor.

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
 drivers/iommu/riscv/iommu.c | 58 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 +++
 3 files changed, 63 insertions(+)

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
index fbdca69c436e..882c676ed280 100644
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
@@ -588,6 +592,46 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+static void riscv_iommu_pmu_id_free(void *data)
+{
+	ida_free(&riscv_iommu_pmu_ida, (unsigned long)data);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id, ret;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	ret = devm_add_action_or_reset(iommu->dev, riscv_iommu_pmu_id_free,
+				       (void *)(unsigned long)id);
+	if (ret)
+		return ret;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev)
+		return -ENODEV;
+
+	iommu->pmu_dev = auxdev;
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	if (!iommu->pmu_dev)
+		return;
+
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -1582,6 +1626,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1693,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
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

