Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997426;
	b=5gdOqut9ybJ96tcsy+mZ4RuQPie/ptL9GOXwr60msK72n4xm25i2RahGjEd/n1cvE9p8
	 AORWfJWYWg+LtlcUoPwoyKNmcRiAk3o4EQfXTuafZFotq4txEisVcAjFwbE9gqgPPm9C9
	 lG+QCCg0LfFCpBkFS3DzirQ/eS7Z2aJxlnLK++N0xCB54dZYoJl0gF2R2lQyr09Aedeu5
	 XpEGsvjYw4LemzzkdiNMw2eEkDmp4WphjOSyITr5Snn6BhsdSb6mP0jUpY2tHU16ddsyk
	 43nTPkqUevDAeDCPkLZen6kbPMqptyZyNGHJJgv6N84l3lGVKBBX+kgYzo2HSf8MjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3BPObJYx0ikCeACjb1RvUJgay0AclVtYba16HS6KPIg=;
	b=tkXkXa0/3YiJJwiCqja1JMFgHpfRz+GJYtZQXmdLiU5nCNwoyeeVfuDy5NjsmIomj7I4
	 5oLuze1OuZUM0CLll8TfYku3OxvXs90RAhNyW11ENXofH4TkyHiUjnUhjcwi+7ZyH8k8q
	 3cwMMQ42HtfZjYmabNd4nV+8VbnGsYsWeMAmXzbH4HnPc6mm+gDkU6bnxOvME3KN7BVWp
	 RTUeZV/R5YF+FuFsjJM0L2YL3shkCwa/i+97Vc/uKirY+HE4FhN8wk7WRx9Wt7MH5ex4n
	 Drl5GDiswzO0H45O+M1IcG8bfg99ahmvdHniPzAzp3uriBTbcLOsCJEqLC2Q0fJbkrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ify7Swns;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE98A606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE98A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ify7Swns
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so1989336eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997425; x=1797602225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3BPObJYx0ikCeACjb1RvUJgay0AclVtYba16HS6KPIg=;
        b=Ify7Swnsyhs1n7dS5J0TxiLNQEPSiHZoOdn3ZEqqC62ZsJtWZJj+LHAqeP6WCfsnr+
         yb2IwDdkjAJ+AIelCePq6C5WjO7paqzCr6y2GF4/yWk81vIzwuyRsuj+hTkko7rM/2vg
         nlJVAmWiHoV+mJUJcjMlTEpUQpm1rxLscUZDn4XIkwnYn2OXxtaIBQwFGb0MuXDk2A9X
         hG32YIq/tKvCOpilvcTV0rBqwlXC/cUMKgriBNIe0/CQ2f9aS0AAxRZKtHqR30tv1F4D
         bgJwl7xoH47eGbRVWISq8XhQfCxZ23LScbhEtr39rnyYKEsxMnrddBfUtqyaKTkIDAbE
         P7eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997425; x=1797602225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3BPObJYx0ikCeACjb1RvUJgay0AclVtYba16HS6KPIg=;
        b=2WoQUeok+dPppY9jkAcD28MolYmt20NOOqIzvbbtCDw+7PbCjm/YA9PgpykfjZrDf1
         XlGPhf5lamZZ2NbOXXa3V0IEbUUjH1LAnlmvwuEoKvTtM2AgDfFPOKnWqDRPmZAcbD6F
         g81imtiBoNHgokROz/jxbqa0Z+oOK+RcYsECubmgStZFFyGVjKcpSWByBAM3/lzmNiR9
         Xa4vWoJsKed/nIpGq4xxQ08r/4LPAxww/dugqUpr1YxIpx7HgB9MnZgO8iFlAWze0H7a
         B3f0qAaep0rF+CiyrdRI41RpxSv0BD/TN1ZufbDZzQUiN+VJIHKhei3We9ZyXjURQcJo
         CTiA==
X-Forwarded-Encrypted: i=1; AL+hErG2eHsn4k+qzLfI5Tf4p5MrdbTGDDnbiLPIkZOKDTK+1k3PwieG6Q+IZw7S/5owYUOHoM/BOAIfGMol7Bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcZTFFa6kXI3pZBIeOIu53+qC5mWDMVJIN6NxSHfKw+BP+HWtC
	m/pDmjSKJBWMqdkcqT5/lxPmWEMikMDZZl98l1BxIrdeo8H1Z012IcFp
