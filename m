Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414106;
	b=NtMpKiOGXMJSertzB0+11L0vwO/ID6ei6nrcOCKfa8piT9jLq9lQMqS6kg0TpfDmpZw+
	 EV35QB4jjGiUyOmo1/rgqbvnYEQL8ulYgpvkf+DGGVhddprjAFuAE7oVxNFbhb2pipV05
	 ZblghZF+d3bxvoNvv8nggR9BrPxZJfb78khm2TDqLsVBjozLnnZVyRXL8a26jxcNREBYC
	 BmbI4o8FXsQpKQvBG0C4DUNZ5Msq+FeXhvJiq8mnv0CDZX/nhgFLnSmeybC6yQP7gFZRB
	 MhwGLXlGzfO8cmkDzGtyk+HEeI9ksco5MIYS0dG2/mjDaY2FdtukAm7AQQPHK2KZblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fDx+9R28YJsZRYvIBGKooSTn1yYcrChN2ICmWSYEywI=;
	b=UDfwIIX8LUVtQ1wF1go8opLNwAgc28Fs8I9EwfehhhsZbs9106dvmGXQBZJ/fYHH6Ge0
	 bqSHuKq8gSHrYGmdmSr6nWhYDIQHQe7Ll4Ra3PG9uoEkUSJJ36iOriNfZwccetcyX2atl
	 xruMGpaAWDY+vPzgiUKX+9pMiSkbR7a/MdvRU0vKw5pqh36um9q7B2LMH1fpYBePnn11B
	 8ptAerZz/+j8MBCU1GDW5F1rOfvAmxcIaeBVigSXgz+gQe00nWx3/NHTJYwIKTtkQ48W6
	 /MK9XPuLYfY0VBGQSbyG6gjuGYb6ixEARL7qpGXtVItaXZCaSe9FZlwyT/ivoqB7MuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iyUdP6PH;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B905E606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B905E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iyUdP6PH
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2607593f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414104; x=1799018904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fDx+9R28YJsZRYvIBGKooSTn1yYcrChN2ICmWSYEywI=;
        b=iyUdP6PHpDxpMNB2O13uekKhv16UTqgNCqh+5hiRtUGi/xZ87/HH7iB5tqvU4f4Oqr
         ubEojOB8iPQy+9a7VcPJ4VEnKaTF7LMtop673NGA9qgERUwTlMOWxNdmF4BZ8midFc8d
         Kn8yuzJbyniPoxABX9evgbZsH9mrwldS0aGln71wYTMI/uNnCG98v+X2TpTQzN81VmXx
         SDdsWUMqMiAjVqWyDFMjZE0EszjC04Y+MTtHjk57HY0Rw5eqa6yrJksm0zRN1rOc7lmf
         scrjdVrnuql3wQywAN05RRidtF4fRWVnKTWxCoEFzRS/u2K9p3ja97AMBpztHMFoCJB/
         T9lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414104; x=1799018904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fDx+9R28YJsZRYvIBGKooSTn1yYcrChN2ICmWSYEywI=;
        b=nBw0OKzmt8YUJGgUanSdurI754F4lUQkG+UzH8vL5UWw9EjR4syd4fNkZRRTYrCF7Y
         3ife9RgLkOqn5ZDIjLYtVrZZJS09tN/JpHTfBGTcGl9uLfhtHbFcm8kVQ4nNvQjfgIxn
         zvuIVwHVngex7Sgk2CrRYDqty/IdP07rrKSapyyA/f2ppMrD2N9HpPO4ZpgJfPyX86f6
         OczSQnQ6757MFBaE0UC3cwsSN8vfoCh+xNX83yPcWl+idiI7K23hLqcC3J3hcy+Y92jN
         ubDsdguUe/TUjjAcTfsCe2haHcwVFccfLltP3SIYYU7MQ/+OQx0tBoxn6WcoTUrpKb/l
         XZdA==
X-Forwarded-Encrypted: i=1; AL+hErEZfjGYGE14k7Jk8F4Z9KI9b1dkVN9i/a0cRpYWGwfDFTD6Ibtijf666QEyke/wtJSR0r3THM+TbiL36IA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtvSZsXbV+/KQVi+YEFZiQl4Kj+lzpQgg6PEdHQBdd/7sEZE2C
	RMxVGBaPmRuKdd5xaweam5vi8FkeOu6s7QrZPJwfLc4AFTnIsB4rfyZCAsyama/lSBg=
