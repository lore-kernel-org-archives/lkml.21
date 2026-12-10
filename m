Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869697;
	b=mMGaqqjCjyPwYb6CWkersopNNJGMqJPZwudcbGvhKmcZqVQ3J1W/9dYp38CecPP0zLgj
	 jvhmvFUjaP7GTNzYe3heBvo+MmKvaepjLq5WBrASVRuwMv5V7QOxFCBd3Hkm4gTFQh/Ok
	 PFlzDcs8IFakIYoJ9qxk0jSBzNSFO/XSWuLsWKJQ2Kzg+A09MVUR0xOkO/n9nlXftHN/8
	 1gQ2Fjjqdxu6Xrg13z6y1jdI2X+mmb1FjZ9d9bA8gE/PM+7cZBBCgrCBwGx0rImn8HQtk
	 cuzYs9BchnmaNPoUjgEKJ+UBlhYXw4XgXwDwaARXRJSECL7A8K4qbsuD3nJFTq1yh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hh22DKvQ8lJpqg6YYBejhsApUK51MDGZRTwNaF6OJF4=;
	b=wrcDIihlbmRGWN88Ips6vct8ngOGVKojbttjEs/KUiOPR7To8v8AWOlyIxpy2Zo3Pn3X
	 afVYJ6g/39njB6TDzFx79e2bgavb0ajtwzyJSMr6N8cnG7zpCfICqh6JBPadOCpI91/6h
	 7DNpk4kGWFHB/6IgpCy8KkWYkl4FDZvkyX9sjfTY4kV7bXAwY4bjzB8Pu8eau4f8j9mGX
	 XDPTgU2bn5tK1r7Z9bsdMATi6kJCDcGvYVj3aN3JiBKU1DQR4HaH0vAG3MQu043/CH1jg
	 MLrnA52loUKGdiKvKJl7XrZWiyU7Xr2cPXX8PoTmwSUgmq5Y5RpRxsotXl3f1O0rpyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KHAfVPYc;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86A9606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86A9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KHAfVPYc
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55ade1de0b4so15567551cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869696; x=1797474496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hh22DKvQ8lJpqg6YYBejhsApUK51MDGZRTwNaF6OJF4=;
        b=KHAfVPYcOmm89kVUeoCtYhaDbAqlurfk7ba9d8Wj6pugOjWpeKYugq0TPFR1gGUqlC
         fMFxJRHYeLQuhr0915ZqRVcvLmCU6cYras6/+2kMRrSlWTxISTzcCoBhUT+ja6LxZmvj
         pllUcmhF5BHOUh/4Ex4xF/Zepfsa+Utod5vy6y0t3+NETNP3oWnSJfgGLguWBQeEuQ3g
         YFvkp3KEOm1B1ybc5KUGdgAONOXFJrAkeS0bjk8/sPAFsUlPLPL8VZZvBSokt1EuXkC4
         iLyUqNXNXgluZGe/E/sFhO3m6/hdB/LMFVZkVaq0vy2lNSTWBkmHP3yqgxLjAfuIYwOI
         lw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869696; x=1797474496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hh22DKvQ8lJpqg6YYBejhsApUK51MDGZRTwNaF6OJF4=;
        b=1bx0RppiL0HuTx7TT4aEzNLWrHh78FH1dZauGQnFr7pfMZIF5wSmbrXX3IWmdG1Die
         KFJ4LoncTtd7SXw96fiTxBb9JLBXr+dMd4ng/EbB9A5ARTA/CBXXkbSBGNMD21zTdhOo
         8oTk4dPGL+4Kcs//RgXfIT6BnDp5DKVhMrLvLk57cNlbcaqV6yNt8gkwLUYmR4mosdQl
         mAyh+0nH7Gl5Lh9GrAxUqUeS+dMI2rIcZCKnINJzY/SIYeHxHX52qpNDFVWMXVzgTIgy
         fiFudJtGnzRWObvEKY+fI7FdnVFFEEOHvGapOn56t2sWN2pPv7mixTboSmd6m+NCp3Jo
         +Pqg==
X-Gm-Message-State: APuU4Z95l9nvXH4oFF7UKFZnJ28vdq1wIeELwY7mMJXgZ41bm3yK7rYM
	Zqa3gbNmRlPQZIfFvhxjQiDUOrvgYOAd98fo7UxzqiYRPK2rLP5tb9/6aw429eOo8R8=
