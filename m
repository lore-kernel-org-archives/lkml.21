Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414080;
	b=kZYkLE9mMs7DR6IaW1+BbWM9WUMlxdmqp4X3mj1UhOxN4Qcm2jvlkm/dkRVFOTcNLfIr
	 +iIOeGLJsB7G+r4VCnGh7dgq22sFDpebZGW5F+2qn/nGiBdtwwta5bnxEfNJs/e6ZR92S
	 N/gXKJJXZdpi8owyDoMlE+LRDH6lKXhbi5l4iPbPBmaqMpWUB7LrSkvOuQtH3+J6lMPSW
	 zCSooYobYUbCS10f8zFQ0gqY/HJ6GkcRl0VimfcP3lHJ6ZJCnHLxdLW7+CafO8P8NUyiB
	 NnZvNBLPIx2enx0M6VYSk0qaRNHTl8/VJ8MuOfY4vbspbBx1BeAZmGYl7Wju6/wN+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=imDfYg1bnsSCwe+M8BGOwAcD9Lo8izUNCfCZWHaRTQk=;
	b=bPLLXexqkfx+fF/EtuxaEP7mbgezepCd+JZFcMi2qi7gls8D2qRFc9hWDUVfCLCDtJKB
	 kWhBOHidaXvS5DFHwUUSZxVsEcFHWFrwcepOQ62pQ7St2QeKPOGW58zaJY/u7YbxmOvXQ
	 Sf2Pn7TEVp8HlxQVNi6gWRg2QKlI+a385NYZrdb5+IM7owI9bFf/RnFORbQrsqgDBv7+y
	 8CIFNPVWBuu0EF/0zyfyKup+nyjRlV0BHBJG8XuVivz0UMg9GHeQ7VIFW8MyHKJ0eYCJg
	 FaX19TFPxfCvu2zCgBoi1IfL7BnBnYLKJykO8s1UpngjH/aYze9sBKvLBLJAj/SyJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=byU3KvTd;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3966606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3966606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=byU3KvTd
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so77618f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414078; x=1799018878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imDfYg1bnsSCwe+M8BGOwAcD9Lo8izUNCfCZWHaRTQk=;
        b=byU3KvTd5OB1isu491+i1IvTkemm4zU5nHhrN9dvrB6pz2p2+7Fo26pmNnxxHBUmrs
         7P8DblYffS8AOVMss3GB3mEqCdvWXhggqEiylPAY8ChJ9JdSjbcauo2nUvB9im+U7tCc
         dvvmcwcloclCMxi89SQJtzKvxaWClLGwIAYfecMr/0OQyUa8xt8Kn1cH6ENFOO51Eceq
         yj3JCj7eETRvuIV0MD6i8I1rfpcjGTUAzLWwbxrh9j7tEtIUtKfdktz4NW73gOn9qe8O
         jZdENAN8E+AOqTEdUoVUToStzwNRgW2UyGDNOJQw885NoImNH1VZG0523Ib4UQ3Ak+0T
         qHrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414078; x=1799018878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=imDfYg1bnsSCwe+M8BGOwAcD9Lo8izUNCfCZWHaRTQk=;
        b=XNCy0IpnJkJrST8xGJL+7rrDv2tNhwH13FnFAGA1PCEvR6wp1kMOL8augSCNw84hYb
         T1DSJv0WjBVmZDIqJ7BhpBxp74+kOA5pk+ZTeKfDmK6xqWJKGDzrnchCypE59CO0mfVr
         R//X1pvJjE2iFsnpXUQlX8CBq0PGQbnbutjZwBu+RRa9GlofJEUa6KFewMcXQtjqMaEX
         fD5HHKNDv4IpaXckl2wQfyw6ytxGwAFwFJP2Tqie2lnbl3FKDs6H9i7Gex28qYUcAmue
         CR7BDNX9fIOwt8ZrYvu/syq3+MSzBctz8wMoC2wD1X4TYDsNdabGmbbj4xgPwql8P5Sr
         ucNQ==
X-Forwarded-Encrypted: i=1; AL+hErFrkaDmM6R2ltGoB5rscjpOdf8Ua9K5c9zHRKvxxtr/AOm2xfynncV6pgs9+xu23fKR/5aqeKFbtixmIP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnaTeAVKBGKsf7jFh+OfsY86v22ZlT/XJgWHdXoB8LuSsxDMBr
	mCLda2HclvgRUEs9OpL8ZjbPW2qIckLLayNfHgTIEY7+MmjN5T7XHBaDjpSp+WilKrg=
