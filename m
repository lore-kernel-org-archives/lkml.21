Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872453;
	b=OItYIyIBVlFyvS4xD8SV2NA0nFyNvKFr5zPBhqrPnJNgVxUXa27+KXS2T8vF3nkl0Z9F
	 H6w8PzgIOyEc84vYBKpGiQ3JXBXJVaKfnkBQMBbmGxOor/I5cYtbaXgFYNcA52VoHcgiF
	 hrPfmRNjhxUzn2sNXlioAjkZNgtICnPmHCeRQkLYQkgEBBKhgdvOetu/skikpuzVn2Iwy
	 5BzNv4FzR0bHl56scItIj+YEzbM6s9LflhdwAXuVEeLV9U3m/0oNw1dzuKGnj3J/MOX6i
	 6Y6cBDD4SZ40BJ11P4mv3iUH0XRmrR5acO3/eqtigkAI5ADAHIup57+9mtnQ3s6h8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wFWYRk63+GdHU+LxIdlA1ITf6GM2+ZPus8eDqR6UiSI=;
	b=LP5snEUBSFGur/RN17y0AIJkgES9gYOQlyeviw47NcqB3cJ9XixqqUnX7ZPs5734vsdc
	 HAVs/GeHm8oBKfPPmNGNBWvLqRt2YkizPR6/1LmBZx5y0OEvhuXmM31mzFFMRAMvp3xPf
	 5EohkEnc+rnittVhWRJ9craKY4mrHY7i5/Y/Na/wCOqbqZla6EQmJp6T8OoUeSKLMNacL
	 pw2dmLzznl9EB3MIDjBfaaM/RQRd9giuEURIYWh1uXeULXfWqVhxtbqS6hkSIpmGphKJk
	 0b0FvYZ3dByvgp9n6FEI5HuqiBNiBE5W7x4xnXIWMLq6GHjgiffL4ipJIflugkNwaow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l17S+YG7;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04424606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04424606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l17S+YG7
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55d2b4a99d4so15728821cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872452; x=1797477252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFWYRk63+GdHU+LxIdlA1ITf6GM2+ZPus8eDqR6UiSI=;
        b=l17S+YG7AZkdW4bgnt6fP9wxwAlhCPBvghYVedNJ3Tcwsl/xKSQpKDmwwMwzVLIEPp
         xMpwxS+Z+AFv8y1q1xN4ebImueLgm3rkZdMX13uK3xQQC89yd9KAM/T7Dw5zRVAqY32F
         DGJJIEkl5HMz/9dRy5MWDhskznQ5YV/Hf+IYBt5CI0Tgb0NLnRQZXTPjM9fKbpCuz5Jx
         aDBkIYTp2lADVCZHC8H3/ZNXQZ2qNTRtCb3BAMV8+0dnVZMnKMlFCVvWcegKcSVC79wv
         LAFJLyzGwITK8xnApFcC7dK+57AjsQ52674BRO9TynyZQVdexorC2nsxRHn4HWckEwQX
         HW0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872452; x=1797477252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wFWYRk63+GdHU+LxIdlA1ITf6GM2+ZPus8eDqR6UiSI=;
        b=oJKJKjgxkPsuEy+kHmofsukAoTRcefMPvipWuS21bxc3gJyQfFyj8F9trnpFy+Dpoo
         TRJzO5TE6tICTDHVb27NP8TgoyuR+wQlXYYWLk5RlhmECaDW/1LNm/uNcvRRpVOJ039t
         NJFwpG5Gh7aI3eDDl+ENGa0M0tdfFFHq7EVULrkwgWYd0Xm6eQWcG/9dgjYa8WBltloG
         Dpf8w0SAO7gIEhc1DObb8HqJqMzI3fCIgL7jmvMKAPrQiRYjus9Uhs5WUzyU12qoE2P2
         G5W7DmcBxSFTS8EexxaA8KftxLsCRfqRCKCkaDsvKqBAd/9aY30vIb6Eqn8SE7Z3uf6a
         NApg==
X-Gm-Message-State: APuU4Z/wBgkh6q/QsNbITnTgf34pgLWFCSmWNU9FOcgonQrGLoH6t9tN
	Rgzz+8jnggxkshjmGUug8PDmJbc1uiGTq1sTEhpD5xiJzfjwvBk2Jia0Fe2T8l2VeGU=
X-Gm-Gg: AZFdTZf+U7cF6GDNYqzB1enJ9WDh6qe4CkxvwOs0kOtEo2H/T3fdcencArGurmuPELP
	avqpLdCd9OKFrBHd9BiyzG8h1VFJK91ycbqzyK0Erz/njj4JfUuGhSaLtMI3v8FRFE3Lc+Ry040
	vKuOlfIltjIi+8G7Z6NC+JjH6C+J+C3otCFSLgghsM9P0NVEXmM+/sfnqyMaxs16hV+TBmK4m/T
	uEdEvHepg8FxcT13gMP3+tGXEUqNXggxPMD7qJ6V9WVEoBIuaC+sEDlfqJWG8hSLrHNGiq0tnAr
	u1ZTY5ny8yfSjhB6vL6QGv5xXfgMX29Y7Ho8J2tkuh4QrzJiXEn0ZCmn/VuyDC7blXdYVsATbBB
	BkEarn0Ugr4B+mY7EjyL3i1LW2dk8DSShQeK6hUJRaK7/69QuOHyzhw6LMdkoNJcuueGha1UMcB
	8dVPdqtseXhpsMcgxvUT80EdouoAeh2kUZE1hlz0U+dIdRB39wfC4uimUvyOOyo8tJl/pWOp2k1
	HMiHPMzoKe5ikAZG7m4DHJ4yMnw76ayw+seO70ufGmRJTUfVTtlckjV2xX7YjQ58mSu+lbQbS5f
	+tIoXjBCKoc1NhKFeM9XvsKqeaxfckiCLzSPP1GTo7kZYMCSKQ/kpqnRB2K69zICs/SKmpzBUwQ
	h98HVlJg9Orv1DeVcPrlaWLDxpnIJhw==
