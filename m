Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439887;
	b=GXAZ7qjegdJKXOw8rY4P2Fu5OcDQ/WYqEh3Ax4paPYf61Wv4IkXcxF3sNJ2dDfJ6jisd
	 Azxcm/9w6l5moR8HITcq1I2h61gWzbVjaAvyn/iIKCuDTKHcNdKbD5jF/P4/VRO0XYmKz
	 x+STpyspgEuWQ4gtqlJF3Q3z46ktSaV2uasdE5j7XqgZec+CuOuqoLA1UaPFHPCeY4b8t
	 rz4YqTS3cBpEnNIUN494+aAERqkMQ7YoQTkrYNeJHjFhRhjThdk0/DrwJxm4x6ieyZkb6
	 GwupzBwjnqmG3ZkGb3ufJUzy482thAwDOaaKXnQPhfwxfYLFCQLeXr9YHeoWCTFEuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aV+GIy/2/EuLqg/HY9+Opc0o7cwu1zkiSlnclDzfmd0=;
	b=SZY/IaSPdegLBLwG7VDzzFX6+X2b05LhEd6tW+HZivi7MN4CUO0BhCtq78gWPGZ47q+7
	 IrQjANl4wKxg7mLglsZRv1DhyHp7DcsH5f4yZ47fw5WKKYEgh49SPmM5ArlAbg0h5JkKF
	 k9v5Vzv3avUUNeGQiew27Ju7qw7vL6DMDxMjYnyQWbsLmUMiu6Coyp4XYlp7w/skbP4aU
	 VnpdYk3lISqhhl2PGsFQHGJokHaoH/i1zsSxie8WDg5eOaWMfW6kWWCfoll03TzoshvoD
	 pDi0wogNuyeRY4QEKESe11yn2Oc16SFxJ+gpmfSuSl92R4kLJy9lKpgmahOATggiapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3tNJ1NN;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4ED606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B4ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3tNJ1NN
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so2112737c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796439886; x=1797044686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aV+GIy/2/EuLqg/HY9+Opc0o7cwu1zkiSlnclDzfmd0=;
        b=Z3tNJ1NNK4tgVFkliXVNj2ZtiTqmp53AOs0vN60wrjIhpI9Gdwj2IuqxwhUo5UNl+n
         lVp6Srpdx0lownPfU6c/jYBUDyafSIFBKGfDm9dFl/HZD9S/APdJGThAqR1XoiUIvP6q
         /+7vVWH+0pQ9brGAMTksar/fZVRcAvwauAvTGBos3GUc/qWNvA8z9qBPscFpIo5J4AfH
         2u4w4HpJAKlL5a328QUg9sr0coGp1oz2u9unuFewEu2Y9LFGAVJajdzji0ySlFfmFGA/
         VlsnIBEKedhr836YJ59AWc9fxqugqALGZAbgaCeKwfun/s2SYZ2ZraVAefkMBP8lVVuG
         UwEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439886; x=1797044686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aV+GIy/2/EuLqg/HY9+Opc0o7cwu1zkiSlnclDzfmd0=;
        b=fe9lzqNY50/UewGUM89JUQrlj8SOCWsiFOoqzajpTNhDhlDz7P1Mv6J5e3Jc0FpiO3
         550wzfv7Kc0Y2xPbk9EbUiIp5kjmG1M4VrF840JNbVORmxm9aEbDohKmkXx/2N0vKSHA
         S1oRTgXAFj9S/hNqvHeLzDAX4vjH/9pLHSyrf6bwlMfuaTjZvovIo+k/cYxQAZHhY8SH
         oMKhAWdWa5phmc8gcixe8ikxo0zUWq8CQZu4dLtqATnvDmRHJc5RPdHdCoC9KYrSWD6D
         xnNIUp1Bbofllv/xgC1k5iMZIq1dWBdlKtac7eQ0C2Py/l0FhaubOVmh6RwyP3yLB2+n
         p/+g==
X-Forwarded-Encrypted: i=1; AL+hErGuUITByJGVclm0FfilgAW5sj9+VXFfYJFk9PfAedL97haRPD9wx3ejGHy6A21MDsR/REv9TrsqF9W9cZE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vyyAQOyth6f4fGMncmjjMybgfohw7lQxqWDr+ZQDuihlXtTUu
	bz+UUfP+Q5ZpYgc8ZIWrY+dr32qggZ8GpQlEwH3RN0jR4lEcZKULjsNs