X-Gm-Gg: AZFdTZeHzOBa3FucXru/3VEH9usRX9Hv4e7QwYzXa9LJi9bfEXw2F4doj3NrO/7UtM+
	+nwhhMUp8BfBoOlVC94NJUcaWCtuGeARXlDEy5DazDHC49wPGrK7VACLl3XqbKUFKKdU2GKMp3/
	18ejgmfNwy8U9DzoN1Fnb4cFmGR2ctw7M4sEb4hW8te593M41Uwn5Tv8cKTNCjaLv66epnFxFR7
	5BUUStFp351G7Lhw4sY8lf91/rKIb8ABEJmRkQfyCoRE14ITFQtubz+Pm03gQe8emovBHIrOZ8N
	CgjVEXVsPoF5Zh/vc6rsxL55NOqrlUhPXxfTQdOWOOl2/4ZqyI5zFTwKawMtUPVY1va0Iq3Wjw2
	LpAMM8uCvaqCRDuhLM3BTJBPR5h7Bxhfp+FKJAyw1HdyJnTf35SupekZTKcAopeYRLb9wv9ZgDF
	YkFso22ybtGJbB2l+uhm11jXUNf4Mbr/AY878y4VDMV+O36CYPBys6HwSw7SfE9WnUBa+BF29fL
	FUPNr0IRc/3sy8ipfnN1YSZAqL1zTtyjctkjppaExZTuSZ9NQasyRWegzIf+elRVA28NhbBzuNO
	+acfKcOl4yx5Y7sgp/vi/sGv+X387yvtAoooe9kj+h8=
X-Received: by 2002:a5d:5d10:0:b0:4f1:5817:ae41 with SMTP id ffacd0b85a97d-4f15817b031mr15559251f8f.45.1798414077961;
        Sun, 27 Dec 2026 15:27:57 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:27:57 -0800 (PST)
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
Subject: [PATCH v4 04/11] sched/fair: Remove magic hardcoded margin in fits_capacity()
Date: Mon, 28 Dec 2026 02:27:13 +0300
Message-ID: <20261227232720.37002-5-qyousef@layalina.io>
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

Replace hardcoded margin value in fits_capacity() with better dynamic
logic.

80% margin is a magic value that has served its purpose for now, but it
no longer fits the variety of systems that exist today. If a system is
over powered specifically, this 80% will mean we leave a lot of capacity
unused before we decide to upmigrate on HMP system.

On many systems the little cores are under powered and the ability to
migrate faster away from them is desired.

Redefine misfit migration to mean the utilization threshold at which the
task would become misfit at the next tick event assuming it becomes an
always running task.

To calculate this threshold, we use the new approximate_util_avg()
function to find out the threshold, based on arch_scale_cpu_capacity()
the task will be misfit if it continues to run for a TICK_USEC which is
our worst case scenario for when misfit migration will kick in.

If the cpu is under pressure as returned by get_actual_cpu_capacity(),
we compare against that directly as this is a moving target and we don't
need a threshold against.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/core.c  |  2 ++
 kernel/sched/debug.c | 10 +++++++++-
 kernel/sched/fair.c  | 21 +++++++++++++++------
 kernel/sched/sched.h | 38 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 64 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339c..c487ec6103e5d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9115,6 +9115,8 @@ void __init sched_init(void)
 		RCU_INIT_POINTER(rq->sd, NULL);
 		RCU_INIT_POINTER(rq->rd, NULL);
 		rq->cpu_capacity = SCHED_CAPACITY_SCALE;
+		rq->cpu_capacity_orig = 0;
+		rq->fits_capacity_threshold = SCHED_CAPACITY_SCALE;
 		rq->balance_callback = &balance_push_callback;
 		rq->active_balance = 0;
 		rq->next_balance = jiffies;
diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index ae221bf214e3f..98fc26ea5cdcc 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -745,7 +745,8 @@ static __init void debugfs_cpu_init(void)
 
 static __init int sched_init_debug(void)
 {
-	struct dentry __maybe_unused *numa, *llc;
+	struct dentry __maybe_unused *numa, *llc, *fct;
+	int cpu;
 
 	debugfs_sched = debugfs_create_dir("sched", NULL);
 
@@ -794,6 +795,13 @@ static __init int sched_init_debug(void)
 			   &llc_imb_pct);
 #endif
 
+	fct = debugfs_create_dir("fits_capacity_threshold", debugfs_sched);
+	for_each_possible_cpu(cpu) {
+		char name[16] = {};
+		sprintf(name, "cpu%d", cpu);
+		debugfs_create_ulong(name, 0644, fct, &cpu_rq(cpu)->fits_capacity_threshold);
+	}
+
 	debugfs_create_file("debug", 0444, debugfs_sched, NULL, &sched_debug_fops);
 
 #ifdef CONFIG_FAIR_GROUP_SCHED
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce1..21d168bc1359d 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -102,12 +102,21 @@ int __weak arch_asym_cpu_priority(int cpu)
 	return -cpu;
 }
 
