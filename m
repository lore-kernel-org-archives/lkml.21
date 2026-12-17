Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509007;
	b=J+E9TuhNCWatjbGnRHwpet4u1abHdo2j8kxH4qIt9Hr6UpzeUmYQVIJNl5ZjzAoEXqXV
	 b0bXnjUohvdsnfKBrrWsv2ZJd0aP/2fgqlmn4f0/TqgYx6zlHkj0BdJcKrwmbORrn+djF
	 TJoE/d0620EopX/2AFtg2ZTIExRfm+vrTPvAUI8S00eY7VUEd4tdogqqbEcazMtyOeC4A
	 GaN0rWjiqPIMrdJlmvIgnMnHLyj0rSxypGAi1A2nfYcZNyIzBr8O6veYEvOrcW69oj0Ec
	 35wYM52lSW+KL1837clycO8FGoCfzdSVJ4ez7Ae3UIZGb3HJXHs3tqlN3meW2mASJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S0i7J18z61CzV/pUhNaMG6sMyCcQHXu5t+EswWxLky8=;
	b=f5pFVpfiWRWAZP40iIVGJF+2pTrB2DXQSaJqfN0R41TLNdL1AlRPnG01JghYzoEd+oK1
	 0H+uF2r0DHPI37ZORus8ucXxsybzIrxwuzDpjnvaYu3NycvIWgDovnX3fPDrg817Jsndd
	 opjqbqUmwEsdhwUBWHigFSQa+LqEYYORy09Sj9TaKJPBZILhWMDsvxzSeyuToE9tTkDQY
	 Cujgo4l2E0s2duSorzHaXsaALn7eXnF8rJNkhpAz+I5ShkLUAhZYMGSuPtCZcWnoguRyZ
	 Xzw//Fx3Ktt21RJo7Oq2v+TVCuyoiIt9XRSC3EMsb2WR+kV9G3bwhW3mfrQAs5MMZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXITCBWv;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A908606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A908606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXITCBWv
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b957ad05caso78375a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509007; x=1798113807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0i7J18z61CzV/pUhNaMG6sMyCcQHXu5t+EswWxLky8=;
        b=dXITCBWvNetbGUdLcPZ/6xvEQShoiGHzXPx8tmJ++etqviRlXi2qWZ4NMnXYhg3Clj
         87ic61snoAdhAwAnhS2QxHgsaIbRzPGd225vv5CLCsyH5HvzxugH4tzWZAVkPBG6q0sV
         cHY5AfOxx40jNig+iQ4M3UYnZaI5oqCmLUdcq6e9FnNyOL3RAn6iLzGqrjulhHc3qwQ4
         PENlRxHbX+b4T8SuNJ6u3ce51EHnPyguXtfsLROdE+kaxAf6IsHwgCDt2/rcbKWAUc4T
         Ds+Wf0Q0tPCQ1KYb5oFict4RFVNf5OXjako1N1/OFmvjMJ7KcWHihVNrk9HVZDySym6n
         Utrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509007; x=1798113807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0i7J18z61CzV/pUhNaMG6sMyCcQHXu5t+EswWxLky8=;
        b=qOMrQ/Pejdq/2lDBPANHVYs5rMq12Wn+SQX6k9thb2jSMERjPRorE0KnGbg3tYQevb
         l3hCEXIMsqAC1wDGDp4TlL4+nMJ0EqypgAKDKOf109tJkfEQmRvBylGktx5AjRxGkvkR
         LSJHh0AmgxLPT3YfOHcF3IPd1/b3TAEPmlPOqtItD2RrNqEHpNj2ZhSxYYLSyuy2CVg4
         jTF/mj97SM8q7pgP0HUlcO5xy/7XgP8H2HMbmQge7kqZHSBxCKK1fiMf/VMO4UG7ZbdN
         Y2kVJXBfKAFPfnDQX9OMitkXntxbtgzAAUqYksIq2Oy/P8elxYDEgfLEOYgwq9VlntKg
         amHw==
X-Forwarded-Encrypted: i=1; AL+hErEQ2c8f7mmh4/211DTt8/vvLMQUmmy/j6Ho4Phnn1fTjuEcW7bcZoS4OdB/MEYUB+0eJVFOKmyX/I92g3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWTV/50CLv9DPM1dwYGvYuBnuVYSCPE0wSA/9X0tHxr230WfEX
	06mWqMDSrHqnVIRzcXQetivIZ1fAQoOucpFCKjZ3vVcpfGYnqoj9/EVx