X-Gm-Gg: AZFdTZdEsTuQPGgdYpq0MDV2K9xgGPVDvUNPsnbNAqGaGqNvSVyEPwM6fae8nSC4xPx
	X6JpVv54kabw/jTiXuimpklc94hk+ZQ/X3Is/U5b95YQ110RKcjitzDmE60HWXUqHOvVL1z40kR
	B8mQILwboxGyvVBbvUZJrtpu2j7SMHblyqKRVwv0xrzS50GQFuxHyLPP0x/6xmL6343Sk5Ce1Up
	MSpjl7PC3Jf18m+TWOTSa9Y6/WYHfveIG/jKpsSHcyR94DtiybvlGk4F3IH+QU/AWbIgIcC0RjJ
	9GF+Gjtt0sdzEVaFAYo8JTtlMu0Lpc4+/Hz4zCa6sIxriRslB7dNlrTeNguVpleg6upbPB1YnQR
	1vM8YtY3MlkEN0FkcBrVoWCwdIRgKaUC5dzeASugo6ukcJMha/6UgbpvBHpVI8GbOTsvLbLISaE
	ZvSVyOcQE5uKY0+K1y7I36GxZht8qn4METz4rliWYomVmk/HcQjyV48WADbpBZgh0ft8/JFmyZ5
	ZC/BGW/uYiBiGYW7DN8KFKz+7+SMxteMCdn3K3m7uW8EzY1BWyOBpghsE0/AmhtR4sqtW5BgHXT
	x/DTCmQSqvzOYzaWi9TnbmXAQWhkGE5BUFGznVwVp33SUfnE5Iwt4RS43kdIE05Pa2YQRj6jVIW
	CD4XpSvYxLLmICew2i5Na+BMsSFY+aQWk6BwSQ2nfoHGTFCKdJvore779Kn+SjgFC
X-Received: by 2002:a05:7300:72d1:b0:385:b8f4:756a with SMTP id 5a478bee46e88-389e35bbdaemr2690774eec.12.1796997424621;
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
Date: Fri, 11 Dec 2026 21:56:16 +0800
Message-ID: <20261211135630.1294602-4-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Avoid the completion callback round trip for expedited GPs that can
finish in the caller. Disable preemption before trying either mutex.
If the cookie is already complete after taking the locks, return.
Otherwise start the GP, scan each retired rank once and use normal GP
completion. A cookie taken before synchronize_srcu_expedited() must
poll complete when the call returns.

If either scan misses, the caller has already started a GP. Register
the caller's completion under srcu_gp_mutex before handing that GP to
the worker. Drop the domain's raw spinlock before queueing the work,
while both mutexes still serialize the handoff. This avoids the
irq_work relay, which can wait for a tick on systems without a
self-IPI. The worker takes the completion under srcu_gp_mutex and
signals it after GP-end processing. The caller checks its original
cookie without queueing a callback that needs a later GP.

When the caller completes a SMALL GP, try to lock the boot CPU's
callback list. Skip queueing callback work only if the trylock
succeeds and the callback count is zero.

Suggested-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - On a scan miss, queue the GP worker directly and wait for the
    original GP.
  - After a caller-completed SMALL GP, skip callback work only if
    the caller gets the boot CPU's callback lock and finds the list empty

 include/linux/srcutree.h |   1 +
 kernel/rcu/srcutree.c    | 156 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 151 insertions(+), 6 deletions(-)

diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
index 332d228da2700..cd2cdb79ffeee 100644
--- a/include/linux/srcutree.h
+++ b/include/linux/srcutree.h
@@ -81,6 +81,7 @@ struct srcu_usage {
 	struct mutex srcu_cb_mutex;		/* Serialize CB preparation. */
 	raw_spinlock_t __private lock;		/* Protect counters and size state. */
 	struct mutex srcu_gp_mutex;		/* Serialize GP work. */
+	struct completion *srcu_gp_waiter;	/* Handoff waiter, under GP mutex. */
 	atomic_t srcu_atomic_gp_flag;		/* Serialize atomic GP work. */
 	unsigned long srcu_gp_seq;		/* Grace-period seq #. */
 	unsigned long srcu_gp_seq_needed;	/* Latest gp_seq needed. */
diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 16b1a6b677e13..ba379545023df 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struct srcu_struct *ssp, int idx, u
 	return sum;
 }
 
