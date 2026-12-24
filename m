Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086206;
	b=E9EP6ulorDvZnSks7MUxPO0/RieG8aDP8QR/7bcoV6Pyx0A2XFFhpxJ+3X9FgY2u+D/9
	 Kp20Y0mLtV9MKQDTWSGmw7GjnqtOJ08rFie4BNRXC1iqXSRvYRzMCz+KdSEMAX4R4H+mr
	 xs8wGcfcdfOHcb4mAgXHt+1Z3jdUkEfpChxrgRQSAwtURcW3kIBUDn820NfMSNV7PsWPz
	 7XhdRfDHfEAbOnNUvnOAHrcgmdDVf8wY1j3qNj/1pjh1On6Xb1SXQOITL4pJm+O4jUBb4
	 zemNHLzOq4Rhu7mb6lT07RYKAemK0sq8zzJFivlvxDzHvrbp0+211B1h7EYCXGBMd4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086206;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZxM2n6Pwic96YZxYtotD8HJy8TiCfThVG6I3751Aing=;
	b=mQKsun/413Deok2v2JqBSLMdD/i12DN4Xm9JNoYNwgUMVVqF9G1vUt466CBZ8WRx5SU0
	 R54xsmTv74iE1BEFUkmtLXrYD2pnRmTJ2y5nePKG3Af3CGJJR6dlJ6PoCHbWdEEUFp060
	 C6962r8kOP4kClKKj+gPbbI8ni1ceDNmH06DeyqJ9Zbz4A4WXuMTgpikgwK0h/fkfU3GZ
	 yy8R2bWgELThifK2e3KEHYf0v9939ZCgmB8MNgTzHE8VkxqQtRBWOIRngL+dbL1nma9PC
	 uheavdVQETEDrGX/TOmdEqVlWpPa8LjeFx0nqlfgnszicDAFacvgcbeMlyhDQRpSa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="MzbOEa/r";
	arc=none smtp.remote-ip=192.134.164.81
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E3F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=MzbOEa/r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ZxM2n6Pwic96YZxYtotD8HJy8TiCfThVG6I3751Aing=;
  b=MzbOEa/ryCm9iJ12JZxx5wb7Wl1t2k/u3+xgLG5TZHsiWtNdbkMKAvAQ
   Hx6i+fmnodiR5fzwseF1in1MfyrJPpaaWxi6r0kyoYNhrVhtsz4wV4Fz+
   uj3L2B7qS0NCv7n3ueY28E48cf6CV5aVEq3Xuv8XuiQYlykk2pAY42zPf
   4=;
X-CSE-ConnectionGUID: UeORU7gpQi6C6lzgg/38Pg==
X-CSE-MsgGUID: isOXBUR4TmSn9chZ96khFQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,123,1794870000"; 
   d="scan'208";a="311810566"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 05:23:22 +0100
Message-ID: <ceefbddb-50b1-4b62-b6f7-b7182b3bd539@inria.fr>
Date: Thu, 24 Dec 2026 05:23:21 +0100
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
Subject: Re: [PATCH v2 3/4] sched/cputime: Flush pending user and guest vtime
 at exit
To: Frederic Weisbecker <frederic@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 David Hildenbrand <david@kernel.org>, Rik van Riel <riel@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Frederic Weisbecker <fweisbec@gmail.com>,
 Wanpeng Li <wanpeng.li@hotmail.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-3-keisuke.nishimura@inria.fr>
 <ayv_8S2TCUD67xbA@localhost.localdomain>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <ayv_8S2TCUD67xbA@localhost.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Frederic,



