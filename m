Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756765;
	b=kWk6tAv6XXOvjxvSpWHB8omwIVy5Zj1wR5qCjJVTRlZBOuGkjh3fizAsjKetiKrtkATK
	 h+IA5LDUJVDEDbU45MjCSXnIjr4EckYOJ3VUlWRawvUIi/eXt6RwvFvUyxZ31bD1JbgPH
	 5F67Ydos+L50g4k6PY+tVvmSZ4y+yXJ2js8m1zX26hhJpjiwlTs94xgsqMfac7Fdpo9Tx
	 QIIG9nb7WJYipQR1QfTg3oWw8PJbV/ForuiG51TkBWGE9GcMi7XECIFRbqRqx/mPv6sQi
	 DYJcNYKxlgunvOH7zkn5sVCnnK36hfjpT+DXwisfwIKj+wAPO12Ds447RK6e/Hsb9mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Y+F2DV36AdxyGlczW6Xtm0ZlCCxkEScIEDUHIN1hj+A=;
	b=BfvQeMeWcf4X6gpHcRouebRx4vdgvGE3Q8ieL6S/FhOHZSEP+oKDitE2LvJ7LaETPFU9
	 JAXVtPzaeoJdomTnOLcgxeW/qtQ7x+8psccYsASteJDYtLvLnqOCfAprwROQ/QktJwZHJ
	 12x39LbXemKjcpQ22Y4zhRdtTkeGxy/OCRK2gUcTUqW20uA9IFC18ZBNCGKyWF+WuZJB7
	 6z1qfaeGdUAKtc/jFSvgnFlAUBhxezWh44BiNflKHo+xnlbeF4J07sUDNJcvnBsHfNhhy
	 7uKjpHnOaHJwps9GfVPCkeMVcNtIqeae5q6pvpBMklXshMtSRuawffhZ/PDz94L8VzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/VGRlV8";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5BA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/VGRlV8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so61295e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756762; x=1797361562; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y+F2DV36AdxyGlczW6Xtm0ZlCCxkEScIEDUHIN1hj+A=;
        b=s/VGRlV8gBBEuUZIPeXnqIbOBNHWDvHpkWs6+5UheWdmKIycrtVldbvlQHLCVEZ1IY
         FdRvO1W5CB0e7rH7DzMpgVWQssbt5dpuwLV+HyKs7WtA6/R1gOPR/XN3a9YY/DcSjvf8
         2PVLcekyTbLAIA7aMMf+vl8ulFuzpCc8TnHud0uyBIFInXVIe7V3GMyVS5SSswWbLIIO
         y8YNNy/Pt8YUzAiOaizl64jl4JRg5NjY3KmieRz6TsW4dOQkIqdo+ekyMo3Sd7NFAw4y
         ZlWH8HBNHD7bhGfZSKAKWQ0U1q6KJFdaE9EmqYO2vA+CjGdQl+RQFy/V7k8A7Ezc01Ii
         dmrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756762; x=1797361562;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+F2DV36AdxyGlczW6Xtm0ZlCCxkEScIEDUHIN1hj+A=;
        b=U1X+piBR8IWGKFhLLtsoc0lIPF8Mfp3RZYs7K8FLLlNyBhg0JtEcbcX9rm5rFkJex5
         7cE77425e4Wf4ffe31Kzpkomv2wZCoocP8n8SL4scU+LZcr/Ruwxc41uilQEwPL5y5jj
         Ztyv5yYYyzbrni9IJS9Q2t0wQKtLVxEbdgDyyqw5CjuNrcfsd5ggXZcZCBtofxxj5DGt
         yi99i6cOIYCf8H5DSB0kqaQtJ+E1tHRpUtc+05h5j/p6g3Yb3LjsMoIr6mmEljNVC1Y6
         AF9yA2V/c0Qn5it9FCoky8sEXPqh7MhIASK6kQIEOQR41X8POQovAejzayHGXijMG1BI
         g1uQ==
X-Gm-Message-State: APuU4Z9na4gTy4dhh2wnT0KRYMe4drBHCEqwnxXmIdffzlBgdl1PVXox
	fJlUYtQPBM8Ay2ifDFgEBBeU13sG8oK45ypO+CMsfqXQy4FrdJp9CRV+
