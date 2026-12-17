Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509896;
	b=0BUA4y8glPxiP7l5Z/12cwfnYYywh2CZza/TivX8E7kxmv3pABS4kbrXfOlhGL7xYLjl
	 HIv9LXDNhNEN3toO3ngZTjkYIobgpNZcNQ53wHLMD1D+gWJipJv8jjJ9TY9ZwJR1QvE+b
	 D1o1BwvmVCwLtfnM41g1a4yq5ytcdO9rg3LR+VJeu8FuAkcx6zlwmnDDim+LMK5G2RLIT
	 hkGcD4tY2Ohoy505VqTwMc9wwTroTpkHemGKVQGaGp8SfaopKwRawJX7xNKAkwUL/KDu4
	 A362HsEDjcof0NWBlvcAad6iaXLNyAcY905yrDUCacfrfRg9mIk/ChCGX9kkT7zyXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=0bhH0sx4q16fAC5oSIn1coOn1nFiMoNaPHU0/qrbNF8=;
	b=q8Vo1JiYVUwFlIr92vWnvSZERDoc5iXWBCOzr4ORVJE6/poycqdehWh1YwWIVUbQpSNX
	 prCkESINADxoiYYdlrBvGrdnGVlyk6+sqzjBeJiRrI7/nGHOXywAvMQA5mOm1w3GOSr3c
	 B7g3glzjt1pwNaYa2X54Ky2BJ1NKFHbAP3NKzBreJ/7K1CAYZ19E1s2hawygWmFSfUovL
	 3svqcIBWUqOU+noEZMd03X2Zo/g/+4tWgZBhQrExS37Ceqjz8mv8BVjFoQeQuQ93WFk7b
	 3GbBt1CN5dF06c32xWAb44iNb94RLTMx/3jKIET0hjjIb4XeGqf9ZYq7WBN2YA8unFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyvy9Obz;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609ED606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyvy9Obz
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b586179dso399132a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509896; x=1798114696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bhH0sx4q16fAC5oSIn1coOn1nFiMoNaPHU0/qrbNF8=;
        b=dyvy9ObzEcisLAVOpxsBLX7LiJVob3Y8J8cfFVSco9bYB19//58b/araqek8aYK6Jw
         i0PJajHX2PfcLKk6Vylq+hN87dr21qazDI8h95KAai0xYKo5ywTTaLK3XlGLUoYt+Juk
         xIX0fHh5s63f1d/O+PKTt/Y/URS2m/TKcFLhAt/exVvk/ZT2uOMigJoJaxxbn9OEP/g/
         uVvBrEwbTjkcjCVgftSDbItdSnGFVPZ+CaBG2W8GZlJLLYJONlysCSE1y+4WA9VCwROe
         A5yLoH8iRRy44FRJQ2KcXIwk1VS46WcbpgqSFLEiTEJg10LE59iIqZzvC/7fSZag4Kr8
         6koA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509896; x=1798114696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0bhH0sx4q16fAC5oSIn1coOn1nFiMoNaPHU0/qrbNF8=;
        b=bxDCfk7kloBvg/xAWXrzpsGAjepG1evyUR+TgG7aujsEnZBHNUhp0BixOglPTdge/5
         8rXVsxXuE7Blzp9YOzJKecyBcdZIfMtRGJ25p4NUBEQmpyDaLadtLYfE/lv3aGTl8okN
         3UAXXDzahEJWuUPDJ4GOpmCZ+dukms5l8yeA5x+IZxZgun+QZrEG59YgXtMtQGyGrLpM
         azIKRXVpBdgS6ZvaMG1DA9rUizPM2rX7SaZ3PC6ERJJVSHweEMAuoLIUtZFEQEF0Y39d
         j6Pj2CxcU4we2HWkkUr52ArmGn2TwxMKBDR+0fM/mQmviGXvUs95lRBvcIShW1wgrTT0
         NuVg==