X-Gm-Gg: AZFdTZdbt57jvm94VXfERREAxf5hShmJ0K7BioEa6MnDKq+dfMEkejtJJQVb2xtZUAc
	UjIW4SUwZWW/9FJgRoV5oy381mFbqDmyBwg5dzxoQ8Hrj3BZnm6sZ8T+/y+zghdgA5c9LAGVAOI
	CpfIFUvRoq9jU8CKdlLzP6ENsivTMMR+P6Jpj8IMBPOfE+QGri4nw9GUOWfZ3OP57Odecc9R/LX
	W42YkyjgBDqWUmI18BfSa24r/s9zTkdUrMZ+sN5y0msbGWGFRRRAyIbu82WrvRKavLLfdb3t6JA
	dmwyVKju3Utv0Cv7AMG8u1ikfgHTqxKxa1uFRXFIcLTgiuzVnopI+WQLHBcsiDY5HF5lcYDNC5I
	+p+xUKman6uTn5juLWO7sfnFy5Xj/e19A8gsalvkRdAv+G6h6qQ659B3EroAToJyjkir5MVu6vV
	p2Z1HrAzNdcDTERDviF3JVjdg1duV+VBFqV/FFQDPuzhkg2Hrs+rUGcDeWC7hZZT9vvQpIMLkIU
	tWAY/Ui82x2KhVFt/KV0II9D0xw/ZzLjM2mOyzSMwEhc67kI9tVPg7WRudm7e5y72wuLoI4mfkJ
	d+vanypZzqDEQXKbUg+Tr4sEHRowWFFn3oVXYo7K+AeLrsDzRvIS+oRX/94xdeV1Lw==
X-Received: by 2002:a05:7022:fc0a:b0:1b5:dc3:209b with SMTP id a92af1059eb24-1b5d70ed353mr2893208c88.22.1796439886372;
        Fri, 04 Dec 2026 19:04:46 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11495765c88.7.2026.12.04.19.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:04:45 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Barret Rhoden <brho@google.com>,
	Josh Don <joshdon@google.com>,
	Hao Luo <haoluo@google.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH sched_ext/for-7.4-fixes v2 2/2] sched_ext: Don't enable a task twice when it migrates during fork
Date: Sat,  5 Dec 2026 03:04:27 +0000
Message-ID: <20261205030427.933980-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
References: <20261205030427.933980-1-hang.zhengyang1010@gmail.com>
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

A cgroup.procs write can migrate a new task between cgroup_post_fork()
and scx_post_fork(), while it is still in SCX_TASK_INIT. If the new
cgroup belongs to another scheduler, scx_rehome_task() sets the task
READY there and, on the ext class, enables it. scx_post_fork() then does
the same again, so ops.enable() runs twice, or the state check warns
about READY -> READY.

Leave such a task at INIT in scx_rehome_task() and let scx_post_fork()
finish it under the rq lock, as the previous patch made it do.

Fixes: bf9dee58ab56 ("sched_ext: Re-home tasks on cgroup migration")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/sched/ext/ext.c |  8 ++++----
 kernel/sched/ext/sub.c | 27 ++++++++++++++++++++-------
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 4750b73c2e59..2fed78e6928e 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4970,10 +4970,10 @@ void scx_post_fork(struct task_struct *p)
 		 * Enable @p now if it is on the ext class. Otherwise,
 		 * switching_to_scx() enables it if it ever switches over.
 		 *
-		 * A class switch before this point leaves enabling @p to us.
-		 * Set %READY and test the class under the rq lock it holds, so
-		 * that it can't run between the two and enable @p twice or not
-		 * at all.
+		 * Only we move @p from %INIT to %READY. Until then, a class
+		 * switch or a re-home leaves enabling @p to us. Set %READY and
+		 * test the class under the rq lock they hold, so that neither
+		 * can run between the two and enable @p twice or not at all.
 		 */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..ac4743e5f610 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1638,16 +1638,27 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to, normally overriding
+ * the state to %SCX_TASK_READY to account for the already completed init. A
+ * task on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root,
+ * stays %READY and is enabled by switching_to_scx() if it switches over.
+ *
+ * The exception is a task still being forked, which a cgroup migration can
+ * reach between cgroup_post_fork() and scx_post_fork(), at %SCX_TASK_INIT.
+ * scx_post_fork() makes @p %READY on @to and enables it if it is on the ext
+ * class, so leave @p at %INIT. Making @p %READY here too would enable it twice
+ * or trigger a READY -> READY validation failure.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	u32 state;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	/* the exit and re-init below overwrite it, read it first */
+	state = scx_get_task_state(p);
+
 	scx_prepare_task_sched_change(p);
 	scoped_guard (sched_change, p,
 		      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
@@ -1655,9 +1666,11 @@ static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (state != SCX_TASK_INIT) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 
-- 
2.53.0

