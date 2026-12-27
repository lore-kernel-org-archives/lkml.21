Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414085;
	b=L8QAX8udXyeEzT4wFg47FfyritOBy0zzEgzf2ENmkJxhabnwW5/mIyAc062hdAX7y3ZI
	 e/2glJIZvIsVMWtfgEDCcaJXjMmKxgGLgOjT3F7QYYqhqVfc/y8TppQDn/hw4HNYig4V+
	 w62P2NszlPmZo9VK9hF9FQqUBJeU+Ztx201qIouKoqzWJezHVLNnySWqqehotlh4dawLa
	 bwHJmkXdevi1930XQ+dbY8/it9p8ZKyQvsVwhvWWAHqEORfiRhM2LRHuqikUmxa0KVVO8
	 V9FQ3I+lByHgKiCazLNRiCOUuo+nOLlIjMTUAXDPB/rMZ9V+16jsjuFFYXPcQ8dL4AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N+jf2tLqN1KiB5LKaVHvaqXvQZnraLpSdRIRyGdTc6Q=;
	b=eFYwUbrszL6aeP2nPgY2Y/Gkvm6YuXGt3URNKL1U2dm3vhAO5rnI0PGpxfuOjfZm2Qs/
	 xzvqSlgehgvsdQYMzuH2NCUeC8jFUfMSj+ArdCZJqkx3S+46ym7KGomLFOrkglh03C7Oy
	 VxfZSDNzszHAclcFkyHq4ECy6+XvRnAWqFEhJazsup7uuEsBKXOjXNGbxliNDwZGYrjw/
	 uVDI7ytquZGO2+fFa9qWyDirGoe6dOB9hp56fDVCplneFJDHwEDKvHU7BJv+3oQIKVDkZ
	 +0V2cawT7WX/0iybhB0TCtLqeDzEDqNWyrKamgzClfK8o4QmHf5HcXpJjYGjfGjR7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="a/gjzkks";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B87E606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B87E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a/gjzkks
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so43680865e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414083; x=1799018883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+jf2tLqN1KiB5LKaVHvaqXvQZnraLpSdRIRyGdTc6Q=;
        b=a/gjzkksz/6sySCeGFCLFuGx5XI3O0jLW7lC7O3UnWKec84QffRge/MlOa+X7T1H7E
         C6qxqrJT0/7DY1CMqBt3EarMmTunZH6drAylcB7w5E2zhBQKbgOJytzh5N3JUbbu5k86
         dNZE6r7Pxlf7B39AeENkZ40trkMW7iX3t/8NVv1Aw4nfw56brpWd3Oopc87lqHhsJ84N
         iJS4zFadnIhzjG2Oo7YB+a/hY9TjzUxm8s0ys6vvEfF8uWzp8zSSm21tWWBl0+wQ461K
         1okXSfFRxDn6w18ApdeWMBm93pP+bFbsD2epXG2ZCkaz7g+0pHeXs41XQNkKtl2rXYkf
         oe9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414083; x=1799018883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N+jf2tLqN1KiB5LKaVHvaqXvQZnraLpSdRIRyGdTc6Q=;
        b=rkS1/rF6tlNcBmeeWJUb+HKqj72HwW+69F7szwWstu/6uC+tP+dkT5IlIGv0Ad1/Ir
         iQyaHtQXyA0cuGFWAnL10PpOpe4Zc6PTqTtNxHiLfPR6GtsAEKDCYa7jdizGF3aaXnNM
         bT9oIEoHYISS4xP9/iiev39uSXR1azCujFpZhGGPHB7gaMd9qy89mhpzC4DGYHp00JOk
         4UGW7UWE6+3eF85fqFLKT/3zjUreUQH6pCseb//DPsej2zgzR2P6oNhi2ed+SSLdlDuC
         MUWj1AEx4xbIeDIyaCFRUCYOThJUe2eqPJ5OCGjaQgeqsa3dMsZg8Ag8CL6qPlPPt/PR
         v9OQ==
X-Forwarded-Encrypted: i=1; AL+hErHslN02HikrwPO1eKD/F9tEOUowzHUw82TAeFjtycBu3oRSKAnDcw3w74Qrer+A+cjO048ytNlQgcl8iP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEs/rAtc9qXswgRGBf8wlJ2JsUe19x5/VXNbR657AWh+wpJ7qj
	+j2xvVJ+Ylo0HWgkYyQQGOQQ7s0LMqBbKaeBJVsIxA1Gl/1mwJ76bbe36S2hngD4Hw8=
