Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414096;
	b=zqVgKENGPOVFHrjHmGGGiMa2xAmf9sK5Hd75WBOq/PGE9UpZ45fZih/FaaR1TFSiBE1C
	 DEeOC3iQJ9ond+uYYl3o8/Blh1QJsH/nC4ID3PDSJe4kVPABzIU+bChF/p7GtEDCBI+s/
	 VlvQLTj+I4mPD4TzARGZnIpEjBqltuY/OE/XlNofOI7xKvOqdsJjn6ApvE/O1WA4CkFHO
	 j3d5y9AwZS/W948gDGpsD3k5J020ft4jFlwYA77Lvu5b3QYgb14Saq2kK/9KoAnfYA1Zw
	 oUApcCghc3braTOkIQXiuHArt/EmSVa46Im8peZWAl9CqemhdCHHd3WsqiW6fTZ5Q+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jOlI2IXUDQ1MIA0FACGkNEqatlELPAHEFM1X4gnesUI=;
	b=sbf8uXFgSe02C+T5+mtZypduwixrl+4egHfB2xKH86AOc/ZEtxtE6y6e/fryWH37DRww
	 aNcAzvSW8S6C/dfejwPfSuEnpdA7NWezsoOhmpzwigNFkBUe2By5SOGGC9B9/LZ0ovZv0
	 xGLxKS0DfmK1h5aSkAJ/MXRy6Bo4ZgItXDBdGkyx8bYIfjJ0MR8X3zOL9pvJMpfN1C9iB
	 KwVo0otX7H8C9n6GNYZ7zmoqGSE+0CPrLUNn+XBzo6wRvvGaJksisGgFX1pwNVR9QtWSf
	 UHiLhr6gl+4EJODmkTLJd+wmP5a3THSa58lZTEV6L8yxTvEYxxHyyTYKgvUfUlvd+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SjxjQjj3;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6EC606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SjxjQjj3
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so33368805e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414094; x=1799018894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOlI2IXUDQ1MIA0FACGkNEqatlELPAHEFM1X4gnesUI=;
        b=SjxjQjj37J8oxpakBE+NApOBDNT1/fMDFQxK0YkeJ0gjpij/mVLZ1v7aRDxSFm7iG0
         E0RjQilmwoHLfQ04DHCFoV7iM/6y/mYt1KLR9hU7u27CuqIPm/UsiblPhlNMUyeIjdTo
         bFtxYxgIgO6BL/MtAiWXokLYCXkOj6MzPGvqTCguUOUQIv1m1QbIco+N3POjQd5bktBR
         XhEJ8X20aTJmZ37LHUFHZtXA9Z0eW476dMU0cPGqpCkmGuUQgP99Wy+u2IjvHcTMQ1ih
         yam93+jmXXjAD01pIbasEcoHXskCoPGBrtaY/nGppRJK8Frc2kB7d0CLtxuGooGJLN9n
         rCng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414094; x=1799018894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOlI2IXUDQ1MIA0FACGkNEqatlELPAHEFM1X4gnesUI=;
        b=1jF7d1jmABl6BQdGpy3B7QtWq21v4qm6bZA37D6/zdiF1sOEb0nb+QESjEDTVvXoZi
         sE6ah+H07HtOr/g9rPHUdUiyYUdcAI7wY5idcPlan4eawG0pmY+i9SFZr/u8IHvjdCZa
         jgAF2hX/QStYxkoWBqa12VbMNPM+FlbC9N7BXDCE4NEYfLNbTBdZE6tQm98cTsZ1A7Ey
         P7IM+6g+ts7PeV4qc+E5gBH6iuK2hLthRl1cDIEAsahTr8Q7b1wwWY6gMmrcvEiN+XY+
         EAvzD/AYHJhidYaCd3armZXc8eu7Kxyc7Z6HbCLJcW6R1sHQJe51+Pv9f45E5ocuJkpz
         P8IQ==
