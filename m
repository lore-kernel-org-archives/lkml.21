Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873087;
	b=civ7sOO/lf+u9A3+ASNNirb41wb3Bbs02nBOGgZPcIqodgjFRiWtJptSeusJTGdolo7l
	 /HqYVYM+qu/bb5r1aaAbcLz5v6U6XAPvRWSUeujtJJNsWdR3aU3DFWwMUe7WMHsf4DDf4
	 1vNFcKkz6otv0pFuZgrcZxhmddZcJRJEkzg26HnyvnwCtTeEGM7Rwb9SCCwfYwFFM24ER
	 sDKVC4ADmH7sTyPTwWimYu5Bvlqdpeco/OEn1BravMF9hBtRlL8C2akrcYMQGYOE8DXnQ
	 ZMv1tH0dG0ijiU0GUpNNn1oSi6r4ypmzLO2YmJ2Hl74mEXGbtzzIkBITZt/ZjIQjaJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
	b=kwhAr5RH8+xdVWlZp1GPTLkmH0lUA3ok+EOgEfdabWMKtTXBiwzY490yYhT33TvBCsCb
	 z1Jtn5OW4kUajahF0gOM0QseVgRxgI9OwW3IBfLyhT/j4TDamEXEN3EvrLS5ZA9zg6N+Y
	 Gda+PlvBmO5fIXoImT75LIGR1OnfdREEryEhhGOCSRIlJWrmhGtllJywcFEomggDPoQEW
	 HOTQwaoChsK/soC5bd+lTBSnhv08REUd65rHnmxY9G2FZk3BwXz7wSrujIsLjcFwRUCC7
	 O6Wmqve2MVegRbUjzufm/wz2A2mUJjcrI8eOkBtWG1YexJqqStNSWcV8d/jLWwLbIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K3FLgLK2;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A705F606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A705F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K3FLgLK2
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso18008295ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873086; x=1797477886; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
        b=K3FLgLK2eyvTG+WoGp9HNrBzaDBxtxJF77f8cRx2LgrxxefHRdmGT0RSNrPSe2MSty
         xsUO5a6EOuV9Zo3eD/BtM454WupXNFYUJnF8r71c6e7HaHlgnIOm5hmTlgWgnYym0pwq
         aFM7zMzt7PiSiHKDkz6C0dNtOcDH20c7bTWsn6RW9Vkh0mh4xNlidrguq165SojLoVpk
         wWtghqIW2GyTY4V75SnUFblYzBf4pLZpZjqZJGGOkf8+R3VxIQfktQkOIa9CflK8Q2fM
         igcal8ulChltXqDT+E7o3eGfMRjHoPeS6pe5Nk0RTGsJ2tr8UnGvZMCeNw7fHuLvZiYH
         UByQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873086; x=1797477886;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
        b=nbvcGEKddJtZdSnUXIOXElRjGN5sgWB8XE87Q/U9pj3LncX8Uvust/pc4UF/yir2Ps
         eZJ56WUM1m2oFOPwzs7wmNLKjC3f0uxFUC95dDrZh/Iywi4Ohr44dga2jbz/r3nPeRYJ
         wAxiQycpk8n0BaQ+6LJbnRddyAN3o5AiAjuxbkynLtyFTvxBC8Gr0x6Fp9RPl6z2FAkB
         aIpRglmivIUHwySNMLVXJxPqE00x98YXNQEwn8lf7EO6+Nb5M6JWrX7BAToeB5X0msE8
         RsWVHTdEWxIEf16owLpA0hR0jIKTeCmieAUB7zfym+obNbi6xWN1Gv6Ikvgl0Kp7UF/I
         xvsQ==
