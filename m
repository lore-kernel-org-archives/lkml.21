Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040349;
	b=US14nU7u/E+zvSgmDIcYRuoVwkZPNXp62SlP7L3G8AyDYDT9xsmvkg7zbZCRPbB9J5/X
	 ufQ6eXKlNM3ZTyUnb500VS30Gy4ttEfxSJF134ooN/CjlympCR/Tb55YzyERgjtrPYouZ
	 j6mUShsMoyAQpohyrJmpiLkEZFFcrNUU9rC7d097QpMQ4Dtya2zIC/BY0lyYpqs86Znea
	 uQK2zBMIK7xQ6kQ0qxVuLxgt5+YGz88yPx/zv1uT6+wSJFWkTOMN8chyDMshfBb33H9tl
	 PfPMr2FAyLhjvrJi5JGl/liQgzQeBSXRPhPWeMWOx9EjqDVLF8QY1EPA9ZjttKinLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040349;
	h=DMARC-Filter:DKIM-Signature:Date:Content-Transfer-Encoding:
	 Content-Type:Cc:Subject:In-Reply-To:X-Mailer:To:From:Message-Id:
	 Mime-Version:References:X-Original-From:X-Lms-Return-Path;
	bh=7aPpk0bjoattWGfcQiWLK7OpDGDuw9oFJeR0dV9cBqw=;
	b=piqqvEbMxK1njbrRWqoeXXuX36UmX9C/OlO/fi8GTQVUMoB4412NN9AuDVvE03+oA8qX
	 Uqj3VQH6F/8meU8sFP5WAKWB6uvpf0f/yFWk2xOW87+kEaHM8cx+Ybf0b+arZxHXY12U9
	 PKho+vJ/EqlrfjJx69Rn3Ld/n4UAki1GKYjIWkJ/lZKOvaMxcUV73VhklfvE1DhnuMlpn
	 8LcbSwiVwZZJefIDwzE7Vl8h1pBnbEVIz0s4l1y5vzDxCeMmzBhMTcf3c7BOpnsJ+H3eL
	 BtzB68reH1Zgs9EqmqU0z7ORM+0YBWm2zPp6LjTphKlVy16PwwsxFPA6EcGoPYWlNUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=beioQzrH;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B34606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B34606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=beioQzrH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796040343; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7aPpk0bjoattWGfcQiWLK7OpDGDuw9oFJeR0dV9cBqw=;
 b=beioQzrHaTiS4DMPuuFQlFPSJA8haYONOqI66lA0yw/pWmu+tDl7xOSehcwILFCb7+cH1X
 v9yvriaqQk74jmMl0MrJq/17EA23fKSyui+f9UNkWMKTTDwlEzcdeSxHiJkDoYYJxXz4Y8
 TDs9HvPoFirjrSyhmI/d0z5QX9NFH3VduOVim4kNd0H4lrkTg0aapvIi3TRiPetXlN8StL
 aAGPM4+4moZOYMi4ZGP8/trWue1qefq0L0j/ntrnA2m5rtYDNaWWgmZFilNxQOLFcjK432
 qyeyI1PvBnwLPyM1gWopnFgmVUlCkTPFYhNBfzgVWEzMofVs9K4Fl4KPdBWTxw==
Date: Mon, 30 Nov 2026 20:04:49 +0800
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH v2 2/4] cgroup/cpuset: Check v2 partition overlap in a single pass
In-Reply-To: <cover.1796039668.git.zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
To: <longman@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>, 
	<mkoutny@suse.com>, <ridong.chen@linux.dev>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Message-Id: <368f171e21da37609b8c1c3f1aee5461424b7a0b.1796039668.git.zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796039668.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b0d6695+856d2a+vger.kernel.org+zhouchuyi@bytedance.com>

generate_sched_domains() checks that the effective CPU masks of cgroup
v2 root partitions with load balancing enabled are disjoint. It compares
every pair of nonempty masks and warns on overlap. For P masks, this
takes P * (P - 1) / 2 intersection tests.

Copy the first mask into a scratch mask. Check each remaining mask for
overlap with the scratch mask before adding its CPUs. This takes one
intersection test and one union per remaining partition.

Reuse the scratch mask allocated at boot for task attachment. Both
users hold cpuset_mutex and overwrite the mask before reading it, so
the check needs no additional allocation.

