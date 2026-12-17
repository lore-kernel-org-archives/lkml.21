Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478924;
	b=g0eqXwc5kyJS8kHgezCTMWIGCapEe8i2ZfAHUWplRCGdz3GXjtQx9Im/DEAUkGE3x1+L
	 fU0kNO927L09TKKZJonms/32gqsru1/FUqwTRg4IUiqRxL+9dxoXHwrxsMmbE8pIvN9Ec
	 wlC3rhSyq3yOwtiixNMPvu0oVXLpn6rf+Pet7A9vRyFVbl/pjamWFvGjOjylV8Q6T0ItJ
	 vCYtlpnULZcyVQuYHRlS5pKCy+06aEgCF4b6bsnaNovKopP7QM6QdHK7kTyyXQSlVUWT3
	 p/dzvJILIkV/Kosh5AxWyIjT2MlVNtA/nG5cDLnhfOf6RHSXw4XFRkmH7Fk+SUQkNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=goAE38VM9+3VxLdxWJDaYS1NaUM/AETtbGOUUs0/1+I=;
	b=LgDYxuBfbZSt91+zri53/YPyED4ZcV8o8MMXhQzSd4fGOmBOEP4sepxFMKvTutlMW4Rc
	 u68omEIbLRtW/RongyHXHcK2a5Qqfm9HYlXN3w+UUHulvBS4cqVvq1zJdmpWOaymfsefC
	 VYK9/rSMo/pbiUtIq6nRSl6AKPWDYV2GgqgyiBA5im6YUIyxndEPzOmaqaDWI5qUcPLWT
	 Rx3zDcxlrivrDt0tSKOOZLncq2sxyzhpCz2plzo1wULz6p9MEvaLs8879qSAdLUKlpDBM
	 /OLm1VY4b+JdsLD+0vD7ObZ9goIO52ImTvXbHVq2DEwKVNcRlCQM3p8s6arWPMYr8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdhKfQQi;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A2A606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A2A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdhKfQQi
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so421631eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478923; x=1798083723; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=goAE38VM9+3VxLdxWJDaYS1NaUM/AETtbGOUUs0/1+I=;
        b=bdhKfQQiuk4L6aNsOwhcAjUm5V5TFJcmbaJ0yRhGLVSmtxvmX7c4pdVz1ultGSf0hA
         A3gnCLd1++LZIlMa5X2riIZi4wLg7628GOrgSArUh3H5+YMyiDRMIU9CxFT5VtLfGfv5
         M7OwLS3SP8ZTHPqnUxQFEv/TjfaEhMNrytd7FyGcFxFQF+DLb4btfadKZ+JvNpGgN+TO
         DkwlBsdzFBEF5Y01T1Qrj+bp68XcUW/H/E/LIW3OtDSs7yQJe+1YdlwhrOcGsL1a4t+E
         SdrhG5scuRrbqxx+A3/YYNLD4ed9ZCZbbYKn4FdVe39dhDMN65kO05pY+/LU+xIfmvLQ
         z4Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478923; x=1798083723;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goAE38VM9+3VxLdxWJDaYS1NaUM/AETtbGOUUs0/1+I=;
        b=A/CQ0PL85Eec7QgwsGJTsZjkn7wwi1IFw3ILwJDE7clkUTmV+bqMIPykfK5sV7KLZG
         Lp1uz4MKnKbar2qR8s380vTNaTT0jayW9TVlvDthWEFINIhpKQeB8dVMNF2dqW5hhlRx
         LKtXmyefkqzOLouYOXc4XTE+N4lIC+9nxyNjOzsl2BECo73TQruCHiKuRp1SSYlGimOa
         JgmimHQo5RT4S8jzk2ra29FEvz8m6dNz6gpuo7dzidlgj04TlULXgi3VNCr0CwsX9tpZ
         00mlRfr+fVT2ZO897ToEH3Uflsd6pPF74K18SLFNbY0m6V37k5h+/ErPevQFfJ7iWhaT
         dAfg==
X-Forwarded-Encrypted: i=1; AL+hErHP87ACJq0q229p5FpC6NiT/4uOUkuSHYl90ohkiMZqrQw4duhv5HYn+tkTKY8MIBBoTuM1vt+QLCJSiww=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7vbmTXz8XRYqb0knhC79GvO92eJiKuNpupPJGFCez7QODYtb9
	p+niRrzDbR+HSRxeUZ+xwyKvxxgQI61YbLJ3zn0fmOptmQcFqi8/uPZWrxLx0Wda7SY1xrx7dOw
	ZNhY8I+bgUGKbhWgeNQ==
X-Received: from dybcr40.prod.google.com ([2002:a05:7300:aca8:b0:386:a9a2:8031])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a725f02ccmr635897eec.20.1797478922908;
 Wed, 16 Dec 2026 19:42:02 -0800 (PST)
