Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347685;
	b=P35C95iatGfc7E2mF6R71BlHhcSVpEQQPZn2srne4421remWeYlsFLNb/10L5jeYI1qX
	 +oRTnCwvxIzorPpI8VvqgC0tyiNWLyAA9wqk9Y6PAvjz3zPCW8hSrmMzopVyEJI+f9Ktx
	 3VhEjeRkKIzRN4f0FeUsQimoi8wdy+D3Fbtr6Aa9dvkvb9hmGclwODGaujQdjFA7AJZZt
	 zs6OMEztdGCh7EKwC22lIhpMnd1LcooA5jzr/sQzuVjKhEUggGulE9eeV0WpojGE9OR8w
	 ISWQYShHYCuU/Std6jXaky9emFGQ33HCyPT5GTmPyysfniEdylegGLBuyicd96gauPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFEItSMEWM1JaAOXSwMajAjUaeQxHB8RHxtj42fIyQ4=;
	b=gTDkjshClvGdQnVtYiId+W0xOADgIqBukSgVPCiu4m/eA1ROwQHoqCuEXwIQZtQHg/48
	 p/+Cwk8XNdSVPhu0XYL8IqCNU5meFMENPZIzsSWJ9b/oZQtOql0GWdkgNpst4pdpv6Jrh
	 6EgBzmrYVKNLWa4a8LrvAJdfduH0f1ZyKnOGDTrMISwyhsZT23zaZFB5wwS2xdx6iT6nR
	 p9wYsiCDy4xJ4f5pRgfvC1yg01HoS58WeF854EZpafg3g55tj7U9SAeBc8nL2kXAT9QFT
	 REdcAqYNh1JfJYKmOpGC7HlXe9GIIFUB81+3/Myj10zLh6sRYMfQQCHk5e4EW6nzmHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5ssgaHt;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5251606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5251606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5ssgaHt
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso551942eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796347684; x=1796952484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFEItSMEWM1JaAOXSwMajAjUaeQxHB8RHxtj42fIyQ4=;
        b=e5ssgaHtFXUeutBnUPe/fNkflQPV3G0qnJAkcULcoOQVUIHOkV9iSu2+TK3MREUp+9
         Ly41DkI/C3MdvJof4xrJvYkKa87b1kziBcSU24T9OFxaz+a+rFrxEE8XPwHNxVASZFzf
         6xqauUtz2ut0CynbkWGSe0Gc0PZ/KC8i6KWd/m7c9PuaUiKRtsDpUHnsg0ELa/yJjBBO
         dgmtrId6+5miF7wsPyySRwPlQmVucwae0HFsk/Xoq5o/IikwwSYnt+7GztPG03g8LxCP
         CB5zJXqivc1R1cRlP6tMD7Agshis8fJ8lP+TeITw2d9+L8RYcXMogwdt6jueDNTApLFi
         9VNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347684; x=1796952484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFEItSMEWM1JaAOXSwMajAjUaeQxHB8RHxtj42fIyQ4=;
        b=2Wyvk+wKqQlh1xOMDFaeDx38vkVtQ7kpW8YcvjSege/uNc0NJjetAP61MZ8Utxu7eY
         ZovLAWh9cB5ShhOBFrNpexvF9qapbHwpSISBB946Gpr31q3YYw49YS59H3DAzppBq/bt
         tKmbNdlEefcG+T4ukLS0qnXXzzQPMZZjZ2d1sH8VLxdOxpoYOjz59GWubelNhgqWknWm
         MGwIxN/ueoqe4awGcxxdb75VMup/b8PfRRIyXXgonpPYKvaq8U+N4FUiIU95tZDu81Qr
         len87ruZzk6hKq9Mrd1GiSiLqdLfmRVzV6t+Cs5xcHEPIzqD3+QS8+9jqJKOz/NbPijF
         ikiQ==
