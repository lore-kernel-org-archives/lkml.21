Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335222;
	b=rXIB1379ugvFDGqx9A2PgCGbNd+xrbv1zE0cb1bHuMKq4r64FMjjBoQFad/5PXU68YEp
	 j7MUGnKqVXoKTlPUKEkw4SMbcGvYujNvMXn9u0GGft46DijW1/mN/KWXni5CB3oOivIqB
	 PmjVG3vSy250PoYoqjz3/7bYvPjCWW+lML9K8cc/81T+UmsCXCi2mKChiEnGSYWoH/m1i
	 RBXxXbiVHq+55iwbWpoywwryzefis7kKa/ldLTRGOPUdH5XybYvudThhr+tyB2Bv+Kcut
	 +0wNVAoNfAAt0wbZgfvnDkeLFXBScwQZ4Nzqt7aCIHo+E0wDvdc9axSIQd3SyfTpf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xu2m9EQvnNuXoUj+o8hs+pPH1MXlfFZTwWe4F6NHtPw=;
	b=IGXFNc4hyAugIJGyoyLUYWlAmn1tIfA5TR/CXheVBJfTShGPXbhdqZO89fLeojmLvYaN
	 hm6YjbS9Ui65fPhM/oykPuvc9P7VUc0/Eozz9N/qdxjsm2KniOxRHrVxItD3Fu6287G+b
	 aTRf5opdAbmOse8JLlJy1/s5OFKj6hfg2SgArgw8c0qilAhewXEOSlQLsUccv0ExM8y0o
	 OekvS9Xk9vTP/rKmadCewrmIqtkFn1Ns0LOy4xmOa1Zu3c68Y8odDgeroY92ym4FL7Cgr
	 e0/z+xb81T2RQEncxMg/70219N+4f/utb7JJeJ8ULL5VTKqNGg4X3XNhMXzNnsOlYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Phdx63Im;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C769606A693
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C769606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Phdx63Im
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d26094beso2591817b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335221; x=1796940021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu2m9EQvnNuXoUj+o8hs+pPH1MXlfFZTwWe4F6NHtPw=;
        b=Phdx63Im60C/rK4bOD+guoXT4cImOLYlSomKyKLKsDAyssznbWwDwGEx4wRuCIsWlG
         sHTz54fT1TArZuBxFwpQXfIzaqeECvo7E3eCpUPAuO+KtMQYYZWoPzPs4AuQkcKrBrhI
         /a9JOf5IivBqnl+Ij0PxkpY0hZXoS6055EjQDM8ikzjQxCAlglhpNj03CifulDCz502E
         xLxmI9xb7YiQGnnJnqnsnfoAfBE+hbDY12sgmR4ajf/yV8if0/xyW8Mvodvm+0VskGtJ
         OynvdgiGHFRwS64vinRhf4X3FpQV6zU5q9ryqQ8VwitnG4cnytinBDlk2X2hrhiYQyHV
         Y3ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335221; x=1796940021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xu2m9EQvnNuXoUj+o8hs+pPH1MXlfFZTwWe4F6NHtPw=;
        b=wTEJkJWffRncM/zN7QlnnqpybYx+TJIenWBeOBP7yuJco6K8e6brlq6Y5+qHB+blfL
         vfBIeuOAWPI+arGbF28Qdpz8NEIS5hwMW+M1gfxzc1XTuN4LbeKdcKZfSRqBgc2B4s8J
         MEfP4HYMBOqru+4vK3tfoT0p18FXA8mpkySTjt/pnpmUuFgXLw1i3aZpYYQobLuZ0sQ0
         qpfLIqQAfIc/PlsS5MWjsMbW92GYBQNi4lXjkFseyNWvrRiEjy+ruLE9R5HHVIDIOFRZ
         Oidp9TGVHHN5uBD86DiOSMdU3jZexHkNBz4VN2nLmnh0AAO4mAwCDqfJY/BMR/NMpqMt
         aMfQ==