On a dual-socket Xeon Platinum 8582C with 240 online CPUs, changing a
child partition's cpuset.cpus triggered a domain rebuild. The table
shows median time in generate_sched_domains() in microseconds. The
partition count includes the top partition.

    Partitions      Before         After
             2       0.524         0.520
             8       0.775         0.657
            32       3.734         1.222
            64      11.875         1.797
           128      42.936         3.138
           192      93.781         4.700
           238     142.305         5.424

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
---
 kernel/cgroup/cpuset-internal.h |  2 +-
 kernel/cgroup/cpuset.c          | 41 +++++++++++++++++----------------
 2 files changed, 22 insertions(+), 21 deletions(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index 505682493d81..5c80f2798825 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -258,7 +258,7 @@ static inline int is_spread_slab(const struct cpuset *cs)
 }
 
 /*
- * Helper routine for generate_sched_domains().
+ * Helper routine for cpuset1_generate_sched_domains().
  * Do cpusets a, b have overlapping effective cpus_allowed masks?
  */
 static inline int cpusets_overlap(struct cpuset *a, struct cpuset *b)
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 23348b6b40f6..fb2c08b31b53 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -120,6 +120,12 @@ static const char * const perr_strings[] = {
 static DEFINE_MUTEX(cpuset_top_mutex);
 static DEFINE_MUTEX(cpuset_mutex);
 
+/*
+ * Scratch mask for task attachment and sched domain generation. Each user
+ * must initialize the mask and hold cpuset_mutex for its entire use.
+ */
+static cpumask_var_t cpuset_scratch_mask;
+
 /*
  * File level internal variables below follow one of the following exclusion
  * rules.
@@ -866,10 +872,10 @@ static int generate_sched_domains(cpumask_var_t **domains,
 {
 	struct cpuset *cp;	/* top-down scan of cpusets */
 	struct cpuset **csa;	/* array of all cpuset ptrs */
-	int i, j;		/* indices for partition finding loops */
 	cpumask_var_t *doms;	/* resulting partition; i.e. sched domains */
 	int ndoms = 0;		/* number of sched domains in result */
 	struct cgroup_subsys_state *pos_css;
+	int i;
 
 	if (!cpuset_v2())
 		return cpuset1_generate_sched_domains(domains, attributes);
@@ -908,14 +914,16 @@ static int generate_sched_domains(cpumask_var_t **domains,
 	}
 	rcu_read_unlock();
 
-	for (i = 0; i < ndoms; i++) {
-		for (j = i + 1; j < ndoms; j++) {
-			if (cpusets_overlap(csa[i], csa[j]))
-				/*
-				 * Cgroup v2 shouldn't pass down overlapping
-				 * partition root cpusets.
-				 */
-				WARN_ON_ONCE(1);
+	/* Each CPU can belong to only one load-balancing partition. */
+	if (ndoms > 1) {
+		struct cpumask *seen = cpuset_scratch_mask;
+
+		cpumask_copy(seen, csa[0]->effective_cpus);
+		for (i = 1; i < ndoms; i++) {
+			const struct cpumask *cpus = csa[i]->effective_cpus;
+
+			WARN_ON_ONCE(cpumask_intersects(seen, cpus));
+			cpumask_or(seen, seen, cpus);
 		}
 	}
 
@@ -3306,13 +3314,6 @@ static void cpuset_cancel_attach(struct cgroup_taskset *tset)
 	mutex_unlock(&cpuset_mutex);
 }
 
-/*
- * Protected by cpuset_mutex. cpus_attach is used only by cpuset_attach_task()
- * but we can't allocate it dynamically there.  Define it global and
- * allocate from cpuset_init().
- */
-static cpumask_var_t cpus_attach;
-
 static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 {
 	struct mm_struct *mm;
@@ -3320,15 +3321,15 @@ static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 	lockdep_assert_cpuset_lock_held();
 
 	if (cs != &top_cpuset)
-		guarantee_active_cpus(task, cpus_attach);
+		guarantee_active_cpus(task, cpuset_scratch_mask);
 	else
-		cpumask_andnot(cpus_attach, task_cpu_possible_mask(task),
+		cpumask_andnot(cpuset_scratch_mask, task_cpu_possible_mask(task),
 			       subpartitions_cpus);
 	/*
 	 * can_attach beforehand should guarantee that this doesn't
 	 * fail.  TODO: have a better way to handle failure here
 	 */
-	WARN_ON_ONCE(set_cpus_allowed_ptr(task, cpus_attach));
+	WARN_ON_ONCE(set_cpus_allowed_ptr(task, cpuset_scratch_mask));
 
 	if (cpuset_v2() && !attach_ctx.mems_updated)
 		return;
@@ -3923,7 +3924,7 @@ int __init cpuset_init(void)
 
 	cpuset1_init(&top_cpuset);
 
-	BUG_ON(!alloc_cpumask_var(&cpus_attach, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&cpuset_scratch_mask, GFP_KERNEL));
 
 	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT))
 		cpumask_andnot(isolated_cpus, cpu_possible_mask,
-- 
2.20.1