X-Received: by 2002:a05:622a:5449:b0:55d:34d5:69de with SMTP id d75a77b69052e-55e7da0caa7mr75747731cf.57.1796872451727;
        Wed, 09 Dec 2026 19:14:11 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:11 -0800 (PST)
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
Subject: [PATCH v3 02/10] mm/madvise: factor shared LRU folio handling
Date: Wed,  9 Dec 2026 22:13:55 -0500
Message-ID: <20261210031403.3567263-3-gourry@gourry.net>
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

The huge-PMD and PTE paths duplicate folio filtering, reference clearing,
deactivation and pageout isolation. Keeping both copies synchronized
obscures the page-table-specific control flow.

Factor the common filtering and LRU operation into helpers. Keep the
lock-before-reference sequence visible at each split site because an early
reference can prevent split_folio() from succeeding.

Also rename pageout_anon_only_filter to pageout_anon_only to match the
helper's parameter, and drop redundant parentheses from the file pageout
check in madvise_pageout().

No functional change intended.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 73 +++++++++++++++++++++++++++-------------------------
 1 file changed, 38 insertions(+), 35 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index bbec43652cc1..c45a4945499e 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -400,6 +400,36 @@ static void madvise_pageout_prep_folio(struct folio *folio)
 		__folio_set_lru_refs(folio, refs >= LRU_REFS_WORKINGSET ? LRU_REFS_WORKINGSET : 0);
 }
 
+static void madvise_lru_folio(struct folio *folio, bool pageout,
+		struct list_head *folio_list)
+{
+	madvise_cold_prep_folio(folio);
+
+	if (!pageout) {
+		folio_deactivate(folio);
+		return;
+	}
+
+	if (!folio_isolate_lru(folio))
+		return;
+	madvise_pageout_prep_folio(folio);
+	if (folio_test_unevictable(folio))
+		folio_putback_lru(folio);
+	else
+		list_add(&folio->lru, folio_list);
+}
+
+/*
+ * Do not interfere with other mappings of the folio, and skip file folios
+ * when only anonymous folios may be paged out.
+ */
+static bool madvise_lru_folio_is_filtered(struct folio *folio,
+		bool pageout_anon_only)
+{
+	return folio_maybe_mapped_shared(folio) ||
+	       (pageout_anon_only && !folio_test_anon(folio));
+}
+
 static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long end, struct mm_walk *walk)
 {
@@ -412,15 +442,14 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	spinlock_t *ptl;
 	struct folio *folio = NULL;
 	LIST_HEAD(folio_list);
-	bool pageout_anon_only_filter;
 	unsigned int batch_count = 0;
+	bool pageout_anon_only;
 	int nr;
 
 	if (fatal_signal_pending(current))
 		return -EINTR;
-
-	pageout_anon_only_filter = pageout && !vma_is_anonymous(vma) &&
-					!can_do_file_pageout(vma);
+	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
+			    !can_do_file_pageout(vma);
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 	if (pmd_trans_huge(*pmd)) {
@@ -446,11 +475,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		if (folio_is_zone_device(folio))
 			goto huge_unlock;
 
-		/* Do not interfere with other mappings of this folio */
-		if (folio_maybe_mapped_shared(folio))
-			goto huge_unlock;
-
-		if (pageout_anon_only_filter && !folio_test_anon(folio))
+		if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
 			goto huge_unlock;
 
 		if (next - addr != HPAGE_PMD_SIZE) {
@@ -473,17 +498,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
 		}
 
-		madvise_cold_prep_folio(folio);
-		if (pageout) {
-			if (folio_isolate_lru(folio)) {
-				madvise_pageout_prep_folio(folio);
-				if (folio_test_unevictable(folio))
-					folio_putback_lru(folio);
-				else
-					list_add(&folio->lru, &folio_list);
-			}
-		} else
-			folio_deactivate(folio);
+		madvise_lru_folio(folio, pageout, &folio_list);
 huge_unlock:
 		spin_unlock(ptl);
 		if (pageout)
@@ -537,9 +552,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			if (nr < folio_nr_pages(folio)) {
 				int err;
 
-				if (folio_maybe_mapped_shared(folio))
-					continue;
-				if (pageout_anon_only_filter && !folio_test_anon(folio))
+				if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
 					continue;
 				if (!folio_trylock(folio))
 					continue;
@@ -572,7 +585,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 		    folio_mapcount(folio) != folio_nr_pages(folio))
 			continue;
 
-		if (pageout_anon_only_filter && !folio_test_anon(folio))
+		if (pageout_anon_only && !folio_test_anon(folio))
 			continue;
 
 		if (!pageout && pte_young(ptent)) {
@@ -581,17 +594,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			tlb_remove_tlb_entries(tlb, pte, nr, addr);
 		}
 
-		madvise_cold_prep_folio(folio);
-		if (pageout) {
-			if (folio_isolate_lru(folio)) {
-				madvise_pageout_prep_folio(folio);
-				if (folio_test_unevictable(folio))
-					folio_putback_lru(folio);
-				else
-					list_add(&folio->lru, &folio_list);
-			}
-		} else
-			folio_deactivate(folio);
+		madvise_lru_folio(folio, pageout, &folio_list);
 	}
 
 out:
-- 
2.56.1