X-Forwarded-Encrypted: i=1; AL+hErEi0M3DNKbqF2SX/FXp1gh8fzUi7R8uo6tWxRM2HhbaTOMfVacfBJmH/xs9PgAOWdjJymNz8zi8ITxS0N0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/dHi0kDnh0xcXRGC/UNJ6qTR1m4Z6FC+9Aw4ol5sJ+iGkqTh4
	5NWhnJYAFflxApjqAMiWoSX4ZvleayKgudYQ/D1OtCS/UUV4BAv/RRl1Acz7BgyV
X-Gm-Gg: AZFdTZfQVQ6W+E5luF+UFYSAylyfqrsd2hsmOXtxXboDFSi7aYSYGq5PMoO/2IY7CsK
	2FJ8gz8NBfl7MukeOkSCz3CDKWFQEgQKb1mz1Q+d2tUYtLVfZVI/aUwF7KWa+dHDa6liJwyLlO5
	mdwsZnJ4aClDFIRzrPOpCQBNjsDbWt/oKN1vzKLamXmEM1MVCvpfL/hEdqR/08N6+oIzlNx6es9
	/298lSq9sg0faTDgrtpRMjwMUiAkugV6x0jD7JXPc8TSHpgiYYhxxKZVQYQisYs1ZD98z5bnj0r
	kR/7fRCkyt0OMP5C80exHm2V8CNAbuUgxyUom3CScEmdPyCIomfhiuYabnlPtz2arxVXfEs+EjR
	ypFjZAU7ZdwBH029FRVhpgsOoos1u9rUMWtLTyOH/11b/17BjR8DYFM0sDAVYG/CbEAvRMCk5F/
	EiqfTF8L4+MPy3cxUGNZSvE1MJHKbKWAQW76aaolc6kBIEbMtehwnhanW4hm/fy6lpqew5rkzgx
	YUb51YlbCCRixoj2kCAhVhEJ/FuC+lGYVqG/r2fQOuwlb+vh3Bjj5K4y6co+gjgFn4yPILlZUiP
	XmA3aoMuVcayWrWoJpP2set4EBh0zWxJ8bn7YCKLm0QzOyHS7dy3vqAv8/u2p2BUZvYQh9owcYw
	IgtWjlnwVUSAyc473bGCj7BKHWE3YnHUOKeGnzjIgWjaXp55sYRngQBKLDQ==
X-Received: by 2002:a05:690c:4cbc:b0:8b3:35d2:c49e with SMTP id 00721157ae682-8b660e157d9mr1273117b3.68.1796335220506;
        Thu, 03 Dec 2026 14:00:20 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:d::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dfde4dsm956277b3.40.2026.12.03.14.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:19 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 05/20] mm/swap: return physical entries from the swap allocator
Date: Thu,  3 Dec 2026 13:59:55 -0800
Message-ID: <20261203220010.1302207-6-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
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

The physical allocator reports whether the folio entered swapcache.
A folio that already occupies a virtual entry needs the newly allocated
physical entry, so its swapcache state cannot report the allocation result.

Return the allocated entry from the fast and scanning allocation paths.
Share their existing allocation and discard retry in
folio_alloc_phys_swap(), which the native folio_alloc_swap() path calls
immediately.

Keep cache installation inside __swap_cluster_alloc_entries(). The folio
metadata and cache pointer retain their existing publication and locking.

Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swapfile.c | 59 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index aa08111bea62..fa315389399b 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1545,12 +1545,14 @@ static bool get_swap_device_info(struct swap_info_struct *si)
  * Fast path try to get swap entries with specified order from current
  * CPU's swap entry pool (a cluster).
  */
