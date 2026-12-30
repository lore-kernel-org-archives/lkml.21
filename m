Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624892;
	b=pmVIvmGzMFGWHHdui+B5YPkfFqQXFnyTbfkdHSLPFcqSBLbcD+HenA3nCBfycZTmhR3Q
	 i9rRt9DpHQSdUq5vzDJqac5QSHhDme23FZMDEmFaFmOpIYbQ5ZzLGSu3pqh1SeEIWLYKj
	 yBXgOIueLPieQAORW+HaLd4yqc+FUS+CxmyTMd6rrcFbUd6vK+1zVw2qJkW8HbEnl6v32
	 43H134hpMuP45apxbiRIe5WS7LoFKhrRdkghQIWYG8YyWDNpuKvSDKcF7s6Sz41tbWcts
	 5bl1WHS3GswCacSx5JMlYz1YScauBV0MEhQmsmkrXPjV+bR38wY2tln4XKzY7jQ64Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624892;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PUmxPwYUAPD1QH2cE5qBvVakTafBFZHpsZwD1I1COgI=;
	b=se7vB4u2MO1QpWu/zMisryUNV88Am7tCpK8O6endV+OjlCZ41URRsPouW587wVVtbaV1
	 aCAeADFcWwduJCrraM4IVF9BUHzcNnONRBhPwrXGXxvtNIIiUUQUhnAsRSoSiZ0XiDjoJ
	 RkxBV1dS0fp8sN3BLHACd8oWQOs62UvceG5KOQlnWrlkPnSeCZaRXZFIQC5Npg+OLAiRO
	 VdKNH/6JnDcp93Z/V+pCfRomokm5bCsOqgeRjvtm0+QhGq2/wa2CnT0q8s0/E5uShf7Dy
	 8qDcUcwHfQEYOIa4lx1gAYbsNv06BXXWPlFFy7i6VgI2eGxcQtNTUdLrfrX+SXyvTXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OgypjPck;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E8C606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E8C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OgypjPck
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798624881; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PUmxPwYUAPD1QH2cE5qBvVakTafBFZHpsZwD1I1COgI=;
	b=OgypjPckFyIvo47nBc6vOl2gxHc781Q2S53elBN0NvCxYDvK1n5b8XC1XShs2y8E1vEq5Jl/6iTnoHxtFfXkrRukf9/skwV5z2Q2egyr5zuxOgZgLVVkTTb7jUwL/F4uPiPLvIgSZcgTpfsX91mg7JYaIwooAD864o/V566xmAo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R351e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XJ5Aqn5_1798624880;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XJ5Aqn5_1798624880 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 18:01:20 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: ankit.soni@amd.com
Cc: guanghuifeng@linux.alibaba.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	robin.murphy@arm.com,
	suravee.suthikulpanit@amd.com,
	vasant.hegde@amd.com,
	will@kernel.org
Subject: [PATCH v2 2/2] iommu/amd: Clear stale GA log status when enabling the GA log
Date: Wed, 30 Dec 2026 18:00:49 +0800
Message-ID: <20261230100049.48356-3-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261230100049.48356-1-guanghuifeng@linux.alibaba.com>
References: <mhrnh7cyat4cdc2rkouvrrcowjug2fwgu52jqt5rahzlpe24kd@cgiv6yo2tlqb>
 <20261230100049.48356-1-guanghuifeng@linux.alibaba.com>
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

GAInt and GALOverflow (MMIO status bits 10 and 9) are not guaranteed to
clear when GALogEn is toggled, and neither iommu_ga_log_enable() nor the
kdump disable path in enable_iommus_vapic() clears them. A stale GAInt
suppresses the 0->1 edge for the first entry of the new GA log; a sticky
GALOverflow stops log writes and raises no MSI of its own, so with no
interrupt in flight at enable time the overflow restart never runs and
the GA log stays permanently silent.

W1C both bits at two points. In iommu_ga_log_enable(), clear them after
programming the ring and before enabling GAInt/GALog, resetting the
notification state for the new ring. In enable_iommus_vapic(), once a
running GA log is stopped and GALogRun observed clear, discard the stale
status left by the previous kernel; this is not gated by is_kdump_kernel()
and runs whenever the log was running on entry. The log is disabled or
not running at both points, matching the clear-before-enable step of the
overflow restart flow, and neither uses Run=0 to prove no IRQ thread is
in flight. This restores the first notification edge and log writing
after takeover or kdump, but wake notifications lost while the log was
silent are not replayed.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/amd/init.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index f2b5e8f5e181..e32e1fae585b 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -992,6 +992,13 @@ static bool iommu_ga_log_enable(struct amd_iommu *iommu)
 	writel(0x00, iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
 	writel(0x00, iommu->mmio_base + MMIO_GA_TAIL_OFFSET);
 
+	/*
+	 * GAInt and GALOverflow may be left set by the previous kernel,
+	 * and toggling GALogEn may not clear them. Clear both so the
+	 * first entry raises an interrupt and logging is not blocked.
+	 */
+	writel(MMIO_STATUS_GALOG_INT_MASK | MMIO_STATUS_GALOG_OVERFLOW_MASK,
+	       iommu->mmio_base + MMIO_STATUS_OFFSET);
 
 	iommu_feature_enable(iommu, CONTROL_GAINT_EN);
 	iommu_feature_enable(iommu, CONTROL_GALOG_EN);
@@ -3214,6 +3221,15 @@ static void enable_iommus_vapic(void)
 
 		if (WARN_ON(i >= MMIO_STATUS_TIMEOUT))
 			return;
+
+		/*
+		 * GAInt and GALOverflow may be left set by the previous kernel,
+		 * and toggling GALogEn may not clear them. Clear both so the
+		 * first entry raises an interrupt and logging is not blocked.
+		 */
+		writel(MMIO_STATUS_GALOG_INT_MASK |
+		       MMIO_STATUS_GALOG_OVERFLOW_MASK,
+		       iommu->mmio_base + MMIO_STATUS_OFFSET);
 	}
 
 	if (!AMD_IOMMU_GUEST_IR_VAPIC(amd_iommu_guest_ir))
-- 
2.43.7

