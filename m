Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057248;
	b=cutf1o+/sCu6yOD7KWCk27b6aPr4qWH5PYdNqMRmwhQu43Hmh+M4ZtpG0YHo1wRzc67D
	 KA/kvgelM48aEm0X9EIEZaWLRnIeEQPTYeMhBXiex0IjoQ81jjBMwDgxQqOfggTlRrU1b
	 mfMBSRipNDNDcemLphWnJYsKkj0u34VMLyh+XNXMcIoS2YywYRQKrdkOLgokL5OOmELOC
	 Tw4whI71pBOI6mehBDg/FwUSFzmlVc4zcwy7aP6utvwitBPt9vdgRMEa51Hjd1wqR5YdG
	 0lRTRSG9PrdFqYg1Ca9vkNmlU/UIwtLh/DwewWTR90o26qCkuz1LOyv2dULnMsO7VXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WdPj+K1UsckR120qdiO7XklWg41uzunlz5rCIX6jKtc=;
	b=mwL6N832rhl80g3bfloqV5+NStomviUUnQxUsHNA/A+tw4tqTifXJhM3eTntsMRGDSmW
	 9Nuvcjoe3TysfBt4dNCdfJa5fYFlMRI5gMCFbhbQttLvvhCho7jc65e/P0an7NhkQqjZy
	 ZfIYfINIO8nrBIxqDUxQi1BRBVo4rocMNrREvbFA0EEGzI/sIQV4Y0HxL6KxmtQIKZo+a
	 JLruFJ0kTvjRFnTZwOcNAmchE3e6X8NhMzEEz6drO97sXaRCY1k8yMe6v/eWckIie234t
	 ogp5o7qFgI5qBof/Bn3y4OyOd/YXmDlPo9kurWVoLqYcjnZxHBz2YX6+4kz+qDqZJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ci3L6kaX;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541EE606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541EE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ci3L6kaX
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb66fc3aa6so88235965e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796057247; x=1796662047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdPj+K1UsckR120qdiO7XklWg41uzunlz5rCIX6jKtc=;
        b=ci3L6kaXmqEyIdf/F9W/u7650ixrMMgY2XHNKbgi5z6/LgmSBLD4hivqAdlOBNDdBg
         T10iBUC2UkJcVJwsd4Hzf4uiQsJoOYMWuMgFp8RHlcjirBBgO9R3txgPwmBrotv9TD1C
         VfqI8iTiDXVSKDC9m+Mxs1hOX5ppc9YbyVYSCAa3WjFGH2dqcxsUH8cAqz6kfcIA6Lne
         hfsLzE9WKVU3Y27UIiJy+YfJaCo54auoRPcVS4D4+PXiELLD24yMMby+KDf0Ar3CZU8o
         mzCIiN0McWwyKOzUl5qh2n3TLbck9LgDdK7zetCOQC6lXUt9NwWctrorlRTn3X/U9jJd
         iKbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057247; x=1796662047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdPj+K1UsckR120qdiO7XklWg41uzunlz5rCIX6jKtc=;
        b=cOUBK8fkWHhLgb/naQu2t3QNvzKW+fVlykSo4EQrUqx5A5RR2vvvB7oIpBwhCDN5yM
         +PH8CbWeyrlO6wUDa4OCfqVdMbC0CRbeFQt/p1V6dB06PdvxpwymmWbJOMzqHEjdyRTk
         dA2OH0wSk1DwkGzPg4z64SfTnc2GI1wrXkx5O0kBfSYi3g7eVap7LUkYo21x0gXv0FrM
         z3xlLnZ73HYg2BucDkiANDrg1r2QZKJN9hr+LMOEF8Fm+NZ9/QXzkP5YO4nX2JcPM75n
         TG8iULINU8QcAW9dvIo953l0ouJL/SyC18TGIr7lxJKrdvDrJmhBC4KG2oWL5bweM8P8
         N4oA==
X-Forwarded-Encrypted: i=1; AL+hErHTxhx77/60KjxRHDXXkw3kKLevurlUGhtKQY14+Hg1Pbpxvs/2WAmVzNbpmz7+DkWYmKLgBUxAXija36E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q4I1rHPQVT14vN00hAux1hgLMQNi1kkybSQMQKu6j5uoqtw9o
	I+SVSftcTdgX7+0JlsL5fwA5hCfJ4sbi3kcSev6pdxWQasQps7y8vAB9rSUJJB8K/W5M4g6qpBG
	6/IUPNSVvt+18RQ==
X-Received: from wmfo3.prod.google.com ([2002:a05:600c:2e03:b0:4a2:8ef:a5af])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6748:b0:4ba:761:97a1 with SMTP id 5b1f17b1804b1-4bb888251bfmr652655435e9.14.1796057246552;
 Mon, 30 Nov 2026 08:47:26 -0800 (PST)
Date: Mon, 30 Nov 2026 16:46:27 +0000
In-Reply-To: <20261130164628.3170884-1-smostafa@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130164628.3170884-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130164628.3170884-2-smostafa@google.com>
Subject: [PATCH 1/2] iommu: debug-pagealloc: Check map overflow in a phys_addr_t
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

__iommu_debug_map() checks phys + size for overflow into a size_t.
On a 32-bit kernel with a 64-bit phys_addr_t (as ARM_LPAE) this would
reprot an overflow for every mapping that ends at or above 4 GiB.
The mapping warns and is not counted, and its unmap then underflows
the page refcounts.

Do the check in a phys_addr_t.

Reported by the Sashiko review of an unrelated series.

Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Link: https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index 80164df5bab1..fb6e06d42102 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -98,7 +98,8 @@ void __iommu_debug_check_unmapped(const struct page *page, int numpages)
 
 void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t size)
 {
-	size_t off, end;
+	size_t off;
+	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
 	if (WARN_ON(!phys || check_add_overflow(phys, size, &end)))
-- 
2.56.1.839.g22a8290db9-goog