X-Gm-Gg: AZFdTZd63VNoWPdVy3OZAn4EP9/gsqs9fSyTLmKV81DDHGp42+QZPcmTZ9/yIrGQXMk
	/zlf3cBif8BH6ggmYVEYp3Oz27xYxqHnFN+vJwJZiz0ZaZG1SqsS+4UiN8loZDh7l8wk6bgmBUo
	ns4k4QyRnPLQn/qY7g6YHoS3b61ouPkTU6S4RGGBmW/FlYewEzZ7K2PR0Wr67Bkizbu/i71qDJg
	6/BW/QeKB+T7QetLhdKXT6l9yagUNWXxCzPAJ7ceSyudPXw5PbEJRov9Z5F0V9Mq0pXaD3ofY2G
	8Bn3n563wO81PWJsakACzEIOlzZvqA9hXq67fg7uufgO97swh3rxa6G76N1DsKyCHG5TD2JvmYV
	lyX7ul3DA9TOIrf0jAupXaLBgtFojrNSQGf7dfluEx0+7Yo+saoC4DHhttVqKYfQ0JaO6zSgJGd
	FSHe8YnwVO2HkJm6og7Rp4Plgj65o0ViIc2AGSqT6+uF0xsJPPBzYR/IMtuuMpZTz15MMj4jxFY
	oCY/DxzZbJ/DPdMR8FMknvoZVJod9P2lnNitAYdP43VlfszxBoguMlHIoxEkM7sR70tcw8K3ue7
	OLDNU+xPag2Xoi9mmFuxjTan23tjFx6eAYKPZvXAH0iNzPFRWi3ZKUc=
X-Received: by 2002:a05:600c:d6:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bc0eceee4bmr5060575e9.1.1796756762241;
        Tue, 08 Dec 2026 11:06:02 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0eca7d13sm5907675e9.8.2026.12.08.11.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:06:01 -0800 (PST)
Date: Tue, 8 Dec 2026 22:05:57 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>, 
	David Stevens <stevensd@google.com>, Tejun Heo <tj@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Valentin Schneider <vschneid@redhat.com>, 
	Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>, 
	Zhan Xusheng <zhanxusheng@xiaomi.com>, "zhidao su (Xiaomi)" <soolaugust@gmail.com>, 
	Hui Su <sh_def@163.com>, "Shubhang Kaushik (Ampere)" <sh@gentwo.org>, 
	kernel-team@android.com
Subject: Re: [PATCH v34 01/14] sched/psi: Preserve sleep-persistent PSI flags
 on off-CPU sleeping dequeues
Message-ID: <axgk9Kpmc__wX_fp@scheduler.schedules>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-2-jstultz@google.com>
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
In-Reply-To: <20261202035248.1210026-2-jstultz@google.com>

Hi John,

So I'm gonna start reading this new version of the series. From this one.
I may be a little bit slow tho. I'll take my time reviewing this, because
usually this Proxy Exec stuff is fun to review :-).

On Wed, Dec 02, 2026 at 03:52:29AM +0000, John Stultz wrote:
> Normally, when a task goes to sleep (DEQUEUE_SLEEP),
> psi_dequeue() does nothing because psi_sched_switch() ->
> psi_task_switch() immediately follows and handles the
> runnable-to-sleeping PSI transition (clearing TSK_ONCPU,
> TSK_RUNNING, and TSK_MEMSTALL_RUNNING, setting TSK_IOWAIT, and
> leaving sleep-persistent TSK_MEMSTALL set).
> 
> With Proxy Execution, mutex-blocked tasks stay on the runqueue
> across context switches, so psi_sched_switch() runs with
> sleep=false and only clears TSK_ONCPU. If the blocked donor task
> is later deactivated via block_task(), psi_dequeue() is called
> with DEQUEUE_SLEEP while TSK_ONCPU is already cleared.
> 
> Commit c2ae8b0df2d1 ("sched/core: Fix psi_dequeue() for Proxy
> Execution") checked for (flags & DEQUEUE_SLEEP) && (p->psi_flags
> & TSK_ONCPU), falling through to
> psi_task_change(p, p->psi_flags, 0) when TSK_ONCPU was not set.
> However, clearing all of p->psi_flags treats the sleeping
> dequeue as a migration and wipes sleep-persistent flags like
> TSK_MEMSTALL (and fails to set TSK_IOWAIT).
> 
> When the task later wakes up on the same cpu without
> ENQUEUE_MIGRATED, psi_enqueue() assumes TSK_MEMSTALL is still
> set from when the task went to sleep and only sets TSK_RUNNING |
> TSK_MEMSTALL_RUNNING. This leaves things in an inconsistent
> state (TSK_MEMSTALL_RUNNING set without TSK_MEMSTALL), causing
> psi.mem.full to exceed psi.mem.some, delta underflows in
> get_recent_times(), and spurious psi.mem.full events.

So bad things happen. Sweet. I remember something like this from somewhere that I
reviewed. Although I don't remember where. Or maybe I just remember
the code or something. Argh..

AFAICT, there are 2 separate problems here:

1. Flag thingies need to be handled in some place
(The one that c2ae8b0df2d1 is trying to fix)

2. There are cases that we are not migrating while we don't have
TSK_ONCPU, like you described above and Tejun stumbled on. In that
case, clearing all of the flags are wrong because we are not
migrating.

