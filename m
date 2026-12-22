Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972807;
	b=F7HekHsJPPNhzRcolEZTSGNZtMPnbQ7D4dswyeSo62owdz+Y6meqYJSvG3BG/U9bjxnV
	 xdF1sY9rWDaPKmDOytZWJAsA+2fcoMfydPSTG8qCudtGjTfNinhARLZK1QQT77AyZsGxQ
	 61xypqVQFy6Eezx2Wbe7UmtvBvW8cGZE7rEdBWwZ5RD25pKt/zAvph1ozwzPHYFDQQfpz
	 o5dlMKvHqpLpJtTRmbhO+FvAjIqkZqzH4aGSFdvN4EnoZMb6nW0DmwuBs/GtedrtaieN5
	 Jz30/z8DyYIDYHljrnDTdbwfdndCfezfTefrgiWBdHEXnY2vQjujh+bAiYDUEH+4f+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhPuCd6HR75+Ak070M70ypO048de2tY4qTs5kB637DA=;
	b=hY7wmHNTBRX+7/TIpoKXIhsHhvbmzrvd4ZeN40ti0abbwbQ7fNSw0D4eRXfWiP/doO8o
	 xVt7NtTZRFvvnhNiR7epfTdI/OgVumCVJ5E52ogqyhvGQRJ396+wTges7uiCp7OXcoH2L
	 QzQFQOWR082pZlJnynfCQoPkAsEUyRTpHBy1kaopN2IH2ZkgKQQ+QuBmoHPnIEkIbKPqw
	 9vE1hheEbm1WL5P2g22C0b+E2EXU/+NFw+aub86PcnECtdNLRep+DoLJu4pMFlIqOwjE0
	 ktV+1QBCOkNCF/brKN2olEjYraUn+bhGixw5eOyS6hkRQ5g3fPNr5kLX1BaR+O0P7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFGg9Ec6;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED6C606A6AD
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED6C606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YFGg9Ec6
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1728358c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972806; x=1798577606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nhPuCd6HR75+Ak070M70ypO048de2tY4qTs5kB637DA=;
        b=YFGg9Ec6jiM8D6wZDNM219XwPHyMxkewLjhwsa6OgQS45NGG+TwWvwXGTefnH1RARH
         8v/R6cq8S/M2L9qzyLl7TlC7eeeMnGO00MHexyyIIWozn+AMgChA/6rEENrWE8G/RWjg
         b/tg9ieC5ydpXZFsmPv/8MRhhz99keIUp2xnVvzmCYqHTmEkjRqxp1FjVy1waNo1Ckau
         1UOTyHQiJqyfgEZu1RfHL/3Nuntwm2mZWucabUo4l1CiaAVv6R/jJHb+36lCWHzeeTy8
         PUtiNoYMGXc/UzNiEoE/sigdhtutFOQVb1tmB6NaYrvdcCV90zmQKpBpFC9NdR7AwUzA
         V07A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972806; x=1798577606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nhPuCd6HR75+Ak070M70ypO048de2tY4qTs5kB637DA=;
        b=or+KaO6SaiEcJ/N8m0V8U6tADyIYof7v3lFCc00C2IqxnehrXJ2OAqsk1DJ2QEvJc7
         q2a50DtGt1YVkdkbvzz3Oam3CD9mHL0D4bAqR6yHGK5o2IhMtdSPkT2VTaLX5Lh8cbUQ
         0hCXxMmQ9TXQJolv71TqcoR6GjKwbPybnBXtZzK7SwKo4olaHMdTF5CYczwiGPsGWw1+
         6BFwpp9ArPzSSyuwbZr7Tox0vtlwusttjnKN87aKtRgMA5m3TV3d7IoZ2dDdkv7FnnjW
         RGeOEw2T9dEFqFz25YEPDuCc/pts3W3Nq0voef3JPgZZ0yhm5IJ0Y1zr5l/XHgbXNoM+
         Re2w==
X-Forwarded-Encrypted: i=1; AL+hErE1e5dNfTtsv8P9slhAmIxUSh2lo88DyXAN/tqmtwnF1XLcwqjBSK6uCbvIG8X5+TB1nZPCKhwaBmFrpZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Cw8axnBg+dsOgecYGR8pAZv0+WN3RXR3ys7/z0G4tZO7yf6Y
	YglRP6yUDSzG6eOsLpzEMon8v0WN54tcLCXyZphFwrhY5F7JDYMs6qervdAhXqlzHtgYW9f/RUD
	slOD1/bo=
