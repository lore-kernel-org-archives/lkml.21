Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896691;
	b=vzkFa45p7uPRAPLm3gHXdkhTneKOyl+LqmRn9I4sDh4Xro9RykycOc0uayvLZUYHG4gZ
	 UbSmsHrBBu90ng1/0URJQ0JbqqFFG0/21d6vAjNg4gJngP8G8PajJj8YjfE26GITMoutR
	 l9XoQ+Kkg7Cdu80P1a8+ECCUQOwU/c03Cn0UmjcGEnB7Sx0jnEG4MafNKj89MKHLU0tTU
	 R2ELzKrOHGSL7iEem0NrDpOrH0oRX6tYO9slZuUZ49SsEIX+HT4EUVUxG37aHq6HnyCDo
	 aSusqzjLVtxbEyvpFK45ux2sbsOe1X2mPfrLpvBx1lFgAiJSlK3cW/hFM8A4J4cEnFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896691;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=McA3yIKdopxntAqnl/hQ8N3pvLR/5QiXxHcH+/1nAKY=;
	b=vgvid10z2I9kWxKgbDOxtEs8bKlPL5tj3jQTTw19+ySuX+6Gpovexn+nQDhu/PbzZnzN
	 I47hOn4vqvYHJ2fN9bQM2lE8fIDriz1zWYzLo3P2H2FuQ4jULpaaqrs0INymtQYJA6nFC
	 GYZ6NPEaNLogy7sKaLSAmmnSPhXheRX/7cxrRQo6WCWcoat0tfZpLlv+zjnzd5KDSD+QQ
	 Paey55rnmG4e/QBibJlR8xNzu4m02sIL0BZllW99K9uin+4FG6xC7CGcvh9JNpiyLkPYp
	 FpGlo5LvmmzDqZnFLWm4INr1wZXQHWqlRVr/cSqpfqolDfDLhwiSO1W1BeC4xW++2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=bbjN9tyf;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196B7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=bbjN9tyf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796896689; x=1828432689;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=McA3yIKdopxntAqnl/hQ8N3pvLR/5QiXxHcH+/1nAKY=;
  b=bbjN9tyfp5iEzia0utNKy5ezOtUpVxsEydHa29shcMQXJlKlfGsIfd3S
   nMCq2Jy2yapKqKi3ApI/uxbZm7ufFm0ZhrspK0xNaiSDU+2NBtNnb0yTV
   UHZ5SewwrovdqVf8wfordvoEDKNM2zHrPPh6gczaUDoTiY66ZEETkpT/a
   CdMxYkO5NJne5MmyZXgexrwoeFmp+CiPEP4lUPTnFE6flXms2RBtBhSxh
   DLsAuAjX8DfVBcAip00s3Fh7cU7rcvUoYzXFeKl2aSYQt5oFls40SdVWx
   9zMRRCNN2CDroEWh06hRClGY/6JAfVxrO22RTAzsxidzfmpemhDvWbTze
   A==;
X-CSE-ConnectionGUID: hge56cbwQYim6Hx8mbZpzw==
X-CSE-MsgGUID: DNW8apf7RCmrA0h4oamWqA==
X-IronPort-AV: E=Sophos;i="6.29,89,1794873600"; 
   d="scan'208";a="36510754"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:58:07 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:26155]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 113db15c-53b0-4bdb-9e9d-8f7420570ab2; Thu, 10 Dec 2026 09:58:06 +0000 (UTC)
X-Farcaster-Flow-ID: 113db15c-53b0-4bdb-9e9d-8f7420570ab2
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 09:58:06 +0000
Received: from dev-dsk-epetron-1c-1d4d9719.eu-west-1.amazon.com
 (10.253.109.105) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 09:58:04 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Tejun Heo <tj@kernel.org>
CC: Evangelos Petrongonas <epetron@amazon.de>, Saurabh Sengar
	<ssengar@linux.microsoft.com>, Breno Leitao <leitao@debian.org>,
	<nh-open-source@amazon.com>, Lai Jiangshan <jiangshanlai@gmail.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] workqueue: Skip repeated pwq updates within a pod on CPU hotplug
Date: Thu, 10 Dec 2026 09:57:53 +0000
Message-ID: <20261210095755.18596-1-epetron@amazon.de>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

