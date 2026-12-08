Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751175;
	b=IgTs2R+kGeasutaL2Sq20ksl6Xb/Wu5Wjly/E5DgGL2un30sF5EfSpMenFnMwRg1DFgF
	 ZTufbAhlfsNcgFdulZuvEuwV7WWaMVBHII/2vgqDEcIYS7MWFsa71XKakGazY2j8it8fp
	 N74irtTUzVFZRwycKnqIWxQnIJlDAw8WgqwAdXChSQOfhm3/lY85h3FSJuh3S38PZ7+4c
	 CAweDdxKFZInoMS9zq6YXD8ENnv2q1RPwjkOv523bTKveH8FpDD7oqoZ+tOxsi9ejieca
	 qbX3Fd7SK5qlJpFzQnhLiV2VLQa7PejLyrIxfgisNFwaUMsjdPJM6AIIAD0HfWnjFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OHFTWnv8hUThTFF+i90wqoEzYOjTdnzxQ0CsZkWlHQQ=;
	b=smaAFeA9jg1frRTIT37rEncywuI57aBs0SWC4K/HGEEDP+UGjV6+dr+ZWIKEKqmnEDyB
	 aoDzzBcZ3ts2TYWyECCGDq1dsPmj3YtVj4EnUQU1mFCxqPxWEMeltiFTh/EWto9FTRqrP
	 9Oaq+NPrLGGajQ0mYMAIT2TpR2cJCZnCXi7dssX0u9PTUKmiVJ9z3Y/IZAmQxoITPRUWZ
	 yOArpdLbRW4hrRav/ABKry33eynE+TeKfkzbpF/4aIfZ80vWB/FHjsNwKEazGNUpWtdu3
	 nq2TtiJ+6uKLwN/DcDiTz3rxR9hB/KMTOluhnH2L9dSS8AdGT1xx524pSc+7aGO74pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WlhFCJsK;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F88A606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F88A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WlhFCJsK
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5593d26e60so16638066b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751173; x=1797355973; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHFTWnv8hUThTFF+i90wqoEzYOjTdnzxQ0CsZkWlHQQ=;
        b=WlhFCJsKLRPwV4JEvPQ9jTimvVwaBJ8x3ddF90XlVIE6QmIalOdm3bY0HCyi/1u8NF
         JYZK2dxbwlaoo1y3K+fAn72qXynmYXVc8cwGgXIyB+mvDTaw87cOlFQw/hMbPECXXkV1
         VcKGIz9rzu7bRuwI+XX6Vq7tQEYa8oq0EA2A5Oq/X2y3MDtzQv9frFQe2r53VF9Tyg5r
         bmd/+y2dYCz8XsIGyf8mB9yJdR5AcrVB/Rru5scLmkNjjQe9MDNeDlNFCQp2mwM/p2J8
         txED6EOapKhnB0PREx+vH4GwNVdThF5vfhK57mP2ZIExwz6geYiEjizQPSl8Dql4tY0L
         Fe7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751173; x=1797355973;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHFTWnv8hUThTFF+i90wqoEzYOjTdnzxQ0CsZkWlHQQ=;
        b=ZHPEnIJIUJIEXSqTS84HeRLD1oT/NRwCMuw+gnNf2PnhTnUsjPQBiWiM7a6K2312/Z
         /0PnpD5qI7dKs0ysmQ5k5X2VsC/7DKCoGaoT4vltkzQfaFudb2YczMXB78Dsatj5/Tfb
         g0//sC4nu087Sz55UHjmioucM8n7xtdN8DP/vmIiLPZceOxDBN/VpuSvVlhAY6e67tYa
         pj356n9quF/4ZFuKXm8QgnxZOeSGE3SS8Ih07FWgLZr0tkqr9/ZXujKFsRvircgswpTh
         MuGuB7JRhygD094AiX3yS2iu6cZ/zS7cVXr1HCz+8I8ooX9mygarb6apwn7q495MXhrD
         Bdaw==
X-Forwarded-Encrypted: i=1; AL+hErHk+GO467+XuTKW1UfsifjNCXxBEuO0KgOb+SNCFS91ApPRnPLTcrS9vicS2Od9K+jyT+mYuyPrWpB/b3w=@vger.kernel.org
X-Gm-Message-State: APuU4Z94lT4SFyp5yRJjO4X+Bh3GYCkedsU3xlexVkY3RnDHpeUOv2lZ
	BmforGfYk1Wr+Eogs4lF+dQggbgKVRN37qVHCMOVfZsKM3dONFM7D+vdIU/t7yGEEeDmUvnYwrA
	o2knK1Yuy1RRAjA==
X-Received: from ejcmy36.prod.google.com ([2002:a17:906:5a64:b0:c52:50f0:d7fe])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:c155:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c559642a75amr17003566b.12.1796751173257;
 Tue, 08 Dec 2026 09:32:53 -0800 (PST)
Date: Tue,  8 Dec 2026 17:32:44 +0000
In-Reply-To: <20261208173247.2014377-1-smostafa@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208173247.2014377-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208173247.2014377-2-smostafa@google.com>
Subject: [PATCH v3 1/3] iommu: debug-pagealloc: Fix overflow checks
From: Mostafa Saleh <smostafa@google.com>
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
	Mostafa Saleh <smostafa@google.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

There are few corner cases with the overflow checks:

- __iommu_debug_map() checks phys + size for overflow into a size_t.
  On a 32-bit kernel with a 64-bit phys_addr_t (as ARM_LPAE) this
  would report an overflow for every mapping that ends at or above
  4 GiB.
  The mapping warns and is not counted, and its unmap then underflows
  the page refcounts.

- check_add_overflow() uses size instead of "size - 1" which would
  fire if the top of the range was mapped.

And while at it, make the end in __iommu_debug_update_iova() an
unsigned long instead of size_t for consistency.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
Fixes: 7e84593795b3 ("iommu: debug-pagealloc: Track IOMMU pages")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/iommu/iommu-debug-pagealloc.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/iommu-debug-pagealloc.c b/drivers/iommu/iommu-debug-pagealloc.c
index 80164df5bab1..5faf53aa29f9 100644
--- a/drivers/iommu/iommu-debug-pagealloc.c
+++ b/drivers/iommu/iommu-debug-pagealloc.c
@@ -98,10 +98,11 @@ void __iommu_debug_check_unmapped(const struct page *page, int numpages)
 
 void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t size)
 {
-	size_t off, end;
+	size_t off;
+	phys_addr_t end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (WARN_ON(!phys || check_add_overflow(phys, size, &end)))
+	if (!size || WARN_ON(!phys || check_add_overflow(phys, size - 1, &end)))
 		return;
 
 	for (off = 0 ; off < size ; off += page_size)
@@ -111,10 +112,11 @@ void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t siz
 static void __iommu_debug_update_iova(struct iommu_domain *domain,
 				      unsigned long iova, size_t size, bool inc)
 {
-	size_t off, end;
+	size_t off;
+	unsigned long end;
 	size_t page_size = iommu_debug_page_size(domain);
 
-	if (WARN_ON(check_add_overflow(iova, size, &end)))
+	if (!size || WARN_ON(check_add_overflow(iova, size - 1, &end)))
 		return;
 
 	for (off = 0 ; off < size ; off += page_size) {
-- 
2.56.1.987.g2ec0ab4260-goog