X-Gm-Gg: AZFdTZctHHF8DB1o30qCiAF8hM6fVNIQIPG/871Ly5IysVuJVxsDIyKw38d9lsGB9Xq
	zqxKi68rnHzKIC5jCwb/vozkL1QS50YKzhIGcPE+I44GOq7uUBDo2oEEOUtHRGiR1/GVk82wmTh
	Ono3Z/OT3DmWcBgHT1YQgu542dCnFPLM1WEJ4e8fULc5G9kE/ty2SKrC7UJ7gBNwR61ekLN0EbU
	yr5VsgNXZgbZnM/HdaRvCyPKCqTHCP5i0m9I28mkG2hmg63BjSeL7d6+YsPH/NR8OTM5J0Kg8dO
	gmtGPqgQKrbHJIatFNyHYGLe/tUSGR12P+tFq4fLgKr4iQmNC8NM2jRUL6y3LYVohqfuKtUjkOA
	JMj18mUUaRdFrSsxKsXGiWqQdc5MmLBxI8MfjQO+hTMAysnWpYKbWXNjGVPNPgIoA4py1IV/9nw
	ua46oVxli5HoIeiV275bfWN/U0ZoP8435eZkyfjOqiDNPu5wQSk/RM00WBnWb8+t4cyoVmXDnzV
	C7S+E8mjJjqGNM03eCvGHVel9MVpHmc4qOgqxg89bU8ND+du0TJxpxhSSR5yDOgbP/DOy54GOeU
	SVrI9goLgdK2XSPhiiuxFew/a6CsVTgSFzwCqoVS8pR/QbttTIvxsArDUr+dK5v0
X-Received: by 2002:a05:6000:2885:b0:4f1:5673:9c17 with SMTP id ffacd0b85a97d-4f156739e6dmr13449180f8f.19.1798414104108;
        Sun, 27 Dec 2026 15:28:24 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:23 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v4 09/11] sched/debugfs: Add rampup_multiplier to debugfs
Date: Mon, 28 Dec 2026 02:27:18 +0300
Message-ID: <20261227232720.37002-10-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227232720.37002-1-qyousef@layalina.io>
References: <20261227232720.37002-1-qyousef@layalina.io>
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

Bursty tasks are hard to predict. To use resources efficiently, the
system would like to be exact as much as possible. But this poses
a challenge for these bursty tasks that need to get access to more
resources quickly.

The new sysctl_sched_qos_default_rampup_multiplier allows userspace to
do that.  As the name implies, it only helps them to transition to
a higher performance state when they get _busier_. That is perfectly
periodic tasks by definition are not going through a transition and will
run at a constant performance level. It is the tasks that need to
transition from one periodic state to another periodic state that is at
a higher level that this rampup_multiplier will help with. It also slows
down the decay of util/perf_est which should help those bursty tasks to
keep their faster rampup.

This should work complimentary with uclamp. uclamp tells the system
about min and max perf requirements which can be applied immediately.

rampup_multiplier is about reactiveness to change in behavior;
specifically when a task gets a sudden burst of work and gets busier.

In practice this is found to be a much better control than uclamp_min as
it is relative parameter and doesn't require absolute description. It
allows the task to go through the motion faster without knowing exactly
how busy it can get at any particular point of time.

The intention is for this rampup multiplier to be applied only during
a burst. It has no effect on perfectly periodic tasks.

This is purely to set the default behavior. The intention is to provide
per task interface later on.

The value is an int, -1 and 0 will disable perf_est. Later patch a value
of 0 will disable util_est too.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/debug.c | 22 ++++++++++++++++++++++
 kernel/sched/fair.c  | 23 ++++++++++++++++++++---
 kernel/sched/sched.h |  1 +
 3 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index 2ab13adce64ef..22ab9e93fc523 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -743,6 +743,26 @@ static __init void debugfs_cpu_init(void)
 	}
 }
 