X-Gm-Gg: AZFdTZfnjlXTclIQJKglM9vs0COL+3cJKZByK8+EpGirMGKSQPonDvjAXlP44hylXcR
	W984ojv/gdU1leqA1AMKMub6nogBtxMJeCA7ZqCrfvlSCL+Z4x13zXYk4BTnuBV/RBZBzwzL0j+
	ms49ah9PzAU28tICItSbGPZwe0bFzQ1+tIiqHf7YH6iP/Fu2oN1WIrmWrQykvpSiBqroxwR2yaO
	BOkTVGTWnoBfe4skyNJNYYG68myt1ChzNX+lm0RR71Hpjd9Qz5fRKgYL/frvkScQdonwjPZ9ZWC
	JkB1dTl/JcGTLpaEdIWb+VuPIjtnjSS+i2zHLh0mJ34hvGnQTMuGJ2e43T9p/7H/Nn7MxwaTsKD
	1GpcBLDGXPRj7YyVNyexul5LKnoIJDXGvbrhr0e0ZVok66Bz3EHb1PL6Ql1xSHJ3RMll4Alm7UX
	zdTg+OzWy1Rc6ucclXOl+qsio2sWaVEHo0F4HEkjWjgyeW3IHpcqlkDJrOLip0VKxgGyTbMYm1e
	uAOecZIFOq4ccDcr4NITCzkLVOTpJ3vtmkICrg21fst+oZhRylG8tmSWgy5po7FijS+pc4vmV/E
	V7G4V08V7vN1o/W+UeBMtByuLCIYcoP0LZXag6yUAPBwUCgUKRZ6eO1/Vf4QYSuoKEnfZhPNSB1
	r5usjU0BS3u2ohPp5q501x7ZdALk/L25atYi3+O8rT0jdFUmHWx1kqoxUsr9/Gtlssb+HogGQVk
	6Qd+oYJgQ4SzYUXYR/+/Y=
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38b1822e6d3mr4948452eec.11.1797972805394;
        Tue, 22 Dec 2026 12:53:25 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 12/13] exit: split release_task() into a locked and an unlocked part
Date: Tue, 22 Dec 2026 13:44:53 -0700
Message-ID: <20261222205311.269442-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

Move what release_task() does with tasklist_lock held into
release_task_locked(), and what it does after that into
release_task_unlocked(). The pid is now pinned with the lock held,
other than that there's no change.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 kernel/exit.c | 63 +++++++++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 22 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index c3138465ca6c..01410cd9fd69 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -129,6 +129,7 @@ late_initcall(kernel_exit_sysfs_init);
  */
 struct release_task_post {
 	struct pid *pids[PIDTYPE_MAX];
+	struct pid *thread_pid;
 };
 
 static void __unhash_process(struct release_task_post *post, struct task_struct *p,
@@ -240,38 +241,30 @@ void __weak release_thread(struct task_struct *dead_task)
 {
 }
 
-void release_task(struct task_struct *p)
+/*
+ * The part of release_task() that needs tasklist_lock. Returns the leader if
+ * that must be released as well.
+ */
+static struct task_struct *release_task_locked(struct release_task_post *post,
+					       struct task_struct *p)
 {
-	struct release_task_post post;
+	struct task_struct *leader = p->group_leader;
 	struct wait_locks wl = { };
-	struct task_struct *leader;
-	struct pid *thread_pid;
 	int zap_leader;
-repeat:
-	memset(&post, 0, sizeof(post));
-
-	/* don't need to get the RCU readlock here - the process is dead and
-	 * can't be modifying its own credentials. */
-	dec_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
-
-	pidfs_exit(p);
-	cgroup_task_release(p);
 
 	/*
 	 * Pin @thread_pid before __unhash_process() clears it. The last
 	 * PIDTYPE detach can otherwise free it before proc_flush_pid().
 	 */
-	thread_pid = get_pid(task_pid(p));
+	post->thread_pid = get_pid(task_pid(p));
 
-	write_lock_irq(&tasklist_lock);
-	leader = p->group_leader;
 	/* a waiter only sees an untraced sub-thread through a zombie leader */
 	if (thread_group_leader(p) || p->ptrace)
 		wait_lock_task(&wl, p);
 	if (leader != p && leader->exit_state == EXIT_ZOMBIE)
 		wait_lock_task(&wl, leader);
 	ptrace_release_task(p);
-	__exit_signal(&post, p);
+	__exit_signal(post, p);
 
 	/*
 	 * If we are the last non-leader member of the thread
@@ -295,13 +288,19 @@ void release_task(struct task_struct *p)
 	}
 
 	wait_unlock(&wl);
-	write_unlock_irq(&tasklist_lock);
-	proc_flush_pid(thread_pid);
-	put_pid(thread_pid);
+	return zap_leader ? leader : NULL;
+}
+
+/* The part of release_task() that's done after tasklist_lock is dropped */
+static void release_task_unlocked(struct release_task_post *post,
+				  struct task_struct *p)
+{
+	proc_flush_pid(post->thread_pid);
+	put_pid(post->thread_pid);
 	exit_cred_namespaces(p);
 	add_device_randomness(&p->se.sum_exec_runtime,
 			      sizeof(p->se.sum_exec_runtime));
-	free_pids(post.pids);
+	free_pids(post->pids);
 	release_thread(p);
 	/*
 	 * This task was already removed from the process/thread/pid lists and
@@ -315,9 +314,29 @@ void release_task(struct task_struct *p)
 		flush_sigqueue(&p->signal->shared_pending);
 
 	put_task_struct_rcu_user(p);
+}
+
+void release_task(struct task_struct *p)
+{
+	struct release_task_post post;
+	struct task_struct *leader;
+repeat:
+	memset(&post, 0, sizeof(post));
+
+	/* don't need to get the RCU readlock here - the process is dead and
+	 * can't be modifying its own credentials. */
+	dec_rlimit_ucounts(task_ucounts(p), UCOUNT_RLIMIT_NPROC, 1);
+
+	pidfs_exit(p);
+	cgroup_task_release(p);
+
+	write_lock_irq(&tasklist_lock);
+	leader = release_task_locked(&post, p);
+	write_unlock_irq(&tasklist_lock);
+	release_task_unlocked(&post, p);
 
 	p = leader;
-	if (unlikely(zap_leader))
+	if (unlikely(p))
 		goto repeat;
 }
 
-- 
2.55.0

