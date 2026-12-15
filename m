Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350527;
	b=arJ76dLGEka+jCaMlU1nLQ1BdS28ufL2BOHf67CYSVLMrmLNMfFYUlv77pmJUHzXxfyT
	 WN+tRRleuNavQSBO+q04R0uZyqlhdURF6hxT2jg9f9rUEifYmkazapmGjPcpU36Fg8zxv
	 DLfvibUFzBsMbjItFx0TP+slqdM8IA9DiqKDRk7fw6OC7X0MFIqAXhZZ8NHydcMf27C3W
	 JJt13Zt7IMafCx86n8O+xIN3ZDDjSsEvLTAA/VNyuFwjgipnk1m5Z9xlnFgxS6n87gVlQ
	 PQk3TU3i/izIQEGV1IBF45/0jT0oVjx+mpyqSnyGGFxNDqVKdG0RNrIgZ2u7MBs9Paw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350527;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wnTyhLQsRUbk522+x1XycT27iMSaMUm1PDjUAqEZw48=;
	b=2f04m5xCYHuFOLuonirxqb9sqzrHeJT5CqZ9VlxfQaeFvavfWFxd1bNRiu2QC4X88t9R
	 8joOD0ahA/jT/0OfKdshqy9pYDVl4bgM0BjpEQegS5msRBkgUKwiku8UJ7DIhENj4nl8Q
	 hoi05QaD4kmRugnci6WUzwJQPl95Ruwc+Ua0CX5WRFZsyKMKUN8APkrROhFb9PR+viuaN
	 hvTIyBP7XHc9ajQe7jPhDnkMP6JuCK5I+VM5Ne/HRuF+a+DfJ5MqgktvVhjO7eDVOKElx
	 r2lgAASNBKdgfSpy5mHtotyxNoHZGP94ym9uYffkxNNBEJl4AKiTaflk6Xx/HkFthqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OlBd8CJv;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ABB606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0ABB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OlBd8CJv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797350521; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=wnTyhLQsRUbk522+x1XycT27iMSaMUm1PDjUAqEZw48=;
	b=OlBd8CJvX0mxf1PGMneSSlL1qIlmMUk5JjUF4xJXLgvcHKTjsMT1e9KbSIcsjvFC/gq6VyFmQs7zHE3az3hkF8/MCFKlUnWzxMXlPl1F5d+zPBRwRm8OOz8VlsDZDYXyApiKuAZiYD29PVnuh9Tc34N/WeqmmPkLquEP6zXTeaY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHS7j4v_1797350519;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XHS7j4v_1797350519 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 00:02:00 +0800
Date: Wed, 16 Dec 2026 00:01:59 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Leon Hwang <leon.hwang@linux.dev>
Cc: Jia Zhu <zhujia.zj@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lance Yang <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
Message-ID: <ayFkd1e80i11-eAz@U-2FWC9VHC-2323.local>
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-3-zhujia.zj@bytedance.com>
 <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
 <12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev>
 <ayCVVAHvHyCmCgAx@U-2FWC9VHC-2323.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayCVVAHvHyCmCgAx@U-2FWC9VHC-2323.local>

On Tue, Dec 15, 2026 at 09:18:12AM +0800, Feng Tang wrote:
> On Mon, Dec 14, 2026 at 10:07:13PM +0800, Leon Hwang wrote:
> > On 2026/12/12 09:29, Feng Tang wrote:
> > > On Fri, Dec 11, 2026 at 06:31:00PM +0800, Jia Zhu wrote:
> > >> When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
> > >> adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
> > >> the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
> > >> reports and before panic().
> > >>
> > >> Add sys_info_with_extra() to keep the default fallback inside sys_info
> > >> while appending caller-supplied extra bits, and use it in hung_task.
> > >>
> > >> Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
> > > 
> > > The patch looks fine to me. And is this really a fix? I think the commit
> > > itself provides a basic function for other modules' use, while this
> > > patch is an improvement for error-dump of task hung.
> > > 
> > > Also just curious, do you use an unified 'kernel_si_mask' to cover
> > > multiple modules like task-hung, lockup, etc?
> > > 
> > Quick test for softlockup:
> > 
> > echo all_bt,mem > kernel_sys_info
> > echo all_bt > softlockup_sys_info
> > 
> > sys_info() could dump all bt because all_bt is excluded in lockup and
> > '__sys_info(si_mask ? : kernel_si_mask);'.
> > 
> > This issue should be fixed btw.
> 
> Good catch! I'll look into this, maybe one more 'exclude' parameter
> besides the 'extra' parameter added by Jia. 

