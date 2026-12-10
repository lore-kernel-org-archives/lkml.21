Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906440;
	b=D4IzMfXooookR2jZT8+d55voSXxuXrKIU9Tpg9JskCplcstR8o7j/hKKTzEgrPtXDyj3
	 80aOwr2wSRhSG2yE6D8zRzeLxB7ZYxcCrleYkxD1NO+trbCG5wJuJuytkXU0YI/mkdIGx
	 wbxYyWQhgCn85JSigb83QOdUsWkjDDpbgdUGQD7XH2RxDXz/G++0eXJpbLazWiI/rf2PB
	 Mv7Sb+pIs3PIJKb1NAZpGLvX37jUTVeuWaDYNeHm7hfQUweU01xsr98ooQ0N2xLLF5Gtb
	 9DmDswg6ns6x9oo0JA1SocycWvK8qlkNnj7Aoccxf1BzDCdJ46Xc/CPk3stLaeT+R9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906440;
	h=DMARC-Filter:DKIM-Signature:To:Cc:From:References:X-Lms-Return-Path:
	 Subject:X-Mailer:In-Reply-To:X-Original-From:Date:Message-Id:
	 Mime-Version:Content-Transfer-Encoding:Content-Type;
	bh=pHs8T8VkcbI65wJBIBv369os4XmSsUq1buw7K1RyaVo=;
	b=JnZ46vk4QTdMh/tG2R+j+OLhfh2ORg/8rmywpaLkMMmjV/lpoZEN/FKPWYTlP0q3VRco
	 8VlhTz/PnZ4quoFw0eefQKVgSLJSW6vlgybOVVv6LW1R3UUrLwY0stG1Svf3gDgIS2SrB
	 bEQw7IHB9/2nHOVetb5Brby1VsMMfzLsjYFiKgK6b+Q1Ja0aHWEbqT8mp3/eMJevy8yav
	 T9YbH79IntxZ4/yEf2D7HT9VfCiLdEkPyENjL6staJFY8t1D0ee9ZfBPHdeluXMk/Xuqu
	 MwdB3+1XQD0drGKwHX5gmi+DX+cYcKx2OjHZuHMF4bxPJ/4xge0/cnVBMq17ao9iUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=JapZPDf1;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ABE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ABE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=JapZPDf1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796906435; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pHs8T8VkcbI65wJBIBv369os4XmSsUq1buw7K1RyaVo=;
 b=JapZPDf1mbptxe8Rx5pfx8awyky4KNSTYBpfaJYJYEM4deui1gYs0bzij6I7eHGp9v+Z31
 xnOpeIlnCotUEj9huvPq2UUTMCugo+uC5leij1rCDlIQvuVUy/tmCocFOA6MXUc2dqXaNH
 1xg9OeALCAw7/dacVhrMWT6lIDpY0VE33GudFnowO2FchCGJlWpe7ZCrUZUr6Owhw0FPfA
 FBZE1m7x173Xt+EdC+LQNOrtFjTW891upDVxeFmQirt26cEBSLIkjMJKT4Jzas0oVZ7YGi
 VEUxtWuw424nqXMkZf6ltcL6qJ1HNIg70qv6fMnRFLnkcN+hvL591+8BYj0R/w==
To: <longman@redhat.com>, <tj@kernel.org>, <hannes@cmpxchg.org>, 
	<mkoutny@suse.com>, <ridong.chen@linux.dev>
Cc: <linux-kernel@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
References: <cover.1796886868.git.zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b1a9dc1+294195+vger.kernel.org+zhouchuyi@bytedance.com>
Subject: [PATCH v2 1/2] cgroup/cpuset: Separate v1 and v2 sibling exclusivity checks
X-Mailer: git-send-email 2.20.1
In-Reply-To: <cover.1796886868.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Date: Thu, 10 Dec 2026 20:39:40 +0800
Message-Id: <a0c119bb5efc26662fd0c13116d4834553992278.1796886868.git.zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

validate_change() selects the CPU exclusivity rules for each sibling
and checks memory exclusivity on both hierarchies. On v1, exclusivity
depends on flags and the allowed CPU and memory masks. On v2, the
proposed exclusive CPU mask must be disjoint from each sibling's
exclusive CPU mask. If the proposed mask changes, it must also leave at
least one allowed CPU for each sibling with a nonempty allowed CPU mask.

