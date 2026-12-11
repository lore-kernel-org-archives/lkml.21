Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998290;
	b=B0ex/kdiGAXVWaBVHWUzjWQXugiHkA1WZeauU92pgb3Hcs6zvVOb4ejSzgVu34V5nqkR
	 ANPJ9Z90Kv6ce9X9wIk280txaL8bvaAo4+ZV7qWyGucrEnHwC+yrtZq0jZ+D11BlQG9k4
	 1dernKuzartSmaroHUwTh4qK6qtoMaolsO7ZXCIj6z24mM+p06KmYAohRa+vpJjlUpAr1
	 snuAKLCLeuO+46EjNAGulcby2hUSsf0VkjLWufT8oLDrmyZVBjwTDxRzmdi4fwzD1h6VL
	 gZekX+98yGDW+vrpA9q1d4xo9exybUxeRLs+r+cVgvx3s+igmm2Kwu5F3mmTMDt3HnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
	b=X4CdzI/RJYjcD6A4BKu7QbmQrIojxbk+0HPe6mSzZM7OqdGS/phQzNDXa1rGZyVVjUr3
	 exyw29H+I+nSvkWQE20As0LET0iXo3SCmrVDPmco0D9vaCxMelxdmKh/mXTkhf3Z/xjSy
	 MQJ2M0ogm81YJ1+WQExRMqjtJrtXZ3PReAeHs2TJmwf4XRuO0ez9AtH+6llDZ6m16FCAf
	 z56EWIYglPoZ55mDX7vGXoGB4nG3ZcLascm84qMU2wdtaX3rUI9q7RR61UcNW95C/S96M
	 OaxojLZT9icL5Zb7meUrVekxN0tiuOGek4oYamCDJxOTj7s/9kX/XvNU4wtueKGU6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vWQDCPCx;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB84606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB84606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vWQDCPCx
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so457512f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998288; x=1797603088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
        b=vWQDCPCx/+ZeR5hBO5Ca3nQdTnIh76LGIpSNSp9S8Z2q2fRcf+Ap4rRFVCOgXGWzac
         BreKZzmfXP/OFHwiuZAxH5Z/SqTgcnLB9qMZsq77YjM5p4W6LmjpaN1GXaXIZB2WqRD5
         B0Axy+3I8GPjLR/4LxT4LSjnU6kfuMtR3N6jxj8JgzH/+s+1WlSkBGf/VPYSK1z0kkYU
         R8OoNC0TJIGD/xMyt4OwPIdk9U/kBXld3CqrJur5qpnyMVQc6d7VXLbZorjJgPFWojPI
         R0PkrIMlWjfaKce4rPZA3Yxvmsr86PDJbh2EaN0HJ0UQ0QT3mbmeb3UvIFifgbrdTc/a
         ga/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998288; x=1797603088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
        b=vlcqlhe2tapYsK0wAy322fCeMhUbwJnDvFE/+AKdGV2AWahoDx7Ckg/q8JDFk5B28Z
         k+TmBp/Pr2vuAMM5jmKbjKaAo8lwljg8qXtcGQ6Oecy82ZUb07ODYs00GcBBXXIIwyC1
         KqKe3BAn/35wdiDCtgpk9Vu66WogVXRjpIGomV2+UfVxRqD6/rTkFrVP+3ugtscRdRE+
         8Lt7/Zkjj/rBvmRTXvvLmFCRrLtFoMbgjRPbOzrNjs8uF91GeTLIFg3rs5p0ZrkKJS4s
         DaG05k9894ODg3yHo1WGYJr5yo4Vq+bFkVH7HioT0YOvwSvdYyFbiSuKIGERLmGyubcF
         bZdA==
X-Forwarded-Encrypted: i=1; AL+hErFN97IsnJ8wyy00EYS7AyF6U4pTtCIQ7Jhp8BW1+1/vBI34/ykd3pH3gVBCmEVYHF1LGdA/77ri4YpHwXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdNCUFHlmnkedSUN62j+RnBwJOXi0+epnXiDdmHinZIsASSmIb
	KjjNON3RhIEpV8A/PgGGjHhwACgunKpAxG2phhZXcGbL+H5Ej2pvEYEaMunpWz3EubE=
X-Gm-Gg: AZFdTZe8eOThwHL6LsG8x392SarNiVrzT9oAPS76K1gORhfbTtVG0lm37oVetykZW5x
	CPguFk+XQbT+OdEXf/jy+JMMYm+RhUvmHFnavQGILiNH3ckkZDJzXVE6RslkHywky8ICGHugb63
	PWDfvJe3TXVECASaKVHS1ELA6CebVQ3nBKS8DrBcpznT7i95n6Y7AoLA+b+4MeP0/yokBu6FX3c
	m1R7WXZeKJDAVrgmwlY/LHn+0wMNjXRZRMptiZvCWIY35nH89lhtO5KrmyvWDs9h7duqiGfhcRH
	nJMMKLZVYS3ncjolQz8MVBZvSSm2VG0+o/o/EyNkWtr7fOmQQRtdOcvO52etWd2UEiupXS94ZFp
	DNq1HDgyl+3jzM8AxYi4qm/IGI5AoC/RdJycyI8QoEB5yAhIJp5jESxG2IXjsUKe7vFThRDh7BQ
	f20qFGmjjw9eU0x+Ccw2CF8xf4IVo46mty8ipfdD8S2BBt9nr3UzVYAWtaCBq0v2vWeOtNp+2yg
	8oYCdaVC2+cqCu4AxFxz8pwwocTqnh4KpRaGc3y6MktlEc7dhQSRgyU4qumkBstdVIg6LwZmsrl
	e2JpIT1TvyewecsqFf6oOAsbgoembj0pijGw2EiZreO+U1k=
