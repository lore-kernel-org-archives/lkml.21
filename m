Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814035;
	b=qb+2s40pfcbJ2lIPZyUtaONlx/XcaN5OIWNF+ePOda6wDn0br/GNVsJlPESqabAlxmsr
	 J53FEjZE3245oO92fG9iu46UZr/MGZSjw1uGzUmDRFbRdZqHNxtbRer9LfCblv4T5m641
	 wQ9LHUPhVvfwxeVk5RSOFrlPkXon/bDY7IE/KIF2TlI47gGldPl/fC+3eNEfAFAmTwyDT
	 MklxqDXwMdwOafGHaT2s/4c51QZVVKbPVpAwD0yGTyoZUqk6eKS9cCQqQyueYLl85CqcY
	 ajKpCEt7hlSgLLURSil3fzzAsTQIPr97Me0JqPBZOE2EfaLDmFNsW7QuU9F7U0T2vzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
	b=lRm53dqe61zuf4x1rChLzQ/41sEk61J8raSyn9fcPOHP+S4xaDyVToSUH6EssvMvrSPN
	 zAciJvrI/fzFzfYS1uoXiH1UrgWdlc9v9377ZWbvPuiLmGDN8VCffuuoHq30xH6wXD0IO
	 lPAxpu4jRMN1TiwWVIDjMPQ+v1WkY1tOrPovaGPUxA8wS7o6eWJhvmTC6QH7nyBQOhe0z
	 IO1iP47yesVU+RpnyElrH9Hd8+0URFHljXeRU9hz/QYsg4GJVEgDlGo5HafH168CdlxAz
	 myhwEBeD3D79iSenIBCpKBUAdQmQK/z4NP39KQP9O0zKrVsoXc93JlnTAyzkkyvf1yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H204e+d8;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D25606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H204e+d8
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3bb8e6d04f8so49384a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797814035; x=1798418835; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
        b=H204e+d8Q5DVR0LqefXmzThc96O13+ULCr3yCBFvFJirTlmLu4ncKCp2yaScHNLBTT
         TXIk0YDTFbRGAkCsnEO6kUr50jmptfqDGYj1WfH2A+/1xgKlIGfXdVazMR0vfuqCtE2s
         CJS5Du4+FUQvMqsvk8wBf+jno9jgOV0V6C4TPeaYJMj0QQi/49QyDw6B7KY2ug6ut7x0
         lr9EPhJAsLxSI7EybpWAOo4Vq4xTgvhrMHiWGCx3nfarOLp2K0u6Z1kUjBeHC1v2Gbdd
         Wj4uOO7ivOuEZGVWFx4aINPMAvxIOzvOSCPHaBdgEM2rDkYgtaNhB5XtMKV9n6MapPMj
         W4nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797814035; x=1798418835;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PbYoCkUr5vlXJ4vC/4WABHw7ZWlA78WJqBfz8fltjgE=;
        b=pAgANwS4K+/ugv9KYZFCV4Cui+6/9HtvlH8R4jqR/1HNGNS9UHgTDrM+MOT3W9VM7W
         xelsuvgpw+8U76LtpECiVDeVXePplF5UMHmHs+vEBnxRq++a8+leKRTO5lhf4x7QQ1xm
         5DBHzhXMthfovlfTdQ7WnA1a0eZNk5tIZOzsJI6mKSAq12IgK0uq0iMU75x59imvC3Wy
         bn0/+wktVd9n22/Jo+JEVejd4qpXzQh0iUxHjngVAWdBx52R4/1/fhyqsOfmsOI8K267
         FiqSvo7K0TjsuPb1BRldyT7Y+Dw4+6HGIwyx2WpqjRNuXdSWRRPeK9iaPAt8h99svlyd
         2mRg==
X-Forwarded-Encrypted: i=1; AL+hErGjBduV7z1s8sDM4XZSfx1roLJ0woOi0BrUpZAs9QZ8GpG1K8DxywKKW1LrS+LqQTMXkUM47x4dYQXS9qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvxI7YSlFYG7yHvY0l7IGsaS4vy4fNaJckkiXibTyn3hgYWy5Y
	fiFVhXA2W2sYx/jmOUuxYWj+33TxEys/snDxjznx1fNOtnJSVTjSvDSB
