Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474256;
	b=Kj50+JYSNbnVQKoX0H09a4rG4fbAieuRbJZHBeLLvXrjnNjfG1Ey3tKwqf2RZuxPuQ9O
	 jaIZyzClBfSWPPbmp8D+cKhP6voJrB9oRfKrNyFBNokR9tpVVSJi6vmd+2KORUO6a8uxr
	 DDn+2ZPLg0nzjhNbOpLEHchSPLN1ebUHmv2G4Gt6WTv3GPSNn4HSLFLk6fYFooM/ghpyf
	 1huSfJ5CqyGt7559jlzZMl7OixIhjOIV8DfSyIrFXUesNyzHO2xg7O3HwJzZRFA7IXBXI
	 e9F2doxfXHJOThgfLUTl0efUHNKdX1g7cjkktTsALt1vUy0OwnJMVeqmFS5FdLGqanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474256;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DYCc2GA5AF7tLa1f7wKvLKdk5Jc9S+eDAUQHzwR3jhA=;
	b=ML8XymvRj/t339mLcPotMR1A71gULkAeEwElwAvDgrE071Bbml3CVm24DdmRD9JV5kRh
	 nl8wt4W2g7Jq02qQFU7sZVZaCgZIWYx8NgdjVbRwEq6KJussim7eFr1XYmkkUEhNIWYzC
	 ALVDPhSBI9SmGbeu3nuWk2wcH5q/Tzq4Ywt20XD4W9EnM1LRC3uhMUlvxy6oUZadLNYMc
	 rpRgFOxKEdcwIlMGQ6toSo3k/mz5jbwWnb4qoFFaRMmoqRy4iU9lBLismbS7AyK4bvj/2
	 q7Zs50bZEMC0YgV2jBJC8rDW34oBSiSTtStHLFVjE0VqYla0HX4V73MrnpyOE5BjnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F0UEAoud;
	arc=none smtp.remote-ip=95.215.58.184
Received: from mta1.migadu.com (out-184.mta1.migadu.com [95.215.58.184])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA31606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F0UEAoud
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nFtvf/UWoqYuRbPbTxMv277i8TiUljIWWimZEoHk1es=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797474252; v=1; x=1798079052;
 b=F0UEAoudaae7Xen6EMkl+jAvDyza5F8eWM1OlQIp+Rv3mPYG0gd2dkWC7xgpfyj75Jqf0rwO
 95+IKLEjOd91uRVYIRxHHuB7O6BXH5YT2PVmjvN83S/UBlYIG1suAzeDef/wjHYExxzXz4hKVKt
 kkgMUhlGJt+G3L11sV+JgnLA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 471df6d138a4fe31;
	Thu, 17 Dec 2026 02:24:12 +0000
X-Mizu-Trace-ID: 471df6d138a4fe31
X-Migadu-Flow: FLOW_OUT
Message-ID: <6d0d73fe-c201-4d8b-94a3-8b57b1372385@linux.dev>
Date: Thu, 17 Dec 2026 10:24:05 +0800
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
To: Feng Tang <feng.tang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Petr Mladek <pmladek@suse.com>
Cc: Jia Zhu <zhujia.zj@bytedance.com>, Lance Yang <lance.yang@linux.dev>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
 <20261211103100.8425-3-zhujia.zj@bytedance.com>
 <axyjaEx1EgPe20Qc@U-2FWC9VHC-2323.local>
 <12c6e46e-3f70-4b84-a1d2-ccc052f9cf7b@linux.dev>
 <ayCVVAHvHyCmCgAx@U-2FWC9VHC-2323.local>
 <ayFkd1e80i11-eAz@U-2FWC9VHC-2323.local>
 <8ec3b3e5-571a-410a-8d9e-8b94f9ad7243@linux.dev>
 <ayMxpl-lQ-DvNyUQ@U-2FWC9VHC-2323.local>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <ayMxpl-lQ-DvNyUQ@U-2FWC9VHC-2323.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/26 08:49, Feng Tang wrote:
