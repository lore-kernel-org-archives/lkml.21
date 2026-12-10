Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872460;
	b=VRt3HwkHtYBrTtEHI0r957XhBxY1yIm9n0yh3hmXPt+TtilqEHd9gd7HY8CHAV3pT/XC
	 Xg2HKk9d7eg9kjpcj3sLFwVNyXvTrFx/UQ6WHToj7+EqzDxGtsK3Xy2v8gNWLVGYYlw+i
	 bMb6MFVkjaKixlpLKe7H6p2ifIR/5DYBqDaTujg+SXh1n3j0hDWM9hHRyBW7aBmeQM5UF
	 6+FCgVB5lv1Y9mjq8UhTb1ATIJGn8cD4MBpV3GPR40maeL9zWW7icCTR+vAO5UspT3DMf
	 /Wahrt+15mqBjfAqOu+hbMYQ9lZcjcUSTzzf4Nb3p5Xiqt4RuXWW+Y5iU0qthTjr+1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dW8ATZFi1gzd4HrU7NX2ebcf/shtYTrGTjuMHXJ0cFw=;
	b=y5LUcpjVHrKSEEs0brN5HXBE7OnoJNOgLl4Z0/5e0RDkGgvz0kC1JXw/yF2KWe89rykg
	 l0uGiiju9gpJx96PF2wOaVM8gJWkdRHUbJVh+hgIzRyd72X7MigSIv8rrAkqGPa7KJ9ir
	 QLyYFQjmXI9gPy3cEhIRd4q+7+l8T/5EcrOJXJrSwAi5imFoXunHKSbBZJMeIrvCWH6pE
	 8Hf4qfFsYObSgbIjwmemVcwFSIpXZicK93MAOC5xZE4bsyoZzmX/cFKfZ09n+tQuqp3js
	 u8v5ZG3/QFNBnSqnfTeWoQnThkP9VFQZOoREsCe2Z/bs7S4IqhS0s9J7Cb5uoNSna/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EdRahtYI;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0D1606A688
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0D1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EdRahtYI
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d3563e50eso18884861cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872459; x=1797477259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dW8ATZFi1gzd4HrU7NX2ebcf/shtYTrGTjuMHXJ0cFw=;
        b=EdRahtYIj1TcRtK92SZdHrt2g3VEF1WRrbR7/Y0bTOqdsNbj5rr9BK1F0fH5uf439F
         HriPHBL3SlzFHZ+D9Xx97wr83T92ZO8JcoZPj6VpJSfr6ORw2WeDmFiU46u5Nm4LJo6/
         YoAF7wOPc0jhsz3YabAQUBm+4Va8cB4dx5TWzoFxJBkUJFE59njuVaQAPQNiOtzw1j6N
         Mecq2brUSiA2cpqeFL0GAuPP2EVWHaff4XWEHBqFJe7JWHetWRFiLBL+69n+aKxe9gTE
         yZEf4KO/C3G+RQKuAQjPEO7lGFICzkE3ZGX09BZDPni5TyR7uq2Qo4mwbIxKmZRl+bAC
         Ihvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872459; x=1797477259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dW8ATZFi1gzd4HrU7NX2ebcf/shtYTrGTjuMHXJ0cFw=;
        b=dJ0sbGMsj+4XxRu1T8APGzyL8EORYwYzGBX6J/fscFi+Jp5LT2bLUD0zX5yYTvjNHg
         JTJyhZAAWzfGeA9nH45nd+eYkL85MtkFt/eEaDJ0DHOUc2+VT2ciwxsaugoiGb7rWrUy
         2k59cqr8GfQ9PGfjsyfX2xpSwGUMgmZTWmIji7Ai9E+1Ydy+lDb67F1TyLYFbKwelwJF
         GIvgxKGehTWFLG/XUN7JTgwjk4rKM73J+6sgdCQYhV4lKT6h/kD4aWGXC8XCzEkfu7X3
         mM7lEGUPZ1tUaGH/4VELGUTMnDkJqo01/oQ+waY3aOUP8lKN7ac5OjpgdSSYocAaTTte
         POfQ==
X-Gm-Message-State: APuU4Z+HRxGrleNY83CrTt7BJGj4aFQIRHPXf4LvK3sJlnXpbO9TtqFX
	QIKjDdYkuo2vXof+lgIB/72EnDppElUKljMavzHjbeI0ZFp/DXKk5IKBTTo8owU39w4=
