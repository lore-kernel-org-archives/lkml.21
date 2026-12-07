Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641908;
	b=Vuj8ffrTv9EcyeKY2V2YTuupN+TGUdKvwp8vS0Cq3BE1DN5pVpD9igiWewcT0Rse1Q42
	 TyCyckRStGqroi3otyUv2Vk8Ebi6Oj8vKTipCmJW9OGv7yX+V8eAWuCqFB4VPg+5S5E6e
	 9yOPZiQJDDSpFvgblqQP3a7cKV2gvLaCmU1ilotxFgUSdimWqlEmVfThwuhavmZUcRSn9
	 015CtcQfhRQHf1LVTTB+uuZbQErSbFxL88Rcc+Cc4u04iKafMaYA7A4T0TXom9I5D2K5H
	 hg+XrDn4CyJ8V8PGRcjjm+xKVHDxjQ5WRfXBOAI/sTY2TrF0oIhtAb44B13Dyf3jrtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641908;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XSwRTAZQN1P6wFpijyEuIEShNgQcOeHP7JGyr3HYJ98=;
	b=k07z8Z7jAd0eDfN0YEb6T2eF5kyIbFt7nuCOReXAWd3myZw9ZEM70YLcsG+gwTi7n3vR
	 69plhbNCjC3FR1mxbtqXgO/AE6LNRY7DP20kAroCJpf1+gV94VXEYKIsrdcn667Z/vwxO
	 nHCt00dqmtqRYTiwQFn/2A/yZGIa2E+jzzbqcPcN/j4kZEQz1bDl6GcPoFzV8f0VYZv7k
	 ijaFCB5wP4iST22/Ex8o8pquBH5OsOE/YfeVh7HnlcGzs+blhJBs3xR1V59/Ym4EPvLi+
	 67BjFTmhLvtEusO3Y/nwavniqruQxAvtS9856qcNajztPjyQIGe2HZacb1Orh3ttCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EHdrCpRV;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A610606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A610606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=EHdrCpRV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=XSwRTAZQN1P6wFpijyEuIEShNgQcOeHP7JGyr3HYJ98=; t=1796641906; x=2112001906; 
	b=EHdrCpRVFCvr6MAg6DpBmsE1+xYHRHKrPtSQXA9owpy86HLbhRRi76nCIbjlL+241NMy9Xp9tYq
	jwRw3Al6m0unJURbVQfj5bA18ycobQUu00cbgtiVWNbgQwKHhi9BkXlkpvtU5/R5JQzCekb6LsoF1
	p1oBtFlY9vN15EmnBNgT6p1WvJpmqyL/9HatZqQeFfV0/qOPch9WbqOpUDxU4HjVCqvjRk5+ETgH3
	t/wBhKVRddaRjvhfWqGxeAHZ82wbrC23JGDVT4iKADfgvLD5RuIVjLFYxopyMCiu0RAXed2DFs5mY
	meyyRk6OsJtdYmcR7R6wz86ri7V/Oj3dnqPg==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xaWd6-000000030aQ-27RL;
	Mon, 07 Dec 2026 12:11:36 +0100
Message-ID: <df983268-1e10-41ad-af2e-e80fce8ed2c4@igalia.com>
Date: Mon, 7 Dec 2026 11:11:35 +0000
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
Subject: Re: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers are
 ready
To: Li Sheng <wirsbf@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org
References: <20261206112958.929358-1-wirsbf@gmail.com>
 <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
 <20261207105353.1950259-1-wirsbf@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261207105353.1950259-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 07/12/2026 10:53, Li Sheng wrote:
> On Mon, Dec 07, 2026 at 10:13:01AM +0000, Tvrtko Ursulin wrote:
>> For example what if we simply did this instead of the revert:
>>
>> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
>> index fd59844cb989..8bf4a9847b5b 100644
>> --- a/drivers/gpu/drm/scheduler/sched_entity.c
>> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
>> @@ -630,7 +630,7 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>>                   sched = drm_sched_pick_best(entity->sched_list,
>>                                               entity->num_sched_list);
>>           rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
>> -       if (rq != entity->rq) {
>> +       if (rq && rq != entity->rq) {
>>                   drm_sched_rq_remove_entity(entity->rq, entity);
>>                   entity->rq = rq;
>>           }
>>
>> Doesn't that eliminate all the problems with runtime sched.ready games?
> 
> Hi Tvrtko,
> 
> Thanks for the review. That looks much cleaner.
> 
> One small detail: if we skip updating entity->rq when rq is NULL,
> should we also move the num_sched_list == 1 clearing inside the
> if (rq) block?
> 
> 	if (rq) {
> 		if (rq != entity->rq) {
> 			drm_sched_rq_remove_entity(entity->rq, entity);
> 			entity->rq = rq;
> 		}
> 
> 		if (entity->num_sched_list == 1)
> 			entity->sched_list = NULL;
> 	}
> 
> Otherwise, if a driver narrows an entity to a single scheduler via
> drm_sched_entity_modify_sched() (e.g. vcn_v4_0_limit_sched()) while
> that scheduler is temporarily not ready, clearing entity->sched_list
> before the switch succeeds would leave entity->rq stuck on the old
> scheduler permanently.
> 
> If this looks good to you, I'll send an updated patch with this
> change.

Yes, good point about the num_sched_list == 1. I missed that in the diff 
I pasted because I currently have a branch checked out where that 
special casing is gone (see "drm/sched: Remove the single scheduler 
special case" on dri-devel).

If you send that updated patch I think that will work.

Regards,

Tvrtko