X-Gm-Message-State: AB4q+uGb3eCY9F5WDE4+8ddKnIT6mfzfQRi53OhUWP4ksvIVDo/mLqa3
	mOkPd6faEDXTWxhAzUTblED8geMi1+upiFrXwseSPEX1pgGDOdZKpww4
X-Gm-Gg: AZFdTZfDQuEemOTNtI87YGA/acTR0tM2Bmedl21jHDYpL83xXA9szR8DwXoC8BQijsN
	xq4R6ddFfGTzAObJjUDR+5BeLtyj05e/fc/k6KHwd6/AuE4BHRqF85SiU8AIsGpaf4xosAKUa0r
	osJGRFJMnzHeZZEFIgEb3xGM4zvyRdkie0SFCM5s6iDrQEq5KrX74xAdN34TmQF8OXrswtt2e42
	leoJj12IPucsY3Wy4OVHf4NQq2e4yn+8bpXAgl3vEFwJ24cE2pQwndChfCSzjzXqEkM1XlMYkEI
	T1yFz5Cc/+YpcNgcJ9pvIVdA4uprCcncaMT5WoEuHveUKVRWkSDT52jyIkrzc9/0DlUMgfDNVwr
	MDrJA21BzNYNaz4xpK9oDIfM0Z6VqazUgXinpbLE+65Qpamjhzok/DNAIGmbmPrEfXE123WW/H9
	6QGFg5yEKcRZG/gqDx1q/BqFWlYmfVHcUdLEleu3e1RYIq9BYAUIk8TTsdZgO990RjtNIuJxxrr
	gCsUsRwe921wuZPboOQbyWVhPkfE4QsWTCSF0PhBtVIcleOrHjYhBhWD06UBchkVmJfG6tDWPLa
	4Pdd1be4vjxqWUHOEUZXjpvlEmyAXI2517JoYZV/KA==
X-Received: by 2002:a05:6300:2795:10b0:42a:1a3e:6467 with SMTP id adf61e73a8af0-42a1a3e6636mr734667637.27.1797509895629;
        Thu, 17 Dec 2026 04:18:15 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:18:15 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:05 +0800
Subject: [PATCH RFC 4/5] mm: thp: partial: support deferred split of
 partial huge
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-partial-huge-v1-4-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2

Add TTU_SPLIT_PARTIAL_PMD in the anon walk. It splits the partial huge
page and clears the anon map in rmap_walk_anon().

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 include/linux/huge_mm.h |  1 +
 include/linux/rmap.h    |  3 +++
 mm/huge_memory.c        | 52 +++++++++++++++++++++++++++++++++++++++++++++++--
 mm/rmap.c               |  9 +++++++++
 4 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index 917d4a2279e1..9d17dcbf8a93 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -349,6 +349,7 @@ unsigned long thp_vma_allowable_orders(struct vm_area_struct *vma,
 }
 
 #ifdef CONFIG_PARTIAL_THP
+extern void partial_thp_remap_clear(struct folio *folio, struct vm_area_struct *vma, unsigned long address);
 extern int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
 			pmd_t *pmd, unsigned long addr);
 extern vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf);
diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index c4a307ee0b9d..1c9b0f0994a7 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -102,6 +102,9 @@ enum ttu_flags {
 					 * do a final flush if necessary */
 	TTU_RMAP_LOCKED		= 0x80,	/* do not grab rmap lock:
 					 * caller holds it */
+#ifdef CONFIG_PARTIAL_THP
+	TTU_SPLIT_PARTIAL_PMD	= 0x100,	/* split partial PMD if any */
+#endif
 };
 
 #ifdef CONFIG_MMU
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index cd8faf9dd5ee..2fffa1b471bb 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3680,6 +3680,11 @@ static int unmap_folio(struct folio *folio)
 	if (folio_test_pmd_mappable(folio))
 		ttu_flags |= TTU_SPLIT_HUGE_PMD;
 