X-Gm-Gg: AZFdTZcfl0uKOcCZD1TDHiMNc/2HBU7Ax5o2iLoUSi8Cq5iYsM8JJPrp2ozolvZezkI
	3j6oHfeXwcFLk/Zj3qTpAeHJdoE5dknvzJ2cxReOYQYnd5AoQAp2g8YqeilgC9TDC6ngKenVw8c
	L3MfQTi+xsZQL8667oRUk8iZgTAmsh0VKPOnRRleIOhFtZOKWLzfFFA2J1zQbPGCVjObZSx8wpC
	gdmcYUCdkTm25m4XiyltJX0ON5UjKlPkGa9aL8w7LaF1b4NUgIRcYmzNTfuiUD5CPRR/F+E2qJb
	vTwWRcrTnxhImzvs98bLafqpf3qnqUQ+fzhJXSEmuQo70qdDV0d8/AeHJkC7CRCdDBxJcL+ylGN
	mW3rJlq0aHr5zc8+IARyMQJ5xGTuEPKJmuGcyrqfcVN2xbD1QnwjvSILrJOo8SDuS5OjyDNND4w
	6R7Ix/ruiGrQfnorRwG3sFgd3bjekURbqP51cHPtMb0LHU0MXdvQzGdiJC5XP7ANiAFuxTyIpKt
	l7H/fAw3xvZejO37R2KfL7o+fwlcSa1rbL0AhIdnc5xg+SGnmG18UZYdjkQwhqkZfQP+i4JXXxZ
	Z48+TJKR69q8flRnVJzA4Qbgmb1/nLwIzsc7DNQC26DJK9hYScPKIiLBUbW8M+1w/rE3NRnbwPE
	AbgOk5b5W8i4zv/KXYdXKbERDNSI8
X-Received: by 2002:a05:622a:420c:b0:536:780e:8f42 with SMTP id d75a77b69052e-55e7da314aamr62573731cf.33.1796869695573;
        Wed, 09 Dec 2026 18:28:15 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:15 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org,
	Bharata B Rao <bharata@amd.com>
Subject: [PATCH v6 2/8] mm: allow shared folios to be promoted to a fast tier
Date: Wed,  9 Dec 2026 21:27:59 -0500
Message-ID: <20261210022805.3519876-3-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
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

NUMA balancing rejects shared copy-on-write folios and executable
file folios mapped by multiple processes to avoid east-west
migration bouncing. These checks break promotion from slow memory.

Allow such folios to participate when the folio being migrated is
a low-tier folio and the destination is top-tier (south->north).
This allows promotion, but prevents east-west or north->south
migrations (north->south is handled by reclaim demotion).

Keep the existing restrictions for ordinary placement and for
migrations that are not slow-to-top-tier promotions.

Rename folio_use_access_time() to folio_numab_promotable() so the name
captures the combined memory-tiering and source-tier test. The helper
retains its existing behavior.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Suggested-by: Zi Yan <ziy@nvidia.com>
Link: https://lore.kernel.org/r/DLHS4KFPQ86I.1J4LN3352RI71@nvidia.com
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Bharata B Rao <bharata@amd.com>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h  |  5 +++--
 kernel/sched/fair.c |  2 +-
 mm/memory-tiers.c   |  9 ++++++---
 mm/memory.c         |  2 +-
 mm/mempolicy.c      | 11 ++++++++---
 mm/migrate.c        | 13 +++++++++----
 6 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index c0cc78a24a13..69375ccb7b40 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2758,7 +2758,7 @@ static inline void vma_set_access_pid_bit(struct vm_area_struct *vma)
 	}
 }
 
