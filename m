Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947495;
	b=Q5GNduH0WXfNW8yOuOK9UMCaT28pNckeyxSozcZtD85csn3uzEk/Jzj0LxGSlmIqSXGP
	 s/2wglNZNpAaHVlu3dpcwVMvHXhb5MCdlz9Hc1O7VtEax06337nxlyE3yj1jlVWS9aM2I
	 dQPDLycTQcgKM8D9vOZevfEtCg+EXKepMtAreArHVxX0tQFLNYIWIkJmeLyKoF5vhWGB7
	 QMKAiOKNy3WcMmyPR+TKSIngcgwhnOe3dGgDSDqISLIvZi09sggID1WVYoFQA1OCLTgP1
	 VjsQIaW39+8s0ZEKlSK1ODlUwbE346eqpS+tlQQ3vcGWPT0jBizIQl+c7DpnKSOU4mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947495;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VvPs+m9reBKvejbvimuC28o30nR1fXSKWxOHUqutDPc=;
	b=v8xtlVDj1GSYg1keMAdulXirXiXPa5IyOTpMEVLQcCke0zV1RFp3R/6wbOnPabo27JST
	 dXDMT1jHjXzv/Whe5WgNAnpQMbMn7AvS0b89/98YFR4JHyhYt0PHUT+XcUNXlZOeMmj6C
	 iI5mT4wvGPy+e7tBFtebjJajdi+gBU2rgDrMSjJhGqAl5A3qo5+qGPLU/3MGun2kSF1CR
	 vrfZ7DsbkDBYEYuDmiXxy5M6WadpgjY8ctzKB/DRwDwmwLhTj8yyvHckP3UAtUHm6ALti
	 F2VVTqsNsomHmyMKvQqpL0apCvgIgVIlQGaleH1wJC+5pVpUGxClZ8HEB0x3VtdbNag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uDxKafNk;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F072606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F072606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uDxKafNk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6F7F01476;
	Thu, 10 Dec 2026 16:04:49 -0800 (PST)
Received: from [10.57.72.205] (unknown [10.57.72.205])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0E7AF3F86F;
	Thu, 10 Dec 2026 16:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796947492; bh=HoCn/a82sXoOldBpOA8tiKfTpltnvmxvQhoOD+c9mLA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=uDxKafNk7mM1zYQuzrEU4lEYLu/fSVZeJknQKQprB+Kkz4B4NJ76vb68S4l1V0i/+
	 25zh2rvIL+uanuUbeO9h/SN+xej2dvbb2gZjHqkhXKuTgSI5gZsN/1STu8wR8xV3hs
	 x5UtVzk28U4PSZrGcjZW03fTWBKJxo/KlIkmBWo4=
Message-ID: <ff6001fb-ea3b-4218-997b-6fd00debaa11@arm.com>
Date: Fri, 11 Dec 2026 00:04:46 +0000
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
Subject: Re: [PATCH v2 1/2] sched/fair: Update blocked PELT on CPUs without
 balance domains
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com,
 linux-kernel@vger.kernel.org
References: <20261210112251.143643-1-christian.loehle@arm.com>
 <20261210112251.143643-2-christian.loehle@arm.com>
 <axqddIjTGs99yfIw@scheduler.schedules>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <axqddIjTGs99yfIw@scheduler.schedules>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 15:06, Kayra Cizmeci wrote:
> Hi Christian!
> 
> Yesterday, my head split open while I was playing chess.
> Anyways, now I have 2 metal staples in my head.
> > The reason that I'm telling this to you is that there may be
> brain-damage that my doctor missed. But I'm still doing reviews, so I
> should be okay :-).

Hope you recover quickly!

> 
> On Thu, Dec 10, 2026 at 11:22:50AM +0000, Christian Loehle wrote:
>> When a runqueue has no sched_domain, sched_balance_trigger() returns
>> before raising SCHED_SOFTIRQ. On UP this prevents periodic decay of
>> blocked PELT averages, so schedutil can retain stale utilization after
>> a task stops running. The same problem affects CPUs without a domain
>> on SMP.
>>
>> Raise SCHED_SOFTIRQ on active CPUs with a NULL domain so its handler
>> updates blocked averages with the usual runqueue locking. Since
>> sched_balance_domains() cannot advance rq->next_balance without a
>> domain, set the next deadline to one PELT period in the trigger. This
>> avoids raising the softirq on every tick and also covers HZ_PERIODIC
>> kernels, where rq->has_blocked_load is not maintained.
>>
>> Fixes: cac5cefbade9 ("sched/smp: Make SMP unconditional")
> 
> This tag covers the UP part of the fix. But on SMP
> it was wrong even before this, no?
> 
> Just saying so you know.

Indeed, I will carry 
Fixes: 9ee474f55664 ("sched: Maintain the load contribution of blocked entities")
for SMP too in v3

> 
>> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
>> Signed-off-by: Christian Loehle <christian.loehle@arm.com>
>> ---
>>  kernel/sched/fair.c | 16 ++++++++++------
>>  1 file changed, 10 insertions(+), 6 deletions(-)
>>
>> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
>> index 8a55571b9719..1cafcdd8abe6 100644
>> --- a/kernel/sched/fair.c
>> +++ b/kernel/sched/fair.c
>> @@ -15037,17 +15037,21 @@ static __latent_entropy void sched_balance_softirq(void)
>>  }
>>  
>>  /*
>> - * Trigger the SCHED_SOFTIRQ if it is time to do periodic load balancing.
>> + * Trigger the SCHED_SOFTIRQ for periodic balancing or blocked load updates.
>>   */
>>  void sched_balance_trigger(struct rq *rq)
>>  {
>> -	/*
>> -	 * Don't need to rebalance while attached to NULL domain or
>> -	 * runqueue CPU is not active
>> -	 */
>> -	if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
>> +	if (unlikely(!cpu_active(cpu_of(rq))))
>>  		return;
>>  
>> +	if (unlikely(on_null_domain(rq))) {
>> +		if (time_after_eq(jiffies, rq->next_balance)) {
>> +			rq->next_balance = jiffies + msecs_to_jiffies(LOAD_AVG_PERIOD);
>> +			raise_softirq(SCHED_SOFTIRQ);
>> +		}
>> +		return;
>> +	}
>> +
>>  	if (time_after_eq(jiffies, rq->next_balance))
>>  		raise_softirq(SCHED_SOFTIRQ);
>>  
>> -- 
>> 2.34.1
>>
> 
> 
> Yeah, AFAICT next_balance doesn't get updated normally when we are on a
> NULL domain. Most of the updates do not run. The ones that do only
> make it earlier.
> 
> So ya know, makes sense to me.
> 
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>

Unfortunately the Sashiko review that this needs to bail out on non-hk CPUs for
HK_TYPE_DOMAIN and HK_TYPE_KERNEL_NOISE is correct, so please do review v3 again!