When a CPU comes online or goes offline, workqueue_online_cpu() and
workqueue_offline_cpu() call unbound_wq_update_pwq() for every CPU of
its pod, for every unbound workqueue. All CPUs of a pod have the same
target, and their pwqs normally sit on the same pool. After the first
call, the others rebuild the same cpumask and compare it with the same
pool attrs.

Make unbound_wq_update_pwq() return true when the pwq of the CPU did
not need an update, and let the new unbound_wq_update_pod() run the
loop for both callbacks. It remembers the pool of a slot that was up
to date and skips the other slots on that pool. Pool attrs do not
change after get_unbound_pool() creates the pool, so those slots would
compare equal too. A slot on another pool, such as one that fell back
to the default pwq after an allocation failure, is updated as before.

A hotplug event now makes one call per workqueue instead of one per
CPU of the pod, unless it takes offline the last CPU of the pod that
the workqueue may use, or brings the first one back. In tests with
pods of 8 to 192 CPUs, a pass that offlined and onlined all CPUs but
one made 80% to 99% fewer calls.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
Times of the two callbacks summed over one pass, median of 8 passes
over two boots, and calls to unbound_wq_update_pwq() in one offline
and online pass.

arm64 bare metal with 192 Neoverse V3 CPUs, 191 CPUs per pass, 49
unbound workqueues:

                                    Before      After
  workqueue_online_cpu()
    cache_shard (pods of 8)        10.2 ms     8.7 ms
    cache (pods of 96)             30.5 ms    11.2 ms
    system (one pod)               59.2 ms    16.9 ms
  workqueue_offline_cpu()
    cache_shard                     7.8 ms     6.3 ms
    cache                          30.7 ms    10.6 ms
    system                         59.2 ms    16.6 ms
  calls
    cache_shard                     149744      30632
    cache                          1796928      25748
    system                         3593856      18718

x86_64 KVM guest with 96 vCPUs (48 cores, 2 threads, one L3), 95 CPUs
per pass, 34 unbound workqueues:

                                    Before      After
  workqueue_online_cpu()
    cache_shard (pods of 16)        4.7 ms     3.3 ms
    cache (one pod)                10.0 ms     4.7 ms
  workqueue_offline_cpu()
    cache_shard                     3.0 ms     1.9 ms
    cache                           8.6 ms     3.8 ms
  calls
    cache_shard                     103360      10060
    cache                           620160       6460

With the smt scope a pod is one core and the times do not change
measurably on either machine.

Both kernels are wq/for-next 59b3753f37f6 with and without this patch,
built from defconfig (NR_CPUS=128 on x86_64) plus the function graph
tracer and profiler. For each scope the CPUs go offline and online
five times under the graph tracer, the first pass not counted, and
once under the profiler for the call counts. On the arm64 machine the
scope was changed through default_affinity_scope between runs, without
a reboot.

I also ran it on arm64 in QEMU with lockdep: 16 and 64 CPUs, booted
with maxcpus=1, then all other CPUs onlined and offlined three times.

