Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998304;
	b=aw85BvfH7a2PHoAsBfN0KEGcP680lipP/YhksMz+u8Mn2oZ9UifMzXKrWmHdOw2DXdtF
	 leQkY4P5nqt5zOte9DngeHtbyriGgf3cvAR7wXo96RhiI8qU844AOMcs+gxbYAkkS5gIZ
	 1gM1VUxvEFocp9O5ezZfC2OkhgCPIBfkl+Vx5KSIkJAsIaYNMVT6V8oeIEvndq+iOTA6D
	 qTcpF1ZDwt67NadXrW/1U0iBMlvXXhMWR7Y9O4s6clDzESzk7YQ54znwwM9mxlk9R/BRF
	 cRsHFmCUPIAgL656Ti91YI9/l7iyaiSvI6XhNQRz0+W/eb2Azk5ypDFcyjHD/rPlQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
	b=pXBUh/8KtVqA+pWNsjDb9nzIM58rgcy4R+SuHxTr5d4CKiCp32pKg9pmW/83lsbdDol/
	 AgpIbFEousTjyrjsvdv+Tuv6fkjdYflZQx19DSFqB6KbsVz7sXURH3YCfLQq/8KKdBh9f
	 +GOsVB6d25wtb4EYklzJWk7RKQBraTblr+WJGzvgKqn2FyNf6l65j4dttmRumDafWkcpX
	 l9buym6Wpq44A+7Re7Z50jQ8+l+5+Vx4TokF6LHsMzxJY7Dyk6hzGrk3ny1mzyv5VNfIM
	 Z+SEnyIbNB6unPDji8U4LC85B4pHNZk8qQiUeDKMShjIirFbc9fnFeywDM+dEseZYbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FYRaYyvm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2E260A261F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2E260A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FYRaYyvm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so665658f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998303; x=1797603103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
        b=FYRaYyvm/fsBq61F/P/aMeBg5GZytUv5FPyYFWgVo0BqWbOmssa0VLMhfPd01ZeJNm
         7nWO2wA5fsrxvdE4oJSbwYz9FG+NVQrZMv2jJaK9BNhzS1dH0wZwDANiD24rLoow4Yzm
         cs5nsL1b8vEKOug+prd1+UD/MW4OymJ7f+qrf0ZPcQkWbaASFReWaWMU+6l8wVBLHkEc
         efM7Ovb8/SgyemiZHcSIEpaGcgl156o455/cpNi4PUROneRtI2XodwPxHtzPrUOf0auD
         fPNFLtATKwDtoJ56KSAmexZkMmwRSRdVAAvBmKSsmMhjEzwhYaJH+eR2Oijlr/S8Luil
         nQKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998303; x=1797603103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
        b=YvUonE0Zyzf/DSgL1jdEnRWMxYkLf7/t5pDI5j8/hdN0AKjGHvs2iJXLl2BOmsmi78
         6dycFgfZbcpWUd1/FabpSwSItSYo3VqC+C0tAbEH6MTCQePrrZQtifCD0ROVRdSMtCYP
         wce4i9P+OiE8qrOaKsjJlsKOFoUQctFmKwDkbWttlDHNoMNRRvJ6dEYbiKjB9FPEfx/m
         NfiWeNdVQW+GPwMIEVSt34IgoyQbynWQw1FKPogap6wEXxkn2AaOIDvp4+rTO9V5uSVn
         4sWBdQ7B/BfsPIiMiZqT9MInAB9QZ5YyN2QhV0zIFaDQt51cwL6oiaVKMltxvdG6Udf2
         gcEg==
X-Forwarded-Encrypted: i=1; AL+hErE86QD6f8UitshFOHxNpGwYetxKqZcnOOmGz6aBcV9oLwCmY+UGwSbpHhkDYotunkHXbjqSiSjd0po1JmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjhyQdsv2MneacpRe2CtiSvCDeHMXCgnacIQctU30oVvtEMA8t
	NXx9vaPHUqarGjiXZyflKIxkcTVHA6RVmVBLrY4BaWw+2I1G/zOMRdXNOu7vm1nLrz8=
