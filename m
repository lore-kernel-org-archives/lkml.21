Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468588;
	b=GBIVbGkQ55s3rGUnUQmQuEsRv65cQoVAiXc8hD+CtM+hCbkxm1UhB3T79QpGyVn7cRow
	 7Qf74nvzlul2FLz/wG/TKlxX4D6Lc+IDhl134h8WDJxDJHnQ32VLm6nrSKDHSK5ukqvdJ
	 8TgV2njz4kevQWN106dNZ0lg89N/WwBS9ntpJ6uOiHUtONfV6UNFlkBqNrHiUzUECmJAy
	 Zpg5MqEAQrO2R6+eHFzLYZiEbQ1jTbixcKHWm+BiuxbizQ52klacWGJHKzZJPVq2VYwtB
	 6h8h/kMmfiP3YGuT/C++Yrt403RCVroj0ozfJMnHWGe21I5nHXWA+txMjJc58LeObog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468588;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=1uVJ7lSRlkT4MoXVdWZNnK9lTT1q8H0pcMhbnbwxU3I=;
	b=fFd9ePMzEZgUaYwka4DGzunyM1uVITxodSJfLY/EtkdaDeWfw9KiyT8ofTzd0ggMYnnW
	 yId8k7H0G1WyfmI5tMyplG2xuzRrhGqAYvRbvWRh0niuyuvif/zwDGz6N9XqS0wuUfbdH
	 fbmYzXjQC9zD68NBUBistJYV7cZfFq7zx3Zko7epipVFNGWaQFLB10mxrZ2LWFmiTvb3f
	 P6y6Ex4Q9d3XTjAJ2ADhfocwoU46BMTKhUFDgW8HHdb564CDrRV5VqjwRJJPd1QD8DO9M
	 YDGE5s5E/2R9hLEVaTogdnP846wd00/+Nq3P4NfDZg4OhmdTxIBUkPEUvqB09W+1s6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BEpmfjp3;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C832F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C832F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BEpmfjp3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797468584; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=1uVJ7lSRlkT4MoXVdWZNnK9lTT1q8H0pcMhbnbwxU3I=;
	b=BEpmfjp3i3p89ugKY2PRhMMmfJzXLL4tbyU/oelHYLX6G6+FwOmYzbHZymE1cLB/Ys8zEhBAcLMzPC4Y8CKcg+cgHPCAzT0BxUl9NAUcI1OTA+UQ54Gxueq2CRJW/XrQYJe3jt3gy54Ffu268QUUKhuLnP+Z6+pzbZnJ+zzaZr4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XHZrHvN_1797468583;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XHZrHvN_1797468583 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 08:49:43 +0800
Date: Thu, 17 Dec 2026 08:49:42 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Leon Hwang <leon.hwang@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Petr Mladek <pmladek@suse.com>
Cc: Jia Zhu <zhujia.zj@bytedance.com>, Lance Yang <lance.yang@linux.dev>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
Message-ID: <ayMxpl-lQ-DvNyUQ@U-2FWC9VHC-2323.local>
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-3-zhujia.zj@bytedance.com>
 <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
 <12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev>
 <ayCVVAHvHyCmCgAx@U-2FWC9VHC-2323.local>
 <ayFkd1e80i11-eAz@U-2FWC9VHC-2323.local>
 <8ec3b3e5-571a-410a-8d9e-8b94f9ad7243@linux.dev>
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
In-Reply-To: <8ec3b3e5-571a-410a-8d9e-8b94f9ad7243@linux.dev>

On Wed, Dec 16, 2026 at 11:08:33AM +0800, Leon Hwang wrote:
> On 16/12/26 00:01, Feng Tang wrote:
> [...]
> > diff --git a/lib/sys_info.c b/lib/sys_info.c
> > index 6b829b0d417a..0e1cb45f15ee 100644
> > --- a/lib/sys_info.c
> > +++ b/lib/sys_info.c
> > @@ -165,6 +165,15 @@ void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
> >  	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
> >  }
> >  
> > +/*
> > + * 'exclude' is a bitmask of sys_info elements that have been handled and
> > + * should be skipped by __sys_info().
> > + */
> > +void sys_info_with_exclude(unsigned long si_mask, unsigned long exclude)
> > +{
> > +	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) & ~exclude);
> > +}
> > +
> 
> Hmm, these 'with' helpers look awkward.
> 
> After looking into watchdog.c, all 'extra' and 'exclude' should be kept
> in subsystems. See below diff (only compile, no test yet).
> 
> Thanks,
> Leon
> 
> ---