Commit edf1066ba69c ("workqueue: Skip redundant unbound updates during
CPU bringup") skips the loop in workqueue_online_cpu() before
workqueue_init_topology(). This patch covers CPUs onlined after that,
and every CPU going offline.

Related work that was not merged: Tejun's "Make unbound pwq updates
from CPU hotplug path asynchronous" [1] moves these updates into a
work item, and Lai's "Share the same PWQ for the CPUs of a pod" [2]
shares one pwq among the CPUs of a pod. This patch keeps the updates
synchronous and per CPU.

An LLM coding assistant helped with the analysis, the code and the
prose, and ran the tests described above under my direction. I reviewed
the result.

[1] https://lore.kernel.org/r/20240802211850.1211737-5-tj@kernel.org
[2] https://lore.kernel.org/r/20231227145143.2399-3-jiangshanlai@gmail.com
---
 kernel/workqueue.c | 45 ++++++++++++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 352b8c643a22..cbf6c41d0361 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -5954,8 +5954,10 @@ int apply_workqueue_attrs(struct workqueue_struct *wq,
  * may execute on any CPU. This is similar to how per-cpu workqueues behave on
  * CPU_DOWN. If a workqueue user wants strict affinity, it's the user's
  * responsibility to flush the work item from CPU_DOWN_PREPARE.
+ *
+ * Return: %true if the pwq of @cpu did not need an update.
  */
-static void unbound_wq_update_pwq(struct workqueue_struct *wq, int cpu)
+static bool unbound_wq_update_pwq(struct workqueue_struct *wq, int cpu)
 {
 	struct pool_workqueue *old_pwq = NULL, *pwq;
 	struct workqueue_attrs *target_attrs;
@@ -5963,7 +5965,7 @@ static void unbound_wq_update_pwq(struct workqueue_struct *wq, int cpu)
 	lockdep_assert_held(&wq_pool_mutex);
 
 	if (!(wq->flags & WQ_UNBOUND) || wq->attrs->ordered)
-		return;
+		return true;
 
 	/*
 	 * We don't wanna alloc/free wq_attrs for each wq for each CPU.
@@ -5978,7 +5980,7 @@ static void unbound_wq_update_pwq(struct workqueue_struct *wq, int cpu)
 	/* nothing to do if the target cpumask matches the current pwq */
 	wq_calc_pod_cpumask(target_attrs, cpu);
 	if (wqattrs_equal(target_attrs, installed_pwq(wq, cpu)->pool->attrs))
-		return;
+		return true;
 
 	/* create a new pwq */
 	pwq = alloc_unbound_pwq(wq, target_attrs);
@@ -6003,6 +6005,7 @@ static void unbound_wq_update_pwq(struct workqueue_struct *wq, int cpu)
 out_unlock:
 	mutex_unlock(&wq->mutex);
 	put_pwq_unlocked(old_pwq);
+	return false;
 }
 
 static int alloc_and_link_pwqs(struct workqueue_struct *wq)
@@ -7239,6 +7242,26 @@ static void restore_unbound_workers_cpumask(struct worker_pool *pool, int cpu)
 		WARN_ON_ONCE(set_cpus_allowed_ptr(worker->task, &cpumask) < 0);
 }
 
+/*
+ * Update the pwqs of the CPUs in @cpu's pod. Every CPU of a pod has the same
+ * target, and wq_pool_mutex keeps it stable across the loop, so a slot whose
+ * pool already matched it for another CPU of the pod is current. Unbound pool
+ * attrs do not change after the pool is created.
+ */
+static void unbound_wq_update_pod(struct workqueue_struct *wq, int cpu)
+{
+	const struct wq_pod_type *pt = wqattrs_pod_type(wq->attrs);
+	struct worker_pool *match = NULL;
+	int tcpu;
+
+	for_each_cpu(tcpu, pt->pod_cpus[pt->cpu_pod[cpu]]) {
+		struct worker_pool *pool = installed_pwq(wq, tcpu)->pool;
+
+		if (pool != match && unbound_wq_update_pwq(wq, tcpu))
+			match = pool;
+	}
+}
+
 int workqueue_prepare_cpu(unsigned int cpu)
 {
 	struct worker_pool *pool;
@@ -7280,14 +7303,8 @@ int workqueue_online_cpu(unsigned int cpu)
 
 	/* update pod affinity of unbound workqueues */
 	list_for_each_entry(wq, &workqueues, list) {
-		struct workqueue_attrs *attrs = wq->attrs;
-
 		if (wq->flags & WQ_UNBOUND) {
-			const struct wq_pod_type *pt = wqattrs_pod_type(attrs);
-			int tcpu;
-
-			for_each_cpu(tcpu, pt->pod_cpus[pt->cpu_pod[cpu]])
-				unbound_wq_update_pwq(wq, tcpu);
+			unbound_wq_update_pod(wq, cpu);
 
 			mutex_lock(&wq->mutex);
 			wq_update_node_max_active(wq, -1);
@@ -7316,14 +7333,8 @@ int workqueue_offline_cpu(unsigned int cpu)
 	cpumask_clear_cpu(cpu, wq_online_cpumask);
 
 	list_for_each_entry(wq, &workqueues, list) {
-		struct workqueue_attrs *attrs = wq->attrs;
-
 		if (wq->flags & WQ_UNBOUND) {
-			const struct wq_pod_type *pt = wqattrs_pod_type(attrs);
-			int tcpu;
-
-			for_each_cpu(tcpu, pt->pod_cpus[pt->cpu_pod[cpu]])
-				unbound_wq_update_pwq(wq, tcpu);
+			unbound_wq_update_pod(wq, cpu);
 
 			mutex_lock(&wq->mutex);
 			wq_update_node_max_active(wq, cpu);
-- 
2.53.0