X-Gm-Gg: AZFdTZdtEuApiClgLtNkal1mck4ILKbK52St6WF6G3LOtD/gTHzxV6OmIXQE1RtH480
	/DGSTXO+bunN1/t6mJ2zO8+IsF2axCV8F+vxGYZYmVyknJH9qt9doeFqOx1/6+iqEEXtmO/74rt
	HwlPsq+w/KUbd3w0xbVHxNKlWzNQIBR8EE8QPsUD64nCVVFmZz48fdK1DbpkkvidpAwM7XxC1Cs
	uWSoI2tRlVY/Xx487abe+iNwoE8MLnSkU1tejz0F1earHJUFMn6GR2FTgZa56UCfWD3Q6+ki0QQ
	OkTpPm0GapybkDHOFNCqK2OAK8Uf6qFkbQGQKaRw2dtj+9fgZ+LhYzhPufubo5h1QwGHuwtXGAX
	fwqT+pIwTmj8grWUFuLfGRt0iv//L0u//kQ7kalpkmioCoauM3KmCZhH//+K+UVJK1nrZKjC43r
	f6eHJk6vzuBSEFpqKEmnZ6o+FOLGrlNDUDrggEv8owjO/E1/PJfOVZhPDDE0pEYpJSFWi4Zqdz3
	XDXGIl7G17HDwsJ7tP/84Vmvb6oLT46TYhI1OW65YMMd/OhmTZIhZRRfB1PLHBvD3QmfrkXDQme
	T9cdOGnOS2iqYw51nGf2D9ik+neAwEUAqhNOIA91zs/rjhCr4OUsoOzoclK7eHctN1/dODxzlRH
	Jnwm2DpoS
X-Received: by 2002:a17:90b:1802:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b97013b327mr2273638a91.6.1797509006795;
        Thu, 17 Dec 2026 04:03:26 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:26 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 3/4] mm/mglru: hand off VMA locks without dropping the PTE lock
Date: Thu, 17 Dec 2026 20:02:20 +0800
Message-Id: <20261217120221.4124777-4-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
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

From: Chuanhua Han <hanchuanhua@xiaomi.com>

Under mmap_lock, walk_pte_range() moved on to the next VMA in the same
PTE table while holding the PTE lock. Since the previous patch, it
drops the PTE lock at each such handoff, looks the next VMA up from
the root of the VMA tree, locks it, and then maps, locks and
revalidates the table again. Userspace allocators often map many
small adjacent VMAs, for example Scudo [1], the default allocator on
Android, so one PTE table can span many VMAs, and the walk pays this
for each of them.

In the worst case, 512 one-page VMAs in one PTE table, the walk does
little but hand off. On x86_64, aging this layout takes 48 us with
this patch instead of 88 us with the previous patch alone, about
79 ns less per VMA boundary, as the handoff keeps the PTE lock and
continues the VMA iterator instead of searching the tree from the
root at each boundary. Aging 5000 VMAs of mixed sizes, as in an app,
takes about 5% less time, and the other layouts tested do not change
beyond run-to-run variation.

The handoff does not need to drop the PTE lock:

 - The current VMA stays locked until the next one is, and the next
   one lies in the same PTE table, so munmap() cannot free the table,
   as at the other levels.

 - khugepaged collapses an anonymous PMD range under the write lock of
   the VMA that covers it, and collapse_pte_mapped_thp(),
   retract_page_tables() and MADV_DONTNEED with CONFIG_PT_RECLAIM take
   the PTE lock to clear the PMD entry, so none of them can free the
   table while the walk holds the current VMA lock and the PTE lock.
   They also free it only after an RCU grace period, and the handoff
   runs in the RCU read side critical section of pte_offset_map().

So keep the PTE lock, continue a VMA iterator from the current VMA
within the RCU read side critical section of pte_offset_map(), and
read-lock the next walkable VMA with trylock_next_vma() before
releasing the current one. trylock_next_vma() keeps the RCU read
side critical section of pte_offset_map() held, along with the PTE
lock, and does not drop an mm synchronously when the VMA was recycled
for another mm, so it can be called under the PTE lock. A VMA that
should_skip_vma() rejects is unlocked right away: the table is
protected by the lock of the current VMA, not by the skipped one.

The lock is only tried, never waited for. A writer such as mprotect()
holds the VMA write lock and then takes the PTE lock in
change_pte_range(). If the walk waited for the VMA lock while holding
the PTE lock, the two would deadlock. A VMA that cannot be locked is
skipped, as at the other levels. If the address space changed under
the lookup, the handoff stops for this table instead of repeating the
lookup under the PTE lock.

