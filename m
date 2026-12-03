Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335242;
	b=Xg3TU00WNqykivMWtq5p2GsOG5agllaGNmC1cEr5xY8NF8PrQla5LYkR5IVY2ihzgBWM
	 5Ih+zRVdgW91mIhgk53XgivLtAC3vaVjadp57zBgBz8XErgWJND+amajQkl+clvVGq4PC
	 xYCRI9E6trnh2G7GtbckgLC49KvyYw+Pq9pZhf+HAmDfgXpijsEquJbPrpT5Sk6ospF7n
	 KjfJB0etpNMl28c3B2ppHXXE5mYDcpjG+EJS6M7j/63OCEfoIJGjn4Knl4AoG6fME8Ais
	 yeyfwuSWNpuWbxPfUKTHx5KlOu9cq8dodYR5m33ifPWIaRKKjbXoh97HoGGnsLzbgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mcLp9JyOWTk9m43m3GAxe2W56iWkpAkSGfC34KOlVLE=;
	b=o+W9zaJG/54TBy3qfqbb+qqSi0DNrPr1wmjMnIz5Pbfk1b5poBVpuDEJIP5Kr8pB7gc2
	 WqrRMoeG69aJaaS5DO1BR7XZLaxf8iEwMoDF+e4o9SAEstZ38HHTFdv4fQYRhXHVutqq8
	 Kp+pRpQ6KWqe7i4CUT1NWmF2YU8PgBLt9q8OGWk9OpWRGHrQJ91G7Ts21oRBVtIOwZmKZ
	 lQmbdCGgUPWNPcy55Dn6onlF/RJDljzc9sQFmBhAoif0BESVkGiDM7sej2wk9afkN5YSH
	 No4FknRZMymf0ffTVRbXZe3mNFYHHXupglQd4eP+9SVLpepZkHaJqbHjJ0FCqCUWo+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF87NSAR;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1B5606A6B6
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1B5606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF87NSAR
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4fb5d96b3so5353527b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335241; x=1796940041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mcLp9JyOWTk9m43m3GAxe2W56iWkpAkSGfC34KOlVLE=;
        b=hF87NSAR1fkoIaFkJ2oDeyVXqCAbo/YxhB7hVEmT3LDUh+YFuS51xRgiBBCHw1p4TK
         YXjxrPPL4osLpPWKueZkqbN9bXhe3KA7YnlGDhzglCxm/HqRDTV9NVQCaoMtGEQj2dAH
         ibP16Zg5hMMT7eIGCRyMaNBzJTajRaTW82DUJHZmd2FsF0x8ILfM0wAtlQ5ayXZGPjFg
         5+xU9U/5wRJMIljRyZvfmviqflKe0fSBo/O2o5KQ9k8jJWwd063NXIFBqzi1YV2D0d8E
         dceG3La3w90ZAIgLrtr42nZzBndRun3yppJMpQCm6WBA01H4MtMP9RGrGrTnLR2AH+F3
         /Uww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335241; x=1796940041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mcLp9JyOWTk9m43m3GAxe2W56iWkpAkSGfC34KOlVLE=;
        b=UyQJz75cx1rrq2ggeZrAuIz7TkeHV9AVCKrT8zEUIPwZRO7VnVWaH3fUv7iT/1p/Us
         MshTmfmiBxpVZclmOqsF3s1gq6Qg6khgz4K90+JTl9zWHCRCRO2T/iegSSH9nFrPRdGd
         CPSjFFZu4O+TGAuaQ5NfRGqVKWz0ofMAnlkHSoeJWzrgVPwBSc2jf4oQ7Tsfb4jQddTR
         Ds9hW/ETo70dwVQ2zeFquOBFDHJuaMdK8zoScUJUeBZoA1Pa5eJjZMD6hudgcRKI51aT
         53+OAF5BnLNRQLrUK1KoYNbosgsf24IiZV0lkNr8v1A/OFzc84II0kad+NunOLfl3VV7
         JL+A==
X-Forwarded-Encrypted: i=1; AL+hErFNmxAYYHOCFl/4DvKha37iwTW56j5Fqh3nD8oGwdZbbuozAQ7lw5fidZWDZwLUsRW+hSXx7WucGl87hDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PXLkwZFc3qw8sxVXZN2Nm/Vpa0RHNeOzLwIbqkxPvCIxjwmC0
	+CwTJsieta622BuInYmy4bbhiP/9AnUqMQ+Rl8SyolCSANQs7A9OEOUq
