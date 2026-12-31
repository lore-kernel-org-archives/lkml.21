Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681109;
	b=iqRewSCzdGGdZoourwULA9uh9pzwvUtAoBW5xVDeBvl+NEbku2Ldkn4XetFjfAKZ7hIm
	 JuoM+c1ETQlymRa0yc841HNyTnky8OgDYjQCvgs7nhnIWSb+ScQ5QwyP/Zb8j3k0PO4I5
	 5af03jB7H6ZexILa7QB6S28KhfB2jLOLcen7dlQO2p7O5vczeO48Y5iGmwuFtBIAfp9rk
	 DdTXnzqUuzsHcegDISsQwSzbpMs9YjeS+hmb4ctoPlvcDrBVA8wRpmYJLzbwuXMtO3Sp4
	 WsxkydU4IxwNEfvbDoXIvT8yGWu48gupUytiNeFOmMaeMwnwZBd4xxGoVSu1VLX+Vbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681109;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:In-Reply-To:
	 References:Subject;
	bh=118AF7fwSsd6wO49GNsna0QiSp+9h8Fw76l1bnOX2jE=;
	b=G5bgSPkxB/ug6syGXKOJvxBCua3BH8srHb3JiJGI81BMYaMtK+uB1f6fKWSPjht3EQet
	 IIkORa7u+If0qFzoPaJ6nfjdqEay+wfLUsTPdfpr1c7+BJ6Ga3w4PEo2qaRSS4OT+IFg9
	 4HSEQxx/gp6aXi8FSHjI9wA0DZCgIMMLQ2uPvHTt6/vT7OGGEvIfcZc5sqHD4SoOsmvrY
	 cojw6cLn3EktPSG8DPZF84Ck6OUqMXIXN6it08GFAezu0mJ4sZ4gkIJg4+3J+VxMpHNfR
	 lC/ZW7Jro/WeE/oPagTy33KiVEIlYQQU4d2EQL/gMZR/ISLdN0LtZ54JNLykmWX1LaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0eU8d2Z+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0E2606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0eU8d2Z+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9391F000E4;
	Thu, 31 Dec 2026 01:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681109;
	bh=118AF7fwSsd6wO49GNsna0QiSp+9h8Fw76l1bnOX2jE=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=0eU8d2Z+OuPKOf6ztqyjuDuEXCIEfnoXkuysXcphaCjEtcQQbZ1MbunSCpjR7lXwm
	 yvuUXYR3kjVOoig5Ut6lmzXYsjZ7pAhT8I5A/ZWtk/DJSXoqsLZHf5XF4ms5aWdUak
	 rmI2kfPOGUilSNzHplWq0R8Lcs0wLx6lIPBZRd5c=
Date: Wed, 30 Dec 2026 17:38:28 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, Roman Gushchin <roman@kernel.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.3@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 3/4] memcg: do not skip draining completely on contention
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

From: Michal Hocko <mhocko@suse.com>

since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
code") drain_all_stock bails out if there is other caller trying to do
the same. try_charge_memcg and other callers will not try to drain more
than once. If the initial run bailed early while contending caller
ran under an unrelated hierarchy we end up reclaiming or even OOMing
while there are pcp cached charges still lingering.

Fix this by returing early returin from drain_all_stock so that callers
can decide to retry later on.

Link: https://patch.msgid.link/20261230095927.237372-3-mhocko@kernel.org
Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 mm/memcontrol-v1.c |    3 +--
 mm/memcontrol-v1.h |    2 +-
 mm/memcontrol.c    |   16 ++++++++--------
 3 files changed, 10 insertions(+), 11 deletions(-)

--- a/mm/memcontrol.c~memcg-do-not-skip-draining-completely-on-contention
+++ a/mm/memcontrol.c
@@ -2413,14 +2413,15 @@ static bool schedule_drain_work(int cpu,
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
+ * Returns false if bailed out due to contention.
  */
-void drain_all_stock(struct mem_cgroup *root_memcg)
+bool drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
 	if (!mutex_trylock(&percpu_charge_mutex))
-		return;
+		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2457,6 +2458,8 @@ void drain_all_stock(struct mem_cgroup *
 	}
 	migrate_enable();
 	mutex_unlock(&percpu_charge_mutex);
+
+	return true;
 }
 
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
@@ -2911,8 +2914,7 @@ retry:
 	if (mem_cgroup_margin(mem_over_limit) >= nr_pages)
 		goto retry;
 
-	if (!drained) {
-		drain_all_stock(mem_over_limit);
+	if (!drained && drain_all_stock(mem_over_limit)) {
 		drained = true;
 		goto retry;
 	}
@@ -5061,8 +5063,7 @@ static ssize_t memory_high_write(struct
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
@@ -5119,8 +5120,7 @@ static ssize_t memory_max_write(struct k
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
--- a/mm/memcontrol-v1.c~memcg-do-not-skip-draining-completely-on-contention
+++ a/mm/memcontrol-v1.c
@@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
--- a/mm/memcontrol-v1.h~memcg-do-not-skip-draining-completely-on-contention
+++ a/mm/memcontrol-v1.h
@@ -18,7 +18,7 @@
 	     iter != NULL;				\
 	     iter = mem_cgroup_iter(root, iter, NULL))
 
-void drain_all_stock(struct mem_cgroup *root_memcg);
+bool drain_all_stock(struct mem_cgroup *root_memcg);
 
 int memory_stat_show(struct seq_file *m, void *v);
 
_
