Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414101;
	b=eKEueNX7LbFhhCF2wKc+91cIe32fZ6p4DHIxP3aybO0RP6T1SxpDFXMreEEH+Vp+IC87
	 hT2ZC9Hq7G7KmGOIF8p9h3dvSjCEIdspVJVLUJfL0U9/IJREZYpNkXA2MKmQKOiFD3H6g
	 36neV7DtcAP4guZ6yfsZYQ1T2Dv88q3rtUKO0Dh0tS1XoqKBvcdtLurENa9qzc0XJdz5N
	 LAqbSANeMJYYuFyOur3MNaKUF2WJ80/OW7vtT3SxvLdqHilUovxmg0toioHcULtZzT2lT
	 pqi/fdU63n/dlwTJ5mQpgSTzIsW2lAKF/dyFj4G8GtxZNGpEjkaBcocOZsbZXr04CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L5gBc858BLQyO7keoOqfZwXYzQ5SjCJUx1cATKRnOfA=;
	b=YYVEXPE/rPM1m0ukNWLK2dRxOab04vYyHtCvh7NNRk4zGULUyy9PETfqfp5cClD2t4WZ
	 RlwPiFrp4r9jOHL58v6pOPEN9uS8uIyeH8aNihXtyIyxeaa5Nyyb1A5OvHii4j6MIyliW
	 fgKfSDkCKYqfRQC1I08LwuFrUrwjr9/MEfspt3PFC1sAyCkr7vfh63l5YOl8tMrlaKeMy
	 +btfWvsNRDgcL9Z7xcB3O101fePMVUyXUgWyLIVCkWq2OUAYBc2OLDagrdKMHudsn8hRI
	 Nm6vCL4vQAQejMvVaMNfTXyiJ6K31pSWq6km9mAeSU8dx6WdM+reHBR0tXOLLWbK9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XhxmXcet;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42689606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42689606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XhxmXcet
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so34647215e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414100; x=1799018900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5gBc858BLQyO7keoOqfZwXYzQ5SjCJUx1cATKRnOfA=;
        b=XhxmXcetOVBVVjsm2pOtozwvAQoDcDzjR/9QSudu0q6NARGRJO1LEmj/ZyN7Yyjpcu
         bHbiWAwNKsjKaSPp/MpImBobnCXeSEzj/RH1eV34kxIUUz7ojdnX2yyppq5mWWk50GsG
         Rx8qp51A2SK7Dj1ktsPrJLEIBq4wsV4+7s2TJerKgPELuwHXQp4eeVfiFKazpjBmGw+z
         CW69qEYCtUT3S86Bbr+Eytjjg5igDJ1WjEZ4avglP8j09ploqTb7fbKIa0gK1loKSR+B
         dJJBjq9CR70wjM2sStngEI64LDh+F7m4tullHlpXwuUGnFn3h8YUzJ00cmU/gwwUnikM
         jxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414100; x=1799018900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5gBc858BLQyO7keoOqfZwXYzQ5SjCJUx1cATKRnOfA=;
        b=YrHe3TcSZPXDyz8a6oe4E8t75nElyQe43II8UcLR1UAHD9XS99TnUW8m1o+hZ2SHWr
         0XKDL2G7KSmUG4kpAZWILcwZVeybzZ3KO14L5kGTpOOPFWv9WIVpNTqIaQzFGaRwtjhD
         61/9CBM4XSofa1xS0E30wPskBCx+qYV7GBukZithlfQGm984Hf4SPSFjnT5rljhbpdv+
         9GTLR3tmYC9ZP4HBVZz/ag5nfZ7Gqunn4uoyQyOSwt7M0pyyphZwxKpz88DoppdJqTZ+
         QYFvzo2n0i1mXuxFRJMRMZpZ2TlIZplHL8iF3fxLR5LKfGo96PbrFGQW4bTARdRShO5l
         eTCA==
X-Forwarded-Encrypted: i=1; AL+hErFINGP2ZIqqONmhCpL6zwSzUR9rFpQ+4T4E2SjobJPuUz0SKHtzc0qqL1HZcFrB+8wRDEuvaYZ5EnS/Y+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyVLuHFgWhz9iZBu0wA1YnRx3Y0/eyg3vFd7NavvKkZhcNsoBa
	8iBjN1pQomcRPUQHAQAEQ4ttc0+9obLas2jUFWZpto7KZoOVYG7uvAm//Eq5Rv/YEPI=
