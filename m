Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950542;
	b=MIkhcGT/csR9SCPmbm6eFHzeMcar33TawW0VvuaRQrdG/W9yK3z2Cpkde7BJcacnawEG
	 JlWqNgq5E6GphrEg17EMapbZ4gwwr3dpNvjaNnl4G4XdGGqIfln0f7KDIYbDnOQW6+EKv
	 9IBU6TnIMoA778RshhwhY5m73ZsPwzAv599wrFgb2evi29ygDWAEex+bYRvNnKWQ/TEje
	 bddVAV4wn4C4RuGfT1TOwI+m/wpNYieUbtV0M3XHPlP6iw9bF281bol4KYKDTOtNqFVlS
	 jkSvHoyy6h2zkoK1GDkAfwg3KZS2QHKrQll063Yy8MeHHwXozUzqOoH7pmVOHCWE+tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950542;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nMcIpgy1+q8zcmLmvmWq1d8IvvhCwf74XDFiChU46B8=;
	b=qPl+q+u0UHunzpCItQ3tAE57eS+navJUjfp4y3aK5QG+svStWcsqMi00ycyWb1A0Rq+R
	 0XqwnVcBpNRclPXsV1Fq9ZuX4xzu3FuNgeqTlhKmjzxwSiV5e+ZhAyGc6adU1oKDWlZwJ
	 X2JtUiFtRFwSOl39Qoifsqr4XokNRMJC9cILcizTFVZ22ANBJ+uxPEZS7yTDBvjaFErju
	 KD3maJ/nVw8e++YfrFKwwRnmAjqRoDFzGyfjbZeXWePa1ClQuRPQSZx+FRQrk3LhLjWQZ
	 rShTSz7jCeg/LifMozRu9ijpOMhR3GPYL267J3fG8Zie5dX0XVPa0qv/5F7SNPBJaDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=S2ETu58l;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83967606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83967606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=S2ETu58l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nMcIpgy1+q8zcmLmvmWq1d8IvvhCwf74XDFiChU46B8=;
  b=S2ETu58lLVntydkDrlHS2S1T7E8GhN3GwyeAUN/W004TXAv90K2FMkqV
   Dw4HyZXSzEreB8BMAuXiLzzhMwL16QUV5J6PlxU8YHyB6SBnKyYjTJbuM
   hIxgg4igng/Spyf3zskTlmRm5CwLQCjWyxZM5MaPm5AHzGX66rhHWdiTr
   A=;
X-CSE-ConnectionGUID: 8BT3MpP+Q3m2P/Tfko3dIQ==
X-CSE-MsgGUID: JftfHALfSSS1LRO5QRzdjw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="166330382"
Received: from nr-lil-536.grid5000.fr (HELO gros-99.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:42:20 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Tejun Heo <tj@kernel.org>,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] workqueue: Restore worker affinity to wq_unbound_cpumask
Date: Tue, 22 Dec 2026 15:38:59 +0100
Message-Id: <20261222143857.389204-2-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222143857.389204-1-keisuke.nishimura@inria.fr>
References: <20261222143857.389204-1-keisuke.nishimura@inria.fr>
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

When no CPU in wq_unbound_cpumask is active, unbind_worker() currently
falls back to cpu_possible_mask for workers in disassociated pools and
detached rescuers.  When a CPU in wq_unbound_cpumask comes back online,
neither rebind_workers() nor restore_unbound_workers_cpumask() restores
the affinity of workers in other disassociated pools or detached
rescuers.  As a result, they may continue to run outside
wq_unbound_cpumask.

Restore their affinity when the first CPU in wq_unbound_cpumask comes
back online.

To prevent a race condition with the restore, also check wq_online_cpumask
instead of cpu_active_mask when falling back.  With cpu_active_mask, a
worker could fall back again right after the restore as follows:

  CPU0 (going online)             CPU1
  workqueue_online_cpu()
    /* restore affinity */
                                   rescuer_thread()
                                     worker_detach_from_pool()
                                       unbind_worker()
                                         /* CPU0 not active: fall back */
  sched_cpu_activate()

wq_online_cpumask is updated together with the restore, so this cannot
happen.  It also prevents unbind_worker() from falling back when CPU
offlining is rolled back before workqueue_offline_cpu(), in which case
workqueue_online_cpu() is not called to restore the affinity.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 46a4d679ef88 ("workqueue: Avoid a false warning in unbind_workers()")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/workqueue.c | 57 ++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 50 insertions(+), 7 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index eda54f304811..01e412ad4cff 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -492,7 +492,7 @@ static struct rcuwait manager_wait = __RCUWAIT_INITIALIZER(manager_wait);
 static LIST_HEAD(workqueues);		/* PR: list of all workqueues */
 static bool workqueue_freezing;		/* PL: have wqs started freezing? */
 
