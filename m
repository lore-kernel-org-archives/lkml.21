Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957629;
	b=uQ4V1Gr3szVQB2ZrzHiz3B5AoEebxpBsM8mzRMCRG/s7TZh9mECyPvfRYSN/BJ/LirHK
	 OeLu4+AkVa6BQOMwg2Mjt++elDBJyGNms1VXQzB91oekaVCGRiNVxaOKUQWsW7FwhAYU4
	 +U9tKAq3TB6sNwfkI7qfZVltOHUDgkM9irYatgIIqXaFPwbcgMf4SFfKSS/hEmaxlU956
	 1d8j/o0PUAiIZUYZvcydDZ7ysCK+5tozUugNosj0OR/qmOHWvuE6U6QBMu1KaO9dvo8GP
	 r/BIXPoRn6l54cne06l0i6O2YJpkrMK+YUoNiiUvzi1avrJJGpKkrpeiak9t9aWzYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g8NJt/0VNYA1qIWoaUTXp26TOMJJqcOCqMqxCSrxRds=;
	b=2palhbsVhiu8rKs3vlW4RTBS73qZSurF5ByyLySMxcS52vG5ESz8jkugDxW3aBWPYrKQ
	 3ozzrfw8EfHT6kCV30XEcgQpOvPIuHIPAyiScvaye1raYrvlahz+bX3qwWnZ9sowFtXZD
	 iOlXNnrQM9QjP4tIIttGGIM0bl4lJktN1FjYS/AuqC5AY7nWDlQQiMP5wc5zyD8cy9V/i
	 gs6u9r3mJiAYFIhiCJzDvMnBMbp0W5FNr9qQkFwUsX2iMrkm2ieYgrAEqsNWiZGpTO/G6
	 uVJ6gqGmE5qLw2CmFg4W2vGYsVR2KIqoYhRe+cHet/d4N7lIm3s10zEskBs8Gjx8fUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="06WtXz0/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6101B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6101B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=06WtXz0/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so2336212eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957628; x=1798562428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g8NJt/0VNYA1qIWoaUTXp26TOMJJqcOCqMqxCSrxRds=;
        b=06WtXz0/ZKqBiECDasaYZJenQmY1fOdGREai7O14kaz02ycL+zCkBZiEXRLxVl0VKz
         opzF6snDlgG/BD1bxSTAcHsA8wXOl/j7MODfLldyt0PJIIAirjdeeZ6BW+Q3dxg7WPH4
         W0cF2RQ1/zm+nHLKMRrcxQ41HyOiMsXnyS0eD3O+2TLPSGNfUwaDHLOLzeJjj4B3Bz5r
         KRIYunP3mKjAU1cYG9ShxSMkqxws2sfzou4INTgiptNX8QtCRDa+4bCgZT8XObSxrl0F
         axPZQiOuKQTwdwdbz+pktxIjpKoP5Z4iSe6KQUIHRxVa3SqjGCQrU97HetbzavU5TVIA
         eV9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957628; x=1798562428;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8NJt/0VNYA1qIWoaUTXp26TOMJJqcOCqMqxCSrxRds=;
        b=tqh/XK7MN5XY4mOPqHSl2T2Ugjck4bJHHtjUAPCoZSRmrg2S/MIymLD6/32n3RFzOG
         mTeRslPOj488GvOyxwt2VNoKI3BthCN/BDw6YWXoHaJE43uW57UkWK145Xeh7IEhO65+
         j0VPi7cjPWsgu15GG2Nh9Y6cSVL0FyCrZpAo6CD20JxSpFTdvoZAQoDu/aNKuQDvtOfj
         Dm/ArlET8uQajZ5t7QcfkW2D3MVix8GZO15KIJ+F941Tf1ldVAScgY/nfqkYsF8ppD1/
         dYu9IuWVqekJBVPrVWyWCw3lGFZKwexxLryUSSGUFM3XFy7RYdLKUBGG9459+G43m7v9
         eaSg==
X-Forwarded-Encrypted: i=1; AL+hErHcV159+rgiVTlDwi9APRDUMzr3y7Khep9BklJD8bvb5zyNxX2dhSqoBnOatng1AYS/ZFBJYLLKkeojyh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdjlZvspr6dCX9u3V5c4bNJNX6Z73VQeLOTc90YynbHUAHBU8m
	ogFtQji6l3udyN51oo6D9FSoE3w9+0QlcuEcBSLO8JGH6L9H8mLMaNzb
X-Gm-Gg: AZFdTZdju/R9CKqU6BJkyAXOAu2UjpkmI95+Sb8TL9JaOHpbyW9nveEXZheGLFlEyQT
	YnrnVf5gwfIxLXk8jlp6LGhTlynw4C3DuUKQPP1jBP3g0RbNKlLH9gy6Kp1+YxoyYOib0R5pFiz
	7qfEJrwYsoZzyorPnLBCVbanL/9yYn/hQ4630yyw+iqRr1nnHA1kWdkIoBy+Bx/PNZJ5jA+aMbL
	jLqBtFlNJc1ORiCOhzo+L5i7RLk4K9IBDyB2XoNp5ijfYI37gvn117pZ/ydc+LrgGKse/DMFOD4
	RzMCHCJBpmIEnew7WvY7zqnYr+brQNAkFLKGl2db1t39O5DvCsPignNBWGZyCOiPUR8XUTIn+H6
	k9mObpLRXPFq+KTvDJYBX23g7jOxqwM2BLb0R4dClasyVFdZAyy+yGWWy2Ue2nu9PRVrqkCv4ku
	H4zNxpSEnQTbt94WQT3Oq/mWKWPUUrFRpkddzhEpGoddMf6ILjsDtwprqGzWBkZWIUW2GyXkQ5/
	/WDGCwhuYGAM8uz0qBDYU3+v2hajzP6nqEC6NLL1oRn14FYFtxhX0oFeJyv2GKPqwMlDqNBeLsm
	B9ePX+1KouS74IbhSbrWHUwyhAQNP++71OO/IQm2/is1GMFjcw2dOhMxb4Q2LWExeyWHqdSJeZ6
	XoRBMCqx8
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr3673423eec.32.1797957628296;
        Tue, 22 Dec 2026 08:40:28 -0800 (PST)