X-Gm-Gg: AZFdTZcu0xauSjQE1nKpNUNi8+qw0aT2vrjg4RlEo6rGQ5iPAxr1vnhfIgZIHuewaUF
	RlNFFdNrt7BsEopB0v8ZIoOa+G/mUsydCpfCMZ/QoFsrOpyzQw1qpIA+jHVolMOAyLIQsjiShKQ
	0tJJ7ysGzEehQ/h/8BXvkB/2wi9IhdPkiQgtLxgE+lv18/LaB0A9SGpubqhJkgW1O+QsMc15o4E
	mYlYGUCnU8u4Va42bz4+/MWoGbpeGyrcGD8e7dsQd/I0YoxnZhCEUuUSO6RBDCx8lL1CdI63Bua
	HpZFhYjZP+WShGtmwcrNtKtZ5lnIExYpgGsuvLdwr3FWA5ieHlqTnVRye12ghzN5ZKnKPkOk+mB
	Wz8XeZyiDFA2kMHjVVkvEmwuNHnCQUZF+SrFD4ZPFo5U7KLCRJwHKs8XelkHq4VLMpgrTboSjgG
	bIvHz8GkMbSKRkGyz/tCY+J3QbqFl2zuSUKY78PWlmrFhlcNlIc0UNAyN8M6qVwHRW3oLjmqJLL
	1x//KZPEtTL6na9rsvbCyEKs9BygWmufGJHeMFdmmcNzoOpKvHHZhT5XaL0LkxDmX+laZJIu3qv
	z/32GHslE6CvgtZP+8xYxaZtqROG5b7wzQr1g8+Y1Kgx1jTIX0RsPVDwycSdqWkcN1koR1Be/Aj
	wDSe/c37C8XnpCwGKt6qo50iXC4qO6zF/A0eU
X-Received: by 2002:a05:690c:498f:b0:8b5:3360:f29f with SMTP id 00721157ae682-8b5f5d182e1mr18895357b3.14.1796335240329;
        Thu, 03 Dec 2026 14:00:40 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:3::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm959807b3.45.2026.12.03.14.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:39 -0800 (PST)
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
Subject: [PATCH v7 15/20] mm, swap: add vmstat and memcg counters for vswap
Date: Thu,  3 Dec 2026 14:00:05 -0800
Message-ID: <20261203220010.1302207-16-nphamcs@gmail.com>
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

Add nr_vswap to /proc/vmstat and vswap to cgroup's memory.stat to report
virtual swap usage.

These counters help diagnose swapping issues. Userspace can also use
vswap as a component of a workload's logical memory footprint when
making policy decisions.

Count cgroup virtual slots while they hold the owner ID. Restore the
statistic with that owner when failed writeback rolls back a swap-in.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 .../admin-guide/cgroup-v1/memory.rst          |  1 +
 Documentation/admin-guide/cgroup-v2.rst       |  3 +++
 include/linux/memcontrol.h                    |  1 +
 include/linux/swap.h                          | 10 ++++----
 include/linux/vmstat.h                        |  3 +++
 mm/memcontrol-v1.c                            |  5 +++-
 mm/memcontrol.c                               | 24 +++++++++++++++++--
 mm/swapfile.c                                 |  9 +++++--
 mm/vmstat.c                                   |  6 +++++
 9 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v1/memory.rst b/Documentation/admin-guide/cgroup-v1/memory.rst
index 7d2a44af52c9..732b379f2612 100644
--- a/Documentation/admin-guide/cgroup-v1/memory.rst
+++ b/Documentation/admin-guide/cgroup-v1/memory.rst
@@ -555,6 +555,7 @@ memory.stat file includes following statistics:
                     cgroup.
     swap            # of bytes of swap usage
     swapcached      # of bytes of swap cached in memory
+    vswap           # of bytes of virtual swap usage
     dirty           # of bytes that are waiting to get written back to the disk.
     writeback       # of bytes of file/anon cache that are queued for syncing to
                     disk.
diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index cd965ddeaf9e..b17789de7557 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1633,6 +1633,9 @@ The following nested keys are defined.
 		against memory usage, and against swap usage when the swap
 		entry has physical backing.
 
+	  vswap
+		Amount of virtual swap usage.
+
 	  anon_thp
 		Amount of memory used in anonymous mappings backed by
 		transparent hugepages
diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 338406969510..3b43f20c9005 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -41,6 +41,7 @@ enum memcg_stat_item {
 	MEMCG_ZSWAP_B,
 	MEMCG_ZSWAPPED,
 	MEMCG_ZSWAP_INCOMP,
+	MEMCG_VSWAP,
 	MEMCG_NR_STAT,
 };
 
diff --git a/include/linux/swap.h b/include/linux/swap.h
index ae2676627b07..ae635d5d0bab 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -371,6 +371,7 @@ bool current_is_kswapd(void);
 
 #ifdef CONFIG_SWAP
 bool mem_cgroup_can_vswap(struct mem_cgroup *memcg);
