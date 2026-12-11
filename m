Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998296;
	b=eaE1w7wlEqPT1OtcFvYjtlYiWG9FAmk6Mp3KcLQDV07C+QEQZJ2/lEf1EDPgmh+Byx3C
	 e18Iqgizgtzz140mHoirUMNym4gKFPAN4eK2WqjMnxoTF0Nn5kc88KEx/APXy8MczknqU
	 nbqB4ZfCh3+G81eMPKne8dttskxaUU+QVab/TS4MHhkWZ/gpw1n87IYHxYXQAfjjZGLaI
	 qEvV44vqCxYBYI2/LcfGA0FSZedksm45Bd+HWrBwYMXirRukH+/8ZRI3nlISMbuqq7oTg
	 Ymp1KukY2UpuKg9Tz/fp9PZaHER30RxHdHiwAYW8txzMjhmzWs4nXEA/lzXYcSJOLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
	b=ivZ5u9NJTOE1Y8jRY6ll0dkapqbQkJvZGVIe3aVNJvN18ZQUmvivtOFB7UOYwMf20YjX
	 gEewfAfUJjuUflY4eRgzMjIGfynOzOOBcxKZ9lgStv5bw3fHikKjezwvglejOt0zSS7qV
	 MO6zv/bNgo2Brpg7+//VZRS6GGUIvrSSgPrwgxbcv4nh7n4mBfPrtrwV7quu/claCgBo2
	 nwGh5Oao3Ubxh6F5+kCGTQmLJNiba04CtlQYGZD3X508j1I0HLYikErdsq9FpqwYCc+Zm
	 FmzHlvdUfhH/nKM++oJIGJgedk6K8SUcnDnJVASncwJOnsqGKpOayA7oyWRRFURpLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KcK9O+nd;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEB7606A69A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEB7606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KcK9O+nd
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so457624f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998294; x=1797603094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
        b=KcK9O+ndHoZZwSKG+bY5TeC8zrjenEYKOoKeP/yQBIa5HzWdYR6lM5/aA/4HZLfbPu
         GRPYoBZIz2s4S69jVszaoNVj8TyXKDhXJMGOi5ire5PHcwEXgso9IPYzPTEwMRtYdOAf
         Xu8OoLBJkgrMuXw3c/hBF3zT/cO5LJ/uKiJFDn7YIMHtw1fzTaz6LAnMgbh+qZYa3xqA
         ozYQYCN/WXixI5ksNV7QRlSJ0b2Gb6nUCYKFu9rfjCT1A8dfd01qvIPF03n7Hg/yemPk
         IuTHogoWl3OQRK4Ycqdv75cwiEsz7MSLgHKCkCYbrlgUxIytrrZPHTyqXlTpaODNoQ+2
         zvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998294; x=1797603094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
        b=paVdE+zxk8JP306ZuGSCkh01JmRdsn2Omzq7NuEKILdKM7cPEu5skCPkuR54YZqgt6
         LJYfaoVa7vRSptc532tMD9rRST0jxjix5nTseLm9NefUeonLc3v2lI559HAJ0PYPAG7I
         cgJFNSNLIZ7V57bWx/j8PhLSeRrI1O4sKdaJz5kalYd2wFJMQcNBSDvkoUXY78U9UH61
         PdHcPZx32GH+5NGKY5d2f2WKh5X3R/MogrdkqbZ56iAJ7nkDF8jC3CfsBC0DRQD97hwR
         ZkNbu4q/BfrheBFDEv0A5RT/82//zSjw4Q6B6tIUAVFMBcqfo0NavrUOYI3OIyndBX7v
         f0Gw==
X-Forwarded-Encrypted: i=1; AL+hErF1xtNJtsTcgv3p+F+EM9R0t5RNdj4D3YNWiL/4+oCl2zSlqyPamK8jGVWNhkwkaEMoCPvEOILp3tZfL1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw9zba1QYPOGGWNoyrFu/+5eJ/q9M7m1YatEg5qR5s6ui73KW2
	fKfuh6dhyy282BScwCEU4WEtFxXrYk/WaR3Fu0s9cV83VINn/9JWg16Z47Ctg0Rut6I=