+/*
+ * Check the inactive rank once under srcu_gp_mutex. Retirement limits
+ * late increments for the wrap bound in srcu_readers_active_idx_check().
+ * Reject SLOWGP even without PROVE_RCU.
+ */
+static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
+{
+	int idx = !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
+	unsigned long rdm;
+	unsigned long unlocks;
+
+	lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
+	unlocks = srcu_readers_unlock_idx(ssp, idx, &rdm);
+	if (rdm & SRCU_READ_FLAVOR_SLOWGP)
+		return false;
+	smp_mb(); /* A, pairs with the readers' B and C. */
+	return srcu_readers_lock_idx(ssp, idx, false, unlocks);
+}
+
 /*
  * Return true if the number of pre-existing readers is determined to
  * be zero.
@@ -992,6 +1011,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
+	bool caller_small = ss_state == SRCU_SIZE_SMALL;
 	bool cbs;
 	bool last_lvl;
 	int cpu;
@@ -1030,8 +1050,15 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 	if (ss_state < 0)
 		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
-		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
-					cbdelay);
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		cbs = true;
+		/* Order the empty check after GP completion and against enqueue. */
+		if (caller_small && raw_spin_trylock_irqsave_rcu_node(sdp, flags)) {
+			cbs = rcu_segcblist_n_cbs(&sdp->srcu_cblist) != 0;
+			raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
+		}
+		if (cbs)
+			srcu_schedule_cbs_sdp(sdp, cbdelay);
 	} else if (!is_atomic) {
 		idx = rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
 		srcu_for_each_node_breadth_first(ssp, snp) {
@@ -1098,10 +1125,21 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 
 static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	struct completion *waiter = NULL;
+	struct srcu_usage *sup = ssp->srcu_sup;
+
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		/* Prevent more than one additional grace period. */
+		mutex_lock(&sup->srcu_cb_mutex);
+		/* Detach the waiter before dropping srcu_gp_mutex. */
+		waiter = sup->srcu_gp_waiter;
+		if (waiter)
+			sup->srcu_gp_waiter = NULL;
+	}
 	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
+	if (waiter)
+		complete(waiter);
 }
 
 /*
@@ -1693,8 +1731,110 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 EXPORT_SYMBOL_GPL(call_srcu);
 
 /*
- * Helper function for synchronize_srcu() and synchronize_srcu_expedited().
+ * Try to complete a reader-free GP in the caller. On a scan miss,
+ * hand the started GP to the worker and wait for its completion.
+ * Take both mutexes before GP start to exclude an older callback tail.
+ * Disable preemption across both mutexes to keep the GP moving.
  */
+static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *completion)
+{
+	unsigned long cookie, delay, flags;
+	int cpu;
+	int ss_state;
+	struct srcu_usage *sup = ssp->srcu_sup;
+
+	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
+	    (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
+		return false;
+
+	/* Pending callbacks are a hint to use the worker. */
+	for_each_possible_cpu(cpu)
+		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+			return false;
+
+	/* Reader hint. Ordered scans follow GP start. */
+	if (srcu_readers_active(ssp))
+		return false;
+	cookie = get_state_synchronize_srcu(ssp);
+
+	preempt_disable();
+	if (!mutex_trylock(&sup->srcu_gp_mutex))
+		goto out_preempt;
+	if (!mutex_trylock(&sup->srcu_cb_mutex))
+		goto out_gp;
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	if (poll_state_synchronize_srcu(ssp, cookie)) {
+		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+		mutex_unlock(&sup->srcu_cb_mutex);
+		mutex_unlock(&sup->srcu_gp_mutex);
+		preempt_enable();
+		return true;
+	}
+
+	ss_state = smp_load_acquire(&sup->srcu_size_state); /* See init_srcu_struct_nodes(). */
+	/* Keep per-CPU sequence maintenance in the normal driver. */
+	if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) != SRCU_STATE_IDLE ||
+	    ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
+	    !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
+	    (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG)) {
+		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+		goto out_cb;
+	}
+
+	smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funnel_gp_start(). */
+	WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
+	srcu_gp_start(ssp);
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+
+	/* Match the scan and flip order in srcu_advance_state(). */
+	if (!srcu_readers_inactive_check(ssp))
+		goto out_reschedule;
+
+	srcu_flip(ssp);
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
+	sup->srcu_n_exp_nodelay = 0;
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+
+	if (!srcu_readers_inactive_check(ssp))
+		goto out_reschedule;
+
+	/*
+	 * Contention can set ALLOC during a SMALL GP. Both states queue
+	 * callbacks on the boot CPU. Leave allocation to the worker.
+	 */
+	__srcu_gp_end(ssp, false, ss_state);
+	preempt_enable();
+	return poll_state_synchronize_srcu(ssp, cookie);
+
+out_reschedule:
+	/* Only the caller that started this GP can register here. */
+	init_completion(completion);
+	sup->srcu_gp_waiter = completion;
+	/*
+	 * Queue the work after dropping the domain's raw spinlock. Both
+	 * mutexes still protect the handoff. This avoids the irq_work
+	 * relay, which can wait for a tick on systems without a self-IPI.
+	 */
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	delay = srcu_get_delay(ssp);
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+	queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
+	mutex_unlock(&sup->srcu_cb_mutex);
+	mutex_unlock(&sup->srcu_gp_mutex);
+	preempt_enable();
+	wait_for_completion(completion);
+	return poll_state_synchronize_srcu(ssp, cookie);
+
+out_cb:
+	mutex_unlock(&sup->srcu_cb_mutex);
+out_gp:
+	mutex_unlock(&sup->srcu_gp_mutex);
+out_preempt:
+	preempt_enable();
+	return false;
+}
+
 static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 {
 	struct rcu_synchronize rcu;
@@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 	}
 	might_sleep();
 	check_init_srcu_struct(ssp, false);
+
+	if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
+		return;
+
 	init_completion(&rcu.completion);
 	init_rcu_head_on_stack(&rcu.head);
 	__call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
-- 
2.43.0

