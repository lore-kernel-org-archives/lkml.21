Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390526;
	b=onsrOmBIfxA4zqxiO3VmVtgj/mNEHAxqZ/ldb3MICbpmV1jRPswrDYE4sK8D/AlmKKvE
	 xMBOYzNFF8RoHE9g2MQyc3+6x2IwOCXWTj2josP0Q0zbMTdsh1gB8qwtaxMCiksuX+DZZ
	 wtqnBh+Kgi/auorEsbVfsl204+Q+j3LZkv99UQk5zKUnInjNrPsRnn13oTMcudWjiox0L
	 rFEU6QriILn8jtvHd8e/UhpF+sECnIpfJcoRgRr1CXIYiaBB0UjvT5f9ozcQCpdk1xdsc
	 IplHIV7dmnh6dypQtkQCXlXIuoQdbheBuDIGDYUn282ZCkRJyHZakjkxUpvhbweIJXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390526;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rWlPxIHfXHR1FpgDxjFLxLAlb+u0+Re1/yf4ubc9IjA=;
	b=4X15GKiONWdFmNxMNl9W76cxjeSZ2YiNXV8euojLop27LWuffRpk0A/tJ//B7gQincyA
	 RhPUc+HiERS/H5zHhrh481yDi9dBTfMKc3TF4dM+/MrG4ne904yFAvGcbC77tOv0ktbY7
	 rEw9jPzpiVZes1nNj7BZ/ZhQKDFOZFHMFh2+uDe0/DyevJ+BaeUauF4fUS2RNSsjB2mzF
	 Jtw2pEtUsqhquCc8Duc+aag5V5DXZ993LGmmcaH+HJ7bd7oC1yvjYwhm0l8GWHJF2nvwM
	 4H+BioSwpLi9ZiM50/0DUOqFs/BwkyC4EAB1niq9rO83tX2+JyKFrYJp9s565pwDtJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vea69zTs;
	arc=none smtp.remote-ip=91.218.175.156
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9C6606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9C6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vea69zTs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2BsfsQnx/A4vpy4gb6U+jLJc3C14TWPMpjlUg+3BUWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797390522; v=1; x=1797995322;
 b=vea69zTs+LjYY7nAmGdhVKos+ZYfK2rD4WLUpTG2wNA2TPO1H/cNB+MLmaVx4E97Bw9iGT2I
 cBOLfmeyVYIPSKERnfp3d3cqKtKV53Sm/GDypXPaP0zwW/kfhmOgQ86jzl2K3tRvi8IXPRpL51u
 1UN4B6cEvOGcfNlDEeg6pl0A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce952d1c0fe2d8ed;
	Wed, 16 Dec 2026 03:08:42 +0000
X-Mizu-Trace-ID: ce952d1c0fe2d8ed
X-Migadu-Flow: FLOW_OUT
Message-ID: <8ec3b3e5-571a-410a-8d9e-8b94f9ad7243@linux.dev>
Date: Wed, 16 Dec 2026 11:08:33 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
To: Feng Tang <feng.tang@linux.alibaba.com>
Cc: Jia Zhu <zhujia.zj@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lance Yang
 <lance.yang@linux.dev>, Petr Mladek <pmladek@suse.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-3-zhujia.zj@bytedance.com>
 <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
 <12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev>
 <ayCVVAHvHyCmCgAx@U-2FWC9VHC-2323.local>
 <ayFkd1e80i11-eAz@U-2FWC9VHC-2323.local>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <ayFkd1e80i11-eAz@U-2FWC9VHC-2323.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/26 00:01, Feng Tang wrote:
[...]
> diff --git a/lib/sys_info.c b/lib/sys_info.c
> index 6b829b0d417a..0e1cb45f15ee 100644
> --- a/lib/sys_info.c
> +++ b/lib/sys_info.c
> @@ -165,6 +165,15 @@ void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
>  	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
>  }
>  
> +/*
> + * 'exclude' is a bitmask of sys_info elements that have been handled and
> + * should be skipped by __sys_info().
> + */
> +void sys_info_with_exclude(unsigned long si_mask, unsigned long exclude)
> +{
> +	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) & ~exclude);
> +}
> +

Hmm, these 'with' helpers look awkward.

After looking into watchdog.c, all 'extra' and 'exclude' should be kept
in subsystems. See below diff (only compile, no test yet).

Thanks,
Leon

---

