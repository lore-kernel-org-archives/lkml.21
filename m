Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872458;
	b=o00UKHAg7R9fGMVutcz8xeUzmchdD941XkMyOUT4VPVXLB4VzFdEdWGJPC+cUCQtgZZJ
	 94boULSgb8ttnJpuwEatfVhXU4vk0z0YIuu5we1x8VNSzWv6Upr846eJJIYwhA9BZqGSg
	 uy/iAY5U8RJ3pdGd4ENL4bm++ayEKYgBeX5cktxzSQA6T/S8oCH8MggiCGgQw7pHA3y3d
	 c4yt/bMnbFmDwSoV0TiD5mVfVspXuO0pfEmRLderW7foxWFaYgLykK4NSgIzNRjY0iMAQ
	 pav2wj1utMxkVCc74TLU4AEjxGtDvY5ySydaJoPgDX9YPiqmZpKPjbs5vBsSCfjJ7+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JtB8ci967TOlgT33lkJjRb32xTyOYq/4p8XoDsa1o4U=;
	b=SP1FXfw4wIAvAT9BZ8Hdwqc5ALreWtGlUGQuN2aVEAHc8jJfJnHjVataw1Jl3gEs8uZv
	 XQKEOP/5ssAbc4utZQfWdGFTaGkL68AWVNzUj2M6u9bE7hMPlPHrZJ4icLrR8G6HIp9IB
	 FRSET3mWwmMB+igYmdg4NsA1cqEfaRjc2PNEGCk+s2+JY7tfpSfO8EcYqdkXhXsBWYUcG
	 EUWlTIXDhEMINu1zFo3MfRMykjNSPF0wpUEKME1ACUrozw0d4RXnOL47RWQL9VWcPCni6
	 pIT8WlME6/7gdWtBfLvR8URa7JFCHpNGsJud9SVNW2+VkwSd72qI48cf7qHw9EKvgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gyvLzyZB;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E2D606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E2D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gyvLzyZB
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d2d380f6aso15592261cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872457; x=1797477257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JtB8ci967TOlgT33lkJjRb32xTyOYq/4p8XoDsa1o4U=;
        b=gyvLzyZBDiQ5EULpGceGa8xoX54UXi8e1HWP2KuzkFxbbSn4opIv9Nd6gYf57IPyGE
         OyW08W+ZLXjPw/YD7FZw/l5xsVWdAT6V+dHrs/dWoZ+9FslZ2Xbk0wLnM7tSwl7tajNe
         zncId6gUtQHrQqYDDADZCpPAH4CfAe6biW2yMbxg+6XUoX4mcH8/fA9Yv/mX1rAs6Xs3
         HfF1wP1Jt8HMXP11DzWp9W6fqUTAwJuxOBrXUHSPiwRukvO9XSJBqSJJvUYT6Fppx6Cu
         pvwe8HExVyo8FQrEch76XC+j0sW6EFrGJjnJLu7F3pxJjyb94+gT6ehtTtvR6IHXIost
         5MYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872457; x=1797477257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JtB8ci967TOlgT33lkJjRb32xTyOYq/4p8XoDsa1o4U=;
        b=tR1bIHG3w4QTkK2hk9v1pAet8EmUs8OEoJTROOtWMoq/wo+tyrQawcEEXRPNf9FyyC
         k4znTJkJewOeGtw70TPAYRRovqJUjzYcDfCIqrIaBRp9qOiwyJb4nVMf+hzC1IabrHD7
         PLPYwR+RAfrUIgHmiTzuIr4WD7ofP/IGPLWZjCKmQ6tTkl2uefD+5WjpzEmNM0ZvC1Dk
         enF33OjrJciNab8V2mxSqzRvKu3AzDTN21mRTP1wENMVsQuQyv7DDXT5L1JDa2Ufls9w
         PcEVC2jv+dK3v80vEATcuekIlr6L5WL72ozQqsgdg4kv0UPXKo6x2cPZPDdn2t5oOoVA
         D1Ow==
X-Gm-Message-State: APuU4Z/8rcwOa4cAfqCG40hBMuyNebMd4u/3+NQoLCNM7kH3dUotFHV0
	13JkJgTDp6yBlDAJDIQvJ93u3YEfpjOs3C8ym2+7aGhXAMU/VvvDsrq14VvTrfUhwBA=