> On Wed, Dec 16, 2026 at 11:08:33AM +0800, Leon Hwang wrote:
>> On 16/12/26 00:01, Feng Tang wrote:
>> [...]
>>> diff --git a/lib/sys_info.c b/lib/sys_info.c
>>> index 6b829b0d417a..0e1cb45f15ee 100644
>>> --- a/lib/sys_info.c
>>> +++ b/lib/sys_info.c
>>> @@ -165,6 +165,15 @@ void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
>>>  	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
>>>  }
>>>  
>>> +/*
>>> + * 'exclude' is a bitmask of sys_info elements that have been handled and
>>> + * should be skipped by __sys_info().
>>> + */
>>> +void sys_info_with_exclude(unsigned long si_mask, unsigned long exclude)
>>> +{
>>> +	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) & ~exclude);
>>> +}
>>> +
>>
>> Hmm, these 'with' helpers look awkward.
>>
>> After looking into watchdog.c, all 'extra' and 'exclude' should be kept
>> in subsystems. See below diff (only compile, no test yet).
>>
>> Thanks,
>> Leon
>>
>> ---
> 
> [...]
>  
>> -	sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
>> +	si_mask = sys_info_mask(si_mask);
>> +	sys_info(si_mask & ~(hardlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT : 0));
>>  	if (hardlockup_panic)
>>  		nmi_panic(regs, "Hard LOCKUP");
>>
>> @@ -803,7 +805,7 @@ static enum hrtimer_restart watchdog_timer_fn(struct
>> hrtimer *hrtimer)
>>  	struct pt_regs *regs = get_irq_regs();
>>  	int softlockup_all_cpu_backtrace;
>>  	int duration, thresh_count;
>> -	unsigned long flags;
>> +	unsigned long flags, si_mask;
>>
>>  	if (!watchdog_enabled)
>>  		return HRTIMER_NORESTART;
>> @@ -814,7 +816,8 @@ static enum hrtimer_restart watchdog_timer_fn(struct
>> hrtimer *hrtimer)
>>  	if (panic_in_progress())
>>  		return HRTIMER_NORESTART;
>>
>> -	softlockup_all_cpu_backtrace = (softlockup_si_mask & SYS_INFO_ALL_BT) ?
>> +	si_mask = READ_ONCE(softlockup_si_mask);
>> +	softlockup_all_cpu_backtrace = (si_mask & SYS_INFO_ALL_BT) ?
>>  					1 : sysctl_softlockup_all_cpu_backtrace;
>>
>>  	watchdog_hardlockup_kick();
>> @@ -909,7 +912,8 @@ static enum hrtimer_restart watchdog_timer_fn(struct
>> hrtimer *hrtimer)
>>  		}
>>
>>  		add_taint(TAINT_SOFTLOCKUP, LOCKDEP_STILL_OK);
>> -		sys_info(softlockup_si_mask & ~SYS_INFO_ALL_BT);
>> +		si_mask = sys_info_mask(si_mask);
>> +		sys_info(si_mask & ~(softlockup_all_cpu_backtrace ? SYS_INFO_ALL_BT :
>> 0));
>>
>>  		if (softlockup_panic && thresh_count >= softlockup_panic)
>>  			panic("softlockup: hung tasks");
>> diff --git a/lib/sys_info.c b/lib/sys_info.c
>> index 6b829b0d417a..3b74ff44f3c0 100644
>> --- a/lib/sys_info.c
>> +++ b/lib/sys_info.c
>> @@ -24,11 +24,6 @@ static const char * const si_names[] = {
>>  	[ilog2(SYS_INFO_BLOCKED_TASKS)]		= "blocked_tasks",
>>  };
>>
>> -/*
>> - * Default kernel sys_info mask.
>> - * If a kernel module calls sys_info() with "parameter == 0", then
>> - * this mask will be used.
>> - */
>>  static unsigned long kernel_si_mask;
>>
>>  /* Expecting string like
>> "xxx_sys_info=tasks,mem,timers,locks,ftrace,..." */
>> @@ -136,7 +131,12 @@ static int __init sys_info_sysctl_init(void)
>>  subsys_initcall(sys_info_sysctl_init);
>>  #endif
>>
>> -static void __sys_info(unsigned long si_mask)
>> +unsigned long sys_info_mask(unsigned long si_mask)
>> +{
>> +	return si_mask ?: READ_ONCE(kernel_si_mask);
>> +}
>> +
>> +void sys_info(unsigned long si_mask)
>>  {
>>  	if (si_mask & SYS_INFO_TASKS)
>>  		show_state();
>> @@ -159,13 +159,3 @@ static void __sys_info(unsigned long si_mask)
>>  	if (si_mask & SYS_INFO_BLOCKED_TASKS)
>>  		show_state_filter(TASK_UNINTERRUPTIBLE);
>>  }
>> -
>> -void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
>> -{
>> -	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
>> -}
>> -
>> -void sys_info(unsigned long si_mask)
>> -{
>> -	sys_info_with_extra(si_mask, 0);
>> -}
> 
> TBH, I'm not a fan of this idea. Personally, I'd prefer to keep the
> complexity inside sys_info.c as much as possible.

In the watchdog case, 'sys_info_with_exclude()' doesn't really simplify
watchdog.c, as the watchdog still needs to figure out which bits to exclude.

> 
> When Andrew suggested the general kernel sys_info, the target scenarios
> are environment like OOM, WARN_ON(), and the API should be handy and
> easy to use. And in these cases, caller need to call
> 	sys_info(sys_info_mask(0))

Fair point.

How about exposing '__sys_info()' and keeping the existing semantics of
'sys_info()'?

void __sys_info(unsigned long si_mask)
{
	/* ... */
}

void sys_info(unsigned long si_mask)
{
	__sys_info(sys_info_mask(si_mask));
}

This way, callers like panic can continue to use 'sys_info()' as is.
Only callers that need to adjust the effective mask, such as watchdog
and hung_task, need to call 'sys_info_mask()' before passing the
adjusted mask to '__sys_info()'.

Thanks,
Leon

> 	
> As for the fallback logic of sys_info(0), it came from the user case
> that we set only one common minimal si_mask for panic/task-hung/lockup/rcu 
> issues, and adjust each module's specific knob only when the unified one
> is not enough. 
> 
> Also I would hear opinions from other developers.
> 
> Thanks,
> Feng