diff --git a/arch/powerpc/kernel/watchdog.c b/arch/powerpc/kernel/watchdog.c
index 44f178e07531..77005bcf7184 100644
--- a/arch/powerpc/kernel/watchdog.c
+++ b/arch/powerpc/kernel/watchdog.c
@@ -201,7 +201,8 @@ static bool set_cpu_stuck(int cpu)
 static void watchdog_smp_panic(int cpu)
 {
 	static cpumask_t wd_smp_cpus_ipi; // protected by reporting
-	unsigned long flags;
+	unsigned long flags, si_mask;
+	int all_cpu_backtrace;
 	u64 tb, last_reset;
 	int c;

@@ -236,8 +237,10 @@ static void watchdog_smp_panic(int cpu)
 	pr_emerg("CPU %d TB:%lld, last SMP heartbeat TB:%lld (%lldms ago)\n",
 		 cpu, tb, last_reset, tb_to_ns(tb - last_reset) / 1000000);

-	if (sysctl_hardlockup_all_cpu_backtrace ||
-	    (hardlockup_si_mask & SYS_INFO_ALL_BT)) {
+	si_mask = READ_ONCE(hardlockup_si_mask);
+	all_cpu_backtrace = sysctl_hardlockup_all_cpu_backtrace ||
+			    (si_mask & SYS_INFO_ALL_BT);
+	if (all_cpu_backtrace) {
 		trigger_allbutcpu_cpu_backtrace(cpu);
 		cpumask_clear(&wd_smp_cpus_ipi);
 	} else {
@@ -251,7 +254,8 @@ static void watchdog_smp_panic(int cpu)
 		}
 	}

-	sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
+	si_mask = sys_info_mask(si_mask);
+	sys_info(si_mask & ~(all_cpu_backtrace ? SYS_INFO_ALL_BT : 0));
 	if (hardlockup_panic)
 		nmi_panic(NULL, "Hard LOCKUP");

@@ -371,7 +375,8 @@ static void watchdog_timer_interrupt(int cpu)

 DEFINE_INTERRUPT_HANDLER_NMI(soft_nmi_interrupt)
 {
-	unsigned long flags;
+	unsigned long flags, si_mask;
+	int all_cpu_backtrace;
 	int cpu = raw_smp_processor_id();
 	u64 tb;

@@ -418,11 +423,14 @@ DEFINE_INTERRUPT_HANDLER_NMI(soft_nmi_interrupt)

 		xchg(&__wd_nmi_output, 1); // see wd_lockup_ipi

-		if (sysctl_hardlockup_all_cpu_backtrace ||
-		    (hardlockup_si_mask & SYS_INFO_ALL_BT))
+		si_mask = READ_ONCE(hardlockup_si_mask);
+		all_cpu_backtrace = sysctl_hardlockup_all_cpu_backtrace ||
+				    (si_mask & SYS_INFO_ALL_BT);
+		if (all_cpu_backtrace)
 			trigger_allbutcpu_cpu_backtrace(cpu);

-		sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
+		si_mask = sys_info_mask(si_mask);
+		sys_info(si_mask & ~(all_cpu_backtrace ? SYS_INFO_ALL_BT : 0));
 		if (hardlockup_panic)
 			nmi_panic(regs, "Hard LOCKUP");

diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
index a5d0b1e684f4..2375983d473b 100644
--- a/include/linux/sys_info.h
+++ b/include/linux/sys_info.h
@@ -17,7 +17,8 @@
 #define SYS_INFO_ALL_BT			0x00000040
 #define SYS_INFO_BLOCKED_TASKS		0x00000080

-void sys_info_with_extra(unsigned long si_mask, unsigned long extra);
+/* Resolve the default before adjusting the mask. sys_info(0) dumps
nothing. */
+unsigned long sys_info_mask(unsigned long si_mask);
 void sys_info(unsigned long si_mask);
 unsigned long sys_info_parse_param(char *str);

diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index 687cb8ce94ed..d5a47b6b08a7 100644
--- a/kernel/hung_task.c
+++ b/kernel/hung_task.c
@@ -364,13 +364,13 @@ static void
check_hung_uninterruptible_tasks(unsigned long timeout)
 			this_round_count);

 	if (need_warning || hung_task_call_panic) {
-		unsigned long extra = SYS_INFO_LOCKS;
+		unsigned long si_mask = sys_info_mask(READ_ONCE(hung_task_si_mask));

 		if (sysctl_hung_task_all_cpu_backtrace)
-			extra |= SYS_INFO_ALL_BT;
+			si_mask |= SYS_INFO_ALL_BT;

 		/* Respect the warning budget unless panicking. */
-		sys_info_with_extra(READ_ONCE(hung_task_si_mask), extra);
+		sys_info(si_mask | SYS_INFO_LOCKS);
 	}

 	if (hung_task_call_panic)
diff --git a/kernel/panic.c b/kernel/panic.c
index 91e48d33b7db..c8b9fbfcfc1d 100644
--- a/kernel/panic.c
+++ b/kernel/panic.c
@@ -588,6 +588,7 @@ void vpanic(const char *fmt, va_list args)
 {
 	static char buf[PANIC_MSG_BUFSZ];
 	long i, i_next = 0, len;
+	unsigned long si_mask;
 	int state = 0;
 	bool _crash_kexec_post_notifiers = crash_kexec_post_notifiers;

@@ -690,7 +691,8 @@ void vpanic(const char *fmt, va_list args)
 	 */
 	atomic_notifier_call_chain(&panic_notifier_list, 0, buf);

-	sys_info(panic_print);
+	si_mask = sys_info_mask(READ_ONCE(panic_print));
+	sys_info(si_mask);

 	kmsg_dump_desc(KMSG_DUMP_PANIC, buf);

diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..3dcd8a26fbb0 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -208,7 +208,7 @@ void watchdog_hardlockup_check(unsigned int cpu,
struct pt_regs *regs)
 {
 	int hardlockup_all_cpu_backtrace;
 	unsigned int this_cpu;
-	unsigned long flags;
+	unsigned long flags, si_mask;

 	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
 		watchdog_hardlockup_update_reset(cpu);
@@ -216,7 +216,8 @@ void watchdog_hardlockup_check(unsigned int cpu,
struct pt_regs *regs)
 		return;
 	}

-	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
+	si_mask = READ_ONCE(hardlockup_si_mask);
+	hardlockup_all_cpu_backtrace = (si_mask & SYS_INFO_ALL_BT) ?
 					1 : sysctl_hardlockup_all_cpu_backtrace;
 	/*
 	 * Check for a hardlockup by making sure the CPU's timer
@@ -289,7 +290,8 @@ void watchdog_hardlockup_check(unsigned int cpu,
struct pt_regs *regs)
 			clear_bit_unlock(0, &hard_lockup_nmi_warn);
 	}

-	sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
+	si_mask = sys_info_mask(si_mask);
+	sys_info(si_mask & ~(hardlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT : 0));
 	if (hardlockup_panic)
 		nmi_panic(regs, "Hard LOCKUP");

@@ -803,7 +805,7 @@ static enum hrtimer_restart watchdog_timer_fn(struct
hrtimer *hrtimer)
 	struct pt_regs *regs = get_irq_regs();
 	int softlockup_all_cpu_backtrace;
 	int duration, thresh_count;
-	unsigned long flags;
+	unsigned long flags, si_mask;

 	if (!watchdog_enabled)
 		return HRTIMER_NORESTART;
@@ -814,7 +816,8 @@ static enum hrtimer_restart watchdog_timer_fn(struct
hrtimer *hrtimer)
 	if (panic_in_progress())
 		return HRTIMER_NORESTART;

-	softlockup_all_cpu_backtrace = (softlockup_si_mask & SYS_INFO_ALL_BT) ?
+	si_mask = READ_ONCE(softlockup_si_mask);
+	softlockup_all_cpu_backtrace = (si_mask & SYS_INFO_ALL_BT) ?
 					1 : sysctl_softlockup_all_cpu_backtrace;

 	watchdog_hardlockup_kick();
@@ -909,7 +912,8 @@ static enum hrtimer_restart watchdog_timer_fn(struct
hrtimer *hrtimer)
 		}

 		add_taint(TAINT_SOFTLOCKUP, LOCKDEP_STILL_OK);
-		sys_info(softlockup_si_mask & ~SYS_INFO_ALL_BT);
+		si_mask = sys_info_mask(si_mask);
+		sys_info(si_mask & ~(softlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT :
0));

 		if (softlockup_panic && thresh_count >= softlockup_panic)
 			panic("softlockup: hung tasks");
diff --git a/lib/sys_info.c b/lib/sys_info.c
index 6b829b0d417a..3b74ff44f3c0 100644
--- a/lib/sys_info.c
+++ b/lib/sys_info.c
@@ -24,11 +24,6 @@ static const char * const si_names[] = {
 	[ilog2(SYS_INFO_BLOCKED_TASKS)]		= "blocked_tasks",
 };

-/*
- * Default kernel sys_info mask.
- * If a kernel module calls sys_info() with "parameter == 0", then
- * this mask will be used.
- */
 static unsigned long kernel_si_mask;

 /* Expecting string like
"xxx_sys_info=tasks,mem,timers,locks,ftrace,..." */
@@ -136,7 +131,12 @@ static int __init sys_info_sysctl_init(void)
 subsys_initcall(sys_info_sysctl_init);
 #endif

-static void __sys_info(unsigned long si_mask)
+unsigned long sys_info_mask(unsigned long si_mask)
+{
+	return si_mask ?: READ_ONCE(kernel_si_mask);
+}
+
+void sys_info(unsigned long si_mask)
 {
 	if (si_mask & SYS_INFO_TASKS)
 		show_state();
@@ -159,13 +159,3 @@ static void __sys_info(unsigned long si_mask)
 	if (si_mask & SYS_INFO_BLOCKED_TASKS)
 		show_state_filter(TASK_UNINTERRUPTIBLE);
 }
-
-void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
-{
-	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
-}
-
-void sys_info(unsigned long si_mask)
-{
-	sys_info_with_extra(si_mask, 0);
-}