X-Gm-Gg: AZFdTZe0DRFy90MsQY1UglL3lhJ9VrmLXn2B30gCTF2n5bAu1dGxqr5znY/mwUmTyCC
	BwVXE5AOZ/jGdhOmx0htZKboelVBCMG9+w1DKqMgkMMmwOl7LZLlb/C02oHDoWdvWGxBQfiN/3l
	jWYUR1f7hgtnGgRAVtkA6kWymrjG/1Dm15MUZUb/bRPwpFQQuEqWqLaaoS4/WHDw8S4R6T1Bq7z
	xDvK3rICWfwv2Vo5qd9GqQqnC9uazdjRb3vTTAhHa1AoNG2i+b2jv0N2kR/Va81GyCyc1xP0CHe
	DoEy32/UR0ZiU/YVMfmaIPseNzT0ODWmyUrFypFJ9Qjxaq9xl6hRWLAmTUzTGoy+sZb7iZrczF/
	kMVmFJ2g5YCgeZ44baFoRVEF1lkZ2339pQLbpt3GL5u+1T0bCrh7AoaAo9s4JO4bxlJ+MkY2IGw
	kivdSFOF5gzAhr7YQyTTDeeitpmTYaGtRb6RTHCxuq7Emei2crziKMLs+DQaXiRwItoDLYVN+1h
	a57G8tb/X42aU+YCW816hIYAFAwmH6CiW7NW1ymAHds12WraHKz4Ln6t1XPqbx/0sMogvqFDqMX
	DYZVaW4dahSPQz2eSEymHeMOAUofxhGpT5GGcniA4lnkUQ==
X-Received: by 2002:a05:6000:3102:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4e336c307b2mr4920372f8f.0.1796998302713;
        Fri, 11 Dec 2026 06:11:42 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:41 -0800 (PST)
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
Subject: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
Date: Fri, 11 Dec 2026 15:11:10 +0100
Message-ID: <20261211141119.1442608-13-vincent.guittot@linaro.org>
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

Instead of always unlocking local rq in order to lock both task and rq
in a safe order, just try to lock the task. If the task is already locked
by something else its state is probably changing and the conditions used
to add it in the pushable list are probably not true anymore so skipping
the push sequence seems like a good choice.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/core.c  |  4 ++--
 kernel/sched/fair.c  | 43 +++++++++++++++++++++++--------------------
 kernel/sched/sched.h |  3 ---
 3 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 17f53d4a377d..4277091f62e0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2617,8 +2617,8 @@ static inline bool is_cpu_allowed(struct task_struct *p, int cpu)
  *
  * Returns (locked) new rq. Old rq's lock is released.
  */
-struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-			    struct task_struct *p, int new_cpu)
+static struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
+				   struct task_struct *p, int new_cpu)
 	__must_hold(__rq_lockp(rq))
 {
 	lockdep_assert_rq_held(rq);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3705712312dc..cd29f0dc9be1 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10187,40 +10187,43 @@ static void fair_push_task(struct rq *rq, struct task_struct *next_task)
 {
 	int prev_cpu, new_cpu;
 	struct rq_flags rf;
-	struct rq *cur_rq;
-
-	/* We might release rq lock */
-	get_task_struct(next_task);
+	struct rq *new_rq;
 
 	prev_cpu = rq->cpu;
 
 	/*
-	 * We need to release rq lock and take both task and rq w/o
-	 * triggering a deadlock.
+	 * The safe lock ordering for task and rq is task 1st then rq but we
+	 * already get the rq so just try to get task too. If task is already
+	 * locked, it is waiting for the rq's lock and it is about to change
+	 * task state so skipping the push sequence in order to speed up the
+	 * release of the lock is the best choice.
 	 */
-	raw_spin_rq_unlock(rq);
-
-	cur_rq = task_rq_lock(next_task, &rf);
-
-	/* Task already migrated */
-	if (cur_rq->cpu != prev_cpu)
-		goto skip_push;
+	if (!raw_spin_trylock(&next_task->pi_lock))
+		return;
 
 	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
 
 	/* Task doesn't need to migrate */
 	if (new_cpu == prev_cpu)
-		goto skip_push;
+		goto no_push;
+
+	new_rq = cpu_rq(new_cpu);
 
-	update_rq_clock(cur_rq);
-	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
+	deactivate_task(rq, next_task, 0);
+	set_task_cpu(next_task, new_cpu);
+	raw_spin_rq_unlock(rq);
 
-skip_push:
-	task_rq_unlock(cur_rq, next_task, &rf);
+	rq_lock(new_rq, &rf);
+	WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
+	activate_task(new_rq, next_task, 0);
+	wakeup_preempt(new_rq, next_task, 0);
+	rq_unlock(new_rq, &rf);
 
-	/* Restore rq state */
+	/* Restore rq lock state */
 	raw_spin_rq_lock(rq);
-	put_task_struct(next_task);
+
+no_push:
+	raw_spin_unlock(&next_task->pi_lock);
 }
 
 #define SCHED_NR_PUSH_BREAK 8
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index a4b03fb2a57c..9258443864de 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -4331,9 +4331,6 @@ void move_queued_task_locked(struct rq *src_rq, struct rq *dst_rq, struct task_s
 	wakeup_preempt(dst_rq, task, 0);
 }
 
-struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-			    struct task_struct *p, int new_cpu);
-
 static inline
 bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
 {
-- 
2.53.0