X-Received: by 2002:a05:6000:2b89:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4e33c9af3fdmr2950015f8f.18.1796998287823;
        Fri, 11 Dec 2026 06:11:27 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:26 -0800 (PST)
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
Subject: [PATCH 02/20 v4] sched/fair: Cleanup task accounting
Date: Fri, 11 Dec 2026 15:11:00 +0100
Message-ID: <20261211141119.1442608-3-vincent.guittot@linaro.org>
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

Split account_entity_en/dequeue and move the task accounting part in
en/dequeue_task_fair instead of the en/dequeue_hierarchy

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 42 +++++++++++++++++-------------------------
 1 file changed, 17 insertions(+), 25 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index f36aa3f31ddf..77f0e1ba141b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1929,7 +1929,7 @@ void account_mm_sched(struct rq *rq, struct task_struct *p, s64 delta_exec)
 
 	mm_sched_llc = get_pref_llc(p, grp);
 
-	/* task not on rq accounted later in account_entity_enqueue() */
+	/* task not on rq accounted later in account_task_enqueue() */
 	if (task_running_on_cpu(rq->cpu, p) &&
 	    READ_ONCE(p->preferred_llc) != mm_sched_llc) {
 		account_llc_dequeue(rq, p);
@@ -4702,35 +4702,23 @@ static inline void update_scan_period(struct task_struct *p, int new_cpu)
 #endif /* !CONFIG_NUMA_BALANCING */
 
 static void
-account_entity_enqueue(struct cfs_rq *cfs_rq, struct sched_entity *se)
+account_task_enqueue(struct rq *rq, struct task_struct *p)
 {
-	WARN_ON_ONCE(cfs_rq != cfs_rq_of(se));
-	update_load_add(&cfs_rq->load, se->load.weight);
-	if (entity_is_task(se)) {
-		struct task_struct *p = task_of(se);
-		struct rq *rq = rq_of(cfs_rq);
+	struct sched_entity *se = &p->se;
 
-		account_numa_enqueue(rq, p);
-		account_llc_enqueue(rq, p);
-		list_add(&se->group_node, &rq->cfs_tasks);
-	}
-	cfs_rq->nr_queued++;
+	account_numa_enqueue(rq, p);
+	account_llc_enqueue(rq, p);
+	list_add(&se->group_node, &rq->cfs_tasks);
 }
 
 static void
-account_entity_dequeue(struct cfs_rq *cfs_rq, struct sched_entity *se)
+account_task_dequeue(struct rq *rq, struct task_struct *p)
 {
-	WARN_ON_ONCE(cfs_rq != cfs_rq_of(se));
-	update_load_sub(&cfs_rq->load, se->load.weight);
-	if (entity_is_task(se)) {
-		struct task_struct *p = task_of(se);
-		struct rq *rq = rq_of(cfs_rq);
+	struct sched_entity *se = &p->se;
 
-		account_numa_dequeue(rq, p);
-		account_llc_dequeue(rq, p);
-		list_del_init(&se->group_node);
-	}
-	cfs_rq->nr_queued--;
+	account_numa_dequeue(rq, p);
+	account_llc_dequeue(rq, p);
+	list_del_init(&se->group_node);
 }
 
 /*
@@ -6587,7 +6575,8 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 	 */
 	update_cfs_group(se);
 
-	account_entity_enqueue(cfs_rq, se);
+	update_load_add(&cfs_rq->load, se->load.weight);
+	cfs_rq->nr_queued++;
 
 	check_schedstat_required();
 	update_stats_enqueue_fair(cfs_rq, se, flags);
@@ -6696,7 +6685,8 @@ dequeue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 	update_stats_dequeue_fair(cfs_rq, se, flags);
 
 	se->on_rq = 0;
-	account_entity_dequeue(cfs_rq, se);
+	update_load_sub(&cfs_rq->load, se->load.weight);
+	cfs_rq->nr_queued--;
 
 	/* return excess runtime on last dequeue */
 	return_cfs_rq_runtime(cfs_rq);
@@ -8288,6 +8278,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		place_entity(cfs_rq, se, flags);
 
 	weight = enqueue_hierarchy(p, flags);
+	account_task_enqueue(rq, p);
 
 	if (!curr) {
 		reweight_eevdf(cfs_rq, se, weight, false);
@@ -8410,6 +8401,7 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	}
 
 	dequeue_hierarchy(p, flags);
+	account_task_dequeue(rq, p);
 
 	if (sched_feat(PLACE_REL_DEADLINE) && !task_sleep) {
 		se->deadline -= se->vruntime;
-- 
2.53.0