+static unsigned long capacity_of(int cpu);
+
 /*
- * The margin used when comparing utilization with CPU capacity.
+ * fits_capacity() must ensure that a task will not be 'stuck' on a CPU with
+ * lower capacity for too long. This threshold is the util value at which if
+ * a task becomes always busy it could miss misfit migration load balance
+ * event. So we consider a task is misfit before it reaches this point.
  *
- * (default: ~20%)
+ * If there's a pressure on this cpu as returned by get_actual_cpu_capacity(),
+ * then use it as-is without threshold as this is a moving target.
  */
-#define fits_capacity(cap, max)	((cap) * 1280 < (max) * 1024)
+static inline bool fits_capacity(unsigned long util, int cpu)
+{
+	return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
+}
 
 /*
  * The margin used when comparing CPU capacities.
@@ -1275,7 +1284,6 @@ static bool update_deadline(struct cfs_rq *cfs_rq, struct sched_entity *se)
 
 static int select_idle_sibling(struct task_struct *p, int prev_cpu, int cpu);
 static unsigned long task_h_load(struct task_struct *p);
-static unsigned long capacity_of(int cpu);
 
 /* Give new sched_entity start runnable values to heavy its load in infant time */
 void init_entity_runnable_average(struct sched_entity *se)
@@ -6247,14 +6255,13 @@ static inline int util_fits_cpu(unsigned long util,
 				unsigned long uclamp_max,
 				int cpu)
 {
-	unsigned long capacity = capacity_of(cpu);
 	unsigned long capacity_orig;
 	bool fits, uclamp_max_fits;
 
 	/*
 	 * Check if the real util fits without any uclamp boost/cap applied.
 	 */
-	fits = fits_capacity(util, capacity);
+	fits = fits_capacity(util, cpu);
 
 	if (!uclamp_is_used())
 		return fits;
@@ -11816,6 +11823,8 @@ static void update_cpu_capacity(struct sched_domain *sd, int cpu)
 	cpu_rq(cpu)->cpu_capacity = capacity;
 	trace_sched_cpu_capacity_tp(cpu_rq(cpu));
 
+	update_fits_capacity_threshold(cpu);
+
 	sdg->sgc->capacity = capacity;
 	sdg->sgc->min_capacity = capacity;
 	sdg->sgc->max_capacity = capacity;
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index e11de757c7e8d..cd753773d1f6e 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1324,6 +1324,8 @@ struct rq {
 	unsigned char		nohz_idle_balance;
 	unsigned char		idle_balance;
 
+	unsigned long		cpu_capacity_orig;
+	unsigned long		fits_capacity_threshold;
 	unsigned long		misfit_task_load;
 
 	/* For active balancing */
@@ -3781,6 +3783,42 @@ unsigned long sugov_effective_cpu_perf(int cpu, unsigned long actual,
 unsigned long approximate_util_avg(unsigned long util, u64 delta);
 u64 approximate_runtime(unsigned long util);
 
+static inline void update_fits_capacity_threshold(int cpu)
+{
+	unsigned long cap = min_t(unsigned long, arch_scale_cpu_capacity(cpu),
+				  SCHED_CAPACITY_SCALE);
+	struct rq *rq = cpu_rq(cpu);
+	u64 limit;
+
+	if (likely(rq->cpu_capacity_orig == cap))
+		return;
+
+	rq->cpu_capacity_orig = cap;
+
+	/*
+	 * Calculate the util at which the task must be considered a misfit.
+	 *
+	 * We must ensure that a task experiences the same ramp-up time to
+	 * reach max performance point of the system regardless of the CPU it
+	 * is running on (due to invariance, time will stretch and task will
+	 * take longer to achieve the same util value compared to a task
+	 * running on a big CPU) and a delay in misfit migration which depends
+	 * on TICK doesn't end up hurting it as it can happen after we would
+	 * have crossed this threshold.
+	 *
+	 * If capacity is too small that limit <= TICK_USEC, fall back to the
+	 * old ~20% margin (4/5) otherwise those CPUs will never be selected as
+	 * part of EAS/CAS. This is wrong setup - WARN_ON_ONCE() to warn users
+	 * that they likely have a large TICK value combined with a super small
+	 * CPU and likely to run into perf issues.
+	 */
+	limit = approximate_runtime(cap);
+	if (WARN_ON_ONCE(limit <= TICK_USEC))
+		rq->fits_capacity_threshold = max(1UL, (cap * 4) / 5);
+	else
+		rq->fits_capacity_threshold = approximate_util_avg(0, limit - TICK_USEC);
+}
+
 /*
  * Verify the fitness of task @p to run on @cpu taking into account the
  * CPU original capacity and the runtime/deadline ratio of the task.
-- 
2.53.0

