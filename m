Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001874;
	b=wo4DkSpd3rAPPORg9KNzzheidAPX8pILiEiQD8LxNLFwDqev8eQG6W7SkczJI5/6XuWy
	 60/fecqcbnF4w9vRjD16So9KQ/lDh2Kp6QnGRLXbd9PlNVL2zbABWlQDFbaeG3r/AqRLj
	 44IQW1PJ0HwyNJETtG7dXNMSO/W/QEPD6JYsVfoO/ohmVSrWjM/8UbpJaWVTzGlip83K1
	 v2RUiwY2FOLutRwe7MebbTy94xetmjJg+arI50Ph9vE7qOPGrqVVlTfpIcaCvWL1k5zg7
	 gpgCKRZugBU/yBCtfWI3iAnbqh3L4fLhk9nvLHj9kVyo29352kp+fhJF8KwnGV2+T/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=vWANn1PDXKIDwMDv0/94NURwRTmKv3O8ZVwrB0ZUAE8=;
	b=bpSp/rXUxYlqsSYua3BbNLymy7vL+fiWPPi8NMyF9jJKMK100b19+KDknMybYUznuElQ
	 XZmXF5PxX92Ao8Xn4o0Px2ACPXxMzLdFAhHH1VsB6QkRC2oVb37d3vICINBRL21c7aAwB
	 XvwnrPsNCnUyef0QnaLaF26QFNQgactuOwFpkmR5h7COkffFsXWLh4RrOY8/+8m6EGBTe
	 W4PWFHI96sDiwaOJryyn+9de0JNDoqKaw1XhsD/WJ+EsYr2qQrwo6GQXQrZNWPXIOxlxq
	 dzHynEtEiPR5lS081u/wAo2I3ozLFWpXg5FmpS+xHO0pdAaA/KnYu0coRZpo3+RfklQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qV6Ng+qy;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15E4606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qV6Ng+qy
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f23e273f34so711643b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001873; x=1798606673; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWANn1PDXKIDwMDv0/94NURwRTmKv3O8ZVwrB0ZUAE8=;
        b=qV6Ng+qyRIEahbOWkj6jA8O4Jv46sdPC3lUIb83098Fnu+0yrrNbZ1gFky77wHzFlK
         RJuvfXQAdyFJqQ9MpyFJWFkXuGDHWdjVkUeWSEaCsPh5d5T/R4M4d8Dqev1fxFGtsq/P
         /k7pQyJwtYxzHUkXaU5giXx/alvwSiuWOhVa4xgBn1d5A5Xyf4pUksnGPBI9T3TwTFIN
         hS4hjl2Y47PTx/eYXB8pdGo5SexM2Ghe8nwmqwdSC3+Y7aHpZGYBR7c1QXV7Alj4V5k2
         2HPu2nfVJd+ZIoNB33fLMGS6W4MvW0g6o0Qx4sA9rnwl8lNwkAcx70N+Skvfb3TnZOuM
         PVwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001873; x=1798606673;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vWANn1PDXKIDwMDv0/94NURwRTmKv3O8ZVwrB0ZUAE8=;
        b=BnhfzHnN6gnY4zC6gTeGr5qfxBN99S3ThQjZhY9ZlcQ3q/pjmoJoJf0srC+wea4E4Y
         3BTE/1m0HxL4/BbX0cS11dN735qBlZbzAFVPQTGj7eg6x0Hiotm8K8/0FmmBE9dHRZU3
         x6lw9/UpUdd/oGZJxlRj3QIDUTsOHCO8PYH7jJjyNIHc+Q87TCk/wM6nvZ1WUWyrq//y
         ynOi5MGMRn6ljwpYWMqaV+UdDuw2o9KRvanwWEwNumc42vUikYEsrjFPNf+oAYkmx/YG
         g9QTChl0FguMK4LG2OiVl8rmE7t5ue30uGbSJDyR4XJrp1kRpWbnyRvI42fpkGYSoE/s
         MrOg==
X-Forwarded-Encrypted: i=1; AL+hErF3NVhfOIVGzwkQug2CDwqfaHa98Q5VL7SpLO8w8rQbdRn6YnkEifbXAVKqOgyRlkAPq+kVxx6t+o7puhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5E4nxU56w5F2uWCPm3sGdw1qpLyQnRFJ6tVb5RrUiNFLkJdt5
	HOtR+SPNCE80XDg3eFlbGHxlY3/AVhVdcUprdaSo7xz2HXHbIFimBNVY
