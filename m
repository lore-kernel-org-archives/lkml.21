Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107379;
	b=WBANe1ElImAsG6pIGvk3cmR8uc7dYz+dFHJRYLE0W+9h8jrTg934WyOQ9ot291lqKhCZ
	 zXhcX6gPXbEOvUBnFoaw4hSmMzc0iSbTSoDF0t+KBqDgQ4hu9hVQ3tBvKxBj8vhJs3KJE
	 dokjSPgTisujd0hZ0gVBO7QFGIY5UH6Q3/kAQXZVhE+sfUTmYq9dwZyaXx5Wn/y7WoIWw
	 QRBO5gohsee4LnIJihG9H5H/BEOCMNfMDLuTTCE0aIw3T2PuVXovPivRvQonrfFrhZfHB
	 pAGHXxrgecgfrJ8+WgFuWlg2LKW5Pn3owg2zllYQ7E5Xx4eFl8iB8yl2/aP+yjvF03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JNwDnEOFtXe5bROUGXO2Yp+5uadLiDfP+oM8e+ykSF8=;
	b=vMDg8NRucl67UABz8nThdIEg4b/JRsqcUuciTrRIbD0bkK/5qI/zTJpMnRyj3YO0jkxx
	 sWEQg5wTDGmS9Kr4n1iSSEsZ+mc5ZKGtE0aWrKzhvDGZXf8O9SfqoIELlWXGX7vDV+KNr
	 nBJ/Tbb1qvzKb7vDsab5XaAJAZr5XENKdPSQX9IfA05wVrR3m6odpQzFOOX3x88dXPJNi
	 TT0NtfcOS9uQQLdHIEpJuO03mjlJCFI8c3zqDMjy6zKbWTbKgpWd47SIdExHcDzqreVoK
	 bvLwwMIz5Qj/H9TTuC8C0udECJ9tuU10YgpqB9iOofucYU1ZOuHonAEWoGHJWXoeXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of2GLWcW;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208D3606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 208D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=of2GLWcW
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bc201ebc31so4650a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107378; x=1798712178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JNwDnEOFtXe5bROUGXO2Yp+5uadLiDfP+oM8e+ykSF8=;
        b=of2GLWcWjDtEIgvyRJWL3c0NTn5wiHUu0+EZKur8LeBdQ3c3ek9rOwCrZjFB6AhYHy
         2KUkqDvRo1DcvRxK9uC91F84icjWK+Fq8wgleqq+DmHaz3EFwOyHpmtLKKW1OlFRphxQ
         /y4NGyON8vna2lQgrygx23XvMKYd3OLrLoOa5y0SlvZRxyyEuEAKNnto5bOYd0FLXZkq
         hP0iK28pd/J8eizIWcqGxmtpq6JLltkIZmv1YqsiI/ldGTpG6+SjyLQ5+hEzxluC7FRm
         6Eo7OV+o49liRCxc44/czLu4KGC5k9wwGgA1dAY6KxlJnEupdkwPVQka8lkQAsslXGbI
         UWVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107378; x=1798712178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNwDnEOFtXe5bROUGXO2Yp+5uadLiDfP+oM8e+ykSF8=;
        b=daTzCGPUFrZ8th997BRMdOVyRNP1v3IpqT+TE4czTFD377lJ75nAeil4VWrOPjkrwT
         0rBRtQmhldwQkcSz59PZFD5GuW646UP66e6D8nBXJDnue8Tq63k3WTgZFTW/xDrPVoXO
         8yoSY8II6y5DD8Iq+MJpG5/nGKViLTECS0zbNQjlyjyLFkGOfasCPcYg9qIKGJHokvkF
         sO91p10hDiCEchU2r+wRycU+E721c07HhzjhMLNp0HEWjvzXzUUo35Z6aCSQ8xXT3or8
         kpeSer52GNaxamkWL5LbcE4LCtiIlZofyPuurkJBx7JBetcVI8EIHmuTUOeKEC+03OPU
         PFoA==
X-Gm-Message-State: AB4q+uFRF3vv8xaM2Tg7X62Vu8KBlBc9ZWVzLkjq8yF9qOkRUMbrWI83
	5Ukj7o1riMZ8iQREIWyxqp3l7few62whWSpJenXco3OJLaUZaj6iwgtt