+#ifdef CONFIG_PARTIAL_THP
+	if (folio_test_partial_thp(folio))
+		ttu_flags |= TTU_SPLIT_PARTIAL_PMD;
+#endif
+
 	/*
 	 * Anon pages need migration entries to preserve them, but file
 	 * pages can simply be left unmapped, then faulted back on demand.
@@ -5449,6 +5454,46 @@ void partial_thp_faulted_sub(long val, struct folio *folio)
 	return atomic_long_sub(val, partial_thp_faulted_ptr(folio));
 }
 
+/**
+ * partial_thp_remap_clear
+ *
+ * need pte_lock to clear pte0.
+ */
+void partial_thp_remap_clear(struct folio *folio, struct vm_area_struct *vma, unsigned long address)
+{
+	struct mm_struct *mm = vma->vm_mm;
+	pte_t *pte0;
+	unsigned long pmd_start = address & HPAGE_PMD_MASK;
+	spinlock_t *pte0_ptl;
+
+	pmd_t *pmd = mm_find_pmd(vma->vm_mm, address);
+
+	if (!pmd)
+		return;
+
+	clear_partial_huge_pmd_lock(mm, vma, pmd, address, false);
+
+	pte0 = pte_offset_map_lock(mm, pmd, pmd_start, &pte0_ptl);
+	if (pte0) {
+		pte_t pte0_val = ptep_get(pte0);
+
+		if (!pte_none(pte0_val) && !pte_present(pte0_val)) {
+			//swp_entry_t entry = pte_to_swp_entry(pte0_val);
+			softleaf_t entry = softleaf_from_pte(pte0_val);
+
+			if (softleaf_is_thp_partial(entry)) {
+				struct page *page0 =
+					pfn_to_page(swp_offset(entry));
+				folio_remove_rmap_pte(folio, page0, vma);
+				pte_clear(mm, pmd_start, pte0);
+				folio_put(folio);
+			}
+		}
+		pte_unmap_unlock(pte0, pte0_ptl);
+	}
+
+}
+
 /**
  * split_partial_thp_pmd - Split a partial THP folio in-place into order-0 pages.
  *
@@ -6013,10 +6058,9 @@ vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
 	page = folio_page(folio, 0);
 
 	folio_add_new_anon_rmap_pte_partial(folio, page, vma,
-						pmd_start, pmd_start);
+					pmd_start, pmd_start);
 	folio_add_lru_vma(folio, vma);
 
-
 	swp_entry = make_thp_partial_private_entry(page_to_pfn(page));
 	entry0 = swp_entry_to_pte(swp_entry);
 
@@ -6038,6 +6082,10 @@ vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
 
 	spin_unlock(vmf->ptl);
 
+	/* Enqueue for deferred_split_shrinker so memory pressure can split
+	 * the partial THP back to order-0 pages for individual reclaim */
+	deferred_split_folio(folio, true);
+
 	return 0;
 
 out_free1:
diff --git a/mm/rmap.c b/mm/rmap.c
index bd449404a56a..a61720a7ace6 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2485,6 +2485,11 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 	if (flags & TTU_SYNC)
 		pvmw.flags = PVMW_SYNC;
 
+#ifdef CONFIG_PARTIAL_THP
+	if (flags & TTU_SPLIT_PARTIAL_PMD)
+		partial_thp_remap_clear(folio, vma, address);
+#endif
+
 	/*
 	 * For THP, we have to assume the worse case ie pmd for invalidation.
 	 * For hugetlb, it could be much worse if we need to do pud
@@ -2809,7 +2814,11 @@ void try_to_migrate(struct folio *folio, enum ttu_flags flags)
 	 * TTU_SPLIT_HUGE_PMD, TTU_SYNC, and TTU_BATCH_FLUSH flags.
 	 */
 	if (WARN_ON_ONCE(flags & ~(TTU_RMAP_LOCKED | TTU_SPLIT_HUGE_PMD |
+#ifdef CONFIG_PARTIAL_THP
+					TTU_SYNC | TTU_BATCH_FLUSH | TTU_SPLIT_PARTIAL_PMD)))
+#else
 					TTU_SYNC | TTU_BATCH_FLUSH)))
+#endif
 		return;
 
 	if (folio_is_zone_device(folio) &&

-- 
2.34.1

