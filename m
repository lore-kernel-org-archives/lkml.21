Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998310;
	b=c209dDGRoXnBilUv7VRXE74yjlkFIqSY8DBO3OAIBkI1AMyL+QSQfX6zAH09thfV3ZRl
	 5MYEd/omNhuCJfh6cI3ukXzxudrjFWt8FfGZJh+JRjrYGNhIMlyVK+/6BQHwv//3EXfJV
	 NMCQuYEOT7gjuzVnhfgSrDwOBGxLHjN1Jiy/7c4mwP0OxRkV6Ps9+WoGegArqvLgBySnu
	 9hwPjJBhxUzEOJ1TCgtJkaNWBque6Rtv2G95WGccqB7TJb7W//qqKrO/i+dlsjAAXO3yk
	 /G0Q66wmNTuPsWuoPPAz3jASJiJSIRyREyusiZVEjjV8hGbQTPvLtye+cPSO1UNBDug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I8Rw3oYl09llm4XOblWN0V2vB3y0cCOVfWHWBH0dKO0=;
	b=1zTaFDvPy3BUDDPbOOnW30jXvEuPP8JxOMPIAMJRWW6DOxzzFGSGlmykzUtO2p+W18JZ
	 loWjTxIfaWNkclR140Q9QtYkk+1m1JraiEntdMuEVYAamw52OS0ZlwRnubAat1hP+Hm1f
	 j0csyMWmQ5lreeItl3JkMLASieBpnHMMpDpxt1m3DM0B/LOGqkZw7jgwOytovagaBLNGR
	 sWj5woYhaN3ecPwVSGwyG+mCScz17uWggkFcdAOLbr42G2htqR6CGF0dOoM2pcEeFSqSj
	 DnVcOwTDc1ekGi4mdb/VnSYaR9PwiBOrXFbbZG8M7HkLp6wDoizSZw9VdwW/lWGoqVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kzfErkVR;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA6860A261C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA6860A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kzfErkVR
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e09aa5264so512997f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998308; x=1797603108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8Rw3oYl09llm4XOblWN0V2vB3y0cCOVfWHWBH0dKO0=;
        b=kzfErkVROpHEUielKxER95iNSkj+I/GN0CEWoQPa3XmKLBYbbSVrD8Roohe69v4RFX
         E/RsWXpiEKTu+QBk8ii70zm9ladlOnUNf7ADLT7PFqDel8fn5BFcuv5MLhL2hSlCRf3A
         ltSgKXV5yAeArpAq1rQ8LSKSy8v7u9haP03gMph6J1l/wHV1ZUOpz3/gYEwW3fmvCQJN
         41Vt1WcK1MO9SFed8aT0gjvXm8FNmak5Ds19xmqoRuQwLi41O7pUJE6RrYSlizCXJ87d
         fSPvwWzJscSLCo+wNjZ137uCnVwoOy2x//B1FAEU+NMI8nT2Rdn2nXFOXqZJ6XUFNAHE
         yOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998308; x=1797603108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8Rw3oYl09llm4XOblWN0V2vB3y0cCOVfWHWBH0dKO0=;
        b=wzvslUWBilP5ah0c6q/WdySp+ZazaqOB4xUadqDY9nsxcOF+KZn4tiA2y9vmKQvLuJ
         +Lvt8eY6wGcatdwg7YWcunMTVcjgGlIAyUm8N/Rk4M3PMqJBO3rOXsbDqg/N7OlLwe93
         uZOm5FpiUjPoXlObCKZg6WWdcZenwuoACiZd3LyjLnFFUQy/2hFxMiK6sXKfwzjUhe80
         Y2jn8SX/pWShYjIIh9PNnLse2wsQ/P5IFZgYr8OJaSRkF4IdZehti2jbIDdi+89WWq5j
         TOQU8Hx1173WnB9gZSeRi1n9eIiAYtrnD5GtUgevf2HCh3DqIoIG3ckDriW2pEUXx8WR
         WHOQ==
X-Forwarded-Encrypted: i=1; AL+hErHypXOVOR56tU+5ygQpF/1RgeITfWa7eTXtHVEYVeI+8mHvmope6f8E9I4MKdJEJW6/eIkY9TgpmToKtKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKr5YyDHxKL1IXMNgrhktukkRvjLNePNV7e81sOZE3BA77tR7p
	uRG06OpCD1CccqxEb6nR5yiws8HbLh4ee9z8tZZcgQGhXK8ZJKH1uOdXdGIxKQLJQiQ=
