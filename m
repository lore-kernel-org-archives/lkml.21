Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998299;
	b=13B8Uqss+u6Nrt3OqrzvC+bw9i4SVLVa/FlHWMbqOPv/hB4uJNJsPmFr2sleaO6HBYyt
	 rJmmhLMzol7sYRy3wiEBYE6bvKynwA9u6LvUOpbd7nJMSwEwhTtSOxjoWVzyRdTcn8LxP
	 e7l/NpBbx2gUHTMmCzlC0JzfFtbPgimmXbTNshg46WiI5zMAqKksQoMmT4N+LT7HNFiQB
	 1998DOs4i8HE5GeypB38TROh1cqAPdR5As+7jRzaz0sPk78d0c6FoRki0Pi18vv4GyeUQ
	 gYsJQe27B7r4v4Y5iaG0+R3e+OvXZSx8ytkjRPvKoTqU78uonx30N+BoSnGufd1gTQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
	b=L54FRegvMejaULQ2RLIxY0P8nD7Yxy9Wt3FA+Vz5qT+xvkgsPgXHy0crddZagpYxYKlW
	 mU6dV06XHXJuPrKqIva3AfQ7EdGi/t9lqUB2dW5OI2sLLPsmoz3sDqd2+wOh26H4ay9cB
	 kf/zbtoQETNgBy0oukzdVp51PvQzb2MpXu93Qwv8WKMrDMRFehZXL+7p4sSuLMyHWuaLz
	 FpwICXbK0qqaf6K7/P0rpHyTjzPY5ot989T24PITIlWIPmFINzZyaHN2fFuKWyVkoH24s
	 s8C1cThPNJNZ0o9UkXIJ3xo5bCp1khf218bWDKc3J9p/BBTToWGR3aGK2rG3veWPU7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KuRlSvlV;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF987606A6BC
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF987606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KuRlSvlV
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so4492855e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998297; x=1797603097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
        b=KuRlSvlVpFf8CY9wADgRKYowbK8TRFN1JIfHKZJarrXwHxP5DfgqhGFRnexZLgJgYi
         d8/t4pdRHnSmSalGUuUM06yz50DPT0xcKVR0ZrBFLEfvTXNRbRESy7FYfy6dwask8Puy
         GSwINP5d3sqJ5lp/L0n/9UPSncwBVA8Bo1IrzARfj+zoHaokly+1a1wPWarbawhrGjiT
         xizV8MQ5Bo1t+lDM4nh7nJ5pqeq3WEVhT2b1ohAQvZAX75fSYWWYsQ7ktHUmezFs8yQN
         cw7uSc0XIYpFHN7qoAj2BS/8jcO72KZFKjH6QtawUoKmy7A/vqRAwtgJsXqDPF14Xkjl
         aXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998297; x=1797603097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
        b=Z9kXFBpReg8BOEVue0UkGZYdjbXrJVT5AUldsPvg/s4ZHsP2P9WJHOOvShUaC19wu3
         7q7PedXaTdX2z50Z2inrOTa3tQOmIc8/S3Y6wW2xMrNtQr7Iwypbq8pQ3YgajoS8LVnY
         t2sGgdjWt1k/SLL0LY00VcfhVdkGMF6olA+qlDbxpbcTmfyU2n26rPHZh/KlFNgoP32r
         CNW1W/vy2ljK8MGBVL5CWByCgzUSSsOjfuhnfhles0nPk953ZP+KD4zbBqAaRZPmQc/z
         ooufJeOmFBqC2oTy8oh+G2fdqt1PdeQC6w/jmqy030TGCvz7h0XCU2yE/jzNKtZ4G+Bl
         0Tmg==
X-Forwarded-Encrypted: i=1; AL+hErEVNOzJbL6J8K+1Mhmr+SEyxJ+71KY5Y0W6ZAFCQb4hIac2is9c0oLFl2tdrxOhvyFmEZGrMCPwvh/deXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z8w29ifgXJFPtojLVqZtMnMt6k/fyJNPWcnpE24bE12O0bHaf
	Hm/7figKoGkS3WhYxZanP5ISui4fR60P5vlR81eNLl87z60JPPGjBl2oKwHBdykBWpQ=