X-Gm-Gg: AZFdTZfCkBZqG8Gn3zPk6S31fzns4dG0DZA7qOFXB8VdKsi8FBJPEfrc8IhpMBbqQSa
	wI8JE7tcTkz2tIDeYK8904aTHDwQ8b/B2yg/Uf9WrjrRvd+dlCyB9vPBztWAP8TPrqiDVCmkfjt
	fZvbk46t6rd90Q3ndgwGHtttD+sxS+5fVcFjqYEjtixFFYQA1LPe3cYx7aCXnMN9WxCIdqh8F9X
	1go1k+Jz1tao8/hnX9by+5eRL+Yhp3B9Lc2W/mU9yvipCy1lL3CVcJT8b4A1aTYFhQw67Qzqv2U
	dL7gWGwzxrsa+c9tqhYgeUBWcUGtmZlZ4aLuZKT/1cY9NoK02mMCfCyZwAHysf+nmFcVAS2vdZ3
	RW9dRHPRfQLhQekCO9DhYxBjiqcfFuK1zyopOc0JN9l/hqSqM9Jko3eR9H8yIKlfMqh5YQ6iCin
	oRjxRslgGe7RY6NrcEbFd1PUELsPdBAdjuC1rAVu0al0C7eWXgfcFrUGmttXbNZS8Wai4ykHhI7
	uphPGZ5NkxqsX1i6zYbqETcioaRwVM9PUZtPvz/CngFmcjJTvv2surpV4+/NaBOSQ9X638SedRk
	jhnBymmgPUyBKT6s3jcA7J16J/pxdyeh2RSs/mE/19w0amE=
X-Received: by 2002:a05:6000:2212:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4e33dc028bbmr4460371f8f.45.1796998293685;
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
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
Subject: [PATCH 06/20 v4] sched/eevdf: Add per cpu cached min_slice
Date: Fri, 11 Dec 2026 15:11:04 +0100
Message-ID: <20261211141119.1442608-7-vincent.guittot@linaro.org>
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

In order to use min_slice during CPU selection, update a cached value when
needed after en/dequeuing a new task. This cached value includes current
task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
---
 kernel/sched/core.c  |  1 +
 kernel/sched/fair.c  | 28 ++++++++++++++++++++++++++++
 kernel/sched/sched.h |  1 +
 3 files changed, 30 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..4277091f62e0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9115,6 +9115,7 @@ void __init sched_init(void)
 		RCU_INIT_POINTER(rq->sd, NULL);
 		RCU_INIT_POINTER(rq->rd, NULL);
 		rq->cpu_capacity = SCHED_CAPACITY_SCALE;
+		rq->min_slice = 0;
 		rq->balance_callback = &balance_push_callback;
 		rq->active_balance = 0;
 		rq->next_balance = jiffies;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index be48bca84081..37c7e3492263 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1079,6 +1079,30 @@ RB_DECLARE_CALLBACKS(static, min_vruntime_cb,
 		     RB_AUG(slice, min_slice, min),
 		     RB_AUG(slice, max_slice, max));
 
+/*
+ * Entity's slice is in the range [100us:100ms].
+ */
+static unsigned long get_rq_min_slice(struct rq *rq)
+{
+	return READ_ONCE(rq->min_slice);
+}
+
+static void __update_rq_min_slice(struct rq *rq)
+{
+	unsigned long min = cfs_rq_min_slice(&rq->cfs);
+
+	/*
+	 * When there is no task enqueued, we check idleness instead of slice.
+	 * Reset min_slice so the rq will be selected because its idlenes and
+	 * not because of slice comparison.
+	 */
+	if (min == ULONG_MAX)
+		min = 0;
+
+	if (min != get_rq_min_slice(rq))
+		WRITE_ONCE(rq->min_slice, min);
+}
+
 /*
  * Enqueue an entity into the rb-tree:
  */
@@ -8341,6 +8365,8 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		__enqueue_entity(cfs_rq, se);
 	}
 
+	__update_rq_min_slice(rq);
+
 	if (!rq_h_nr_queued && rq->cfs.h_nr_queued)
 		dl_server_start(&rq->fair_server);
 
@@ -8465,6 +8491,8 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	if (se != cfs_rq->curr)
 		__dequeue_entity(cfs_rq, se);
 
+	__update_rq_min_slice(rq);
+
 	sub_nr_running(rq, 1);
 
 	if (!rq->nr_running)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 7a44f208be4d..9258443864de 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1212,6 +1212,7 @@ struct rq {
 #endif
 	unsigned int		ttwu_pending;
 	unsigned long		cpu_capacity;
+	unsigned long		min_slice;
 #ifdef CONFIG_SCHED_PROXY_EXEC
 	struct task_struct __rcu	*donor;  /* Scheduling context */
 	struct task_struct __rcu	*curr;   /* Execution context */
-- 
2.53.0