X-Gm-Gg: AZFdTZfQEhmDbP5QRy+si0zStkke0xTJONEIMmfeHGDiw08mrpAdwDYfUXOT5vYSJ85
	oArP70xAhUrKmoiiOoSvFdioXJUOWcesXhL84JcPjJfcMjIZDBsLOrt6sZ15Ij09GeoHqdCQnOh
	5/gqJA5UcTlIiWho+QU8UuLSUNM7RSaanaLU5TXS926OHY7xAQ/BlKb99Qd+BNd1Ekbl/1DCSyU
	+xwgIVbVOkdHqvD6bzEhXzXvvKgHSlcHhS0y6QXrVrkfSlHV8TRQxypM3hRrqGXCF3givfJvvRn
	R2GzYobaEAFz3F8Rb3KJjpBbeIZYt9b94mrxsYxNYk3fPOqPiFtGwUyspe4i1wzyN+ENY1c9j4g
	+UsvgA2KGALQTa3mx9xmtc3/Q5egA0b4cWsxF1QW7LslK9QjUpDZepCwDcUWUsjXV+e4r6y0Mi9
	WpxQz1t2huUimaHXHPNxMVlAHSfPEETaYaBSoUn9Kyw+/7eJRqYywUPht9hpAI+YYKek6RLLKIX
	8aqiZoxuff6ghWhkAVktL1RcumG+F2luxxFNMJvX/RDkrd1CoIF9x8QC8FfcVvWjem/bCe5WZbL
	VBYwZGeupyZkeMV+S3C8niDbVyTpEQYf19pIHFe5wcix54HdCMUxn2YJTMmwk1OYcaCA0H5yGxR
	jtg==
X-Received: by 2002:a17:90b:2252:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3bbbb6bdd30mr4648237a91.28.1798107378212;
        Thu, 24 Dec 2026 02:16:18 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm7002474a91.0.2026.12.24.02.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:16:17 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: linux-kernel@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] sched/cache: Avoid redundant per-CPU initialization in mm_init_sched()
Date: Thu, 24 Dec 2026 18:16:08 +0800
Message-Id: <20261224101608.292973-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The per-CPU allocator already clears every sched_cache_time slot.
mm_init_sched() then walks all possible CPUs again to zero runtime
and copy each runqueue's epoch, even for a short-lived mm that will
only run on one CPU.

Remove the redundant per-CPU initialization loop. Both
account_mm_sched() and fraction_mm_sched() call __update_mm_sched()
under cpu_epoch_lock before adding to or reading runtime. The first
update advances the slot to the current runqueue epoch, and decaying
a zero runtime still gives zero.

The benefit grew with the number of possible CPUs. Tests ran in x86-64
QEMU TCG with four CPUs online and cache-aware scheduling enabled.
Timings exclude child exit and reaping. Each column shows the median
of eight paired runs.

Possible CPUs  Operation    Base p50 (us)  Patched p50 (us)   Diff (%)
            4  fork                247.21            250.68     +1.00%
            4  exec                443.63            441.36     -0.70%
            4  fork + exec         818.78            813.11     -0.12%
           64  fork                308.21            290.27     -4.81%
           64  exec                505.50            482.98     -4.12%
           64  fork + exec         955.47            903.55     -5.27%
          192  fork                396.18            350.01    -11.48%
          192  exec                619.77            558.05     -9.89%
          192  fork + exec        1192.64           1069.26     -9.81%

Bare-metal measurements are not yet available but would give a better
estimate of the real-world performance gains.

Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/sched/fair.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index da0d9e19c457..40a151f09edf 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1603,8 +1603,7 @@ int mm_init_sched(struct mm_struct *mm,
 		  struct sched_cache_time __percpu *_pcpu_sched)
 {
 	struct sched_cache_group *grp;
-	unsigned long epoch = 0;
-	int i;
+	int cpu;
 
 	grp = kzalloc_obj(*grp);
 	if (!grp) {
@@ -1613,18 +1612,16 @@ int mm_init_sched(struct mm_struct *mm,
 		return -ENOMEM;
 	}
 
-	for_each_possible_cpu(i) {
-		struct sched_cache_time *pcpu_sched = per_cpu_ptr(_pcpu_sched, i);
-		struct rq *rq = cpu_rq(i);
-
-		pcpu_sched->runtime = 0;
-		/* a slightly stale cpu epoch is acceptible */
-		pcpu_sched->epoch = rq->cpu_epoch;
-		epoch = rq->cpu_epoch;
-	}
-
+	/*
+	 * No need to initialize _pcpu_sched here. The per-CPU allocator
+	 * zeroes runtime, and __update_mm_sched() synchronizes the epoch
+	 * before use. Decaying a zero runtime still yields zero.
+	 *
+	 * Keep using the last possible CPU's epoch for grp->epoch.
+	 */
+	cpu = cpumask_last(cpu_possible_mask);
 	raw_spin_lock_init(&grp->lock);
-	grp->epoch = epoch;
+	grp->epoch = READ_ONCE(cpu_rq(cpu)->cpu_epoch);
 	grp->cpu = -1;
 	grp->next_scan = jiffies;
 	grp->nr_running_avg = 0;
-- 
2.34.1

