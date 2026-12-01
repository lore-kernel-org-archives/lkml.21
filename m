Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141940;
	b=ddFpyO9EY6P0MFplHZPlPILhc1JhXB5i4jYGmLDWrL1fCT4FqvckgqYaj6hYXC2jeAkW
	 8Em4btTSWU4w1+sNSs4gNyIz83PSLLUz3gLofdlKPOf+Z/6qNZdxxvtW4kyIUrtFq2huZ
	 wKg8Z2ZM8z1nh4DdYxwq++tbzuMNsakrIJfQALF4yJKED3U78GdQZrqOH60U8TRb3rm6P
	 K4Mi7xcKqf2r0GuGb0774OGhBK7lkAO0ZThX/SCLM3j7ERE8rFadzB1hyY/v50+OsWSnq
	 b+mr1CeNvax2pLfTtMbRMkjux6Dm57BSyB1K40O9hMe6bz0QysSuU958ZD/4+EUGJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xs8Odd2GWQhG+/05n4YETK3tNWFA1frootXN97emIbE=;
	b=SLvdiZ8dhaOSXSLl8H5YpYXBmTS2T5QsxnKDXqEA/nuZstT/5089PJP28/Jfq4RlWP15
	 v+ZDri/CVrVF9j7eVtAbeYchfQa3berELuBzg3yLLYSLICzcTSt3MkiVIbkDWf2I1RCnK
	 OMRJvXMBtCVUtIGCMqK6zn0F52THcb8L5qoQQZn9Lgx0+QdnurSj6v5E4KsNV0sd5hAP3
	 sV2JqdgJpixGizTyaQ4XMNqhhrZ+gvI+qto8zAjNn6utWuU2U2N9+8N8N1wlFBSPR+W20
	 ribuKB3gj7yAVwBXrwPjeuFdHw8zm1jMYECAC0FoilWz9Qu6P/saDmpZTsh7GcpRMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0A26Rs;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18471606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18471606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0A26Rs
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so780966eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141939; x=1796746739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xs8Odd2GWQhG+/05n4YETK3tNWFA1frootXN97emIbE=;
        b=vI0A26RsYiiC2W/OajrnXTA9WJZJzzjBGiiooVpahPe94ahOe15y2MM7vLXnx5BwwV
         pxFQMFCdJTj23tGXqbm6njWqT+zqsuEvntEfPIk+b+yick5a/J7tgi29RmdRP5qaVIGE
         TihUi+wYe0fojUx99eOsrUku65E7w95A7MBn82ppipAmHWf+F7H2oUjE5zw1/1ucTKk+
         LksSNq8YufPfOeMLk04hui3mphilBcSRC+KCsdelK0jKPBEmzSpZmHhhxxKltxpWoj0N
         su4UYBM4F5QU5e/l2XGKFicsPRCCOqOk93GHbTPw+9J2DL70Rnma8o1vP6Y84Nby6sjv
         QXgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141939; x=1796746739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xs8Odd2GWQhG+/05n4YETK3tNWFA1frootXN97emIbE=;
        b=Xw+uXXzFgpCd4ge7lbGvXQr8DBR98wzbrZertamcnaKQxkDwKSK+usipgVLg4Ha164
         sr/hn4FPx883OpBuGJ3JVLH1gQNwSBWw+O165YmvOF9FINmwKx3A9zQnFTCiXWLwY6jI
         V3Wac+QueFK0ZvHaQ4VpekdNL2yN6ZpOWr/z5WU1vXwHc9D/BujjZSIWAP9ARCOg8C/z
         HYr3AdfvNM8DGNf0fDH23+lpvJZxOevbKXhEMyATcZpL+8KXEUBPQYYlJaJqJ95xYc87
         7Rl1JPJ+qaevtvpMplF5gUO81+0qIDP0rcu1rJYfd2+FHgoG4XqsU5do1c3gfYGIF2Yg
         iHZA==