X-Forwarded-Encrypted: i=1; AL+hErHoeHk3vnT9q1XXc8DKevYazloBUbMW4aQJUwodEAXe76O11NQQ0SqUb7Os4SQAA1jLVCorO2hJgrkpoHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa3MR7TBxvDZ+5qpb9ay1CEByHPPNsetCtwEqKYvAp7VJ79Dwt
	97eDO3QiL7M/M00B5XjvRWgyykvSPhzRBYNDNtR3xA8w+VDC3T5PzYBr+A6Matzr20U=
X-Gm-Gg: AZFdTZccJDrPpXBYteAHtEdVje9El9HPiTcYGbot+FfjMlnX2jXMtju8JazJ2r+IWNa
	MsMvcZ2vKdoOJBNKxkW7e9UtHn2PAkXuAEeVSCJzJNSugII5L5gbONtgtc904J5WAmhSilaH60+
	yHwB82m3UgM0v493UtvBfhFMVqwTXorJ5YS7XTkjVIj/qqvf5htVoGH0NQZteYAg2hv4LDHtmLC
	nDz+MKMKVDkilzwd/4bgfCI3OXxhyc7qSfT1kCxLm57S1SfgZtMkwVqsc8Ug2PoybyS0+CQWXl0
	P+hEHnXdNx29LwSGM8xosp4svd2e2nLwuvO0ZgiF/jTNNZz0Qu2VOkYuwSsFDWSxMEAZSlev2ZK
	V7I89wFDIJN7dL2xlOGY1jyn3bnYCwwx+leOOUxN+4vpOPQhuKgZxAbxCffsBUMzsoRIwARwZkY
	/wlV3ZrCvVzFZb/u+ALjR0nGS4Lr+NkB/y8mmI+SHt9f3cbgp32p9No77Zd3unuyossZv9p+1d7
	jbh+AkTqiJJ//eOsJLGMvQn4i3CXqWbOWPH4f6UsdQMLcN1jD1wxXdkNgmxWTizWgVHyDtth/mf
	w3OfK9wbvZG9k441puILqH8ef1XqEIIcgbsePDTcuds=
X-Received: by 2002:a05:600c:3150:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdcf8cffebmr299055585e9.20.1798414094186;
        Sun, 27 Dec 2026 15:28:14 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.28.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:13 -0800 (PST)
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
Subject: [PATCH v4 07/11] sched/fair: Ignore util estimation in overutilized and compute_energy()
Date: Mon, 28 Dec 2026 02:27:16 +0300
Message-ID: <20261227232720.37002-8-qyousef@layalina.io>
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

Util estimation like util_est and perf_est can tend to over estimate the
running time of the task to help give them the right performance. This
is great for task placement in HMP systems and frequency selection in
schedutil. But for deciding overutilized and how busy the task have been
in compute_energy() this over estimation can lead to wrong results.

Add new est arg to cpu_util() to allow skipping those estimation signals
in cases where we need the pure util_avg like overutilized and
eenv_pd_busy_time() which is used by compute_energy();

Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/fair.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 40c090f4eb5bb..3f4b8461a9882 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8218,17 +8218,22 @@ static inline void hrtick_update(struct rq *rq)
 }
 #endif /* !CONFIG_SCHED_HRTICK */
 