X-Gm-Gg: AZFdTZeOCjpI2LJxCGJutN2xy+gNKDMrNMvEKHowJkh9V2EOq5LoFn188A/53ju7XhF
	Iq4UFKC/tvIM+h5u4rDiwarxs2cVTs33m3Ah1nNPK6maGOonrnVyY2g3jHWK5KvV00dxHJDXjNA
	yLfX7NIJZ65PaZOp1jVnCSe8uotmrXa4NFieMHRev5uOG58+pdJ1unb5/acCYfpbu5RpVDJWmBI
	pAj1/A8WcljPUDA3UXiKCeIj79OBkXsWxWlT/vPLz2KcpPcu3jn9/EyAbfWNDL/qCcJKk1Frwca
	WvPusRiZ/NWm3rBAg4Rl5W+RVx6AzANtd5LPmc21tDSBYg/2qc4NAY3iy/KyUhjn95tBWpPns4X
	el+iXgi5+49X4bAGjJROLIqnB9SkPs88T/o5Doh7xyAMwCdux9ow25gM39LRK87E7fiCJQ6VPpR
	NwQxGR2fIj18jA5nCxvG3KVbzNvXy7UYvJf9i/cdzDv7TB2IXQ0FFuQud48QGkI8EAWZeTq71ek
	K3RwEMnKSyeq2UcAJ+xn1kn21HftsmAluv3bbAXniufAjXmWu5BXW2331mzaKmfWhZO93deD9n1
	Jlr7QPpzkMzOjDcUc3mGXFbtBGUtIixp5KMNK5+IJV4=
X-Received: by 2002:a05:600c:4caa:b0:4bd:b4e9:adb3 with SMTP id 5b1f17b1804b1-4bdccf7088bmr183664305e9.19.1798414082974;
        Sun, 27 Dec 2026 15:28:02 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.27.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:02 -0800 (PST)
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
Subject: [PATCH v4 05/11] sched: cpufreq: Remove magic 1.25 headroom from sugov_apply_dvfs_headroom()
Date: Mon, 28 Dec 2026 02:27:14 +0300
Message-ID: <20261227232720.37002-6-qyousef@layalina.io>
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

Replace 1.25 headroom in sugov_apply_dvfs_headroom() with better dynamic
logic.

Instead of the magical 1.25 headroom, use the new approximate_util_avg()
to provide headroom based on the dvfs update delay, which is the period
at which the cpufreq governor will send DVFS updates to the hardware, or
TICK_USEC which is the max delay for util signal to change and promote
a cpufreq update; whichever is higher.

Create RCU protected headroom_lut that depends on this delay
(rate_limit_us in schedutil context) and TICK_USEC to provide cheaply
accessible mapping of the headroom required for each util value. The LUT
covers the full util range as space wise it should be relatively cheap
while keeping full accuracy.

The behavior of schedutil will change. Some systems will experience
faster dvfs rampup (because of higher TICK or rate_limit_us), others
will experience slower rampup.

The impact on performance should not be visible if not for the black
hole effect of utilization invariance. A problem that will be addressed
in later patches.

CONST_DVFS_HEADROOM sched_feat allows reverting back to the old behavior
for easy backward compatibility.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/cpufreq_schedutil.c | 73 ++++++++++++++++++++++++++++----
 kernel/sched/features.h          |  6 +++
 2 files changed, 70 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/cpufreq_schedutil.c b/kernel/sched/cpufreq_schedutil.c