X-Forwarded-Encrypted: i=1; AL+hErEduMshEJFRN8lQ7UPGCh0eGTLR6e0lkv2H7kgRNvqb4xBgEvrzZMLg9k946HwcKZYVELXNWufurH6UP5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9//0e4jsX4iF1z2h/drqt2c8Ekqv1zhKPY7cRKttxDuVmHjbDy
	dEXixI51+5afuzYosjMT+BvATSpIoYh56Mis0/9jNdVMcXkDlmUsY7pT
X-Gm-Gg: AZFdTZdneRsoYY/ZOot54Yjvq4qGcD9RvCqEvg4F19r04N5l2OFDV4fZ5bPL75/pO6W
	x3zcWZ+w9QOlr9NdydU5oHBjbmtEq6LDetYOvULZtOh+kXqvti0VVJrluZWNS6B1x3B5Xx3HxBl
	L8VkSv7/68ogaI7ABZsmC7TfAs7GT/lkT3MwLeILI606wdTUQah52ChM8gSlKY11vA8OzaKBI2b
	9STpLPe2vAkL7+ygfuO3RiR0Y8JI5Dhj6BZ96fWvprFC4/CqaOXe3m/0zAtzoxlVe/AlXaCtPn7
	kVA9GV6+MYaHiTN6pSzPntRzQkgClsVOgvX9q/JufV1cxljh+zVCwwS4Dsw2mFnqwFRWne47tDo
	NjnI4VumeH3Dcd3gZLX0LzzQx0YkiMM1WnWcoqOnw3LcVdK86sSR+bpEWablHv8SZsP8ivFbpmV
	DT3BRC9Bqcb2oWo4M+zOQmYhV+z3RfTNIxeqXiiN8L4czNozVvU3QgodTtLnl5GO1fB4oHak+ID
	5uLpyaoWjMxmZ+J3J8gKbq0ACzO2JvTl4HvJTm9AKagyhQetwkcPbovLFJsqp5AngZ2xC0YRV6T
	ynpZUYeM5/5ZkE4UfkdYA7cbJD4LSAIlV26HTgN+lRXAA6AoSQui2mcs2avLC/pkBA==
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-38742cf7d1amr4960445eec.8.1796347683661;
        Thu, 03 Dec 2026 17:28:03 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm2376547c88.8.2026.12.03.17.27.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:28:03 -0800 (PST)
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
Subject: [PATCH sched_ext/for-7.4-fixes 2/2] sched_ext: Don't enable a task twice when it migrates during fork
Date: Fri,  4 Dec 2026 01:27:44 +0000
Message-ID: <20261204012744.195571-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
References: <20261204012744.195571-1-hang.zhengyang1010@gmail.com>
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
 kernel/sched/ext/ext.c |  2 +-
 kernel/sched/ext/sub.c | 26 +++++++++++++++++++-------
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 95149321b18f..ce05a0a10585 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4962,7 +4962,7 @@ void scx_post_fork(struct task_struct *p)
 		struct rq_flags rf;
 		struct rq *rq;
 
-		/* synchronize against switching_to_scx() and switched_from_scx() */
+		/* synchronize against the class switches and scx_rehome_task() */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
 
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 7c069a289766..83e76acd0add 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1638,16 +1638,26 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to. Unless @p is still
+ * being forked, override the state to %SCX_TASK_READY to account for the
+ * already completed init. A task on a non-ext class, possible under an
+ * %SCX_OPS_SWITCH_PARTIAL root, stays %READY and is enabled by
+ * switching_to_scx() if it switches over.
+ *
+ * A cgroup migration can reach @p after cgroup_post_fork() and before
+ * scx_post_fork(). Such @p is still %SCX_TASK_INIT. Leave it at %INIT on @to
+ * and let scx_post_fork() make it %READY and enable it. scx_post_fork() does
+ * that under the rq lock, which is held here too.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	bool forking;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	forking = scx_get_task_state(p) == SCX_TASK_INIT;
+
 	scx_prepare_task_sched_change(p);
 	scoped_guard (sched_change, p,
 		      DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK) {
@@ -1655,9 +1665,11 @@ static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (!forking) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 
-- 
2.53.0