+static unsigned long
+cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost, bool est);
+
 static inline bool cpu_overutilized(int cpu)
 {
 	unsigned long rq_util_max;
+	unsigned long util;
 
 	if (!sched_energy_enabled())
 		return false;
 
 	rq_util_max = uclamp_rq_get(cpu_rq(cpu), UCLAMP_MAX);
+	util = cpu_util(cpu, NULL, -1, 0, false);
 
 	/* Return true only if the utilization doesn't fit CPU's capacity */
-	return !util_fits_cpu(cpu_util_cfs(cpu), 0, rq_util_max, cpu);
+	return !util_fits_cpu(util, 0, rq_util_max, cpu);
 }
 
 /*
@@ -9515,6 +9520,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
  * @p: task for which the CPU utilization should be predicted or NULL
  * @dst_cpu: CPU @p migrates to, -1 if @p moves from @cpu or @p == NULL
  * @boost: 1 to enable boosting, otherwise 0
+ * @est: true to include util_est and perf_est, false to ignore them
  *
  * The unit of the return value must be the same as the one of CPU capacity
  * so that CPU utilization can be compared with CPU capacity.
@@ -9551,7 +9557,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
  * Return: (Boosted) (estimated) utilization for the specified CPU.
  */
 static unsigned long
-cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
+cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost, bool est)
 {
 	bool add_task = p && task_cpu(p) != cpu && dst_cpu == cpu;
 	bool sub_task = p && task_cpu(p) == cpu && dst_cpu != cpu;
@@ -9580,7 +9586,7 @@ cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
 		util = max(util, runnable);
 	}
 
-	if (sched_feat(UTIL_EST)) {
+	if (est && sched_feat(UTIL_EST)) {
 		unsigned long util_est = READ_ONCE(cfs_rq->avg.util_est);
 		unsigned long perf_est = READ_ONCE(cfs_rq->avg.perf_est);
 
@@ -9626,12 +9632,12 @@ cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
 
 unsigned long cpu_util_cfs(int cpu)
 {
-	return cpu_util(cpu, NULL, -1, 0);
+	return cpu_util(cpu, NULL, -1, 0, true);
 }
 
 unsigned long cpu_util_cfs_boost(int cpu)
 {
-	return cpu_util(cpu, NULL, -1, 1);
+	return cpu_util(cpu, NULL, -1, 1, true);
 }
 
 /*
@@ -9653,7 +9659,7 @@ static unsigned long cpu_util_without(int cpu, struct task_struct *p)
 	if (cpu != task_cpu(p) || !READ_ONCE(p->se.avg.last_update_time))
 		p = NULL;
 
-	return cpu_util(cpu, p, -1, 0);
+	return cpu_util(cpu, p, -1, 0, true);
 }
 
 /*
@@ -9786,7 +9792,7 @@ static inline void eenv_task_busy_time(struct energy_env *eenv,
 	if (unlikely(irq >= max_cap))
 		busy_time = max_cap;
 	else
-		busy_time = scale_irq_capacity(task_util_est(p), irq, max_cap);
+		busy_time = scale_irq_capacity(task_util(p), irq, max_cap);
 
 	eenv->task_busy_time = busy_time;
 }
@@ -9820,7 +9826,7 @@ static inline void eenv_pd_busy_time(struct energy_env *eenv,
 	int cpu;
 
 	for_each_cpu(cpu, pd_cpus) {
-		unsigned long util = cpu_util(cpu, p, -1, 0);
+		unsigned long util = cpu_util(cpu, p, -1, 0, false);
 
 		busy_time += effective_cpu_util(cpu, util, NULL, NULL);
 	}
@@ -9844,7 +9850,7 @@ eenv_pd_max_util(struct energy_env *eenv, struct cpumask *pd_cpus,
 
 	for_each_cpu(cpu, pd_cpus) {
 		struct task_struct *tsk = (cpu == dst_cpu) ? p : NULL;
-		unsigned long util = cpu_util(cpu, p, dst_cpu, 1);
+		unsigned long util = cpu_util(cpu, p, dst_cpu, 1, true);
 		unsigned long eff_util, min, max;
 
 		/*
@@ -10006,7 +10012,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 			if (!cpumask_test_cpu(cpu, p->cpus_ptr))
 				continue;
 
-			util = cpu_util(cpu, p, cpu, 0);
+			util = cpu_util(cpu, p, cpu, 0, true);
 			cpu_cap = capacity_of(cpu);
 
 			/*
-- 
2.53.0