X-Gm-Gg: AZFdTZcxnnGHb1ydNVKdlXDP1xWsJ2HVEwS0Suz7GnWeOUvah56zPO+n9utX+pWAEGH
	+AfZt5C2WA/ku+KaGcDlLXJARuQzHUp44XxN+4C6x/V5mRg6vw/qG1E96Ozd7fauhd/BK2Jw19E
	vUQO7MpTGM0HBO1KEPGNYAupV1XhkxYeuSt/6/fUfDSi8TilxBPWsEF/o8zt/upQxxVMawDTIje
	UP/IHce1GpsYV0oB+9TkZLCwIp6H0mnydh8x9/YQ5EM4QvUfBV9+C37GsBkH2Y8KFetUwm22rBU
	FRdAlVm4aY+u7uIQ2IkgX9GRFpx/W2ckA5LloMc8nWnjkvtsO3Zhfkca5VTGUEOHzxzi/3S7jsO
	Cp61NSTIi8VYDgJ8E8eaoMxQm4DgjQYhv1W65CZxRY+4ZTtEWdLYNyHdHn65dyK1g571SVkV6s1
	LlKE6uEhuHNSEke8f4Y/Zg4Rza7cycUEmU+UQkyffhYfYJGTD5Z/7vS+sRjzUayX3jELWt6i+kx
	sQp6JQMOVDJAD29VS83U0rDf3FNn47x3HIhMMZSp6zNyh6+c0nHD8FNzZlEYnz/wcA4WaNeR375
	XCiNLPyN3LmuBt/aDIRzGer/HGCFFdmWRGB3p73NT89x
X-Received: by 2002:a05:600c:4183:b0:4bd:912e:4f43 with SMTP id 5b1f17b1804b1-4bdcce55da3mr197964125e9.4.1798414099315;
        Sun, 27 Dec 2026 15:28:19 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:18 -0800 (PST)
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
Subject: [PATCH v4 08/11] sched/fair: perf_est: Take into account periodic tasks
Date: Mon, 28 Dec 2026 02:27:17 +0300
Message-ID: <20261227232720.37002-9-qyousef@layalina.io>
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

The new faster rampup is great for performance. But terrible for power.
We want the faster rampup to be only applied for tasks that are
transitioning from one periodic/steady state to another periodic/steady
state. But if they are stably periodic, then the faster rampup doesn't
make sense as util_avg describes their computational demand accurately
and we can rely on that to make accurate decision. And preserve the
power savings from being exact with the resources we give to this task
(ie: smaller DVFS headroom).

We detect periodic tasks based on util_avg across util_perf_update()
calls. If it is rising, then the task is going through a transition.

We rely on util_avg being stable for periodic tasks with very little
variations around one stable point.

We also make sure that if perf_est is decaying, increases in util_avg
wouldn't trigger a 'burst' to inflate perf_est further.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 include/linux/sched.h |  2 ++
 kernel/sched/core.c   |  2 ++
 kernel/sched/fair.c   | 19 +++++++++++++++++++
 3 files changed, 23 insertions(+)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index b41b1413e52f3..2b1f678079b4a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -934,6 +934,8 @@ struct task_struct {
 	struct uclamp_se		uclamp[UCLAMP_CNT];
 #endif
 
+	unsigned long			util_avg_dequeued;
+
 	struct sched_statistics         stats;
 
 #ifdef CONFIG_PREEMPT_NOTIFIERS
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 5f82f08623149..eaed6777a5f3e 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4692,6 +4692,8 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 #endif
 #endif
 
+	p->util_avg_dequeued		= 0;
+
 #ifdef CONFIG_SCHEDSTATS
 	/* Even if schedstat is disabled, there should not be garbage */
 	memset(&p->stats, 0, sizeof(p->stats));
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3f4b8461a9882..fc34cddb80084 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6207,6 +6207,11 @@ static inline unsigned long task_util(struct task_struct *p)
 	return READ_ONCE(p->se.avg.util_avg);
 }
 
+static inline unsigned long task_util_dequeued(struct task_struct *p)
+{
+	return READ_ONCE(p->util_avg_dequeued);
+}
+
 static inline unsigned long _task_util_est(struct task_struct *p)
 {
 	return READ_ONCE(p->se.avg.util_est) & ~UTIL_AVG_UNCHANGED;
@@ -6284,6 +6289,7 @@ static inline void util_perf_dequeue(struct cfs_rq *cfs_rq,
 	trace_sched_perf_est_cfs_tp(cfs_rq);
 }
 
+static inline unsigned long task_util_dequeued(struct task_struct *p);
 /*
  * Update perf_est for a running task ignoring utilization invariance so that
  * if the task suddenly becomes busy it will rampup quickly to settle down to
@@ -6325,10 +6331,23 @@ static inline void util_perf_update(struct cfs_rq *cfs_rq,
 		WRITE_ONCE(se->avg.perf_est, perf);
 		se->delta_exec = 0;
 
+		/*
+		 * Record max(util, perf) rather than raw task_util(p) so that
+		 * when perf_est or util_est is still decaying from a prior
+		 * burst while task_util(p) has dropped, small jitter on the
+		 * next activation cannot re-trigger util_perf_update() and
+		 * re-inflate the decaying estimate upward.
+		 */
+		p->util_avg_dequeued = max(util, perf);
+
 		trace_sched_perf_est_se_tp(se);
 		return;
 	}
 
+	if (task_util(p) <= task_util_dequeued(p) ||
+	    task_util(p) - task_util_dequeued(p) <= UTIL_EST_MARGIN)
+		return;
+
 	delta = se->delta_exec / 1024; /* PELT 1ms = 1024us */
 	base = max(prev_perf, _task_util_est(p));
 	perf = approximate_util_avg(base, delta);
-- 
2.53.0

