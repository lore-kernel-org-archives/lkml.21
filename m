Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031966;
	b=cyRJt2jW1LtfFetacZyu4Rm7c1xSAygyW2xj2rY1OxPNgAUCbua3IoNkzAf+8Hpx7eEp
	 R+Vnq74Q48nAaoh6xWO4j5EWpLzbpJLiNcZUHWxStYLQ444LriZdV9zBWF1w8CtA7AzJU
	 GIfXjsRz79KzvzQD/mQYCNOakFokqvN+tcecZ7PP2xH9lev7fXyRd+GxM27Nv8GOf08xT
	 sYtkMm6ioJChst92vY4srF6lpczmvnlHWrhjk3avebAoHp2XNLVVvUXfmGLxWpPLFmQjb
	 LPjb0iI7oiAXrkrxIStFj17ECOiXVODep1O2/ToN9DlWuCkJeCTQBjd3J2Cy10EPEfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031966;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GOYKnqW8S76bRaqexDNb7rwAWZ/9y4fBofwyOG/gKXc=;
	b=RXEJYiVXe0q9CwZ3BgUI2H6Q6sP8SXRJYueOPJDs1w6ESOrxZWxlv9HAOaTjy3myjGtR
	 AkxsxGZVQj0mNJaXY8wUK2KVYme0rOwX0lKUiRwA9CswsanAMilKdEuTvtyJ/sF+CfUTn
	 eTJ7kNckb2Ld6A7h7gbBqcQqTUnIscjey6QU5D6flVee0VDeVU7TxzYEVO9369l7Krkih
	 0I0BSnIvfYWdTyd3aJYhw/7vzI4V9fkMrTJc+k3TcQYmc9zehukttiuhCyw8IhLrCzH5b
	 4Lo72Xxj5juGYb7CBkfdtsZLhe/LnegPEPD03UR35Ewjla7xxSDLQvLIBdYaMzo8fCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="AtAH/Ww2";
	arc=none smtp.remote-ip=192.134.164.81
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98C6606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=AtAH/Ww2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GOYKnqW8S76bRaqexDNb7rwAWZ/9y4fBofwyOG/gKXc=;
  b=AtAH/Ww2NUmugY7lGnuc3yuRbH/LZJ7+IL/KOnB480ENL6pUrKyOrKDj
   pXChAGto7Ze7dvWZbWVAb0gWtnoDrt+t1xY6Z7F0N7tZc1XMhpXrS7pQi
   mUM4K2DewdTHcY9QB2l4lXrfVwXiqbxHvs+QTq8xSOv78Ql+dBKpPGn5S
   U=;
X-CSE-ConnectionGUID: NuyeK6e4SdyOPLTFxkjGuw==
X-CSE-MsgGUID: s6vof9fbRxSfjDO00E5YqQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753752"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:21 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Frederic Weisbecker <frederic@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 3/4] sched/cputime: Flush pending user and guest vtime at exit
Date: Wed, 23 Dec 2026 14:18:32 +0100
Message-Id: <20261223131830.478701-3-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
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

With generic vtime, an exiting task calls __exit_signal() in VTIME_SYS.
task_cputime() then only adds the pending system time, so the pending
user time of an exiting thread is lost from the thread group's utime.

Flush pending user and guest vtime in do_exit(). The task does not return
to userspace, so only system time can become pending after this.

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- New patch.
---
 include/linux/vtime.h  |  2 ++
 kernel/exit.c          |  2 ++
 kernel/sched/cputime.c | 23 +++++++++++++++++++++++
 3 files changed, 27 insertions(+)

diff --git a/include/linux/vtime.h b/include/linux/vtime.h
index 82825e775499..82a27f9d951a 100644
--- a/include/linux/vtime.h
+++ b/include/linux/vtime.h
@@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
 extern void vtime_guest_enter(struct task_struct *tsk);
 extern void vtime_guest_exit(struct task_struct *tsk);
 extern void vtime_init_idle(struct task_struct *tsk, int cpu);
+extern void vtime_exit_task(struct task_struct *tsk);
 #else /* !CONFIG_VIRT_CPU_ACCOUNTING_GEN  */
 static inline void vtime_user_enter(struct task_struct *tsk) { }
 static inline void vtime_user_exit(struct task_struct *tsk) { }
 static inline void vtime_guest_enter(struct task_struct *tsk) { }
 static inline void vtime_guest_exit(struct task_struct *tsk) { }
 static inline void vtime_init_idle(struct task_struct *tsk, int cpu) { }
+static inline void vtime_exit_task(struct task_struct *tsk) { }
 #endif
 
 static inline bool vtime_generic_enabled_cpu(int cpu)
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..125b1923a074 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -71,6 +71,7 @@
 #include <linux/unwind_deferred.h>
 #include <linux/uaccess.h>
 #include <linux/pidfs.h>
+#include <linux/vtime.h>
 
 #include <uapi/linux/wait.h>
 
@@ -923,6 +924,7 @@ void __noreturn do_exit(long code)
 
 	seccomp_filter_release(tsk);
 
+	vtime_exit_task(tsk);
 	acct_update_integrals(tsk);
 	group_dead = atomic_dec_and_test(&tsk->signal->live);
 	if (group_dead) {
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 822c55a5e4a0..8241fb37df0d 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1036,6 +1036,29 @@ void vtime_task_switch_generic(struct task_struct *prev)
 	write_seqcount_end(&vtime->seqcount);
 }
 
+/*
+ * Flush the pending user and guest time of the exiting current task. It does
+ * not return to userspace, so only system time can become pending after this.
+ */
+void vtime_exit_task(struct task_struct *tsk)
+{
+	struct vtime *vtime = &tsk->vtime;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	write_seqcount_begin(&vtime->seqcount);
+	if (vtime->utime) {
+		account_user_time(tsk, vtime->utime);
+		vtime->utime = 0;
+	}
+	if (vtime->gtime) {
+		account_guest_time(tsk, vtime->gtime);
+		vtime->gtime = 0;
+	}
+	write_seqcount_end(&vtime->seqcount);
+	local_irq_restore(flags);
+}
+
 void vtime_init_idle(struct task_struct *t, int cpu)
 {
 	struct vtime *vtime = &t->vtime;
-- 
2.34.1

