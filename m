Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088740;
	b=NvB1jSD2ju+AgHv7hrx283NG5p7fG3m1ijJoj5i3BDeC4PB2InU5UkvOHDzKQgNVWVFP
	 jxn2bncWJSY4l/QBpo+uVOgNJgIlBxSh9CrpymlMV3Q9HTu2FCKGjZR7bhkfePfIl+R5T
	 YvMU7UAmINncRsao2KwiwaEpzRbhzZx6t59yKC6kmSf/2yEdRnmpho9Ka0Jt6fX6JQEy2
	 Cew5AHBECiP3TpSwnDZLBd6t966GKcsFbksn9yfYJ4Ic0hdyMNeITHSVdfZ79eOQIECUY
	 U0ko3RFVEvUbeY51e04WCJs2vCaLJiWJHreXaXInBOGCcOY2nJ7Brt9wrMNN7vjffLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088740;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=M8p1isKqb5XSgaWkxI0JXVhQByu25zDydu5sbGOPf+A=;
	b=JAsWE7tUh+OB1DrL3SLDgmERFAQnRS4rcC1TdkmoVPnQ2r6k+X/754P/pkz9mNL4mIbv
	 OWgA7T4T+cQ9SalJDSKzSRJs1jizk/HoorlpTmtKi1vlcK0g+tlnoMJpkfpRuo1ASzEHX
	 eCIXrEcFWkIDtjReNmNzS/3BlN7GJAfHGsc8GxPSWWX7QVw5LLud8/suedJskjZxTCyUS
	 m3yr+a+KlykHyv5+nmporTJeQCKZy1B88gc4vZ5BUg6H/LAARIjoVJJitX3E7I1/poDlm
	 esjsCknZD2m4CD8vPVZICnKnBa/skadUdjAfOULwPjFVuNySH/efhu33H+e8i281CYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87529606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87529606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436351|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0332824-0.0622218-0.904496;FP=13682599035350648234|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kDk16Gs_1796088728;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kDk16Gs_1796088728 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 09:32:09 +0800
Subject: Re: [PATCH] sched/fair: Use atomic_long_sub() in clear_tg_load_avg()
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-kernel@vger.kernel.org
References: <20261130083500.5131-1-likunyu@open-hieco.net>
 <20261130120350.GM2668804@noisy.programming.kicks-ass.net>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <763c3d96-2b6b-190a-ad8b-48b4351efcc7@open-hieco.net>
Date: Tue, 1 Dec 2026 09:32:11 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130120350.GM2668804@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Hi,

On 2026/11/30 20:03, Peter Zijlstra wrote:
> On Mon, Nov 30, 2026 at 04:34:59PM +0800, Li kunyu wrote:
>> clear_tg_load_avg() currently builds negative deltas with temporary
>> variables dl and dr, then calls atomic_long_add() to subtract the
>> cfs_rq's load and runnable contributions from the task group's shared
>> load_avg and runnable_avg.
>>
>> Use atomic_long_sub() directly instead. This makes the subtraction
>> explicit and drops the temporary variables.
>>
>> Signed-off-by: Li kunyu <likunyu@open-hieco.net>
>> ---
>>  kernel/sched/fair.c | 7 ++-----
>>  1 file changed, 2 insertions(+), 5 deletions(-)
>>
>> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
>> index da0d9e19c457..5338ae9b5565 100644
>> --- a/kernel/sched/fair.c
>> +++ b/kernel/sched/fair.c
>> @@ -5370,7 +5370,6 @@ static inline void update_tg_load_avg(struct cfs_rq *cfs_rq)
>>  
>>  static inline void clear_tg_load_avg(struct cfs_rq *cfs_rq)
>>  {
>> -	long dl, dr;
>>  	u64 now;
>>  
>>  	/*
>> @@ -5380,10 +5379,8 @@ static inline void clear_tg_load_avg(struct cfs_rq *cfs_rq)
>>  		return;
>>  
>>  	now = rq_clock(rq_of(cfs_rq));
>> -	dl = 0 - cfs_rq->tg_load_avg_contrib;
>> -	dr = 0 - cfs_rq->tg_runnable_avg_contrib;
>> -	atomic_long_add(dl, &cfs_rq->tg->load_avg);
>> -	atomic_long_add(dr, &cfs_rq->tg->runnable_avg);
>> +	atomic_long_sub(cfs_rq->tg_load_avg_contrib, &cfs_rq->tg->load_avg);
>> +	atomic_long_sub(cfs_rq->tg_runnable_avg_contrib, &cfs_rq->tg->runnable_avg);
>>  	cfs_rq->tg_load_avg_contrib = 0;
>>  	cfs_rq->tg_runnable_avg_contrib = 0;
>>  	cfs_rq->last_update_tg_load_avg = now;
> 
> Yeah, no. This way the code has the same form as the function above.
> 

Right, thanks for the review. I'll drop this patch.

-- 
thanks,
kunyu