Received: from taehyun-Inspiron-16-7610.. ([180.64.179.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm34723191eec.20.2026.12.22.08.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:40:28 -0800 (PST)
From: Taehyun Kim <taehyunkim.mail@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Taehyun Kim <taehyunkim.mail@gmail.com>
Subject: [PATCH] sched/fair: Cap per-CPU group shares at tg->shares in calc_concur_shares()
Date: Wed, 23 Dec 2026 01:39:45 +0900
Message-ID: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
X-Mailer: git-send-email 2.43.0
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

calc_concur_shares() scales tg->shares by nr = min(tg_tasks(tg),
tg_cpus(tg)) and passes nr * tg_shares as both the total group shares
and shares_max to __calc_smp_shares(), assuming nr scaling avoids
unnatural per-CPU weight inflation without clipping.

However, tg_tasks() derives from tg->runnable_avg, which still scales
up to tg_cpus(tg) even when load concentrates on a single CPU:
  - Pinning N threads to one CPU via sched_setaffinity() raises
    tg_tasks() to N while keeping all load on that single CPU.
  - Running one nice-0 thread on a target CPU and N-1 nice-+19 threads
    on the remaining CPUs via setpriority() keeps tg_tasks() at N
    (runnable_avg is weight-agnostic) while skewing load/tg_weight
    toward the nice-0 CPU.

In both cases, an unprivileged user in a sibling cgroup (with read-only
cgroup access) can inflate its per-CPU entity weight up to
nr * tg->shares, breaking cpu.weight proportional isolation.

Cap shares_max at tg_shares in calc_concur_shares() and update the
comment accordingly. Balanced multi-CPU workloads stay within
tg_shares per CPU, preserving concur mode's fairness improvement over
smp mode while bounding single-CPU inflation.

Unprivileged 2-tenant KVM results (Linux v7.4, cgroup_mode=concur,
sibling cgroup v2, 1s warmup / 2s sample, single run per case):
- Victim (UID 1000): 1 nice-0 thread pinned to CPU1, running 2ms CPU
  work units.
- Attacker (UID 1001): N CPU-bound busy-loop threads (varied below).
- Weights are listed as victim:attacker (cpu.weight).

1) Equal weights (100:100), N vCPUs (attacker: 1 nice-0 thread on CPU1,
   N-1 nice-+19 threads on the other N-1 vCPUs):
  N  victim CPU (orig->patch)  req/s (orig->patch)   p99 ms (orig->patch)
  2   50.4% -> 50.4%           254.5 -> 254.5         4.90 -> 4.88
  4   25.8% -> 50.0%           128.5 -> 251.0         8.92 -> 4.16
  8   13.6% -> 50.1%            66.5 -> 238.0        20.67 -> 5.30
  16   7.5% -> 50.0%            32.5 -> 207.5        47.05 -> 8.01

2) 10:1 weights (100:10), N vCPUs (attacker: N nice-0 threads pinned to
   CPU1; other N-1 vCPUs idle):
  N  victim CPU (orig->patch)  req/s (orig->patch)   p99 ms (orig->patch)
  2   91.0% -> 91.0%           461.5 -> 462.0         3.38 -> 3.39
  4   77.0% -> 91.0%           388.0 -> 464.0         4.19 -> 4.09
  8   58.9% -> 90.9%           313.0 -> 483.5         4.76 -> 4.70
  16  40.6% -> 91.0%           209.0 -> 481.0         7.61 -> 4.70
  32  32.6% -> 90.9%           171.0 -> 478.5        10.31 -> 4.71
  64  17.4% -> 90.9%            89.5 -> 472.0        21.56 -> 4.74

3) Balanced multi-CPU regression check (separate run, 16 vCPUs, 100:100;
   victim: 1 nice-0 thread on CPU1, attacker: 16 nice-0 threads, 1 per
   vCPU; attacker CPU1 share):
   smp 5.8%, concur orig 48.4%, patched 48.3%.

Signed-off-by: Taehyun Kim <taehyunkim.mail@gmail.com>
---
 kernel/sched/fair.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 96e6a3b1b..35a58584d 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -5136,17 +5136,18 @@ static long calc_max_shares(struct cfs_rq *cfs_rq)
 }
 
 /*
- * Func: fraction(nr * tg->shares); nr = min(nr_tasks, nr_cpus)
+ * Func: min(fraction(nr * tg->shares), tg->shares); nr = min(nr_tasks, nr_cpus)
  *
- * Scales between "smp" and "max" in a natural way. No longer needs clipping
- * since there are no unnatural inflations like with "max".
+ * Scales between "smp" and "max" in a natural way, while capping per-CPU
+ * shares at tg->shares to prevent single-CPU weight inflation when tasks
+ * concentrate on one CPU or have asymmetric nice weights.
  */
 static long calc_concur_shares(struct cfs_rq *cfs_rq)
 {
 	struct task_group *tg = cfs_rq->tg;
 	int nr = min(tg_tasks(tg), tg_cpus(tg));
 	long tg_shares = READ_ONCE(tg->shares);
-	return __calc_smp_shares(cfs_rq, nr * tg_shares, nr * tg_shares);
+	return __calc_smp_shares(cfs_rq, nr * tg_shares, tg_shares);
 }
 
 /*
-- 
2.43.0