> 
> So fix psi_dequeue() such that when DEQUEUE_SLEEP is set and
> TSK_ONCPU is not set, we do the same runnable-to-sleeping flag
> transition as psi_task_switch() (clearing TSK_RUNNING and
> TSK_MEMSTALL_RUNNING, setting TSK_IOWAIT, and preserving
> TSK_MEMSTALL).
> 
> Tejun also noted this issue could be reproduced without
> CONFIG_SCHED_PROXY_EXEC:
>   https://lore.kernel.org/lkml/cc76808cadf384b5ce9441f21b65a9e9@kernel.org/
> 
> Fixes: c2ae8b0df2d1 ("sched/core: Fix psi_dequeue() for Proxy Execution")
> Reported-by: David Stevens <stevensd@google.com>

Sending a fix to fix a fix :-).

> Tested-by: Tejun Heo <tj@kernel.org>
> Signed-off-by: John Stultz <jstultz@google.com>
> ---
> v34:
> * Uses K Prateek's suggestion to reorder logic and preserve
>   single psi_task_change call
> * Also use K Prateek's suggestion to use DEQUEUE_DELAYED check
>   instead of p->se.sched_delayed which Peter objected to.
> 
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: K Prateek Nayak <kprateek.nayak@amd.com>
> Cc: Thomas Gleixner <tglx@linutronix.de>
> Cc: Juri Lelli <juri.lelli@redhat.com>
> Cc: Vincent Guittot <vincent.guittot@linaro.org>
> Cc: Valentin Schneider <vschneid@redhat.com>
> Cc: Suleiman Souhlal <suleiman@google.com>
> Cc: Andrea Righi <arighi@nvidia.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Metin Kaya <Metin.Kaya@arm.com>
> Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
> Cc: Steven Rostedt <rostedt@goodmis.org>
> Cc: Zimuzo Ezeozue <zezeozue@google.com>
> Cc: Waiman Long <longman@redhat.com>
> Cc: Boqun Feng <boqun.feng@gmail.com>
> Cc: "Paul E. McKenney" <paulmck@kernel.org>
> Cc: Joel Fernandes <joelagnelf@nvidia.com>
> Cc: Qais Yousef <qyousef@layalina.io>
> Cc: Xuewen Yan <xuewen.yan94@gmail.com>
> Cc: kuyo chang <kuyo.chang@mediatek.com>
> Cc: hupu <hupu.gm@gmail.com>
> Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Cc: zhidao su (Xiaomi) <soolaugust@gmail.com>
> Cc: Hui Su <sh_def@163.com>
> Cc: Shubhang Kaushik (Ampere) <sh@gentwo.org>
> Cc: kernel-team@android.com
> ---
>  kernel/sched/stats.h | 28 ++++++++++++++++++++++------
>  1 file changed, 22 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/sched/stats.h b/kernel/sched/stats.h
> index ebe0a7765f98e..8e320e0b620d8 100644
> --- a/kernel/sched/stats.h
> +++ b/kernel/sched/stats.h
> @@ -161,6 +161,9 @@ static inline void psi_enqueue(struct task_struct *p, int flags)
>  
>  static inline void psi_dequeue(struct task_struct *p, int flags)
>  {
> +	int clear = p->psi_flags;
> +	int set = 0;
> +
>  	if (static_branch_likely(&psi_disabled))
>  		return;
>  
> @@ -175,18 +178,31 @@ static inline void psi_dequeue(struct task_struct *p, int flags)
>  	 * Do nothing here.
>  	 *
>  	 * In the SCHED_PROXY_EXECUTION case we may do sleeping
> -	 * dequeues that are not followed by a task switch, so check
> -	 * TSK_ONCPU is set to ensure the task switch is imminent.
> -	 * Otherwise clear the flags as usual.
> +	 * dequeues that are not followed by a task switch. If TSK_ONCPU
> +	 * is not set (meaning we already switched away while the task
> +	 * stayed on the rq as a blocked donor), handle the sleeping
> +	 * state transition here so sleep-persistent states (TSK_MEMSTALL,
> +	 * TSK_IOWAIT) are preserved.
>  	 */
> -	if ((flags & DEQUEUE_SLEEP) && (p->psi_flags & TSK_ONCPU))
> -		return;
> +	if (flags & DEQUEUE_SLEEP) {
> +		clear = TSK_RUNNING;
> +
> +		if (p->psi_flags & TSK_ONCPU)
> +			return;
> +		if (flags & DEQUEUE_DELAYED)
> +			return;
> +
> +		if (p->in_memstall)
> +			clear |= TSK_MEMSTALL_RUNNING;
> +		if (p->in_iowait)
> +			set |= TSK_IOWAIT;
> +	}
>  
>  	/*
>  	 * When migrating a task to another CPU, clear all psi
>  	 * state. The enqueue callback above will work it out.
>  	 */

nit: Above comment is stale, no :-)?

> -	psi_task_change(p, p->psi_flags, 0);
> +	psi_task_change(p, clear, set);
>  }
>  
>  static inline void psi_ttwu_dequeue(struct task_struct *p)
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 

Yeah, AFAICT we are trying to do the same thing that psi_task_switch()
tries to do with some differences. I couldn't find anything wrong.
So LGTM.

So so so...

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Cheers,

Kayra