[...]
 
> -	sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
> +	si_mask = sys_info_mask(si_mask);
> +	sys_info(si_mask & ~(hardlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT : 0));
>  	if (hardlockup_panic)
>  		nmi_panic(regs, "Hard LOCKUP");
> 
> @@ -803,7 +805,7 @@ static enum hrtimer_restart watchdog_timer_fn(struct
> hrtimer *hrtimer)
>  	struct pt_regs *regs = get_irq_regs();
>  	int softlockup_all_cpu_backtrace;
>  	int duration, thresh_count;
> -	unsigned long flags;
> +	unsigned long flags, si_mask;
> 
>  	if (!watchdog_enabled)
>  		return HRTIMER_NORESTART;
> @@ -814,7 +816,8 @@ static enum hrtimer_restart watchdog_timer_fn(struct
> hrtimer *hrtimer)
>  	if (panic_in_progress())
>  		return HRTIMER_NORESTART;
> 
> -	softlockup_all_cpu_backtrace = (softlockup_si_mask & SYS_INFO_ALL_BT) ?
> +	si_mask = READ_ONCE(softlockup_si_mask);
> +	softlockup_all_cpu_backtrace = (si_mask & SYS_INFO_ALL_BT) ?
>  					1 : sysctl_softlockup_all_cpu_backtrace;
> 
>  	watchdog_hardlockup_kick();
> @@ -909,7 +912,8 @@ static enum hrtimer_restart watchdog_timer_fn(struct
> hrtimer *hrtimer)
>  		}
> 
>  		add_taint(TAINT_SOFTLOCKUP, LOCKDEP_STILL_OK);
> -		sys_info(softlockup_si_mask & ~SYS_INFO_ALL_BT);
> +		si_mask = sys_info_mask(si_mask);
> +		sys_info(si_mask & ~(softlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT :
> 0));
> 
>  		if (softlockup_panic && thresh_count >= softlockup_panic)
>  			panic("softlockup: hung tasks");
> diff --git a/lib/sys_info.c b/lib/sys_info.c
> index 6b829b0d417a..3b74ff44f3c0 100644
> --- a/lib/sys_info.c
> +++ b/lib/sys_info.c
> @@ -24,11 +24,6 @@ static const char * const si_names[] = {
>  	[ilog2(SYS_INFO_BLOCKED_TASKS)]		= "blocked_tasks",
>  };
> 
> -/*
> - * Default kernel sys_info mask.
> - * If a kernel module calls sys_info() with "parameter == 0", then
> - * this mask will be used.
> - */
>  static unsigned long kernel_si_mask;
> 
>  /* Expecting string like
> "xxx_sys_info=tasks,mem,timers,locks,ftrace,..." */
> @@ -136,7 +131,12 @@ static int __init sys_info_sysctl_init(void)
>  subsys_initcall(sys_info_sysctl_init);
>  #endif
> 
> -static void __sys_info(unsigned long si_mask)
> +unsigned long sys_info_mask(unsigned long si_mask)
> +{
> +	return si_mask ?: READ_ONCE(kernel_si_mask);
> +}
> +
> +void sys_info(unsigned long si_mask)
>  {
>  	if (si_mask & SYS_INFO_TASKS)
>  		show_state();
> @@ -159,13 +159,3 @@ static void __sys_info(unsigned long si_mask)
>  	if (si_mask & SYS_INFO_BLOCKED_TASKS)
>  		show_state_filter(TASK_UNINTERRUPTIBLE);
>  }
> -
> -void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
> -{
> -	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
> -}
> -
> -void sys_info(unsigned long si_mask)
> -{
> -	sys_info_with_extra(si_mask, 0);
> -}

TBH, I'm not a fan of this idea. Personally, I'd prefer to keep the
complexity inside sys_info.c as much as possible.

When Andrew suggested the general kernel sys_info, the target scenarios
are environment like OOM, WARN_ON(), and the API should be handy and
easy to use. And in these cases, caller need to call
	sys_info(sys_info_mask(0))
	
As for the fallback logic of sys_info(0), it came from the user case
that we set only one common minimal si_mask for panic/task-hung/lockup/rcu 
issues, and adjust each module's specific knob only when the unified one
is not enough. 

Also I would hear opinions from other developers.

Thanks,
Feng