X-Forwarded-Encrypted: i=1; AL+hErHajB/AETMQ5trTm318WH0HpGzjdkOhDG7wK3NzZAV2O8r/W29rujcZ0N7JAR7OwqcFlaGfI3+seBT7hcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gNsr8ypBNLO2/5jcITusizzY3njmbsQZKPs6OWAvPJltXWD2l
	c04NrJGxU9cUkjlAyM97A1bGppib5i0jpgA/318C0O6lRcTzPgiYB2aq
X-Gm-Gg: AZFdTZcXtQ5fmBVPpfUMMiUXbp/t1rhd4wd9sogw1QcZHAN6nJOpO7KzSTpQVoAutn1
	rAAq6eEEv2Nmwo0LzAuLyOCp002s6gdmEB6Cgl547SO8KJM6mQEivCNalRAXaHCf/+EwOBXZ07e
	hx0YrQPxVOsVwm++k2/IYmi/RJn78Asl5RQk3NYom8485UWSCfV2x5HD0+aWOheKpzMIR7tDa4U
	k4ptYXb6Oxl7V7hOHz1beC+/ma0nun9XCO5mRPIciYpLvPw+Dyys6xcldHWLA25tDAJfSjRJQg4
	rL7h1BsnDGQUnks4z5eUl13iOqNWvhtLcXQi3cf26QFD3jSTuxAo/DJTWLrLk3cPeCBUT0NSCIh
	VaaqGTt4F9eMoLMSQizCBzE8ZmazOaPDLek8oJ8M7VWDsQ4pIQQrSDTGqFcLm3Feg2EH7byodVq
	OhpytoBz30wDf9t+wXENFCSn3dDzgkg/OLxyHr9qaDoQWjwZ8Z4WCOxvr9eF4SU2ZmfIj9NeMNo
	RFI7tW8x2FFaxXtXAmQZCRCvMRF/Zn0M9fgwdnYb9fEKhFLLHHgYmW9MtsHerBVijAuItu3Kdzg
	bcfZapKsCHLBuN3cJ0q75Pyk798pbfcm1NrTDkBThx3UnYVgTZP4/XnlRqdwquh1pRTrrrgUJ7W
	0yGj/Nps=
X-Received: by 2002:a05:693c:805a:b0:376:a6d7:8f51 with SMTP id 5a478bee46e88-3856e63bbe9mr40641166eec.12.1796141938745;
        Tue, 01 Dec 2026 08:18:58 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:57 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
Date: Wed,  2 Dec 2026 00:18:01 +0800
Message-ID: <20261201161815.1637481-4-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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
finish in the caller. If the cookie is already complete after taking
the locks, return. When starting a GP, scan each retired rank once
and use normal GP completion. The fastpath preserves the guarantee
that a cookie obtained before synchronize_srcu_expedited() polls
complete after it returns.

Disable preemption before taking either mutex. On a scan miss, queue
irq_work before unlocking because the fallback callback may need a
later GP.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 113 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 112 insertions(+), 1 deletion(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 16b1a6b677e1..d7773825e814 100644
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
@@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 EXPORT_SYMBOL_GPL(call_srcu);
 
 /*
- * Helper function for synchronize_srcu() and synchronize_srcu_expedited().
+ * Try one reader-free GP without waiting for mutexes or readers.
+ * Take both mutexes before GP start to exclude an older callback tail.
+ * Disable preemption across both mutexes to keep the GP moving.
  */
+static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
+{
+	unsigned long cookie, flags;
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
+	/*
+	 * Hand off this GP before unlocking. The caller's callback
+	 * may need another GP.
+	 */
+	irq_work_queue(&sup->irq_work);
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
@@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 	}
 	might_sleep();
 	check_init_srcu_struct(ssp, false);
+
+	if (!do_norm && srcu_expedited_fastpath(ssp))
+		return;
+
 	init_completion(&rcu.completion);
 	init_rcu_head_on_stack(&rcu.head);
 	__call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
-- 
2.43.0

