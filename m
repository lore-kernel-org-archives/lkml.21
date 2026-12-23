Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023314;
	b=eXUityr3X24lbCjQwOT/xQtSUgH8UatPbbV0qCe0IjsuQRZCYq/oTNtrbfs6oJ6P+4gV
	 dN+w5YpbXJSsuviwzdGGLRQ0+iXg8Jud10kBUEfym7QR0d46DE4Pk//faWo8kgaOC4meY
	 0pXQYqW7NDRZ4Ujd8WKlUkFZaJGgkp8liA8WOIWL1uNIMZWYlZmSbh7GrO3NtqUv3hZCW
	 1JtZpG93gM35QFne3bXu6UwfWPpLmp9Cw9aNwhsPwbj0zR4D9uSyB8fOOWeExcwR2Xr7R
	 4wjLH8smOYlIYunsGIyP8l57fEAQxg8oLiFr16Fo/nteblZ0Au1o36S/3Ko3VWMXulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023314;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=a6X20o7rfiu5avLXSdhxzrzIsZXbZLf26ReP0vLy39s=;
	b=XkQzhdjvQIUH8fTQAWWhKdSNc8xpRdf5739ryJH8lWDgRMEchrBLjDR1ytF7PtN4unjU
	 yXlvGY7k+cUtdgBjQ1AgdkRpij5XgxiWEcw9ZGa1mfeP2CW/JQbwb31nTkkDP7gXJepie
	 /Oh/8luogO9oe5Tda+RW2DNe/pzTEQ/b/GtFFqY9wg26Tho2rYg28CUtewavHs/EtzJ/l
	 Lp4d5g3uTL1XnGEp/jZn3iCQiJd2YgMcNEHEhqQUgt1y8PI9ENS4OniEONh6rgeKyMS1h
	 f6gEubom8wNHwaNPT91cBbwIbmyt2S3xC7s7g/Yfk5t8U06XOvim2YX+XEt8egN+Ndg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=txuicdAF;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822E2606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=txuicdAF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=a6X20o7rfiu5avLXSdhxzrzIsZXbZLf26ReP0vLy39s=;
  b=txuicdAFbNQfCBIFOsi39clfCuIbxpoKh8pOFrKMy3Hz5GUbOQflpYWV
   Y1jb9hs5v8ADm38s/wC6Ah9crbUf2MTW1EAuRD+6h5Dj095v4e/3P6xyI
   SRmg/xvkVI2ckhlm02GG5xL1aNP8FMyt+PuvY3nfyBhp6SrJq0ighJc9K
   E=;
X-CSE-ConnectionGUID: 4YYPBC2JTj61x1cFiI/wRQ==
X-CSE-MsgGUID: iBm8kLoARmeo686y5YhCvQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="166389400"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 11:54:49 +0100
Message-ID: <6f95918e-1ecb-453d-a71c-d1af99d8f34a@inria.fr>
Date: Wed, 23 Dec 2026 11:54:47 +0100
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
Subject: Re: [PATCH] sched/cache: Fix incorrect accounting of throttled tasks
 in llc_counts
To: Chen Yu <yu.c.chen@intel.com>
Cc: Tim Chen <tim.c.chen@linux.intel.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261221162510.429809-1-keisuke.nishimura@inria.fr>
 <ayulgSTJV67dmtoG@chenyu-dev>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <ayulgSTJV67dmtoG@chenyu-dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/23 11:42, Chen Yu wrote:
> On Mon, Dec 21, 2026 at 05:25:11PM +0100, Keisuke Nishimura wrote:
>> When throttling is activated, a fair task in a runqueue may be
>> !p->se.on_rq.  In the cache-aware scheduling, llc_counts tracks the
>> number of tasks preferable on the LLC. When updating llc_counts,
>> account_mm_sched() does not check p->se.on_rq, so llc_counts is updated
>> wrongly when all of the following happen:
>> 1. On CPU0, current (p) runs out of its bandwidth and is dequeued by
>>     throttle_cfs_rq_work(), but is not switched out yet.
>> 2. Before p is switched out, the period timer on CPU1 calls
>>     update_curr() for p.
>> 3. At that point, p's preferred LLC has changed.
>>
>> Consider the following situation where LLC A has two LLC-preferable
>> tasks (p and the other):
>>
>>    CPU0 (current = p)          CPU1                         llc_counts
>>                                                             [A]  [B]
>>                                                              2    0
>>    throttle_cfs_rq_work()
>>      dequeue_task_fair()
>>        ...
>>        account_llc_dequeue()                                 1    0
>>      resched_curr()
>>
>>    /* p->on_rq == TASK_ON_RQ_QUEUED, !p->se.on_rq */
>>
>>                                distribute_cfs_runtime()
>>                                  update_curr()
>>                                    ...
>>                                    account_mm_sched()
>>                                      account_llc_dequeue()   0    0*
>>                                      p->preferred_llc = B
>>                                      account_llc_enqueue()   0    1*
>>
>>    unthrottle_cfs_rq()
>>      ...
>>      enqueue_task_fair()
>>        ...
>>        account_llc_enqueue()                                 0    2
>>
>> The updates with * should not occur. The resulting counts are (0, 2)
>> instead of (1, 1).
>>
>> Check p->se.on_rq before updating llc_counts in account_mm_sched().
>>
>> This issue was found through random testing. I used coding agents to
>> help write this patch.
>>
>> Fixes: 46afe3af7ead ("sched/cache: Track LLC-preferred tasks per runqueue")
>> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> 
> Ah, this is a window that we missed,
> 
> Reviewed-by: Chen Yu <yu.c.chen@intel.com>
> 
> As we have received several cache-aware-scheduling fix patches recently, would
> you mind if we folded your patch into a larger fix series so that it is easier
> for the maintainer to review?
> 

Hi,

Yes sure. Thank you for your review!

Best,
Keisuke

> thanks,
> Chenyu
> 
>> ---
>>   kernel/sched/fair.c | 8 ++++++--
>>   1 file changed, 6 insertions(+), 2 deletions(-)
>>
>> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
>> index ea90e0c3d0ce..38b84437b350 100644
>> --- a/kernel/sched/fair.c
>> +++ b/kernel/sched/fair.c
>> @@ -1929,8 +1929,12 @@ void account_mm_sched(struct rq *rq, struct task_struct *p, s64 delta_exec)
>>   
>>   	mm_sched_llc = get_pref_llc(p, grp);
>>   
>> -	/* task not on rq accounted later in account_entity_enqueue() */
>> -	if (task_running_on_cpu(rq->cpu, p) &&
>> +	/*
>> +	 * Task not on rq accounted later in account_entity_enqueue().
>> +	 * Check p->se.on_rq too, since throttling can clear it while
>> +	 * p->on_rq remains set.
>> +	 */
>> +	if (task_running_on_cpu(rq->cpu, p) && p->se.on_rq &&
>>   	    READ_ONCE(p->preferred_llc) != mm_sched_llc) {
>>   		account_llc_dequeue(rq, p);
>>   		WRITE_ONCE(p->preferred_llc, mm_sched_llc);
>> -- 
>> 2.34.1
>>