Draft patch is here, please help to review, thanks!

---
From 7c96405fd704ae5c5fb648bce9b5974749093bb6 Mon Sep 17 00:00:00 2001
From: Feng Tang <feng.tang@linux.alibaba.com>
Date: Tue, 15 Dec 2026 14:17:22 +0800
Subject: [PATCH] watchdog: fix issues related about sys_info()

Leon raised an issue that default 'kernel_sys_info' could be misused
in such scenario:

"
Quick test for softlockup:

echo all_bt,mem > kernel_sys_info
echo all_bt > softlockup_sys_info
"

When a hard/soft lockup is detected, the watchdog may emit an all-CPU
backtrace itself, either because the legacy sysctl asks for it or
because the corresponding *_si_mask carries SYS_INFO_ALL_BT, and kernel
then calls sys_info() with SYS_INFO_ALL_BT masked off, so that the
backtrace is not done twice.

With commit 03ef32d665e8 ("sys_info: add a default kernel sys_info mask"),
sys_info(0) will fall back to the default kernel_sys_info mask.

So in Leon's case, the sys_info() should do nothing by design, but it
actually have both "all_bt,mem" handled again.

Add sys_info_with_exclude() helper, which resolves the default-mask
fallback first and then clears the bits the caller has already handled.

It also fixes an issue of possible double all-cpu backtrace, e.g.  when
	kernel_sys_info == "all_bt" && softlockup_sys_info == NULL

Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
Reported-by: Leon Hwang <leon.hwang@linux.dev>
Link: https://lore.kernel.org/lkml/12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev/
Signed-off-by: Feng Tang <feng.tang@linux.alibaba.com>
---
 arch/powerpc/kernel/watchdog.c | 18 ++++++++++++------
 include/linux/sys_info.h       |  1 +
 kernel/watchdog.c              |  6 ++++--
 lib/sys_info.c                 |  9 +++++++++
 4 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/arch/powerpc/kernel/watchdog.c b/arch/powerpc/kernel/watchdog.c
index 44f178e07531..afe2114747b2 100644
--- a/arch/powerpc/kernel/watchdog.c
+++ b/arch/powerpc/kernel/watchdog.c
@@ -204,6 +204,7 @@ static void watchdog_smp_panic(int cpu)
 	unsigned long flags;
 	u64 tb, last_reset;
 	int c;
+	bool all_cpu_bt;
 
 	wd_smp_lock(&flags);
 	/* Double check some things under lock */
@@ -236,8 +237,9 @@ static void watchdog_smp_panic(int cpu)
 	pr_emerg("CPU %d TB:%lld, last SMP heartbeat TB:%lld (%lldms ago)\n",
 		 cpu, tb, last_reset, tb_to_ns(tb - last_reset) / 1000000);
 
-	if (sysctl_hardlockup_all_cpu_backtrace ||
-	    (hardlockup_si_mask & SYS_INFO_ALL_BT)) {
+	all_cpu_bt = sysctl_hardlockup_all_cpu_backtrace ||
+		    (hardlockup_si_mask & SYS_INFO_ALL_BT);
+	if (all_cpu_bt) {
 		trigger_allbutcpu_cpu_backtrace(cpu);
 		cpumask_clear(&wd_smp_cpus_ipi);
 	} else {
@@ -251,7 +253,8 @@ static void watchdog_smp_panic(int cpu)
 		}
 	}
 
