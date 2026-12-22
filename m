Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904976;
	b=zGyaud4PeTLeIng7TLUfgNcRmQDg9I9VWcUasT6iua2d90Bx0Y4LPa1FqBHh9mWvywJ7
	 v8GBIaoXDbANAJlu7RsUKNrVYiyk0Y8sX/vM11p8JG34q1K4CQN0K/7cv7Gkxbhwe9fX+
	 qVhwrYOoncEL+X1wjIXdyMSWn3WEG3YYNDioMR5ErGenVS3cbzmiV5oJU1tfrJT1b1VfK
	 ZwveCnNdR7LCZuvCSCcnUL0UWOoEzk/jtGQG1v0yealqDj5p6kwTgB4+PiL/X8QwSzZrA
	 nDMDY+miOptdFfWl8h1rmNsRhBm8HkToDcIpqvwKI2EFkik/UTEbVrwxpwV+jZdS0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
	b=lZKgnVzyZjNWJRQFLUWOvvetbRv12TZLsxIMpE72CANqYREqBjqaqk+POv7yE9yfH8Gt
	 FH7e/E3pYcP4iOGfI4/nBKtAwqk+382bzTJgVzJj5IYjufU17pNlOA1BSGcI1XHrU8RJZ
	 rtaJMed8sjvF9tU7OK3llLjCHNO+KvlxFUYEtUWnqhHKgqhjdoz7WwK4U7TSBo6Lc8LBy
	 8jzUjLIuwNW/Lyr3Btsd0NJi49w2A5XA0AhQivZi+bDZyykHeq3tCXEsZw0cep3QFBiWr
	 7vcpcFJJcVieMZKMfILfL0VtJAW436cBKrtOPq6tqFK7esz1EZPlUZvBFJ5SQejDwCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b="AkYOn/gV";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35799606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35799606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=AkYOn/gV
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso592926c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797904975; x=1798509775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
        b=AkYOn/gVVtDEjGdhcyD0QnC3TB6ztDuIYRY2wZkf1Dmt08PiuLW/NJi9cbn9rRzkGj
         +ntHNZMjfmyre6NoUv8Gmo8eupPRt23aoQ4gYkmZdSqZLTSnK71fnfpFMrCi3BbMLJpH
         GRiqk7UMNm0IcZBRIOvBhxSWJhnimQsXThAJZVyI8um+WPrmnqvgJXix6X+sPHkW7PyT
         4mSaS+Wuby3+cNpVA0VUh+ylAZ3BtWo4lh3OWy3W2f8pFwyn386I2P+T4KJnwdKD7cGp
         BfTqBGSNGl4FtWOlS8AcugHZbhf4xaGA+8VhXbQZgCONuQzgsRoy9vA5iH3bC4Xj5i+D
         iyMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904975; x=1798509775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
        b=0bIgOWe3acuJ4A9xspPqClq12WjjwEizmiXLGUSxbWtkc3VCFLOj/pnPI5qwNoSYd+
         FwwgZW9yDrRWwy9Fy0nWbjj83xH0eCKiBceQ+L2XVkXuzZ8xDx85nKP9+Qg7nlzx/Fhz
         fP5Z+eq72KimoeF+3OI7mvjH9le94w/UUv5mi8/nbgZB+32An8Fu3UDO6xhAcg8cmPxY
         WFEBFaGb9wARmMj2+z9UingqpbyckpeCXNHgcqQ2YZbea0ybIRvmhM0DwRi+DsYR9BsF
         8gmaiGqrnM6/9pIKPnc1a6Rl5+3bmVgIKbGhIeoen9jj9mC/bFcDceH94XWlkpqhBHGi
         +maA==
X-Forwarded-Encrypted: i=1; AL+hErH5jboWARJzY/K3jxrc9gwRdCqLonbu0Gurg2iHJYYkttZl+jnTeQjnphmRvY2KehfEarMSpglGmqkTztg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4GKl2Goe2tTS1cMhpPM7FKORFVI2mNqY4K0lKHkMMYMj/Y4US
	DLYWQ3RvynkSVjprzlmo4IGJXHKcHD/eNwpCu5DBgBHVFZUIZY2vkW2Tv+2oYcKYo/Y=
X-Gm-Gg: AZFdTZfTt8q2YEalsApGqx8Gns/Ay2oGwEq7038DhgI3bfJyPoB9Wtwp18U9iVyhPzI
	LDRT92Nd5KYCfM8YeAB3sesJojvNfE3VDCwL6ahaGONLhRhg8ygIl/NClKA9bm30ibdmW59WsI8
	grLA7I/pozqJHH8q2uwH3UiW3C4exY+XLLM1OPtppXe/7CgY2EVNPCokDYpgGH1UephEVjcvDeK
	8HMrMKSXcSx/nVnSlRgKsv7ep2yLJuRVt1Dp3wKDbUr3mBIuVcJOc2P1xnLa/26Bj44mVEN/X/Z
	UwWmsuM4qyMIhVjk8Xo4fZd2u25miJY9N5Nb58/ZnpFs/2NSTooPzzA1NqN2asrVK4ylbPLEarY
	8rh9LsD6sUrMXfk4ec0JX9c7nJKY7y2/J7sAosaBaqMb66JKCFIUkK+wRW1zKNQyWpz3/u7bUHj
	lwD903c92GBRDr1sBR9X6l8GhSqwy2TpmfN1BJjsky8OlLHEyncBypnbdaPMe+8k/Bd8m59I+a9
	NSL85D9tCEFZsVBl4vRe3dQJgGFGXkY260790InUC+eTr8n3HlGhzZTlR1CD4U2D6xuX3eMOKH/
	8fb533jtpqOWc9ANmzUxqe1rMVTh8cRvxawnJWf12u+1uEDq/J1kC685fA5M1lE=
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr538365c88.23.1797904975132;
        Mon, 21 Dec 2026 18:02:55 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm28502979c88.6.2026.12.21.18.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:02:54 -0800 (PST)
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
Subject: [PATCH v18 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Mon, 21 Dec 2026 18:02:47 -0800
Message-ID: <20261222020248.80240-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261222020248.80240-1-zong.li@sifive.com>
References: <20261222020248.80240-1-zong.li@sifive.com>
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
 drivers/iommu/riscv/iommu.c | 67 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 +++
 3 files changed, 72 insertions(+)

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
index fbdca69c436e..cab76364bdf3 100644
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
@@ -588,6 +592,43 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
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
@@ -689,6 +730,18 @@ void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
+
+	/*
+	 * Stop the performance monitor as well. Shutdown, kexec and kdump only
+	 * go through here, and counters left running, or ipsr.pmip left
+	 * latched, would raise performance monitoring interrupts in the next
+	 * kernel as soon as it enables the queue interrupts, which may share
+	 * the vector, before the PMU driver (if any) is there to handle them.
+	 */
+	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
+		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
+		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
+	}
 }
 
 #define riscv_iommu_read_ddtp(iommu) ({ \
@@ -1582,6 +1635,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1702,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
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