X-Gm-Gg: AZFdTZdpDlMXE6p+O24yqXz+eMGMhC5u4+dcqGsTn4rF47tjuvYlPzieAE304PM7G0Q
	YARX3PBBgr4r07Kd5POy7uS2Sjb9vUVNOdszN2nARpIRmfuP2BuOt1qviOVtym0O2punEMsk5UM
	jkYqCd5Ls++2XfWHhf2HrWBQONaG0YyqULMdr2LrZAjsXJUl9DF11LODnhXDOsByYB4APbAi8bi
	nbW7bEi6L8GuShl/TIqeNLZQVqi0tAdd36v/fDzqe7gLymIBkwAy0Xg1dDAG3Wx38SrzaPW5rJU
	qQ6XJyX/WxFu5yTRMyfD7vvlGv1BF8LQAjKdn2Fhy1DPgy44+Hj0VrEifj90AwoPmtRNUtYcct1
	sAw8S1dYW2xpL7G5SmiSlW7zA8vlR4V2srzOeZO1Vc9bkexwLdIBo3CJcfPIx7trS5kxPe7bmXi
	9AYO+T55KopQgFeWGW0NmfA+LFrbxcgDkWNEfbKMwKwgWzZ6mlfqZMXFWBvbWh/uVJ96QFzupQ2
	D8G4Igs9GqpVd32p4v+ZZAja+xztDJZTfnNiTimjG8cPbB0rlYzKc55DVB15N8uSSyqucnwGEiF
	/FTS7tCBqHXd0Fp3TgYk0VbcJNGlPWx4BEMkJfCl1qwljNHCg8gtkR1Xmw5OvE7wxHRXwAOhohl
	5h4mpbBtwkC16Nk3vRwh1vQ==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr2558814a91.44.1798001873007;
        Tue, 22 Dec 2026 20:57:53 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm10964885a91.4.2026.12.22.20.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:57:52 -0800 (PST)
Date: Wed, 23 Dec 2026 10:27:49 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH V3] powerpc: Support for generic TIF bits
Message-ID: <aytUgqX7QhZ3UHCs@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261221125502.609880-1-mkchauras@gmail.com>
 <sashiko-outbox-281679@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-281679@kernel.org>