-	sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
+	sys_info_with_exclude(hardlockup_si_mask,
+			      all_cpu_bt ? SYS_INFO_ALL_BT : 0);
 	if (hardlockup_panic)
 		nmi_panic(NULL, "Hard LOCKUP");
 
@@ -374,6 +377,7 @@ DEFINE_INTERRUPT_HANDLER_NMI(soft_nmi_interrupt)
 	unsigned long flags;
 	int cpu = raw_smp_processor_id();
 	u64 tb;
+	bool all_cpu_bt;
 
 	/* should only arrive from kernel, with irqs disabled */
 	WARN_ON_ONCE(!regs_irqs_disabled(regs));
@@ -418,11 +422,13 @@ DEFINE_INTERRUPT_HANDLER_NMI(soft_nmi_interrupt)
 
 		xchg(&__wd_nmi_output, 1); // see wd_lockup_ipi
 
-		if (sysctl_hardlockup_all_cpu_backtrace ||
-		    (hardlockup_si_mask & SYS_INFO_ALL_BT))
+		all_cpu_bt = sysctl_hardlockup_all_cpu_backtrace ||
+			    (hardlockup_si_mask & SYS_INFO_ALL_BT);
+		if (all_cpu_bt)
 			trigger_allbutcpu_cpu_backtrace(cpu);
 
-		sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
+		sys_info_with_exclude(hardlockup_si_mask,
+				      all_cpu_bt ? SYS_INFO_ALL_BT : 0);
 		if (hardlockup_panic)
 			nmi_panic(regs, "Hard LOCKUP");
 
diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
index a5d0b1e684f4..af11f4b0d5d5 100644
--- a/include/linux/sys_info.h
+++ b/include/linux/sys_info.h
@@ -18,6 +18,7 @@
 #define SYS_INFO_BLOCKED_TASKS		0x00000080
 
 void sys_info_with_extra(unsigned long si_mask, unsigned long extra);
+void sys_info_with_exclude(unsigned long si_mask, unsigned long exclude);
 void sys_info(unsigned long si_mask);
 unsigned long sys_info_parse_param(char *str);
 
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..715ea000b666 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -289,7 +289,8 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 			clear_bit_unlock(0, &hard_lockup_nmi_warn);
 	}
 
-	sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
+	sys_info_with_exclude(hardlockup_si_mask,
+			      hardlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT : 0);
 	if (hardlockup_panic)
 		nmi_panic(regs, "Hard LOCKUP");
 
@@ -909,7 +910,8 @@ static enum hrtimer_restart watchdog_timer_fn(struct hrtimer *hrtimer)
 		}
 
 		add_taint(TAINT_SOFTLOCKUP, LOCKDEP_STILL_OK);
-		sys_info(softlockup_si_mask & ~SYS_INFO_ALL_BT);
+		sys_info_with_exclude(softlockup_si_mask,
+				      softlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT : 0);
 
 		if (softlockup_panic && thresh_count >= softlockup_panic)
 			panic("softlockup: hung tasks");
diff --git a/lib/sys_info.c b/lib/sys_info.c
index 6b829b0d417a..0e1cb45f15ee 100644
--- a/lib/sys_info.c
+++ b/lib/sys_info.c
@@ -165,6 +165,15 @@ void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
 	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
 }
 
+/*
+ * 'exclude' is a bitmask of sys_info elements that have been handled and
+ * should be skipped by __sys_info().
+ */
+void sys_info_with_exclude(unsigned long si_mask, unsigned long exclude)
+{
+	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) & ~exclude);
+}
+
 void sys_info(unsigned long si_mask)
 {
 	sys_info_with_extra(si_mask, 0);
-- 
2.43.0