X-Gm-Gg: AZFdTZfAn6RycnoKCdJ20o6k/QFpMiT5+seZofWuQnqy0pcCynzbGmhrt9hlVpegdhQ
	nyfyiCR5XTGl2x0OKnrVPmsB+qfehjcp5iJbs+YbgTDA57AyS02n04rHUAdI3dmGkXFcn7Gccf0
	Nr9s4vfVpMGRj0JaRienlEnM10Ewi5Hy3cKpJ9UyCO/5m4rUW95HRqsJX72uE3OejZWhtME2NPa
	3oie2dN+p9jEAEqsLedOQbITOU/NVAC+3GE4xc33zftUyZ/0OjutReynJH6ROsOzGYHKIEud/bZ
	PQGSqU9tBJLW9IJe7m+jJP6EGRHEgJhWSm2Nz6keE609RT4JeDqSsAYAM4pYd1RbFKVoQ/LRyaE
	sBp6OlkySuH1ZdrQP8g3xiqzVlOdCgahny7pWf3IcMu5Zyq09nFIPgHfA3uNYQ+UFAHPutWbVbj
	IIzUMp/8Ro6vXSr+XiN3UIqQo2qmfaV3awKkymUnD73bKSer3+j91H57HZpRSE+bhi6j2M8T1Ns
	4iP/ZK6WdjuNyghErpFXcPgWCZnPGDsa43h63pbuzPAJYoC2VMmtOXiH/6hI4XTWFLsQBmgNOMi
	QUF0ruWNleeHY4ElsypooAI6YtICTDQpY4xAfQhZJMLcjfkAmjiAefdgBrhanG8fyCoCik4yTUt
	tCKQZjttiHDtTXhp+nnn8zf96+REo
X-Received: by 2002:a05:622a:580a:b0:533:370c:7600 with SMTP id d75a77b69052e-55e7da42f1bmr68031451cf.27.1796872456770;
        Wed, 09 Dec 2026 19:14:16 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:16 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 06/10] mm/madvise: separate huge PMDs from the PTE walk
Date: Wed,  9 Dec 2026 22:13:59 -0500
Message-ID: <20261210031403.3567263-7-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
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

madvise_lru_pmd_entry() still handles a huge PMD inline, and jumps
into its PTE walk with a goto when the huge-PMD folio was split.

The PMD lock, the split and the reclaim of the advised folio all
share a function with the PTE-table loop.

Move the huge-PMD path into madvise_lru_huge_pmd(), which takes the
PMD lock, advises or splits the folio and reclaims, and returns false
only when the caller must walk the new PTEs.

It uses the end address passed by walk_pmd_range(), which is already
clamped to the PMD boundary, instead of recomputing it.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 97 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 58 insertions(+), 39 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 37612ce7fba6..66c69d2b020f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -469,6 +469,62 @@ static struct folio *madvise_lru_huge_pmd_folio(struct vm_area_struct *vma,
 		return NULL;
 	return folio;
 }
+
+/*
+ * Return false only when the folio was split and the caller must walk the
+ * new PTEs.
+ */
+static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
+		unsigned long next, struct mm_walk *walk,
+		bool pageout_anon_only)
+{
+	const struct madvise_walk_private *private = walk->private;
+	const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
+	struct mmu_gather *tlb = private->tlb;
+	struct vm_area_struct *vma = walk->vma;
+	bool pageout = private->pageout;
+	LIST_HEAD(folio_list);
+	struct folio *folio;
+	spinlock_t *ptl;
+	pmd_t orig_pmd;
+
+	tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
+	ptl = pmd_trans_huge_lock(pmd, vma);
+	if (!ptl)
+		return true;
+
+	orig_pmd = *pmd;
+	folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
+			pageout_anon_only);
+	if (!folio)
+		goto unlock;
+
+	if (!spans_pmd) {
+		if (!folio_trylock(folio))
+			goto unlock;
+		folio_get(folio);
+		spin_unlock(ptl);
+		return madvise_lru_split_folio(folio) != 0;
+	}
+
+	if (!pageout)
+		madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
+	madvise_lru_folio(folio, pageout, &folio_list);
+unlock:
+	spin_unlock(ptl);
+	if (pageout)
+		reclaim_pages(&folio_list);
+	cond_resched();
+	return true;
+}
+#else
+/* pmd_trans_huge() is always false without THP, so this is never called. */
+static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
+		unsigned long next, struct mm_walk *walk,
+		bool pageout_anon_only)
+{
+	return false;
+}
 #endif
 
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
@@ -492,46 +548,9 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
 			    !can_do_file_pageout(vma);
 
-#ifdef CONFIG_TRANSPARENT_HUGEPAGE
-	if (pmd_trans_huge(*pmd)) {
-		pmd_t orig_pmd;
-		unsigned long next = pmd_addr_end(addr, end);
-		const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
-
-		tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
-		ptl = pmd_trans_huge_lock(pmd, vma);
-		if (!ptl)
-			return 0;
-
-		orig_pmd = *pmd;
-		folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
-				pageout_anon_only);
-		if (!folio)
-			goto huge_unlock;
-
-		if (!spans_pmd) {
-			if (!folio_trylock(folio))
-				goto huge_unlock;
-			folio_get(folio);
-			spin_unlock(ptl);
-			if (!madvise_lru_split_folio(folio))
-				goto regular_folio;
-			return 0;
-		}
-
-		if (!pageout)
-			madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
-		madvise_lru_folio(folio, pageout, &folio_list);
-huge_unlock:
-		spin_unlock(ptl);
-		if (pageout)
-			reclaim_pages(&folio_list);
-		cond_resched();
+	if (pmd_trans_huge(*pmd) &&
+	    madvise_lru_huge_pmd(pmd, addr, end, walk, pageout_anon_only))
 		return 0;
-	}
-
-regular_folio:
-#endif
 	tlb_change_page_size(tlb, PAGE_SIZE);
 restart:
 	start_pte = pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
-- 
2.56.1