+unsigned long vswap_usage_in_pages(void);
 
 int add_swap_extent(struct swap_info_struct *sis, unsigned long start_page,
 		unsigned long nr_pages, sector_t start_block);
@@ -578,13 +579,14 @@ static inline void mem_cgroup_dir_phys_swap_free(unsigned short id,
 	__mem_cgroup_dir_phys_swap_free(id, nr_pages);
 }
 
-void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages);
+void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages,
+			   bool is_vswap);
 static inline void mem_cgroup_swap_put(unsigned short id,
-				       unsigned int nr_pages)
+				       unsigned int nr_pages, bool is_vswap)
 {
 	if (mem_cgroup_disabled())
 		return;
-	__mem_cgroup_swap_put(id, nr_pages);
+	__mem_cgroup_swap_put(id, nr_pages, is_vswap);
 }
 
 long mem_cgroup_get_folio_swap_margin(const struct folio *folio);
@@ -618,7 +620,7 @@ static inline void mem_cgroup_dir_phys_swap_free(unsigned short id,
 }
 
 static inline void mem_cgroup_swap_put(unsigned short id,
-				       unsigned int nr_pages)
+				       unsigned int nr_pages, bool is_vswap)
 {
 }
 
diff --git a/include/linux/vmstat.h b/include/linux/vmstat.h
index 9df3587a2968..93f0e4a5f076 100644
--- a/include/linux/vmstat.h
+++ b/include/linux/vmstat.h
@@ -33,6 +33,9 @@ enum vm_stat_item {
 	NR_DIRTY_BG_THRESHOLD,
 	NR_MEMMAP_PAGES,	/* page metadata allocated through buddy allocator */
 	NR_MEMMAP_BOOT_PAGES,	/* page metadata allocated through boot allocator */
+#ifdef CONFIG_SWAP
+	NR_VSWAP,		/* pages occupying a virtual swap slot */
+#endif
 	NR_VM_STAT_ITEMS,
 };
 
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index eb61ab797c38..1a55c168c3eb 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -305,6 +305,7 @@ void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
 	private_id = mem_cgroup_private_id_get(memcg, nr_entries);
 	nr_swapfile = nr_entries;
 	if (is_vswap_entry(folio->swap)) {
+		mod_memcg_state(memcg, MEMCG_VSWAP, nr_entries);
 		nr_swapfile = 0;
 		ci_dyn = container_of(ci, struct swap_cluster_info_dynamic, ci);
 		for (i = start; i < start + nr_entries; i++)
@@ -399,7 +400,7 @@ void memcg1_swapin(struct folio *folio)
 		return;
 	if (is_vswap) {
 		mem_cgroup_swap_uncharge(id, nr_pages, nr_swapfile);
-		mem_cgroup_swap_put(id, nr_pages);
+		mem_cgroup_swap_put(id, nr_pages, true);
 	} else {
 		mem_cgroup_dir_phys_swap_free(id, nr_pages);
 	}
@@ -1868,6 +1869,7 @@ static const unsigned int memcg1_stats[] = {
 #ifdef CONFIG_SWAP
 	MEMCG_SWAP,
 	NR_SWAPCACHE,
+	MEMCG_VSWAP,
 #endif
 };
 
@@ -1886,6 +1888,7 @@ static const char *const memcg1_stat_names[] = {
 #ifdef CONFIG_SWAP
 	"swap",
 	"swapcached",
+	"vswap",
 #endif
 };
 
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 571f375b2e7f..5811ad3889df 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -458,6 +458,9 @@ static const unsigned int memcg_stat_items[] = {
 	MEMCG_ZSWAP_B,
 	MEMCG_ZSWAPPED,
 	MEMCG_ZSWAP_INCOMP,
+#ifdef CONFIG_SWAP
+	MEMCG_VSWAP,
+#endif
 };
 
 #define NR_MEMCG_NODE_STAT_ITEMS ARRAY_SIZE(memcg_node_stat_items)
@@ -1620,6 +1623,7 @@ static const struct memory_stat memory_stats[] = {
 	{ "file_writeback",		NR_WRITEBACK			},
 #ifdef CONFIG_SWAP
 	{ "swapcached",			NR_SWAPCACHE			},
+	{ "vswap",			MEMCG_VSWAP			},
 #endif
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 	{ "anon_thp",			NR_ANON_THPS			},
@@ -6088,6 +6092,8 @@ void memcg1_swapin_abort(struct folio *folio, struct swap_cluster_info *ci)
 		page_counter_charge(&memcg->memsw, nr);
 	if (nr_swapfile)
 		mod_memcg_state(memcg, MEMCG_SWAP, nr_swapfile);
+	if (is_vswap_entry(folio->swap))
+		mod_memcg_state(memcg, MEMCG_VSWAP, nr);
 
 	for (i = start; i < end; i++)
 		if (__swp_tb_get_count(__swap_table_get(ci, i)))
@@ -6110,6 +6116,7 @@ unsigned short __mem_cgroup_swap_get(struct folio *folio)
 	unsigned int nr_pages = folio_nr_pages(folio);
 	struct mem_cgroup *memcg;
 	struct obj_cgroup *objcg;
+	unsigned short id;
 
 	if (do_memsw_account())
 		return 0;
@@ -6126,7 +6133,12 @@ unsigned short __mem_cgroup_swap_get(struct folio *folio)
 		return 0;
 	}
 
-	return mem_cgroup_private_id_get(memcg, nr_pages);
+	id = mem_cgroup_private_id_get(memcg, nr_pages);
+	if (is_vswap_entry(folio->swap)) {
+		memcg = obj_cgroup_memcg(obj_cgroup_from_private_id(id));
+		mod_memcg_state(memcg, MEMCG_VSWAP, nr_pages);
+	}
+	return id;
 }
 
 /**
@@ -6266,10 +6278,18 @@ void __mem_cgroup_swap_uncharge(unsigned short id, unsigned int nr_pages,
  * __mem_cgroup_swap_put - drop the private ID refs taken for swap slots
  * @id: the pinned private ID
  * @nr_pages: number of refs to drop
+ * @is_vswap: release virtual-swap accounting along with the refs
  */