Select the hierarchy once before walking the siblings. Move the v1
CPU and memory checks into cpuset-v1.c and keep the v2 CPU checks
together in cpuset.c. Use cpuset_v2() so v1 mounts with the
cpuset_v2_mode option retain their v1 exclusivity rules.

Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Link: https://lore.kernel.org/r/825c0c94-8565-4c4c-82c7-9c0f5872e6a9@linux.dev
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/cpuset-internal.h |  6 +--
 kernel/cgroup/cpuset-v1.c       | 36 +++++++++----
 kernel/cgroup/cpuset.c          | 92 +++++++++++++--------------------
 3 files changed, 64 insertions(+), 70 deletions(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index b1c8f8fc2edf..84a67bfeae5b 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -322,7 +322,7 @@ void cpuset1_hotplug_update_tasks(struct cpuset *cs,
 			    struct cpumask *new_cpus, nodemask_t *new_mems,
 			    bool cpus_updated, bool mems_updated);
 int cpuset1_validate_change(struct cpuset *cur, struct cpuset *trial);
-bool cpuset1_cpus_excl_conflict(struct cpuset *cs1, struct cpuset *cs2);
+bool cpuset1_siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial);
 void cpuset1_init(struct cpuset *cs);
 void cpuset1_online_css(struct cgroup_subsys_state *css);
 int cpuset1_generate_sched_domains(cpumask_var_t **domains,
@@ -337,8 +337,8 @@ static inline void cpuset1_hotplug_update_tasks(struct cpuset *cs,
 			    bool cpus_updated, bool mems_updated) {}
 static inline int cpuset1_validate_change(struct cpuset *cur,
 				struct cpuset *trial) { return 0; }
-static inline bool cpuset1_cpus_excl_conflict(struct cpuset *cs1,
-					struct cpuset *cs2) { return false; }
+static inline bool cpuset1_siblings_excl_conflict(struct cpuset *cur,
+						  struct cpuset *trial) { return false; }
 static inline void cpuset1_init(struct cpuset *cs) {}
 static inline void cpuset1_online_css(struct cgroup_subsys_state *css) {}
 static inline int cpuset1_generate_sched_domains(cpumask_var_t **domains,
diff --git a/kernel/cgroup/cpuset-v1.c b/kernel/cgroup/cpuset-v1.c
index e64bbf181faf..babea80f3927 100644
--- a/kernel/cgroup/cpuset-v1.c
+++ b/kernel/cgroup/cpuset-v1.c
@@ -382,21 +382,35 @@ int cpuset1_validate_change(struct cpuset *cur, struct cpuset *trial)
 	return ret;
 }
 
-/*
- * cpuset1_cpus_excl_conflict() - Check if two cpusets have exclusive CPU conflicts
- *                                to legacy (v1)
- * @cs1: first cpuset to check
- * @cs2: second cpuset to check
+/**
+ * cpuset1_siblings_excl_conflict - Check v1 sibling CPU and memory exclusivity
+ * @cur:	Cpuset being updated, which must have a parent
+ * @trial:	Copy of @cur with the proposed changes
  *
- * Returns: true if CPU exclusivity conflict exists, false otherwise
+ * If either cpuset is CPU-exclusive, their allowed CPU masks must be
+ * disjoint. If either is memory-exclusive, their allowed memory nodes
+ * must be disjoint.
  *
- * If either cpuset is CPU exclusive, their allowed CPUs cannot intersect.
+ * Context: Caller holds cpuset_mutex and rcu_read_lock().
+ * Return: %true if @trial conflicts with an online sibling, %false otherwise.
  */
-bool cpuset1_cpus_excl_conflict(struct cpuset *cs1, struct cpuset *cs2)
+bool cpuset1_siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial)
 {
-	if (is_cpu_exclusive(cs1) || is_cpu_exclusive(cs2))
-		return cpumask_intersects(cs1->cpus_allowed,
-					  cs2->cpus_allowed);
+	struct cgroup_subsys_state *css;
+	struct cpuset *sibling;
+
+	cpuset_for_each_child(sibling, css, parent_cs(cur)) {
+		if (sibling == cur)
+			continue;
+
+		if ((is_cpu_exclusive(trial) || is_cpu_exclusive(sibling)) &&
+		    cpumask_intersects(trial->cpus_allowed, sibling->cpus_allowed))
+			return true;
+
+		if ((is_mem_exclusive(trial) || is_mem_exclusive(sibling)) &&
+		    nodes_intersects(trial->mems_allowed, sibling->mems_allowed))
+			return true;
+	}
 
 	return false;
 }
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 2a34edc4ae13..8dd92b2be967 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -706,39 +706,49 @@ static inline bool cpusets_are_exclusive(struct cpuset *cs1, struct cpuset *cs2)
 }
 
 /**
- * cpus_excl_conflict - Check if two cpusets have exclusive CPU conflicts
- * @trial:	the trial cpuset to be checked
- * @sibling:	a sibling cpuset to be checked against
- * @xcpus_changed: set if exclusive_cpus has been set
+ * siblings_excl_conflict - Check a cpuset change for sibling conflicts
+ * @cur:	Cpuset being updated, which must have a parent
+ * @trial:	Copy of @cur with the proposed changes
  *
- * Returns: true if CPU exclusivity conflict exists, false otherwise
+ * On v2, siblings' explicit exclusive CPU masks must be disjoint. A change
+ * to the exclusive mask must also leave at least one allowed CPU for each
+ * sibling with a nonempty allowed CPU mask.
  *
- * Conflict detection rules:
- *  o cgroup v1
- *    See cpuset1_cpus_excl_conflict()
- *  o cgroup v2
- *    - The exclusive_cpus values cannot overlap.
- *    - New exclusive_cpus cannot be a superset of a sibling's cpus_allowed.
+ * Context: Caller holds cpuset_mutex and rcu_read_lock().
+ * Return: %true if @trial conflicts with an online sibling, %false otherwise.
  */