X-Forwarded-Encrypted: i=1; AL+hErHLuicq3AaaPJabCD752rP49T74B6AFPLcAQioONtBAt/uZ3Yptng2QRJfJFF+YVLJD+RBuKuhXpNaF8xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgjGCDTWjB+eS5y3/p/zYaGgTdLywuBol+fOUvSDRsFYnMgf6+
	6J8iTV6qRkB10mc59dQOY6uJsYIidxMklqp6eufLpNmJxkY/Z6g+9hPIWpf1y9nRy+Lu8mQiZW5
	scUPXvt8y/TU+1lU+oU8p6A==
X-Received: from plma8.prod.google.com ([2002:a17:902:7d88:b0:2f0:bc7e:63f1])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3245:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f42c5838dcmr48873935ad.58.1796873085839;
 Wed, 09 Dec 2026 19:24:45 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:14 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-7-jthoughton@google.com>
Subject: [PATCH v5 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Boot-time gigantic folios are expected to be pre-HVOed through the
section-based vmemmap optimization, so the bulk optimization pass for
bootmem folios was dropped.

However, arch_supports_vmemmap_remap() may not yet
return true when bootmem folios are allocated (e.g. on arm64, where
support depends on a system-wide CPU capability), while it does return
true by the time the bootmem folios are gathered. Such architectures
disable the section-based vmemmap optimization in their vmemmap
population path (see section_vmemmap_optimization_disable()), so the
folios are not pre-HVOed and would never be optimized.

Optimize such folios when gathering bootmem folios. Their tail struct
pages have all been initialized by memmap_init_compound_page(),
as they were not pre-HVOed.

hugetlb_vmemmap_optimize_folios() no longer checks whether a folio is
already optimized, as its callers used to pass only freshly allocated
folios. Pre-HVOed bootmem folios must not be optimized again, so skip
them in both passes. If no folio needs to be optimized (e.g. when all
bootmem folios were optimized through the section-based optimization),
return before flushing the TLB twice for nothing. Also check for an
empty list before calling hugetlb_vmemmap_optimizable(), as the hstate
is NULL for nodes without bootmem folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb.c         |  7 +++++++
 mm/hugetlb_vmemmap.c | 24 +++++++++++++++++++++---
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..27e22a7fdde5 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3442,6 +3442,13 @@ static void __init prep_and_add_bootmem_folios(struct hstate *h,
 	unsigned long flags;
 	struct folio *folio, *tmp_f;
 
+	/*
+	 * Some architectures do not support section-based vmemmap optimization,
+	 * so their bootmem folios should be optimized here with folio-based
+	 * optimization.
+	 */
+	hugetlb_vmemmap_optimize_folios(h, folio_list);
+
 	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
 		/* Subdivide locks to achieve better parallel performance */
 		spin_lock_irqsave(&hugetlb_lock, flags);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 440692f8cc3d..0119c530dcf9 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -587,21 +587,31 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
+	unsigned long nr_to_optimize = 0;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	if (!READ_ONCE(vmemmap_optimize_enabled))
 		return;
 
-	if (!hugetlb_vmemmap_optimizable(h))
+	/* @h is NULL if there are no bootmem folios on a node. */
+	if (list_empty(folio_list))
 		return;
 
-	if (list_empty(folio_list))
+	if (!hugetlb_vmemmap_optimizable(h))
 		return;
 
 	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
-		int ret = vmemmap_pteify_folio(folio, flags);
+		int ret;
+
+		/* Bootmem folios may already be optimized. */
+		if (folio_test_hugetlb_vmemmap_optimized(folio))
+			continue;
+
+		nr_to_optimize++;
+
+		ret = vmemmap_pteify_folio(folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
@@ -613,12 +623,20 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 			break;
 	}
 
+	if (!nr_to_optimize) {
+		up_write(&vmemmap_remap_rwsem);
+		return;
+	}
+
 	flush_tlb_all();
 	downgrade_write(&vmemmap_remap_rwsem);
 
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
 
+		if (folio_test_hugetlb_vmemmap_optimized(folio))
+			continue;
+
 		ret = __hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 
 		/*
-- 
2.56.1.987.g2ec0ab4260-goog