X-Gm-Gg: AZFdTZc04qoDDOKaEXnqyqSgVeOook7ppzQCr4EsuWlVQGDcdR7p1fWWfzzAMautvzX
	icR9rUYSmpd+/h3pIk+3mryptMAwM4ibxTjvtM8du6MR3xyo+zq5vALMTbZ1Tptr622yhoJX/d0
	UkM2v9EmbZt4lIbMa+FApxQbHVBvG/AwbyX089c9Z7g2UNWuzH+GetvaBY4Hvbi2TUem3Z1jUDx
	qTPeL++m11vvryz96VcImwI3yoz6K7FvhUIIhYOqMAOsSnuZQwck98BKZfec1i3iQwbZe9xeTdr
	U8ILEtXLOpDv+Sc60EKhLNydCdQzZn7JxO6A+Ol0McY7NgKK0JzjKmbctJph4VXh5zOA3zoeSkm
	hpKVx1+qLZCzFf9BsGKv5co+gdL6cEX3KXb8XmMD+HuWn5OZXsdDiSo9MKXSH2jhibTdjz4/Ylq
	dioTqemg++BJcUaEe/N+/aqCuP1vncIOWnPiqnYHB3Gk7ec0ZKAEUmt5cttL1fPpS1xX2as+2JA
	x5TU6NvjDol5IFxd4+vyI0wUjiCejij9/INykQ3vIrQvkEBWso2xn0hRoq3l8DLl3wqR7nLdlpI
	uQn5uA/63N4Om8xmope0SvntEts7zUvgk55fqtD9n3IOtg==
X-Received: by 2002:a05:600c:4292:b0:4bc:5bc:a123 with SMTP id 5b1f17b1804b1-4bc2bff8deemr22665845e9.1.1796998297063;
        Fri, 11 Dec 2026 06:11:37 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:36 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 09/20 v4] sched/fair: Support not wakeup case in select_idle_sibling
Date: Fri, 11 Dec 2026 15:11:07 +0100
Message-ID: <20261211141119.1442608-10-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

With push callback mechanism, select_task_rq_fair() can be called for a
task that is already enqueued. Take into account this case when choosing
an idle CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 43 +++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3d34a708a22c..018e8103a157 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8223,10 +8223,32 @@ static int choose_sched_idle_rq(struct rq *rq, struct task_struct *p)
 	return sched_idle_rq(rq) && !task_has_idle_policy(p);
 }
 
+static inline unsigned int cfs_h_nr_delayed(struct rq *rq)
+{
+	return (rq->cfs.h_nr_queued - rq->cfs.h_nr_runnable);
+}
+
+static int idle_rq_without(struct rq *rq, struct task_struct *p);
+static unsigned int task_running_on_cpu(int cpu, struct task_struct *p);
+
+static int choose_idle_rq_without(struct rq *rq, struct task_struct *p)
+{
+	if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
+		return 0;
+
+	if (!task_running_on_cpu(cpu_of(rq), p))
+		return 0;
+
+	return idle_rq_without(rq, p);
+}
+
 static int choose_idle_cpu(int cpu, struct task_struct *p)
 {
+	struct rq *rq = cpu_rq(cpu);
+
 	return available_idle_cpu(cpu) ||
-	       choose_sched_idle_rq(cpu_rq(cpu), p);
+	       choose_sched_idle_rq(rq, p) ||
+	       choose_idle_rq_without(rq, p);
 }
 
 static void
@@ -8559,11 +8581,6 @@ static bool dequeue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	return true;
 }
 
-static inline unsigned int cfs_h_nr_delayed(struct rq *rq)
-{
-	return (rq->cfs.h_nr_queued - rq->cfs.h_nr_runnable);
-}
-
 /* Working cpumask for: sched_balance_rq(), sched_balance_newidle(). */
 static DEFINE_PER_CPU(cpumask_var_t, load_balance_mask);
 static DEFINE_PER_CPU(cpumask_var_t, select_rq_mask);
@@ -12775,23 +12792,21 @@ static unsigned int task_running_on_cpu(int cpu, struct task_struct *p)
 }
 
 /**
- * idle_cpu_without - would a given CPU be idle without p ?
- * @cpu: the processor on which idleness is tested.
+ * idle_rq_without - would a given CPU be idle without p ?
+ * @rq: the runqueue on which idleness is tested.
  * @p: task which should be ignored.
  *
  * Return: 1 if the CPU would be idle. 0 otherwise.
  */
-static int idle_cpu_without(int cpu, struct task_struct *p)
+static int idle_rq_without(struct rq *rq, struct task_struct *p)
 {
-	struct rq *rq = cpu_rq(cpu);
-
 	if (rq->curr != rq->idle && rq->curr != p)
 		return 0;
 
 	/*
 	 * rq->nr_running can't be used but an updated version without the
 	 * impact of p on cpu must be used instead. The updated nr_running
-	 * be computed and tested before calling idle_cpu_without().
+	 * be computed and tested before calling idle_rq_without().
 	 */
 
 	if (rq->ttwu_pending)
@@ -12834,9 +12849,9 @@ static inline void update_sg_wakeup_stats(struct sched_domain *sd,
 		sgs->sum_nr_running += nr_running;
 
 		/*
-		 * No need to call idle_cpu_without() if nr_running is not 0
+		 * No need to call idle_rq_without() if nr_running is not 0
 		 */
-		if (!nr_running && idle_cpu_without(i, p))
+		if (!nr_running && idle_rq_without(rq, p))
 			sgs->idle_cpus++;
 
 		/* Check if task fits in the CPU */
-- 
2.53.0