X-Gm-Gg: AZFdTZd7LP6jcDOu8bztSvnK/7mJDKRVvvSowzGDPgx7aclJ/MqskdXIhF3xqfekbtu
	RzAivsUxx9XVaWDtaH+DyaGusC23JfCP71CHQO22BhUhRffEor9FDyD7TzzaqNFPg+8xiS9lycN
	eLQ6SIYaw5VRNyYt5Ce5uXn6e9HZiIHdC/Lqw0I2ZSU3Plce81pGdo9EXbZWp4bmi0/lApmfrAo
	05cdXtGGJuXWsHQ9jxbnY3XLIca+3KaW+ofRNpP9U5CC8YHlhMqO+C+WlcVjZBM0a43iejaG/C0
	rXhP05f8Dqz3OCWOM7gkes2H0EOMS9k0aLJan6/Blwj3H3h5uIjcTnfn2XK2deziLx0RqeTPIyW
	fcvU7UTKDlnm1afWwAYUaq282JS1cKp58OpcB90w46ZtpjofyqGAwLD3G824yhf6a+WMaTcRT1x
	MdDjyrr1Qzw6FVLPoTx0uo5CtszHJ1Z4vUpxEfeGbZnSgMCqDsz94XsCRHd8iQqOwSXws0KYEk0
	G4P//KyzAbykm4CS8UMYqoKsKb9gAFEuu5kMMD0OmjWvtOkAgkYn6X4JSaNR7bMDHtDcsz3uota
	6CLGVeTjjafsXJ+9Vf20fm7Hxu/zydrpgBy0vilLCx9ydiZKDZWH0+h7LiKvcFZZ1pJAn6lCMRV
	MPNDhg7k3ch3Bxy9cKsB/1OPHrG2xSRIiAfLUFrOWUzf8Cg0KdbqmnKiqUadUFfazkl7ZuMEFRs
	EqP9n2BvJF
X-Received: by 2002:a17:90b:4c4d:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bb66938bfdmr2502772a91.61.1797814034753;
        Sun, 20 Dec 2026 16:47:14 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm3897343b3a.0.2026.12.20.16.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:47:14 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 10:58:05 +1100
Subject: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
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
Message-Id: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4V07ShT5OXK/zAs2jJADQXTAtEQ/
 t0W40qXd+bck7syR1aTY5doZZYW7fQ4+JAcIqY6MbQEuvaZ8ZhnyDEGY8C0vZ1B9SSs//YEHM+
 NLFCUaV4z33xYavRzt96qT3azvJOagioQUjgCacWgunAy5vQjDUhAO+2m0b72hQsG5XcM/h2zI
 CCUSVrwtE5EmeXX1gjdH9VoWLVt2xupbruT8wAAAA==
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, 
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
X-Mailer: b4 0.16.0

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

The page table walker and look-around also clear the young bit in PTEs
without clearing the idle flag. Clear it in folio_inc_lru_refs() and
folio_inc_lru_refs_walk() to cover them all, and in
folio_mark_accessed() for unevictable folios, which skip the refs update.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Suggested-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Based on mm-stable, which has MGLRU-FG now.

Tests passed in x86_64 and i386 QEMU.

Changes in v3:
- Clear the 32-bit page_ext idle flag outside the cmpxchg loops, as
  pointed out by Sashiko.
- Add Fixes tags for the look-around and the page table walker, as
  suggested by Ridong.

Changes in v2:
- Use folio_inc_lru_refs*() instead to also cover the page table
  walker and look-around, as suggested by Kairui and Lian.
- Update the subject and description to match.

v2:
https://lore.kernel.org/linux-mm/20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com/

v1:
https://lore.kernel.org/linux-mm/20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com/
---
 mm/folio.c  |  2 ++
 mm/vmscan.c | 23 ++++++++++++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..38f66f67b2ed 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,6 +396,8 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
+		else if (folio_test_idle(folio))
+			folio_clear_idle(folio);
 		return;
 	}
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6dd70ee19225..62e7f9cdc070 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -856,6 +856,22 @@ enum folio_references {
  * LRU_REFS_WORKINGSET independently to make full use of tiering.
  */
 
+static inline void lru_clear_idle_flags(unsigned long *flags)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
+	*flags &= ~BIT(PG_idle);
+#endif
+}
+
+/* On 32-bit, the idle bit is stored in page_ext, so clear it separately. */
+static inline void lru_clear_idle_page_ext(struct folio *folio)
+{
+#if defined(CONFIG_PAGE_IDLE_FLAG) && !defined(CONFIG_64BIT)
+	if (folio_test_idle(folio))
+		folio_clear_idle(folio);
+#endif
+}
+
 /**
  * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
  * @folio: The folio being accessed.
@@ -882,6 +898,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	BUILD_BUG_ON(LRU_REFS_ACTIVATED < LRU_REFS_WORKINGSET);
 	BUILD_BUG_ON(LRU_REFS_WORKINGSET <= LRU_REFS_REFERENCED);
 
+	lru_clear_idle_page_ext(folio);
 retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
@@ -929,6 +946,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 		lru_set_refs_flags(&new_flags, refs);
 		if (gen != old_gen)
 			lru_set_gen_flags(&new_flags, gen);
+		lru_clear_idle_flags(&new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
@@ -1041,11 +1059,13 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 				   const vma_flags_t *vma_flags, int *new_gen,
 				   int *old_refs, int *new_refs, int *type)
 {
-	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
+	unsigned long new_flags, old_flags;
 	unsigned int refs;
 	int old_gen, max_gen;
 	unsigned long max_seq;
 
+	lru_clear_idle_page_ext(folio);
+	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		max_seq = READ_ONCE(lruvec->lrugen.max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
@@ -1071,6 +1091,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
 			*new_refs = min(refs, LRU_REFS_MAX);
 			lru_set_refs_flags(&new_flags, *new_refs);
 		}
+		lru_clear_idle_flags(&new_flags);
 		if (new_flags == old_flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

---
base-commit: 68d9de88d78d51fdc175aef5cb7b8be61336bc86
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>