X-Gm-Gg: AZFdTZfM+NO5gh2erL+kjXtGemgAfo95/mlV8qZs28AWyQ/ivW6M5KLCAm71Wz7+jGv
	cafDSN3PiWYuUpcs0JCWvJG7JwUg5eaCk1aWmajHyWtNkZ/PVVZ+6ajPY/NtlPsjeCf4tiHUGjf
	J5/ObMKM2gMoCxB3Oz65T1b0+fADVW1CRZUj7xTmOks4KzvQ3n3XInLMOgyuEex9U+yG/D2wooH
	lkQM41lxrCwXC2qwY9NzsPUZoiip/QQRLtyvkNMp5aNlBBINg+ohk4zF82uFe5E/rVn0HlFVX/D
	1ets7czRzv+yxV3bGVLyL1upk6VcMjwTqZHRtLPGImYIOfWLALKce7CQNjl1hOukBh879mINZu6
	ODorE8d3auRENrXR9WOt5NHNnePuX9LnARfNLP8Rx4Gbioz34RvzoBW7HVnjhy8XJCZOQZHG/1r
	o+fIIy25iwDX3riZUCKRhpkSkB3cbyMKgPKKF5jwgOmmKdPsjbdubMmsHUignTaPU3nDxZIVswn
	mrVtk2Fal5UuzbTH5X4OnChpKxvYb1y37aw22vLEESskImpmkLx2BmXyAXGya3hUoKdPyYaDQcx
	qE9gmAtfx77rv13Wy3P321y7ua6Hkd9Uo9V4954/ve15Yc5aC88qVJgCkBPpxHPHIIM=
X-Received: by 2002:a05:6000:2b85:b0:4a7:73d5:703a with SMTP id ffacd0b85a97d-4e33d264fa3mr3642187f8f.23.1796998308447;
        Fri, 11 Dec 2026 06:11:48 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:46 -0800 (PST)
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
Subject: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
Date: Fri, 11 Dec 2026 15:11:13 +0100
Message-ID: <20261211141119.1442608-16-vincent.guittot@linaro.org>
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

When a task is alone on the CPU, it stays on CPU and can't be pushed to
a better CPU. In this special case, we use the tick to check and push
the running task on a better CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 312594284855..9599645b8cb5 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
 	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
 }
 
+static int active_load_balance_cpu_stop(void *data);
+
+/*
+ * See if the alone task running on the CPU should migrate on a better than
+ * the local one.
+ */
+static inline bool tick_push_task(struct task_struct *p, struct rq *rq, struct rq_flags *rf)
+	__must_hold(__rq_lockp(rq))
+{
+	int new_cpu, cpu = cpu_of(rq);
+
+	if (!sched_feat(PUSH_FAIR))
+		return false;
+
+	if (!rf)
+		return false;
+
+	if (WARN_ON(!p))
+		return false;
+
+	if (WARN_ON(!task_current_donor(rq, p)))
+		return false;
+
+	if (p->nr_cpus_allowed <= 1)
+		return false;
+
+	if (is_migration_disabled(p))
+		return false;
+
+	/* If there are several tasks, wait for being put back */
+	if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
+		return false;
+
+	if (!fair_check_pushable_task(rq, p))
+		return false;
+
+	if (!raw_spin_trylock(&p->pi_lock))
+		return false;
+
+	new_cpu = select_task_rq_fair(p, cpu, 0);
+
+	raw_spin_unlock(&p->pi_lock);
+
+	if (new_cpu == cpu)
+		return false;
+
+	/*
+	 * ->active_balance synchronizes accesses to
+	 * ->active_balance_work.  Once set, it's cleared
+	 * only after active load balance is finished.
+	 */
+	if (!rq->active_balance) {
+		rq->active_balance = 1;
+		rq->push_cpu = new_cpu;
+	} else {
+		return false;
+	}
+
+	preempt_disable();
+	rq_unpin_lock(rq, rf);
+	raw_spin_rq_unlock(rq);
+	stop_one_cpu_nowait(cpu,
+			    active_load_balance_cpu_stop, rq,
+			    &rq->active_balance_work);
+	preempt_enable();
+	raw_spin_rq_lock(rq);
+	rq_repin_lock(rq, rf);
+
+	return true;
+}
+
 /*
  * select_task_rq_fair: Select a target runqueue for the task.
  * There are 2 ways to select the target runqueue:
@@ -15764,8 +15835,10 @@ static void task_tick_fair(struct rq *rq, struct task_struct *curr, struct rq_fl
 	task_tick_numa(rq, curr);
 	task_tick_cache(rq, curr);
 
-	update_misfit_status(curr, rq);
-	check_update_overutilized_status(task_rq(curr));
+	if (!tick_push_task(curr, rq, rf)) {
+		update_misfit_status(curr, rq);
+		check_update_overutilized_status(task_rq(curr));
+	}
 }
 
 /*
-- 
2.53.0