-/* PL: mirror the cpu_online_mask excluding the CPU in the midst of hotplugging */
+/* PL&A: mirror the cpu_online_mask excluding the CPU in the midst of hotplugging */
 static cpumask_var_t wq_online_cpumask;
 
 /* PL&A: allowable cpus for unbound wqs and work items */
@@ -2931,7 +2931,7 @@ static void unbind_worker(struct worker *worker)
 	lockdep_assert_held(&wq_pool_attach_mutex);
 
 	kthread_set_per_cpu(worker->task, -1);
-	if (cpumask_intersects(wq_unbound_cpumask, cpu_active_mask))
+	if (cpumask_intersects(wq_unbound_cpumask, wq_online_cpumask))
 		WARN_ON_ONCE(set_cpus_allowed_ptr(worker->task, wq_unbound_cpumask) < 0);
 	else
 		WARN_ON_ONCE(set_cpus_allowed_ptr(worker->task, cpu_possible_mask) < 0);
@@ -6094,7 +6094,7 @@ static int init_rescuer(struct workqueue_struct *wq)
 	wq->rescuer = rescuer;
 
 	/* initial cpumask is consistent with the detached rescuer and unbind_worker() */
-	if (cpumask_intersects(wq_unbound_cpumask, cpu_active_mask))
+	if (cpumask_intersects(wq_unbound_cpumask, wq_online_cpumask))
 		kthread_bind_mask(rescuer->task, wq_unbound_cpumask);
 	else
 		kthread_bind_mask(rescuer->task, cpu_possible_mask);
@@ -7260,6 +7260,45 @@ int workqueue_prepare_cpu(unsigned int cpu)
 	return 0;
 }
 
+/**
+ * restore_unbound_fallback - restore affinity after unbind_worker() fallback
+ * @cpu: CPU coming online, not yet set in wq_online_cpumask
+ *
+ * When the first CPU in wq_unbound_cpumask comes online, restrict workers
+ * in disassociated pools and detached rescuers from cpu_possible_mask
+ * back to wq_unbound_cpumask.
+ */
+static void restore_unbound_fallback(int cpu)
+{
+	struct workqueue_struct *wq;
+	struct worker_pool *pool;
+	struct worker *worker;
+	int tcpu;
+
+	lockdep_assert_held(&wq_pool_mutex);
+	lockdep_assert_held(&wq_pool_attach_mutex);
+
+	if (!cpumask_test_cpu(cpu, wq_unbound_cpumask) ||
+	    cpumask_intersects(wq_unbound_cpumask, wq_online_cpumask))
+		return;
+
+	list_for_each_entry(wq, &workqueues, list) {
+		if (wq->rescuer && !wq->rescuer->pool)
+			WARN_ON_ONCE(set_cpus_allowed_ptr(wq->rescuer->task,
+							  wq_unbound_cpumask) < 0);
+	}
+
+	for_each_possible_cpu(tcpu) {
+		for_each_cpu_worker_pool(pool, tcpu) {
+			if (!(pool->flags & POOL_DISASSOCIATED))
+				continue;
+			for_each_pool_worker(worker, pool)
+				WARN_ON_ONCE(set_cpus_allowed_ptr(worker->task,
+								  wq_unbound_cpumask) < 0);
+		}
+	}
+}
+
 int workqueue_online_cpu(unsigned int cpu)
 {
 	struct worker_pool *pool;
@@ -7268,14 +7307,15 @@ int workqueue_online_cpu(unsigned int cpu)
 
 	mutex_lock(&wq_pool_mutex);
 
-	cpumask_set_cpu(cpu, wq_online_cpumask);
-
 	scoped_guard(mutex, &wq_pool_attach_mutex) {
 		for_each_cpu_worker_pool(pool, cpu)
 			rebind_workers(pool);
 
 		hash_for_each(unbound_pool_hash, bkt, pool, hash_node)
 			restore_unbound_workers_cpumask(pool, cpu);
+
+		restore_unbound_fallback(cpu);
+		cpumask_set_cpu(cpu, wq_online_cpumask);
 	}
 
 	/*
@@ -7316,13 +7356,16 @@ int workqueue_offline_cpu(unsigned int cpu)
 	if (WARN_ON(cpu != smp_processor_id()))
 		return -1;
 
+	scoped_guard(mutex, &wq_pool_mutex) {
+		scoped_guard(mutex, &wq_pool_attach_mutex)
+			cpumask_clear_cpu(cpu, wq_online_cpumask);
+	}
+
 	unbind_workers(cpu);
 
 	/* update pod affinity of unbound workqueues */
 	mutex_lock(&wq_pool_mutex);
 
-	cpumask_clear_cpu(cpu, wq_online_cpumask);
-
 	list_for_each_entry(wq, &workqueues, list) {
 		struct workqueue_attrs *attrs = wq->attrs;
 
-- 
2.34.1