On 2026/12/23 18:08, Frederic Weisbecker wrote:
> Le Wed, Dec 23, 2026 at 02:18:32PM +0100, Keisuke Nishimura a écrit :
>> With generic vtime, an exiting task calls __exit_signal() in VTIME_SYS.
>> task_cputime() then only adds the pending system time, so the pending
>> user time of an exiting thread is lost from the thread group's utime.
>>
>> Flush pending user and guest vtime in do_exit(). The task does not return
>> to userspace, so only system time can become pending after this.
>>
>> This bug was found with the help of verification and testing. I used
>> coding agents to help write this patch.
>>
>> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
>> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
>> ---
>> v2:
>> - New patch.
>> ---
>>   include/linux/vtime.h  |  2 ++
>>   kernel/exit.c          |  2 ++
>>   kernel/sched/cputime.c | 23 +++++++++++++++++++++++
>>   3 files changed, 27 insertions(+)
>>
>> diff --git a/include/linux/vtime.h b/include/linux/vtime.h
>> index 82825e775499..82a27f9d951a 100644
>> --- a/include/linux/vtime.h
>> +++ b/include/linux/vtime.h
>> @@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
>>   extern void vtime_guest_enter(struct task_struct *tsk);
>>   extern void vtime_guest_exit(struct task_struct *tsk);
>>   extern void vtime_init_idle(struct task_struct *tsk, int cpu);
>> +extern void vtime_exit_task(struct task_struct *tsk);
>>   #else /* !CONFIG_VIRT_CPU_ACCOUNTING_GEN  */
>>   static inline void vtime_user_enter(struct task_struct *tsk) { }
>>   static inline void vtime_user_exit(struct task_struct *tsk) { }
>>   static inline void vtime_guest_enter(struct task_struct *tsk) { }
>>   static inline void vtime_guest_exit(struct task_struct *tsk) { }
>>   static inline void vtime_init_idle(struct task_struct *tsk, int cpu) { }
>> +static inline void vtime_exit_task(struct task_struct *tsk) { }
>>   #endif
>>   
>>   static inline bool vtime_generic_enabled_cpu(int cpu)
>> diff --git a/kernel/exit.c b/kernel/exit.c
>> index d5e7bc2af804..125b1923a074 100644
>> --- a/kernel/exit.c
>> +++ b/kernel/exit.c
>> @@ -71,6 +71,7 @@
>>   #include <linux/unwind_deferred.h>
>>   #include <linux/uaccess.h>
>>   #include <linux/pidfs.h>
>> +#include <linux/vtime.h>
>>   
>>   #include <uapi/linux/wait.h>
>>   
>> @@ -923,6 +924,7 @@ void __noreturn do_exit(long code)
>>   
>>   	seccomp_filter_release(tsk);
>>   
>> +	vtime_exit_task(tsk);
>>   	acct_update_integrals(tsk);
>>   	group_dead = atomic_dec_and_test(&tsk->signal->live);
>>   	if (group_dead) {
>> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
>> index 822c55a5e4a0..8241fb37df0d 100644
>> --- a/kernel/sched/cputime.c
>> +++ b/kernel/sched/cputime.c
>> @@ -1036,6 +1036,29 @@ void vtime_task_switch_generic(struct task_struct *prev)
>>   	write_seqcount_end(&vtime->seqcount);
>>   }
>>   
>> +/*
>> + * Flush the pending user and guest time of the exiting current task. It does
>> + * not return to userspace, so only system time can become pending after this.
>> + */
>> +void vtime_exit_task(struct task_struct *tsk)
>> +{
>> +	struct vtime *vtime = &tsk->vtime;
>> +	unsigned long flags;
>> +
>> +	local_irq_save(flags);
>> +	write_seqcount_begin(&vtime->seqcount);
>> +	if (vtime->utime) {
>> +		account_user_time(tsk, vtime->utime);
>> +		vtime->utime = 0;
>> +	}
>> +	if (vtime->gtime) {
>> +		account_guest_time(tsk, vtime->gtime);
>> +		vtime->gtime = 0;
>> +	}
>> +	write_seqcount_end(&vtime->seqcount);
>> +	local_irq_restore(flags);
>> +}
> 
> How about this instead?


Thanks, I like this approach.

My concern is that it could extend an existing double-accounting bug: 
when a process-wide POSIX CPU timer starts, cputime_atomic is 
synchronized with thread_group_cputime(), which includes pending vtime. 
When the accumulated vtime reaches TICK_NSEC, the flush adds the already 
counted time to cputime_atomic again. Currently, this only affects 
pending time included for the current vtime state of running tasks. With 
this change, it would also affect VTIME_INACTIVE tasks and pending time 
from other states.

I plan to send a fix for the root cause (probably early next year). I 
will include your change in that version.

Also,  maybe utime should include vtime->gtime?

     *utime = t->utime + vtime->utime + vtime->gtime;

Best,
Keisuke

> 
> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 17f3cbd5d403..20d84ad2cf17 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1045,9 +1045,9 @@ u64 task_gtime(struct task_struct *t)
>   	do {
>   		seq = read_seqcount_begin(&vtime->seqcount);
>   
> -		gtime = t->gtime;
> +		gtime = t->gtime + vtime->gtime;
>   		if (vtime->state == VTIME_GUEST)
> -			gtime += vtime->gtime + vtime_delta(vtime);
> +			gtime += vtime_delta(vtime);
>   
>   	} while (read_seqcount_retry(&vtime->seqcount, seq));
>   
> @@ -1076,8 +1076,8 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
>   		ret = false;
>   		seq = read_seqcount_begin(&vtime->seqcount);
>   
> -		*utime = t->utime;
> -		*stime = t->stime;
> +		*utime = t->utime + vtime->utime;
> +		*stime = t->stime + vtime->stime;
>   
>   		/* Task is sleeping or idle, nothing to add */
>   		if (vtime->state < VTIME_SYS)
> @@ -1091,9 +1091,9 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
>   		 * add pending nohz time to the right place.
>   		 */
>   		if (vtime->state == VTIME_SYS)
> -			*stime += vtime->stime + delta;
> +			*stime += delta;
>   		else
> -			*utime += vtime->utime + delta;
> +			*utime += delta;
>   	} while (read_seqcount_retry(&vtime->seqcount, seq));
>   
>   	return ret;
> 