-static bool swap_alloc_fast(struct folio *folio)
+static swp_entry_t swap_alloc_fast(struct folio *folio)
 {
 	unsigned int order = folio_order(folio);
 	struct swap_cluster_info *ci;
 	struct swap_info_struct *si;
-	unsigned int offset;
+	unsigned long offset, found = 0;
+
+	lockdep_assert_held(&this_cpu_ptr(&percpu_swap_cluster)->lock);
 
 	/*
 	 * Once allocated, swap_info_struct will never be completely freed,
@@ -1559,25 +1561,28 @@ static bool swap_alloc_fast(struct folio *folio)
 	si = this_cpu_read(percpu_swap_cluster.si[order]);
 	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
 	if (!si || !offset || !get_swap_device_info(si))
-		return false;
+		return (swp_entry_t){};
 
 	ci = swap_cluster_lock(si, offset);
 	if (ci && cluster_is_usable(ci, order)) {
 		if (cluster_is_empty(ci))
 			offset = cluster_offset(si, ci);
-		alloc_swap_scan_cluster(si, ci, folio, offset);
+		found = alloc_swap_scan_cluster(si, ci, folio, offset);
 	} else if (ci) {
 		swap_cluster_unlock(ci);
 	}
 
 	put_swap_device(si);
-	return folio_test_swapcache(folio);
+	if (found)
+		return swp_entry(si->type, found);
+	return (swp_entry_t){};
 }
 
 /* Rotate the device and switch to a new cluster */
-static void swap_alloc_slow(struct folio *folio)
+static swp_entry_t swap_alloc_slow(struct folio *folio)
 {
 	struct swap_info_struct *si, *next;
+	unsigned long found;
 
 	spin_lock(&swap_avail_lock);
 start_over:
@@ -1586,12 +1591,12 @@ static void swap_alloc_slow(struct folio *folio)
 		plist_requeue(&si->avail_list, &swap_avail_head);
 		spin_unlock(&swap_avail_lock);
 		if (get_swap_device_info(si)) {
-			cluster_alloc_swap_entry(si, folio);
+			found = cluster_alloc_swap_entry(si, folio);
 			put_swap_device(si);
-			if (folio_test_swapcache(folio))
-				return;
+			if (found)
+				return swp_entry(si->type, found);
 			if (folio_test_large(folio))
-				return;
+				return (swp_entry_t){};
 		}
 
 		spin_lock(&swap_avail_lock);
@@ -1609,6 +1614,7 @@ static void swap_alloc_slow(struct folio *folio)
 			goto start_over;
 	}
 	spin_unlock(&swap_avail_lock);
+	return (swp_entry_t){};
 }
 
 /*
@@ -1959,6 +1965,23 @@ static bool vswap_alloc(struct folio *folio)
 	return false;
 }
 
+static swp_entry_t folio_alloc_phys_swap(struct folio *folio)
+{
+	swp_entry_t entry;
+
+again:
+	local_lock(&percpu_swap_cluster.lock);
+	entry = swap_alloc_fast(folio);
+	if (!entry.val)
+		entry = swap_alloc_slow(folio);
+	local_unlock(&percpu_swap_cluster.lock);
+
+	if (!entry.val && !folio_order(folio) && swap_sync_discard())
+		goto again;
+
+	return entry;
+}
+
 /**
  * folio_alloc_swap - allocate swap space for a folio
  * @folio: folio we want to move to swap
@@ -2000,20 +2023,8 @@ int folio_alloc_swap(struct folio *folio)
 		}
 	}
 
-	if (may_vswap && vswap_alloc(folio))
-		goto done;
-
-again:
-	local_lock(&percpu_swap_cluster.lock);
-	if (!swap_alloc_fast(folio))
-		swap_alloc_slow(folio);
-	local_unlock(&percpu_swap_cluster.lock);
-
-done:
-	if (!order && unlikely(!folio_test_swapcache(folio))) {
-		if (swap_sync_discard())
-			goto again;
-	}
+	if (!may_vswap || !vswap_alloc(folio))
+		folio_alloc_phys_swap(folio);
 
 	/* Need to call this even if allocation failed, for MEMCG_SWAP_FAIL. */
 	if (unlikely(mem_cgroup_try_charge_swap(folio))) {
-- 
2.53.1-Meta

