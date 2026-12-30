Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598408;
	b=rBq9wzsDtR8H4d8y+VjBukVhTsvx85jfmy807rrKeGYIdIjoWd1WNk824MNuNRDSWI5G
	 jACEcuAAO5bUYxbO+QthOnM1CMf27gSLfCexQYwijEg6Hq2zC+DcGCoUXzg2RBE2upHF4
	 0JsUQSS5j0GuGD7fsvKqkE/io7KZRM3zIRGXLThKgxExWxjrYxOmfJUuzQq00d0hUq1GQ
	 2bSe18PibLL0ajw7zI+dC5o8QWSeH4UI5IBtYvK0JD8OkHqVs+LkMH3kmsQaomYFr/7/3
	 div/fNSz/6ePvKsKtATDK40QQlp9e9a3OJXC0/A6yD2vQV7JPUvEvDL1uBmwKbWB/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
	b=LOLPAQyPQsQjBJwufD0UES6+NZEgtnxccy6mIbn8rFXMMdPPjPNc8lmZxXa14r7cXvFR
	 onYI8H27b/9DrCPZ3ApYSbGHpAIkN21KPI0zc1Zms+tT9JIEndq/EGF9ZrCiyt58pN+h/
	 +qQY73NFAkgJAEoqEZZ880XqVKNMIcbc7wHKLgBfHGsfPDvt17/W9GlClwQADBW9ClFGK
	 XOt0p3Lsj1qBIBkWWwlwhNmHTPVM+IqjUaoq6783y1/xh7YDChs/8EL2XIxsGQtPylcD1
	 ZoSQtBOvZyEqYuwZa1Kx7MHv2hBNl8uwROKW0HXUz1OB4vOkwgl2lXpeByjYtWpL+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=i8YJWScB;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF10606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF10606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=i8YJWScB
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12757177eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798598407; x=1799203207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=i8YJWScBiC7cVzW9y4Ypw1ITwacS7TOMgM8omHz5Br4vCzN1YwgVRqD7idaBFY+z+A
         SDt9GfUI2yoLZK7jTXz/3oLoh1K4d75ZzEFZ3DdoNQ/55jIGqcKaXW/VgtyG2Sq2NQCk
         7j+YrGHccB7OaIC/3bOoNVrdEYtQwIA0Xal9qCzlA5oZYOtCTF8qUGTnG+eN/2T7riPq
         kfgtKfSJxcG1l2BsF1+q6HgkLMg9XsraQuUhZYvROO/F1MZXB6Ivjbpseyr3A/YUsG/+
         03iiZREb+YlEf78Vb1YPmN8W4szBjJN3O1VetlsUvBefSvDs9hkz2uskgpXcizNx9pCo
         VQFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598407; x=1799203207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=O2RUT6DWNEY2pYJaGy1BwsyQM7Q180YmnfQRmwyQOXuuoIOyywoNmnCDVHF9DXEmkB
         ieZlGzkok+ZGbV1ZmCxrgtihjhpzBiLNNCIqYyIPHZDKsS/z3kV4L9sNQOZqEFSEjpa7
         8Z5N3XHKlxyRGkDKVNSAo7rqXzHiilrJecu8mlj08IFK0VaN4mZ43bZeIfRguKaL10Cx
         oWCpXppCyPHFBhsXk7DJHPBxMpoiV0P319ISJ8rQmFHfp+P6oFE5j4faWnBbvwEd+baF
         zT+M8Oxs7KRZzgfL8fcKbjGGeRSxsr/T0eK8fKUeNIZOubDwCX4I12NYpP/pW0FQw18s
         95yA==
X-Forwarded-Encrypted: i=1; AL+hErHo1FKFFnSIwr5xyN+/45JoTO5lcN6RSA/1B/0Ul1Nh2F++p5NVDE/lZwIB82bqG+Y8InBcZoEY58WApVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmEuJG2e3bCssF5vUoQd9aTvozU6FwZh+axCgtU/31lxfK9nho
	Vr122AWdCtOgQz9gZhJ0Vf7N8/l9proW++ZDgBru8CEnWRaI/m2MGyE4T3mIzMQeCtE=
X-Gm-Gg: AZFdTZfQiH5Ar8r2Ma0S4tY0VY13NZd5U/+4X51QZbJdUE3QrpcFPlAgO7jQ0DVDMmj
	rfE/nhbEjacKJa1SB+H7pfQqCv4eURrJ9QF7fU7QChS8gCQYjAVxF2WOHVa0dOXQbRv0wh/pSNM
	Y+aWB2DTmYK0cUhK+tjmVD4bxPt7Q7ZW06u5/OSwFErPmtvcZqjQoHwZGPyyhPpskPFBTiN91CT
	UNgiQ3DaT4RrCmrc3B+RHf6/u03lnwwo9MSQNvS+jE5eZb3E0N1ucyfgNLx9gCyIcQwp8DqbO4r
	Vadnj1BfGLq/yDOJfbX+qNzkMkUkfF/99imqLj+4oPk/9AYvkpkPtIix31y+QDUBQ5dcd+ZUsSk
	G076rKkT738PBT8M6PYwO4zptg8rZaJHowFQfDM9A8gHZAYJMpsm4dIUE7Nwi3qe/h0XrccB1W8
	p+XOmMYfZfVW/v/zHl0BSr1xvJW4kyJknI2ih6gfHNoMBPS5QDTm6xPdbH95/i/kLNcihHwi3e3
	OdFTdTHWZmhM9VD0+868585Kq01/SdZjq8i+xzQ/OYIty7ERfG6VLIcF/HRTedrYlP2qkuRahjA
	2SRgutuhmMcoobTbGjsGz7cAqM1NS37StVUmnztOVUh7lGO3eUIsmOUjvRsCb/0=
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr32069456eec.16.1798598406736;
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm92239778c88.15.2026.12.29.18.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v20 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Tue, 29 Dec 2026 18:39:58 -0800
Message-ID: <20261230023959.2339566-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261230023959.2339566-1-zong.li@sifive.com>
References: <20261230023959.2339566-1-zong.li@sifive.com>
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