X-Gm-Gg: AZFdTZfcVlE+XrSR/Efol8D/KP1eZ7fNrNuJiKMlwPx0woZ3BD+MH1HWugifJX04kOW
	4aMOXVyAbV2uLmiIPyB//uYTrP5wsia+bNkZ57Xsd6o51qxqHJ8BtoVnC9UuJyGEI8BzwHP+hHq
	zJR2o6FLF9gVFIg24KTVzVN6b4yXZH9/Ce8IvFHNRDkLP4v+ds9NqnTL8LsxmyDvfcuVGtrGO9F
	2K/GoLo5mVRrvCu9NA3wz5sEjdUSzp5QgAxaq0ksbe5ABt+PdPWrZSjrQcQY4Sp46w+86zDIKX7
	CK4Dg2EIWerb8DdaMMk2lK4ATc71dAsX1/aRMdhgt+YhHwFSE1m44afAVQ0sk7DYodOIJPcOE60
	aDXeTow232mngy0CgVia/ZX7F6tqVI3ARPNiRkJwBV3fp8xCnkl6hclFRLAYXmUEvymcvi0jmr8
	UhupYGZ0Dos6y49SOIkrFuRoZ7UEdx8A/3ZAuOy31lLAU73yABswqXXDBsUb59ROtl+409k2bLt
	VPgbyWbxiH0EyCyT5W2kcQKnDoJTxJuJu/rVyD1QjCaCK++7y5875neVNp/RAai90pdN8V6zkCo
	zNhfJs2WZQQwotqEbBVxf6t329rYm7j+Tm8PPohAlBi0uV8NvHllJCEl2TB/wBT1GULQRLP3Imh
	7MgBPznl+WP7P36GjbUUqY//ccgGo
X-Received: by 2002:a05:622a:2b4b:b0:55c:216f:38bb with SMTP id d75a77b69052e-55e7da3cef5mr64680011cf.36.1796872459203;
        Wed, 09 Dec 2026 19:14:19 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:18 -0800 (PST)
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
Subject: [PATCH v3 08/10] mm/madvise: separate the PTL-held PTE scan
Date: Wed,  9 Dec 2026 22:14:01 -0500
Message-ID: <20261210031403.3567263-9-gourry@gourry.net>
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

The PTE loop's scan is broken up by the two places that drop the
PTE lock: the periodic reschedule and the large-folio split.

Move the scan into madvise_lru_pte_range_locked(), which runs
entirely under the lock and stops either at a folio to split or
at the reschedule point.

Both lock drops now happen in madvise_lru_pmd_entry(), which restarts
the scan where the helper stopped, or past the folio's PTE batch if
splitting it failed.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 67 ++++++++++++++++++++++++++++++++--------------------
 1 file changed, 42 insertions(+), 25 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 39279154856e..f79c2015a49a 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -598,6 +598,33 @@ static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
 }
 #endif
 
+/*
+ * Scan PTEs under the PTE lock until a folio needs splitting, and return it
+ * locked and referenced. Return NULL at the end of the range, or earlier
+ * when the caller should reschedule. *addr is left at the PTE where the
+ * scan stopped.
+ */
+static struct folio *madvise_lru_pte_range_locked(pte_t *pte,
+		unsigned long *addr, unsigned long end, struct mm_walk *walk,
+		struct list_head *folio_list, bool pageout_anon_only, int *nr,
+		unsigned int *batch_count)
+{
+	struct folio *folio;
+
+	for (; *addr < end; pte += *nr, *addr += *nr * PAGE_SIZE) {
+		if (++(*batch_count) == SWAP_CLUSTER_MAX) {
+			*batch_count = 0;
+			if (need_resched())
+				return NULL;
+		}
+		folio = madvise_lru_pte_batch_locked(pte, *addr, end, walk,
+				folio_list, pageout_anon_only, nr);
+		if (folio)
+			return folio;
+	}
+	return NULL;
+}
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -629,34 +656,24 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		goto out;
 	flush_tlb_batched_pending(mm);
 	lazy_mmu_mode_enable();
-	for (; addr < end; pte += nr, addr += nr * PAGE_SIZE) {
-		if (++batch_count == SWAP_CLUSTER_MAX) {
-			batch_count = 0;
-			if (need_resched()) {
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(start_pte, ptl);
-				cond_resched();
-				goto restart;
-			}
-		}
-
-		folio = madvise_lru_pte_batch_locked(pte, addr, end, walk,
-				&folio_list, pageout_anon_only, &nr);
-		if (!folio)
-			continue;
-
+	folio = madvise_lru_pte_range_locked(pte, &addr, end, walk,
+			&folio_list, pageout_anon_only, &nr, &batch_count);
+	if (!folio && addr < end) {
 		lazy_mmu_mode_disable();
 		pte_unmap_unlock(start_pte, ptl);
-		start_pte = NULL;
-		if (!madvise_lru_split_folio(folio))
-			nr = 0;
-		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
-		if (!start_pte)
-			break;
-		pte = start_pte;
-		flush_tlb_batched_pending(mm);
-		lazy_mmu_mode_enable();
+		cond_resched();
+		goto restart;
 	}
+	if (!folio)
+		goto out;
+
+	lazy_mmu_mode_disable();
+	pte_unmap_unlock(start_pte, ptl);
+	start_pte = NULL;
+	if (!madvise_lru_split_folio(folio))
+		nr = 0;
+	addr += nr * PAGE_SIZE;
+	goto restart;
 
 out:
 	if (start_pte) {
-- 
2.56.1

