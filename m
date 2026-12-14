Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289219;
	b=Syx3hxvvWtXwottCZ1Y6Jk7D221aFDWrc5+c+y9pCpt3LPXg9sZNpE91lTl1mtFhqory
	 Cb0nhK1N4i0mGXdavAnBLKXZIFRGRzofkioDbRWu2Wp5d6iE+ZiXRt3d/0MCb0f6PnIYV
	 M/4lw4qruoYsoNXOKFxy94Gjd3hZAKrXD+H3w8o3uxu4V4fSqTgOPuSPaYOdgw8/SL3YK
	 THUH01pO7m3k5MOUxbDnZ6YUTXsR45Nx+GWutDR1Jd5UU4/w1/DbXEUsVcToH3V6OKt5V
	 3QoDdibGXW6TPfC0h1SXF1qEs3xgQ0dT/1PrCWRnaSy5l3I01RrCqdMv3JDhbvaD07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gfH2g69XPz5bE/NJ637d559Uf/Ha73FF/T16ikDgjO0=;
	b=3n4etR5oNSqWhXy0eQPdV6QZ5Q13QI8dANJ6mwJRI2vj0J/1K9RckZghgJ1xuhH90H+f
	 9STCVIHfCBk6syaSo3cb/21L3u11dn4tnDL7+afLGqdAz5sfd+WxkDWvNoY+xV4Ob7j3A
	 FKvSY0NnJPZo3fgw8oXBq8VDOlnqtlqKyIVYDqBdIGFVALADWwUbph1jc/ZsKgO0WNe42
	 NqfzKHK2F5cHdVgCrPecTSRs2SW1qXx5VH1ZlymNqAhn4Avb6zQ7BCm4ubis/UOjEJIuk
	 EmZVWEpIgWYaaXepN487J5Qn3tiGmtyHIx8qdfxxZbzP7aRvwPzmeFWt0s3AVTxtd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OL2J6Vzb;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9484D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9484D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OL2J6Vzb
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c7f887ac6bso222219b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289217; x=1797894017; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gfH2g69XPz5bE/NJ637d559Uf/Ha73FF/T16ikDgjO0=;
        b=OL2J6VzbsT5VdRM2gmAR4D5g8QEZuWa+JMJrsoCJKS/LOJtR6RK3FwhlXIOTKgTT98
         d3WDQ9kOQbNfFiceBPgnCUuxKVIxib6xOmZHOKhs5SQVgnbVvuI76dmxg9G65OA2BQKp
         EipdCqPju+BXCC4YUBLbA/sK81ssH6C3BmYWc6iumfIaa/kmVSE5/UaAgjPCRhb7k9ml
         hzyP/X/4A+R2PCPMqcrPWO/1+JTt3w1I2S+U8VHRsoi7jQW7fYt45gG5cA81YOoy65XB
         9d9NbFEnpZhEPyrW5v6sSTbpAfsKfBPVjXTRH4NIg4XAwNy3dwBPC/Zwi7BC8vYb+8Zj
         AYZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289217; x=1797894017;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfH2g69XPz5bE/NJ637d559Uf/Ha73FF/T16ikDgjO0=;
        b=jFbprdb6P9i3TPbJ9iirr8EOG7v4nCprCBBg/tHS/t5F7f1gnRiJincijEKwJTPYx2
         WOw3vp6/5odY1rxKae1DZdREY/P5+QLXO8eSq7b1UfZsKggSF36E46nndVMzTAjJ85HE
         Y36lBXaYU3YU/pi0hi68MrujSdbiVYPsUO1LH4BF18cqQW1Gk1fHc3o2f/I+8fsQQY6T
         KX2GBToa+VZHczR/KRwSrhdcXGll1M7MZJ9utCIIgXO7TCmbRf0D5DBgBoVMO1CuIjep
         pucCZcTVXpQFW3f8BbfmbV/VHN2ndJf+vto+rQwSEqxlhhsnBeZYsy1jTT88BAc3Du4A
         qXZg==
X-Forwarded-Encrypted: i=1; AL+hErEP6UzVed6sJ4DkMGD71JnEpfNpH4SMOvYTEAALPL2RmWC3TtedmIbTZ8vEF6ykzW18D8vPRuOoZm9RMrI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qk6dS8dHddM2g5tLB983svm8X0diN1rwgPpduYQ2tWEu8138r
	xbdAvSg9fotgA0Z9Ryt4tBnlmr1jBpJ0V+TQFnCaGKbCIndsIHxTQiCX1mPlGoNv+S1xaGBa+4w
	LV+KstSd/P67gsg==
X-Received: from ilej7-n1.prod.google.com ([2002:a05:6e02:6207:10b0:54e:9334:25f5])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:34d4:b0:71a:f1f3:558d with SMTP id 006d021491bc7-71dfa22e88fmr158081eaf.89.1797289217452;
 Mon, 14 Dec 2026 15:00:17 -0800 (PST)
Date: Mon, 14 Dec 2026 23:00:09 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214230009.2959636-1-skhawaja@google.com>
Subject: [PATCH] iommu/vt-d: Drop goto labels from domain_attach_iommu()
From: Samiullah Khawaja <skhawaja@google.com>
To: Lu Baolu <baolu.lu@linux.intel.com>, Joerg Roedel <joro@8bytes.org>
Cc: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

domain_attach_iommu() takes iommu->did_lock with guard(mutex) but still
unwinds its error paths with goto. include/linux/cleanup.h says goto and
the cleanup helpers should not be mixed in the same function.

Free the resources and return directly in each error path, and drop the
labels.

No functional change.

Tested with the vfio_pci_driver_test selftest on an Intel Sapphire
Rapids host using an Intel DSA device. All tests pass.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 drivers/iommu/intel/iommu.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 1a44c438603c..806a467ef59e 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -1033,7 +1033,7 @@ static bool first_level_by_default(struct intel_iommu *iommu)
 int domain_attach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
 {
 	struct iommu_domain_info *info, *curr;
-	int num, ret = -ENOSPC;
+	int num;
 
 	if (domain->domain.type == IOMMU_DOMAIN_SVA)
 		return 0;
@@ -1054,7 +1054,8 @@ int domain_attach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
 			      iommu->max_domain_id - 1, GFP_KERNEL);
 	if (num < 0) {
 		pr_err("%s: No free domain ids\n", iommu->name);
-		goto err_unlock;
+		kfree(info);
+		return -ENOSPC;
 	}
 
 	info->refcnt	= 1;
@@ -1063,17 +1064,12 @@ int domain_attach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
 	curr = xa_cmpxchg(&domain->iommu_array, iommu->seq_id,
 			  NULL, info, GFP_KERNEL);
 	if (curr) {
-		ret = xa_err(curr) ? : -EBUSY;
-		goto err_clear;
+		ida_free(&iommu->domain_ida, info->did);
+		kfree(info);
+		return xa_err(curr) ? : -EBUSY;
 	}
 
 	return 0;
-
-err_clear:
-	ida_free(&iommu->domain_ida, info->did);
-err_unlock:
-	kfree(info);
-	return ret;
 }
 
 void domain_detach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

