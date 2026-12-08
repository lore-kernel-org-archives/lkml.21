Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710250;
	b=eh4Ai4RYB8up99kniDP5i5uJtGFSG+4Xj8yvY06Mzc3VGVEQrQGrV8Kw0XeD906csVon
	 mkQZ33jRCJ3wlso+yeEC+JV4181KdFzNjVtTDWZFpJaobPKVx1qPnm4qxIiXtOzBo6G3X
	 B3Ytq5vQe7x5NPuw36+6w9y2cjS1skwPmQYOX4wkZ1QvBUp3F5X8vXF1ODj4KvM86NUV5
	 gcJpeBIYmdDUrB6wPMd/ZWX6iRVUtKIG34dAT7ipqqQMZhxWYEXx/sdge+wl4wBro1ish
	 Egl8fhs4bcK+igJmlMjo014G9GX2h2PW2dWm+q6bcheS9v5P7KQU1DQacRU0lA5qG3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710250;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0h1Wq0HHrqbw0iF0LHBU48/+yyq61t6bNuCz9sbZMd8=;
	b=mA7BxYyIGMxaItbkUeI9/u/9hEB9kDTPku7R4R9sIw2gjRksXl/Sdil7+KOqa5Ye9BnL
	 Z1GaM+WS773X+o5G9PTBL/s2fL6ftXiaOxaDldxvg94uMz9dwPnVkmI3bmE706l1PM3sF
	 Z5RMV4gWsVKWDa32xv00zY851aTtQTh5XuMNVf/fQF+/xMIysOJKcBF7ORR0CftlXPJwt
	 hT1wD8YHSNtNV3agDZDkGeBvyuvXmTkpkUcSszd/+vnYmV6zPbLUoxbmWjrxSnm7OjHzQ
	 hahFtj7v83jMVHVZL6D0tz63s08x9XkX3YlJtoiV1J6qyngXHjsMY/5LP9+mB9Lo6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=M1iXF4mc;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE475606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE475606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=M1iXF4mc
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796710246; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0h1Wq0HHrqbw0iF0LHBU48/+yyq61t6bNuCz9sbZMd8=;
	b=M1iXF4mc4g7y0srAic59Co4VwXwQFfLLm6GimYHqUNjUqnWizNHIei2MzQ+g+8in1NC8Rgpm7ldOCN7CpsJK3KGfEKWeweB9oB3Q7bPUfxCqcx6Rts8m490fOmf5JJmuy9Y5hVyffhenc40IVwfbjCms7pJENGuVU6aU5MVAleU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGg3sZ2_1796710234;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGg3sZ2_1796710234 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:10:46 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/amd: Invalidate stale IRTEs when enabling IRTCacheDis
Date: Tue,  8 Dec 2026 14:10:34 +0800
Message-ID: <20261208061034.1568498-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

When IRTCacheDis (MMIO Control bit 59) is enabled, the AMD IOMMU stops
caching IRTEs, so software may modify them without issuing
INVALIDATE_INTERRUPT_TABLE commands.  However, per the spec, "writing
this register to 1 does not invalidate prior cached IRTEs.  Software
must invalidate those using appropriate invalidation commands."

The driver violates this requirement.  iommu_enable_irtcachedis() sets
iommu->irtcachedis_enabled = true, and amd_iommu_flush_irt_all() then
short-circuits on that flag ("if (iommu->irtcachedis_enabled) return"),
so the subsequent amd_iommu_flush_all_caches() never invalidates the
IRT on hardware without FEATURE_IA.  Any IRTEs cached before bit 59 was
set survive indefinitely, and runtime IRTE reprogramming via
modify_irte()/modify_irte_ga() is short-circuited by the same flag, so
stale entries are never replaced.

This affects every path that calls iommu_enable_irtcachedis():

 - kdump reuse: IOMMU_EN stays 1 and devices keep delivering interrupts,
   so IRTEs from the crashed kernel are cached and never flushed.  Device
   interrupts are routed to vectors/CPUs of the crashed kernel, causing
   interrupt loss that may prevent vmcore capture.

 - S3/lapic resume: iommu_disable() clears the hardware bit but not the
   software flag.  On resume, early_enable_iommu() sets IOMMU_EN=1 before
   re-setting bit 59, opening a window where IRTEs are cached again; the
   flush is then short-circuited by the flag left over from the previous
   boot.

Fix this inside iommu_enable_irtcachedis() so all call sites are covered:

 1. Clear the software flag on entry, so the flush is never
    short-circuited by a stale value (e.g. across S3 resume).
 2. Set the IRTCacheDis hardware bit (hardware stops caching new IRTEs).
 3. Flush stale cached IRTEs while the flag is still clear.  Skip this on
    FEATURE_IA hardware, where the caller's amd_iommu_flush_all_caches()
    issues INVALIDATE_IOMMU_ALL that already empties the IRTE cache.
 4. Set the software flag to enable the runtime flush bypass.

Invalidation commands only execute when IommuEn=1 and CmdBufEn=1, so
also reorder early_enable_iommu() to call iommu_enable_irtcachedis()
after iommu_enable().  This is safe because the device table is already
programmed at that point.