-void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages)
+void __mem_cgroup_swap_put(unsigned short id, unsigned int nr_pages,
+			   bool is_vswap)
 {
+	struct mem_cgroup *memcg;
+
 	guard(rcu)();
+	if (is_vswap) {
+		memcg = obj_cgroup_memcg(obj_cgroup_from_private_id(id));
+		mod_memcg_state(memcg, MEMCG_VSWAP, -nr_pages);
+	}
 	mem_cgroup_private_id_put(id, nr_pages);
 }
 
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 30c1eed8adfe..b0865d617512 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2230,7 +2230,7 @@ int folio_alloc_swap(struct folio *folio)
 	if (memcg_id) {
 		if (!is_vswap_entry(folio->swap) &&
 		    unlikely(mem_cgroup_swap_charge(memcg_id, size))) {
-			mem_cgroup_swap_put(memcg_id, size);
+			mem_cgroup_swap_put(memcg_id, size, false);
 			swap_cache_del_folio(folio);
 		} else {
 			mem_cgroup_swap_record(folio, memcg_id);
@@ -2704,7 +2704,7 @@ static void __swap_cluster_free_phys_backing(struct swap_info_struct *psi,
 static void memcg_swap_free(unsigned short id, unsigned int nr, bool is_vswap)
 {
 	if (is_vswap)
-		mem_cgroup_swap_put(id, nr);
+		mem_cgroup_swap_put(id, nr, true);
 	else
 		mem_cgroup_dir_phys_swap_free(id, nr);
 }
@@ -4989,6 +4989,11 @@ early_param("vswap", early_vswap);
 /* vswap does no IO on its own. */
 static const struct swap_ops vswap_ops = { };
 
+unsigned long vswap_usage_in_pages(void)
+{
+	return vswap_is_enabled() ? swap_usage_in_pages(vswap_si) : 0;
+}
+
 static int vswap_used_get(void *data, u64 *val)
 {
 	*val = swap_usage_in_pages(vswap_si);
diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..73fcd38e09d7 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1320,6 +1320,9 @@ const char * const vmstat_text[] = {
 	[I(NR_DIRTY_BG_THRESHOLD)]		= "nr_dirty_background_threshold",
 	[I(NR_MEMMAP_PAGES)]			= "nr_memmap_pages",
 	[I(NR_MEMMAP_BOOT_PAGES)]		= "nr_memmap_boot_pages",
+#ifdef CONFIG_SWAP
+	[I(NR_VSWAP)]				= "nr_vswap",
+#endif
 #undef I
 
 #if defined(CONFIG_VM_EVENT_COUNTERS)
@@ -1936,6 +1939,9 @@ static void *vmstat_start(struct seq_file *m, loff_t *pos)
 			    v + NR_DIRTY_THRESHOLD);
 	v[NR_MEMMAP_PAGES] = atomic_long_read(&nr_memmap_pages);
 	v[NR_MEMMAP_BOOT_PAGES] = atomic_long_read(&nr_memmap_boot_pages);
+#ifdef CONFIG_SWAP
+	v[NR_VSWAP] = vswap_usage_in_pages();
+#endif
 	v += NR_VM_STAT_ITEMS;
 
 #ifdef CONFIG_VM_EVENT_COUNTERS
-- 
2.53.1-Meta