Date: Wed, 16 Dec 2026 19:41:59 -0800
In-Reply-To: <cover.1797477291.git.penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <751621ad76de0774f2876bf86058cb4399757387.1797477291.git.penghuang@google.com>
Subject: [PATCH v2 3/3] sched_ext: Block proxy donor on all class switches to SCX
From: Peng Huang <penghuang@google.com>
To: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit be8be8acb268 ("sched_ext: Block proxy donors before taking
control") blocks retained proxy donors before entering sched_ext so a
blocked task is not carried across scheduling classes without sched_ext
admission. Two class-switch paths into ext_sched_class still miss this:

1. rt_mutex_setprio() does not block a retained RT/DL proxy donor when
   PI deboost returns it to ext_sched_class.
2. __sched_setscheduler() calls scx_prepare_setscheduler(), which checks
   policy == SCHED_EXT instead of next_class == &ext_sched_class. Under
   scx_switched_all(), switching a blocked RT/DL donor to SCHED_NORMAL,
   SCHED_BATCH, or SCHED_IDLE enters ext_sched_class without blocking
   it; conversely, setting policy to SCHED_EXT on a PI-boosted RT/DL
   donor blocks it even though next_class stays RT/DL.

Replace scx_prepare_setscheduler() with scx_prepare_class_switch(),
which calls sched_proxy_block_class_switch() and returns any extra
DEQUEUE_* flags for sched_change_begin(). Invoke it when
prev_class != next_class in rt_mutex_setprio() and when
!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) && prev_class !=
next_class in __sched_setscheduler() so SCHED_FLAG_KEEP_PARAMS does not
trigger DEQUEUE_CLASS or donor blocking without changing sched_class.

Fixes: be8be8acb268 ("sched_ext: Block proxy donors before taking control")
Signed-off-by: Peng Huang <penghuang@google.com>
---
 kernel/sched/core.c     |  4 +++-
 kernel/sched/ext/ext.c  | 14 --------------
 kernel/sched/ext/ext.h  | 24 ++++++++++++++++++++++--
 kernel/sched/syscalls.c |  7 ++++---
 4 files changed, 29 insertions(+), 20 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 42597102e3e3..d175afa94979 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7847,8 +7847,10 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	prev_class = p->sched_class;
 	next_class = __setscheduler_class(p->policy, prio);
 
-	if (prev_class != next_class)
+	if (prev_class != next_class) {
+		queue_flag |= scx_prepare_class_switch(rq, p, next_class);
 		queue_flag |= DEQUEUE_CLASS;
+	}
 
 	scoped_guard (sched_change, p, queue_flag) {
 		/*
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 2fed78e6928e..3ea45de12032 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -5184,20 +5184,6 @@ int scx_check_setscheduler(struct task_struct *p, int policy)
 	return 0;
 }
 
-/*
- * Don't carry a donor retained by another class into sched_ext. The caller
- * has updated the rq clock and invokes this immediately before
- * sched_change_begin() records the task's queued state.
- */
-void scx_prepare_setscheduler(struct task_struct *p, int policy)
-{
-	lockdep_assert_held(&p->pi_lock);
-	lockdep_assert_rq_held(task_rq(p));
-
-	if (scx_enabled() && p->policy != policy && policy == SCHED_EXT)
-		scx_block_proxy_donor(task_rq(p), p);
-}
-
 static void process_ddsp_deferred_locals(struct rq *rq)
 {
 	struct task_struct *p;
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index d32bc01071b0..65095cb0e6b0 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -18,7 +18,6 @@ bool scx_can_stop_tick(struct rq *rq);
 void scx_rq_activate(struct rq *rq);
 void scx_rq_deactivate(struct rq *rq);
 int scx_check_setscheduler(struct task_struct *p, int policy);
-void scx_prepare_setscheduler(struct task_struct *p, int policy);
 bool task_should_scx(int policy);
 bool scx_allow_ttwu_queue(const struct task_struct *p);
 bool __scx_allow_proxy_exec(const struct task_struct *p);
@@ -54,6 +53,22 @@ static inline bool task_on_scx(const struct task_struct *p)
 	return scx_enabled() && p->sched_class == &ext_sched_class;
 }
 
+/*
+ * Don't carry a donor retained by another class into sched_ext. Caller
+ * holds @p->pi_lock and @rq's lock, has updated @rq's clock, and
+ * invokes this immediately before sched_change_begin() with
+ * DEQUEUE_CLASS set. Returns extra DEQUEUE_* flags for
+ * sched_change_begin().
+ */
+static inline unsigned int
+scx_prepare_class_switch(struct rq *rq, struct task_struct *p,
+			 const struct sched_class *next_class)
+{
+	if (scx_enabled() && next_class == &ext_sched_class)
+		return sched_proxy_block_class_switch(rq, p);
+	return 0;
+}
+
 #ifdef CONFIG_SCHED_CORE
 bool scx_prio_less(const struct task_struct *a, const struct task_struct *b,
 		   bool in_fi);
@@ -71,8 +86,13 @@ static inline bool scx_can_stop_tick(struct rq *rq) { return true; }
 static inline void scx_rq_activate(struct rq *rq) {}
 static inline void scx_rq_deactivate(struct rq *rq) {}
 static inline int scx_check_setscheduler(struct task_struct *p, int policy) { return 0; }
-static inline void scx_prepare_setscheduler(struct task_struct *p, int policy) {}
 static inline bool task_on_scx(const struct task_struct *p) { return false; }
+static inline unsigned int
+scx_prepare_class_switch(struct rq *rq, struct task_struct *p,
+			 const struct sched_class *next_class)
+{
+	return 0;
+}
 static inline bool scx_allow_ttwu_queue(const struct task_struct *p) { return true; }
 static inline bool scx_allow_proxy_exec(const struct task_struct *p) { return true; }
 static inline void scx_proxy_donor_start(struct rq *rq) {}
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 45a127deeadd..092e3813168b 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -675,10 +675,11 @@ int __sched_setscheduler(struct task_struct *p,
 	prev_class = p->sched_class;
 	next_class = __setscheduler_class(policy, newprio);
 
-	if (prev_class != next_class)
+	if (!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) &&
+	    prev_class != next_class) {
+		queue_flags |= scx_prepare_class_switch(rq, p, next_class);
 		queue_flags |= DEQUEUE_CLASS;
-
-	scx_prepare_setscheduler(p, policy);
+	}
 
 	scoped_guard (sched_change, p, queue_flags) {
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