Make amd_iommu_flush_irt_all() non-static and declare it in amd_iommu.h
so init.c can invoke the flush.

Fixes: 66419036f68a ("iommu/amd: Introduce Disable IRTE Caching Support")
Cc: stable@vger.kernel.org
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/amd_iommu.h |  1 +
 drivers/iommu/amd/init.c      | 36 +++++++++++++++++++++++++++++++----
 drivers/iommu/amd/iommu.c     |  2 +-
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/amd/amd_iommu.h b/drivers/iommu/amd/amd_iommu.h
index 29355810db7c..ffd589807587 100644
--- a/drivers/iommu/amd/amd_iommu.h
+++ b/drivers/iommu/amd/amd_iommu.h
@@ -89,6 +89,7 @@ int amd_iommu_complete_ppr(struct device *dev, u32 pasid, int status, int tag);
  * the IOMMU used by this driver.
  */
 void amd_iommu_flush_all_caches(struct amd_iommu *iommu);
+void amd_iommu_flush_irt_all(struct amd_iommu *iommu);
 void amd_iommu_domain_flush_pages(struct protection_domain *domain,
 				  u64 address, u64 last, u32 flags);
 void amd_iommu_dev_flush_pasid_pages(struct iommu_dev_data *dev_data,
diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 58f63298493b..24092f9aa29a 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -2975,16 +2975,42 @@ static void iommu_enable_irtcachedis(struct amd_iommu *iommu)
 	if (!amd_iommu_irtcachedis)
 		return;
 
+	/*
+	 * Clear the software flag first.  It may still be set from a
+	 * previous run of this function: S3/lapic resume re-invokes it via
+	 * early_enable_iommu() after iommu_disable() cleared the hardware
+	 * bit but left the flag set.  Clearing it here guarantees the flush
+	 * below is not short-circuited by amd_iommu_flush_irt_all().
+	 */
+	iommu->irtcachedis_enabled = false;
+
 	/*
 	 * Note:
-	 * The support for IRTCacheDis feature is dertermined by
+	 * The support for IRTCacheDis feature is determined by
 	 * checking if the bit is writable.
+	 *
+	 * Per AMD IOMMU spec, writing 1 to IRTCacheDis does not invalidate
+	 * prior cached IRTEs; software must invalidate them with
+	 * INVALIDATE_INTERRUPT_TABLE commands, which only execute when
+	 * IommuEn=1 and CmdBufEn=1.  Flush the stale entries here, after
+	 * the bit is set (hardware stops caching new IRTEs) and before the
+	 * software flag is set (so amd_iommu_flush_irt_all() does not
+	 * short-circuit).
+	 *
+	 * On FEATURE_IA hardware the caller's subsequent
+	 * amd_iommu_flush_all_caches() issues INVALIDATE_IOMMU_ALL, which
+	 * already empties the IRTE cache (spec 2.4.8), so skip the
+	 * per-device walk there to avoid up to 65536 redundant commands on
+	 * the boot critical path.
 	 */
 	iommu_feature_enable(iommu, CONTROL_IRTCACHEDIS);
-	ctrl = readq(iommu->mmio_base +  MMIO_CONTROL_OFFSET);
+	ctrl = readq(iommu->mmio_base + MMIO_CONTROL_OFFSET);
 	ctrl &= (1ULL << CONTROL_IRTCACHEDIS);
-	if (ctrl)
+	if (ctrl) {
+		if (!check_feature(FEATURE_IA))
+			amd_iommu_flush_irt_all(iommu);
 		iommu->irtcachedis_enabled = true;
+	}
 	pr_info("iommu%d (%#06x) : IRT cache is %s\n",
 		iommu->index, iommu->devid,
 		iommu->irtcachedis_enabled ? "disabled" : "enabled");
@@ -3010,9 +3036,10 @@ static void early_enable_iommu(struct amd_iommu *iommu)
 	iommu_enable_gt(iommu);
 	iommu_enable_ga(iommu);
 	iommu_enable_xt(iommu);
-	iommu_enable_irtcachedis(iommu);
 	iommu_enable_2k_int(iommu);
 	iommu_enable(iommu);
+	/* Needs IommuEn=1: invalidation commands only execute then */
+	iommu_enable_irtcachedis(iommu);
 	amd_iommu_flush_all_caches(iommu);
 }
 
@@ -3071,6 +3098,7 @@ static void early_enable_iommus(void)
 			iommu_enable_command_buffer(iommu);
 			iommu_enable_ga(iommu);
 			iommu_enable_xt(iommu);
+			/* Contains the IRT cache flush internally */
 			iommu_enable_irtcachedis(iommu);
 			iommu_enable_2k_int(iommu);
 			iommu_set_device_table(iommu);
diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d..af883837f09a 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1612,7 +1612,7 @@ static void iommu_flush_irt(struct amd_iommu *iommu, u16 devid)
 	iommu_queue_command(iommu, &cmd);
 }
 
-static void amd_iommu_flush_irt_all(struct amd_iommu *iommu)
+void amd_iommu_flush_irt_all(struct amd_iommu *iommu)
 {
 	u32 devid;
 	u16 last_bdf = iommu->pci_seg->last_bdf;
-- 
2.43.7

