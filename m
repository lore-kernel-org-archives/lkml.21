Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546697;
	b=Vaq/hpREHUSvyd+4SAM7dcC3vapJIoVCm5yXWH0VWEk77H8UAsEsKq9SIzEwpMOnB7B9
	 smrEFnuHx1hypwji2GofOMEr1OcdwCTGo41L7PUrm8hPJzkzO6z4iE3KiNOrklqNSMyfh
	 CNSighRtLULlDlbCuk0sYT3xNAJja7TEpddT3idV9GRVIFUWC2xahSa4o+a7V5Rg1IsWU
	 YbKcVnoYCh2BQvbiKUNouTBAwiuzWCCDBkTObdiESioZpKvOyCfMc03AMawq/mtTdejV/
	 0z/Ch0UFYLsI+ylzoi6fUtRPDQd7OmZKYbHU0VDOQfZNAioSWxjjjaM2folfR0HI9PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DfvmkRGh4AQLrbPIHbV2IhbobhrWjb+FfGthkx+hEDc=;
	b=4NitMbciSCiMi9Ecx7IrKlGBX2JxyaiM6sAZhXga4JkUXcycYD1p5zIZE+OVSz2J0ExT
	 5WlCztH4Uq9YQ8KeZlZiOH9AiNlM64G5mSNioed5idx7JKd5Dcrkjfisxnh7FS1GMktCy
	 hQ0CMwhJWCv2qL1yzO1YvOj73P/4wkfWkTNPAxRV0DY0N6Je9y6QzMrgQx/c8TUF95UBz
	 6HlMrSKXp4lIbprnTUjC1HzBvDkB9gbiEpXL8Nehhu9A4cUL1cDnovx25O4BUrCP0k3JA
	 RHNx/v3KSY6VtWygbEDWV4qc+00eKRMrmPGwcEgsGBwH/O4KLNU1pzwAUJ4vUaCX21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZIU9W0Vz;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143CD606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143CD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZIU9W0Vz
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a19f3f34e9so207036241.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546696; x=1798151496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DfvmkRGh4AQLrbPIHbV2IhbobhrWjb+FfGthkx+hEDc=;
        b=ZIU9W0VzrpGSL3VuCxWnNA1/5/CaTyXQuvBg2Cgq2q8bWIhVQD6o6WFgB25J3K5SH0
         zS4aO1OojwVg+YmRB0QAeXJ9zl2FDDLdlCR3KiBTbN37OcIIsBQOKE1ZZQZ2USUwC4RT
         6F0n0m2Pqvt+PHJmnohGspxygS3KwXKgPAzOYa92SqBXayZOZ8vK42igsHDFJ8MJUyM9
         wf1pCcAJt6yR6VnTlwPUo7yBwMeoVr/0t2poCSLW1+eYvyV3BhjftjUIBK31f23FzDFI
         3PV75FyxBW7XuTjVRk09F8kCR9tierbhg00gskH0GMlXZwLTiIzbrO+W/nxKYRg3tsGv
         Iw2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546696; x=1798151496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DfvmkRGh4AQLrbPIHbV2IhbobhrWjb+FfGthkx+hEDc=;
        b=2iihZGk6J9fB5isFXOaSYiXiKVUQsPi5CEq42vYAtDjK0AtmN3PMtH5rqw13GrBJqO
         VDCZ+Bru1u+DBg7kocMU47m8x0lbesFsSB6vSCQlhNySmhirboS371AqipSFHv94nWS8
         p7wyGyMZVbi3s3WJk8s5l4sz6aoO8+yLmARjORr4iJQizsJDNxHz31tbNb9QwSWOqFVc
         MTVU/fFiGjSIq6X5epdolj85iUPU4bXrpql7biV6vSo0yf+YX4FeUIWscMjzbfi21BQ6
         ApQH11rBIB6YtC5fxAyutPMA+wj27JAHlkJal4Ql2E5+oOvlmHuu2YoVQ21BQaBskOIL
         bkOw==
X-Forwarded-Encrypted: i=1; AL+hErFRtg7Iui3Z1vJyhhBGb16uck9D50R2Zv1ecgFLtdXQ756ESwOKaOWiDaKtklHYZBPb7Hq1rJl5hXAX4sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Hmb3T7L1xKnmGij1Ljfb8nIP0cwipZ+OI0AyRgKu7yOdAraJ
	O/pb9L7j7cEG03x62AtYuBeLWqZ6zbnuau3bROknLeZhfsKS5kPaje7jOvWjZZHOY7Q=
X-Gm-Gg: AZFdTZc1Ni5jMf56w08RW1Kn/W3lfKkxxhWjNhWuVArA/3vE+63pK9n7vFuvrx01J8G
	vzCx9kJeB/MrqdnXfQ8mEVVYT52hgWbg2u2OggX4tzRlvYWtNYLxqbOS1X8qEbRgcC5LKTc/cUV
	wn3ubdBk22Am8lB+jtCy4KclYet2uYPhorUrwzkDYGE4MGVkogx56m5rNCGVr36p+qs4cVAL1+k
	zGSIKDNxs215070uD+kU4RHeeBriHLf5FggoapavX9N6hg8q/4esdmb4L26FUJzOAamqFgycD4b
	Ve8wwQdCNgq/sMJrIN5gjz/gkRMTEdsTcdZ3lHTuWc4697zhzgOezquUErvvrZ7O83mgDL3w3qm
	NhsXkDlmDHZceE6JTtiUXLGsvdT2i6YKtPxKHB9RZZ3gv6z05i279UWy0jo8kLUdfyqG3d8wcLN
	UJoaYDOmxhPpkEp4aFE5C2ZeI0SI8KLJI/COt/dP+pfHVBpvbXJlLt7jzi5upCLBSKAcV/AJH9F
	b1yreSDTxPfbL/zQJ+hQS3hps5b1no59dRKbpUKTsoyMXioeeJa99vzJdbwUQPynjX9WFC8BPSj
	iiEYTr1f+0Wj5COD24orMqn/vKV/iKeGh1+8Su0t7apIg0yBi46eYbFFeDf+lt2TH+NzxoJuAha
	Z6M6pEQQ1+5LIADNXsd70oDVrUBo=
X-Received: by 2002:a05:6102:2925:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7dd6c3273d2mr1846183137.23.1797546695786;
        Thu, 17 Dec 2026 14:31:35 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:35 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:17 -0500
Subject: [PATCH v7 2/9] mm: allow shared folios to be promoted to a fast
 tier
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
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-2-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bharata B Rao <bharata@amd.com>, Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev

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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Zi Yan <ziy@nvidia.com>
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
index 7189c6417178..f0e5c2260459 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2717,7 +2717,7 @@ static inline void vma_set_access_pid_bit(struct vm_area_struct *vma)
 	}
 }
 
-bool folio_use_access_time(struct folio *folio);
+bool folio_numab_promotable(struct folio *folio);
 #else /* !CONFIG_NUMA_BALANCING */
 static inline int folio_xchg_last_cpupid(struct folio *folio, int cpupid)
 {
@@ -2771,7 +2771,8 @@ static inline bool cpupid_match_pid(struct task_struct *task, int cpupid)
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
index 0d30cdf3eea4..ef13ca399ea2 100644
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
index 5ed4cf1acba6..195e8f6f5261 100644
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
index 7841968dd1f5..3b6ef8d81ea1 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2774,14 +2774,19 @@ int migrate_misplaced_folio_prepare(struct folio *folio,
 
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