-bool folio_use_access_time(struct folio *folio);
+bool folio_numab_promotable(struct folio *folio);
 #else /* !CONFIG_NUMA_BALANCING */
 static inline int folio_xchg_last_cpupid(struct folio *folio, int cpupid)
 {
@@ -2812,7 +2812,8 @@ static inline bool cpupid_match_pid(struct task_struct *task, int cpupid)
 static inline void vma_set_access_pid_bit(struct vm_area_struct *vma)
 {
 }
-static inline bool folio_use_access_time(struct folio *folio)
+
+static inline bool folio_numab_promotable(struct folio *folio)
 {
 	return false;
 }
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index a980bf796481..e859b4e5a78b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2885,7 +2885,7 @@ bool should_numa_migrate_memory(struct task_struct *p, struct folio *folio,
 	 * The pages in slow memory node should be migrated according
 	 * to hot/cold instead of private/shared.
 	 */
-	if (folio_use_access_time(folio)) {
+	if (folio_numab_promotable(folio)) {
 		struct pglist_data *pgdat;
 		unsigned long rate_limit;
 		unsigned int latency, th, def_th;
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 8eda313cf619..3adf6fb2ede3 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -53,16 +53,19 @@ static const struct bus_type memory_tier_subsys = {
 
 #ifdef CONFIG_NUMA_BALANCING
 /**
- * folio_use_access_time - check if a folio reuses cpupid for page access time
+ * folio_numab_promotable - check if NUMA balancing can promote a folio
  * @folio: folio to check
  *
  * folio's _last_cpupid field is repurposed by memory tiering. In memory
  * tiering mode, cpupid of slow memory folio (not toptier memory) is used to
  * record page access time.
  *
- * Return: the folio _last_cpupid is used to record page access time
+ * If memory tiering is disabled, then lowtier has no appreciable meaning,
+ * so we return false (the folio should not be migrated on this distinction).
+ *
+ * Return: true if memory tiering can promote the folio.
  */
-bool folio_use_access_time(struct folio *folio)
+bool folio_numab_promotable(struct folio *folio)
 {
 	return (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
 	       !node_is_toptier(folio_nid(folio));
diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..921b0f5916cf 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6321,7 +6321,7 @@ int numa_migrate_check(struct folio *folio, struct vm_fault *vmf,
 	 * For memory tiering mode, cpupid of slow memory page is used
 	 * to record page access time.  So use default value.
 	 */
-	if (folio_use_access_time(folio))
+	if (folio_numab_promotable(folio))
 		*last_cpupid = (-1 & LAST_CPUPID_MASK);
 	else
 		*last_cpupid = folio_last_cpupid(folio);
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 0f1e49c6c1cd..83b92f9ce7dd 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -866,8 +866,13 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 	if (!folio || folio_is_zone_device(folio) || folio_test_ksm(folio))
 		return false;
 
-	/* Also skip shared copy-on-write folios */
-	if (vma_is_cow_mapping(vma) && folio_maybe_mapped_shared(folio))
+	/*
+	 * Shared copy-on-write folios are poor east-west placement candidates.
+	 * When tiering is enabled, folio_numab_promotable() identifies a
+	 * low-tier folio that needs a hint fault for promotion.
+	 */
+	if (vma_is_cow_mapping(vma) && folio_maybe_mapped_shared(folio) &&
+	    !folio_numab_promotable(folio))
 		return false;
 
 	/* Folios are pinned and can't be migrated */
@@ -894,7 +899,7 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 	if (vma_is_single_threaded_private(vma) && nid == numa_node_id())
 		return false;
 
-	if (folio_use_access_time(folio))
+	if (folio_numab_promotable(folio))
 		folio_xchg_access_time(folio, jiffies_to_msecs(jiffies));
 
 	return true;
diff --git a/mm/migrate.c b/mm/migrate.c
index d033f149d696..1b54bfccb584 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2781,14 +2781,19 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 
 	if (folio_is_file_lru(folio)) {
 		/*
-		 * Do not migrate file folios that are mapped in multiple
-		 * processes with execute permissions as they are probably
-		 * shared libraries.
+		 * Limit east-west migration of file folios mapped in
+		 * multiple processes with execute permissions as they
+		 * are probably shared libraries (limits bouncing).
+		 *
+		 * If this is a low-tier folio, only migrate if the target
+		 * node is toptier (this allows south->north migration while
+		 * disallowing east-west migration between slow tiers).
 		 *
 		 * See folio_maybe_mapped_shared() on possible imprecision
 		 * when we cannot easily detect if a folio is shared.
 		 */
-		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio))
+		if ((vma->vm_flags & VM_EXEC) && folio_maybe_mapped_shared(folio) &&
+		    (!folio_numab_promotable(folio) || !node_is_toptier(node)))
 			return -EACCES;
 
 		/*
-- 
2.56.1