-static inline bool cpus_excl_conflict(struct cpuset *trial, struct cpuset *sibling,
-				      bool xcpus_changed)
+static bool siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial)
 {
+	struct cgroup_subsys_state *css;
+	struct cpuset *sibling;
+	bool xcpus_changed;
+
 	if (!cpuset_v2())
-		return cpuset1_cpus_excl_conflict(trial, sibling);
+		return cpuset1_siblings_excl_conflict(cur, trial);
 
-	/* The cpus_allowed of a sibling cpuset cannot be a subset of the new exclusive_cpus */
-	if (xcpus_changed && !cpumask_empty(sibling->cpus_allowed) &&
-	    cpumask_subset(sibling->cpus_allowed, trial->exclusive_cpus))
-		return true;
+	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
 
-	/* Exclusive_cpus cannot intersect */
-	return cpumask_intersects(trial->exclusive_cpus, sibling->exclusive_cpus);
-}
+	/*
+	 * On v2 an unchanged, empty exclusive CPU mask cannot conflict with
+	 * a sibling's CPU masks. Only the top cpuset is memory-exclusive.
+	 */
+	if (cs_is_member(cur) && !xcpus_changed &&
+	    cpumask_empty(trial->exclusive_cpus))
+		return false;
+
+	cpuset_for_each_child(sibling, css, parent_cs(cur)) {
+		if (sibling == cur)
+			continue;
+
+		/* New exclusive CPUs must leave siblings with allowed CPUs. */
+		if (xcpus_changed && !cpumask_empty(sibling->cpus_allowed) &&
+		    cpumask_subset(sibling->cpus_allowed, trial->exclusive_cpus))
+			return true;
+
+		if (cpumask_intersects(trial->exclusive_cpus, sibling->exclusive_cpus))
+			return true;
+	}
 
-static inline bool mems_excl_conflict(struct cpuset *cs1, struct cpuset *cs2)
-{
-	if ((is_mem_exclusive(cs1) || is_mem_exclusive(cs2)))
-		return nodes_intersects(cs1->mems_allowed, cs2->mems_allowed);
 	return false;
 }
 
@@ -764,9 +774,6 @@ static inline bool mems_excl_conflict(struct cpuset *cs1, struct cpuset *cs2)
 
 int validate_change(struct cpuset *cur, struct cpuset *trial)
 {
-	struct cgroup_subsys_state *css;
-	struct cpuset *c, *par;
-	bool xcpus_changed;
 	int ret = 0;
 
 	rcu_read_lock();
@@ -780,8 +787,6 @@ int validate_change(struct cpuset *cur, struct cpuset *trial)
 	if (cur == &top_cpuset)
 		goto out;
 
-	par = parent_cs(cur);
-
 	/*
 	 * We can't shrink if we won't have enough room for SCHED_DEADLINE
 	 * tasks. This check is not done when scheduling is disabled as the
@@ -805,32 +810,7 @@ int validate_change(struct cpuset *cur, struct cpuset *trial)
 	    !cpuset_cpumask_can_shrink(cur->effective_cpus, user_xcpus(trial)))
 		goto out;
 
-	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
-
-	/*
-	 * On v2 an unchanged, empty exclusive CPU mask cannot conflict with
-	 * a sibling's CPU masks. Only the top cpuset is memory-exclusive.
-	 */
-	if (cpuset_v2() && cs_is_member(cur) && !xcpus_changed &&
-	    cpumask_empty(trial->exclusive_cpus))
-		goto valid;
-
-	/*
-	 * If either I or some sibling (!= me) is exclusive, we can't
-	 * overlap. exclusive_cpus cannot overlap with each other if set.
-	 */
-	ret = -EINVAL;
-	cpuset_for_each_child(c, css, par) {
-		if (c == cur)
-			continue;
-		if (cpus_excl_conflict(trial, c, xcpus_changed))
-			goto out;
-		if (mems_excl_conflict(trial, c))
-			goto out;
-	}
-
-valid:
-	ret = 0;
+	ret = siblings_excl_conflict(cur, trial) ? -EINVAL : 0;
 out:
 	rcu_read_unlock();
 	return ret;
-- 
2.20.1