[1] https://llvm.org/docs/ScudoHardenedAllocator.html

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 92 +++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 83 insertions(+), 9 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 11781fb1eb6d..5413b467b9fe 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3850,6 +3850,80 @@ static bool get_next_vma(unsigned long mask, unsigned long size,
 	return true;
 }
 
+/*
+ * PTE level variant of get_next_vma() that keeps the PTE lock, so the table
+ * needs no remap. The PTE lock pins the tables, so skipped VMAs are not kept
+ * locked, and the VMA lock is only tried, so it cannot deadlock against a writer.
+ *
+ * trylock_next_vma() runs in the RCU read side critical section of
+ * pte_offset_map(), which stays held, along with the PTE lock.
+ *
+ * @rvmi is only valid within the RCU read side critical section of
+ * pte_offset_map(). On success, it is left at the VMA handed off to, where the
+ * next call continues.
+ *
+ * Return false if nothing is left, or if the address space changed under the
+ * lookup. In the latter case, the rest of the table is not walked this time,
+ * as for a VMA that cannot be locked.
+ */
+static bool get_next_vma_rcu(struct mm_walk *args, struct vma_rcu_iter *rvmi,
+			     unsigned long *vm_start, unsigned long *vm_end)
+{
+	struct lru_gen_mm_walk *walk = args->private;
+	unsigned long start = *vm_end;
+	unsigned long end = (*vm_start | ~PMD_MASK) + 1;
+	struct vm_area_struct *vma;
+
+	VM_WARN_ON_ONCE(walk->locked_vma != args->vma);
+
+	/*
+	 * Nothing is left in this PTE table, or this is the last table in the
+	 * address space and end wrapped to 0, which means no limit below. No
+	 * user memory lies in that table.
+	 */
+	if (!end || start >= end)
+		return false;
+
+	for (;;) {
+		vma = trylock_next_vma(rvmi, start);
+		if (IS_ERR(vma)) {
+			if (PTR_ERR(vma) == -EAGAIN)
+				return false;
+
+			/* skip a VMA which cannot be locked */
+			start = vma_rcu_iter_last_end(rvmi);
+			if (start >= end)
+				return false;
+			continue;
+		}
+
+		if (!vma)
+			return false;
+
+		if (vma->vm_start >= end) {
+			vma_end_read(vma);
+			return false;
+		}
+
+		if (!should_skip_vma(vma, walk))
+			break;
+
+		start = vma->vm_end;
+		vma_end_read(vma);
+		if (start >= end)
+			return false;
+	}
+
+	vma_end_read(walk->locked_vma);
+	walk->locked_vma = vma;
+	args->vma = vma;
+
+	*vm_start = max(start, vma->vm_start);
+	*vm_end = min(end - 1, vma->vm_end - 1) + 1;
+
+	return true;
+}
+
 static unsigned long get_pte_pfn(pte_t pte, struct vm_area_struct *vma, unsigned long addr,
 				 struct pglist_data *pgdat)
 {
@@ -3967,8 +4041,9 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);
 	unsigned int nr;
 	pmd_t pmdval;
+	struct vma_rcu_iter rvmi;
+	struct vma_iterator vmi;
 
-remap:
 	pte = pte_offset_map_rw_nolock(args->mm, pmd, start & PMD_MASK, &pmdval, &ptl);
 	if (!pte)
 		return false;
@@ -3983,7 +4058,11 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		return false;
 	}
 
+	/* only valid in the RCU read side critical section of pte_offset_map() */
+	vma_rcu_iter_init(&rvmi, args->mm, &vmi, end);
+
 	lazy_mmu_mode_enable();
+restart:
 	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
 		unsigned long pfn;
 		struct folio *folio;
@@ -4031,17 +4110,12 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
 	last = NULL;
 
+	if (i < PTRS_PER_PTE && get_next_vma_rcu(args, &rvmi, &start, &end))
+		goto restart;
+
 	lazy_mmu_mode_disable();
 	pte_unmap_unlock(pte, ptl);
 
-	/*
-	 * Hand the VMA lock off to the next VMA in this PTE table. The table
-	 * may be retracted while the PTE lock is not held: map it again.
-	 */
-	if (i < PTRS_PER_PTE &&
-	    get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
-		goto remap;
-
 	return suitable_to_scan(total, young);
 }
 
-- 
2.34.1