+static int rampup_multiplier_get(void *data, u64 *val)
+{
+	*val = (s64)READ_ONCE(sysctl_sched_qos_default_rampup_multiplier);
+	return 0;
+}
+
+static int rampup_multiplier_set(void *data, u64 val)
+{
+	s64 sval = (s64)val;
+
+	if (sval < -1 || sval > INT_MAX)
+		return -EINVAL;
+
+	WRITE_ONCE(sysctl_sched_qos_default_rampup_multiplier, (int)sval);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE_SIGNED(rampup_multiplier_fops, rampup_multiplier_get,
+				rampup_multiplier_set, "%lld\n");
+
 static __init int sched_init_debug(void)
 {
 	struct dentry __maybe_unused *numa, *llc, *fct;
@@ -765,6 +785,8 @@ static __init int sched_init_debug(void)
 	debugfs_create_u32("migration_cost_ns", 0644, debugfs_sched, &sysctl_sched_migration_cost);
 	debugfs_create_u32("nr_migrate", 0644, debugfs_sched, &sysctl_sched_nr_migrate);
 
+	debugfs_create_file("rampup_multiplier", 0644, debugfs_sched, NULL, &rampup_multiplier_fops);
+
 	sched_domains_mutex_lock();
 	update_sched_domain_debugfs();
 	sched_domains_mutex_unlock();
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index fc34cddb80084..d13dcd88694c1 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -87,6 +87,8 @@ static unsigned int normalized_sysctl_sched_base_slice	= 700000ULL;
 
 __read_mostly unsigned int sysctl_sched_migration_cost	= 500000UL;
 
+__read_mostly int sysctl_sched_qos_default_rampup_multiplier	= 4;
+
 static int __init setup_sched_thermal_decay_shift(char *str)
 {
 	pr_warn("Ignoring the deprecated sched_thermal_decay_shift= option\n");
@@ -6020,6 +6022,7 @@ static void detach_entity_load_avg(struct cfs_rq *cfs_rq, struct sched_entity *s
 
 static inline void util_est_update(struct sched_entity *se)
 {
+	int rampup_multiplier = READ_ONCE(sysctl_sched_qos_default_rampup_multiplier);
 	unsigned int ewma, dequeued, last_ewma_diff;
 
 	if (!sched_feat(UTIL_EST))
@@ -6079,6 +6082,10 @@ static inline void util_est_update(struct sched_entity *se)
 	 * 0.25, thus making w=1/4 ( >>= UTIL_EST_WEIGHT_SHIFT)
 	 */
 	ewma <<= UTIL_EST_WEIGHT_SHIFT;
+	if (rampup_multiplier > 0) {
+		/* Avoid truncating to 0 and stalling decay when multiplier > diff */
+		last_ewma_diff = DIV_ROUND_UP(last_ewma_diff, rampup_multiplier);
+	}
 	ewma  -= last_ewma_diff;
 	ewma >>= UTIL_EST_WEIGHT_SHIFT;
 done:
@@ -6301,6 +6308,7 @@ static inline void util_perf_update(struct cfs_rq *cfs_rq,
 				    struct task_struct *p,
 				    bool running, bool unchanged)
 {
+	int rampup_multiplier = READ_ONCE(sysctl_sched_qos_default_rampup_multiplier);
 	unsigned int prev_perf = _task_perf_est(p);
 	struct sched_entity *se = &p->se;
 	unsigned int base, perf, rq_perf;
@@ -6312,17 +6320,19 @@ static inline void util_perf_update(struct cfs_rq *cfs_rq,
 	if (!running) {
 		unsigned int util = max(task_util(p), _task_util_est(p));
 
-		if (unchanged)
+		if (unchanged && rampup_multiplier > 0)
 			return;
 
 		perf = prev_perf;
 		/* Slowly decay like util_est */
-		if (perf <= util || perf - util < UTIL_EST_MARGIN) {
+		if (rampup_multiplier <= 0 || perf <= util || perf - util < UTIL_EST_MARGIN) {
 			perf = 0;
 		} else {
 			unsigned int diff = perf - task_util(p);
 
 			perf <<= UTIL_EST_WEIGHT_SHIFT;
+			/* Avoid truncating to 0 and stalling decay when multiplier > diff */
+			diff = DIV_ROUND_UP(diff, rampup_multiplier);
 			perf  -= diff;
 			perf >>= UTIL_EST_WEIGHT_SHIFT;
 			if (perf <= util || perf - util < UTIL_EST_MARGIN)
@@ -6344,13 +6354,19 @@ static inline void util_perf_update(struct cfs_rq *cfs_rq,
 		return;
 	}
 
+	if (rampup_multiplier <= 0) {
+		se->delta_exec = 0;
+		perf = 0;
+		goto update;
+	}
+
 	if (task_util(p) <= task_util_dequeued(p) ||
 	    task_util(p) - task_util_dequeued(p) <= UTIL_EST_MARGIN)
 		return;
 
 	delta = se->delta_exec / 1024; /* PELT 1ms = 1024us */
 	base = max(prev_perf, _task_util_est(p));
-	perf = approximate_util_avg(base, delta);
+	perf = approximate_util_avg(base, delta * rampup_multiplier);
 
 	/*
 	 * Keep accumulating delta_exec if it is too small to cause
@@ -6359,6 +6375,7 @@ static inline void util_perf_update(struct cfs_rq *cfs_rq,
 	if (perf != base || base >= SCHED_CAPACITY_SCALE)
 		se->delta_exec = 0;
 
+update:
 	/* Update root cfs_rq perf_est */
 	if (perf != prev_perf) {
 		WRITE_ONCE(se->avg.perf_est, perf);
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index cd753773d1f6e..22646dab12f14 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3272,6 +3272,7 @@ static inline void __attach_tasks(struct rq *rq, struct list_head *tasks)
 
 extern __read_mostly unsigned int sysctl_sched_nr_migrate;
 extern __read_mostly unsigned int sysctl_sched_migration_cost;
+extern __read_mostly int sysctl_sched_qos_default_rampup_multiplier;
 
 extern unsigned int sysctl_sched_base_slice;
 
-- 
2.53.0