index 4d781b394baa8..8e16aa05e4c6f 100644
--- a/kernel/sched/cpufreq_schedutil.c
+++ b/kernel/sched/cpufreq_schedutil.c
@@ -37,6 +37,8 @@ struct sugov_policy {
 
 	bool			limits_changed;
 	bool			need_freq_update;
+
+	u16			headroom_lut[SCHED_CAPACITY_SCALE + 1];
 };
 
 struct sugov_cpu {
@@ -59,18 +61,47 @@ struct sugov_cpu {
 };
 
 static DEFINE_PER_CPU(struct sugov_cpu, sugov_cpu);
+static DEFINE_PER_CPU_READ_MOSTLY(const u16 __rcu *, dvfs_headroom_lut);
+
+static inline void init_dvfs_headroom_lut(struct sugov_policy *sg_policy, u64 delay)
+{
+	int i;
+
+	for (i = 0; i <= SCHED_CAPACITY_SCALE; i++)
+		WRITE_ONCE(sg_policy->headroom_lut[i], approximate_util_avg(i, delay));
+}
+
+static inline void publish_dvfs_headroom_lut(int cpu, struct sugov_policy *sg_policy)
+{
+	rcu_assign_pointer(per_cpu(dvfs_headroom_lut, cpu), sg_policy->headroom_lut);
+}
+
+static inline void clear_dvfs_headroom_lut(int cpu)
+{
+	RCU_INIT_POINTER(per_cpu(dvfs_headroom_lut, cpu), NULL);
+}
+
+static inline const u16 *get_dvfs_headroom_lut(int cpu)
+{
+	return rcu_dereference_check(per_cpu(dvfs_headroom_lut, cpu),
+				     rcu_read_lock_sched_held());
+}
 
 /************************ Governor internals ***********************/
 
 static void sugov_update_rate_limit_us(struct sugov_policy *sg_policy)
 {
+	unsigned int rate_limit_us = sg_policy->tunables->rate_limit_us;
+	u64 delay = max_t(u64, TICK_USEC, rate_limit_us);
+
 	/*
 	 * Cast rate_limit_us before multiplication to force 64-bit arithmetic.
 	 * Otherwise, on 32-bit platforms, both operands are converted to
 	 * 32-bit unsigned long and the multiplication may overflow.
 	 */
-	sg_policy->freq_update_delay_ns =
-		(s64)sg_policy->tunables->rate_limit_us * NSEC_PER_USEC;
+	sg_policy->freq_update_delay_ns = (s64)rate_limit_us * NSEC_PER_USEC;
+
+	init_dvfs_headroom_lut(sg_policy, delay);
 }
 
 static void sugov_update_rate_limit_us_sync(struct sugov_policy *sg_policy)
@@ -231,7 +262,7 @@ static unsigned int get_next_freq(struct sugov_policy *sg_policy,
 }
 
 /*
- * DVFS decision are made at discrete points. If CPU stays busy, the util will
+ * DVFS decisions are made at discrete points. If CPU stays busy, the util will
  * continue to grow, which means it could need to run at a higher frequency
  * before the next decision point was reached. IOW, we can't follow the util as
  * it grows immediately, but there's a delay before we issue a request to go to
@@ -239,13 +270,34 @@ static unsigned int get_next_freq(struct sugov_policy *sg_policy,
  * to run at adequate performance point.
  *
  * This function provides enough headroom to provide adequate performance
- * assuming the CPU continues to be busy.
+ * assuming the CPU continues to be busy. This headroom is based on
+ * rate_limit_us of the policy or TICK_USEC, whichever is higher, and is
+ * precomputed into headroom_lut when rate_limit_us changes. If schedutil is
+ * not active on @cpu, fall back to TICK_USEC.
+ *
+ * Ideally we should pick max(rate_limit_us, min(curr.se.slice, TICK_USEC)),
+ * but reading curr.se.slice requires holding the rq_lock which is hard/not
+ * feasible and prevents precomputing the lookup table.
  *
- * At the moment it is a constant multiplication with 1.25.
+ * XXX: Should we provide headroom when the util is decaying?
  */
-static inline unsigned long sugov_apply_dvfs_headroom(unsigned long util)
+static inline unsigned long sugov_apply_dvfs_headroom(unsigned long util, int cpu)
 {
-	return util + (util >> 2);
+	const u16 *lut;
+
+	if (sched_feat(CONST_DVFS_HEADROOM))
+		return util + (util >> 2);
+
+	/*
+	 * Remote callers (e.g. feec) run under RCU; dvfs_headroom_lut is
+	 * published via rcu_assign_pointer() in sugov_start() and cleared
+	 * before synchronize_rcu() in sugov_stop().
+	 */
+	lut = get_dvfs_headroom_lut(cpu);
+	if (likely(lut))
+		return READ_ONCE(lut[min_t(unsigned long, util, SCHED_CAPACITY_SCALE)]);
+
+	return approximate_util_avg(util, TICK_USEC);
 }
 
 unsigned long sugov_effective_cpu_perf(int cpu, unsigned long actual,
@@ -253,7 +305,7 @@ unsigned long sugov_effective_cpu_perf(int cpu, unsigned long actual,
 				 unsigned long max)
 {
 	/* Add dvfs headroom to actual utilization */
-	actual = sugov_apply_dvfs_headroom(actual);
+	actual = sugov_apply_dvfs_headroom(actual, cpu);
 	/* Actually we don't need to target the max performance */
 	if (actual < max)
 		max = actual;
@@ -924,6 +976,7 @@ static int sugov_start(struct cpufreq_policy *policy)
 		struct sugov_cpu *sg_cpu = &per_cpu(sugov_cpu, cpu);
 
 		cpufreq_add_update_util_hook(cpu, &sg_cpu->update_util, uu);
+		publish_dvfs_headroom_lut(cpu, sg_policy);
 	}
 
 	return 0;
@@ -934,8 +987,10 @@ static void sugov_stop(struct cpufreq_policy *policy)
 	struct sugov_policy *sg_policy = policy->governor_data;
 	unsigned int cpu;
 
-	for_each_cpu(cpu, policy->cpus)
+	for_each_cpu(cpu, policy->cpus) {
 		cpufreq_remove_update_util_hook(cpu);
+		clear_dvfs_headroom_lut(cpu);
+	}
 
 	synchronize_rcu();
 
diff --git a/kernel/sched/features.h b/kernel/sched/features.h
index 8f0dee8fc4755..500ece3e341fe 100644
--- a/kernel/sched/features.h
+++ b/kernel/sched/features.h
@@ -142,3 +142,9 @@ SCHED_FEAT(LATENCY_WARN, false)
  */
 SCHED_FEAT(NI_RANDOM, true)
 SCHED_FEAT(NI_RATE, true)
+
+/*
+ * For backward compatibility. Use the constant 1.25 dvfs headroom in
+ * schedutil instead of the dynamic one.
+ */
+SCHED_FEAT(CONST_DVFS_HEADROOM, false)
-- 
2.53.0