On Mon, Dec 21, 2026 at 01:20:26PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] powerpc: timer_interrupt() leaves SPRN_DEC negative on deferred
>   hrtimer rearm
> - [Low] powerpc: commit message lists removed TIF_SYSCALL_RET and
>   missing selftest
> - [Low] powerpc: omit HAVE_TIF_POLLING_NRFLAG and stale TIF_SYSCALL_RET
>   in log
> --
> 
> commit 3accdc4d0101e8325d1618e2cbc89d273a08bf89
> Author: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> 
> powerpc: Support for generic TIF bits
> 
> This patch selects HAVE_GENERIC_TIF_BITS on powerpc, includes
> asm-generic/thread_info_tif.h in arch/powerpc/include/asm/thread_info.h,
> and renumbers the remaining powerpc-private TIF bits starting at bit 16.
> 
> > This patch selects HAVE_GENERIC_TIF_BITS and switches powerpc's
> > thread_info.h over to include <asm-generic/thread_info_tif.h> for the
> > arch-independent bits, using HAVE_TIF_NEED_RESCHED_LAZY to opt in to
> > the lazy-preemption flag.  The powerpc-private bits (TIF_RESTORE_TM,
> > TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR, TIF_EMULATE_STACK_STORE,
> > TIF_ELF2ABI, TIF_POLLING_NRFLAG, TIF_32BIT, TIF_SYSCALL_RET) are
> > renumbered to start at bit 16, which is the reserved range for arch use.
> 
> [ ... ]
> 
> > The arch-specific bits that do not exist in the generic header retain
> > their private numbering in the powerpc-reserved range (bits 16+), so
> > no existing powerpc functionality is affected.
> >
> > Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
> > CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):
> >
> >   * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
> >     param_test, basic_percpu_ops_test, syscall_errors_test,
> >     slice_test via run_timeslice_test.sh)
> >   * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
> >     events observed; no new dmesg warnings
> 
> [Severity: Low]
> Is the commit message accurate on a few details?
> 
> TIF_SYSCALL_RET was already removed by e1d5b0fb8985 ("powerpc/syscall:
> Remove TIF_SYSCALL_RET") and does not appear in this diff.  In addition,
> tools/testing/selftests/timers/hrtimer-rearm.sh does not exist in the
> repository, and TIF_POLLING_NRFLAG does exist in
> include/asm-generic/thread_info_tif.h behind HAVE_TIF_POLLING_NRFLAG.
> 
I'll update it.

> > diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> > index 42ae97b0d16d0..b51ad7d479805 100644
> > --- a/arch/powerpc/Kconfig
> > +++ b/arch/powerpc/Kconfig
> > @@ -262,6 +262,7 @@ config PPC
> >  	select HAVE_FUNCTION_GRAPH_TRACER
> >  	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC_IS_GCC))
> >  	select HAVE_GCC_PLUGINS
> > +	select HAVE_GENERIC_TIF_BITS
> >  	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
> >  	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
> >  	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)
> 
> [Severity: High]
> Can selecting HAVE_GENERIC_TIF_BITS leave SPRN_DEC negative after
> timer_interrupt() and trigger spurious nested decrementer traps?
> 
> Selecting HAVE_GENERIC_TIF_BITS automatically enables
> CONFIG_HRTIMER_REARM_DEFERRED and unlocks CONFIG_RSEQ_SLICE_EXTENSION.
> With deferred rearming, hrtimer_interrupt() only sets TIF_HRTIMER_REARM
> instead of programming the clockevent device.
> 
> On Book3S (64-bit and 32-bit) and MPC8xx, SPRN_DEC is level-triggered
> whenever it is negative and MSR[EE] is set.  In timer_interrupt(),
> set_dec() is only called when should_hard_irq_enable() returns true, which
> is false on PPC64 Book3S when no perf counters are active and
> unconditionally false on PPC32.  When a timer callback sets
> TIF_NEED_RESCHED without raising a softirq (such as every hrtick), neither
> irq_exit_rcu() nor hrtimer_rearm_deferred_user_irq() rearms SPRN_DEC:
> 
> timer_interrupt()
>   should_hard_irq_enable() == false (SPRN_DEC stays negative)
>   hrtimer_interrupt()
>     hrtick() -> resched_curr() (sets TIF_NEED_RESCHED)
>     hrtimer_interrupt_rearm()  (sets TIF_HRTIMER_REARM; skips set_dec())
> __exit_to_user_mode_loop()
>   local_irq_enable()           (MSR[EE]=1 with SPRN_DEC < 0)
>   <hardirq 0x900>              <-- spurious nested decrementer trap
>     irq_enter_rcu() -> hrtimer_rearm_deferred()
>     timer_interrupt()          (now < *next_tb; second set_dec())
>     irqentry_exit_cond_resched()
>       preempt_schedule_irq()   <-- preempts before rseq slice extension
> 
> On every rescheduling hrtick (or other softirq-free timer interrupt), this
> turns deferred rearming into two hardware exceptions, two cpu_base->lock
> acquisitions, and three SPRN_DEC writes.  The same spurious trap also hits
> preempt_schedule_irq() on kernel-mode preemption when it enables IRQs.
> 
> Under CONFIG_PREEMPTION, the nested trap interrupts
> __exit_to_user_mode_loop() with preempt_count() == 0 and preempts the task
> out of its RSEQ critical section before rseq_grant_slice_extension() can
> run; when the task resumes with stale ti_work, it spuriously grants and
> immediately revokes a slice extension.  Disarming SPRN_DEC in
> timer_interrupt() whenever hrtimer rearming is deferred would prevent the
> nested trap.
> 
This is a legitimate issue. I'll fix this in next revision.

> > diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
> > index 8ea422efcff34..93e9e03a64547 100644
> > --- a/arch/powerpc/include/asm/thread_info.h
> > +++ b/arch/powerpc/include/asm/thread_info.h
> > @@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
> >  
> >  #endif /* __ASSEMBLER__ */
> >  
> > +#define HAVE_TIF_NEED_RESCHED_LAZY
> > +
> > +#include <asm-generic/thread_info_tif.h>
> 
> [ ... ]
> 
> > -#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> > -#define TIF_32BIT		20	/* 32 bit binary */
> > +#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> > +#define TIF_32BIT		23	/* 32 bit binary */
> >  
> >  /* as above, but as bit values */
> > -#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
> > -#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
> > -#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
> > -#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
> >  #define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
> 
> [Severity: Low]
> Should powerpc define HAVE_TIF_POLLING_NRFLAG before including
> asm-generic/thread_info_tif.h instead of keeping TIF_POLLING_NRFLAG in
> the arch-private range?
> 
> include/asm-generic/thread_info_tif.h already provides TIF_POLLING_NRFLAG
> (bit 6) and _TIF_POLLING_NRFLAG under HAVE_TIF_POLLING_NRFLAG, as used by
> x86 and s390.  Nothing in powerpc requires TIF_POLLING_NRFLAG to sit in
> bits 16-31, so opting into the generic definition avoids duplicating the
> macros and frees an arch-private TIF bit.
> 
I'll fix this in next patch.
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261221125502.609880-1-mkchauras@gmail.com?part=1
