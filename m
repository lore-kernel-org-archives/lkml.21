Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653720;
	b=XbyaimT3yWkQHoudbtO7pFbdnbSSJm0jVD+6PKju/SAyVwXqBrQd3xIEjoLY8o+3mmEP
	 pDiWXdZpfQyrfn/6Z1rQ+IT766W4UDjU1DWfLUMhpzQMRTyfEkbZJ90tw2hX4/IBNKtlh
	 VbzztPJr3v94POi82l07VNG13ktTOhMAhtg8eX4U/z6JUhqa/KoXelDi2fGCpOne7pQTs
	 0C2Ny/lc2iX+S2FP4x/L5FeluV+5Gbt81J50J++ccrFmxuJKaGLIYrislFK0v9ifbdAXQ
	 25/2+Fpzp5AtllOkmViwRWQUhukfR8adnK15zXfdQqZh1Fng67d4RcjFGA9KA7azjug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=34YSAmi0Dd0LW2uOqwSvlmoJs3748g/TYdwGmJcgilE=;
	b=aAZ6iI6PrGE2b+/4NKVsozH1laJyOj9YvaU/cI3m0XDQt32fM3w3aaL3bqjTS2ZDdBe1
	 L768TE9cKuTzRI7UR1/Zf2LNz2wkth9JQ+0YKalRQMrLWCarS+jEgkkEqBkD8XEtdnBHG
	 SDO3DdSp6wq3nqlwKamaq107SzhljBr+XExDVV9qdbxzcVA+dte2YHus/LO05pJOWdkZ2
	 lRBomiQPPbdx1V7RMNbYQcXJXTm3v4KtdFSrQWobHvc7C4rejd+8AqXhk8knBsoirTseq
	 gfbN9MZLmINxhC6bYoEZcNnwJVKJXNho72P9sw2CopOV85Ya2FM997zwz5KtbkW+JRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ursulin.net;
	spf=pass smtp.mailfrom=ursulin.net;
	dkim=pass header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=omhIs+yV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F05606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ursulin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ursulin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=omhIs+yV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so28217845e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ursulin.net; s=google; t=1796653718; x=1797258518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=34YSAmi0Dd0LW2uOqwSvlmoJs3748g/TYdwGmJcgilE=;
        b=omhIs+yVuURS/7izDwaX+C8KE8cR/Ev05GuA8INdjRHEWcYRwLTR4j+VbWQE0yD/oQ
         thdyl8VzAYYgwDCXtHiVbk2LZsslY2XqpFoAK1laNISHIP8QMWNfw8PyFgiIqdLq9q93
         vOXdsqey0UIi+pviJQl31vuqTpTunLrsOp1gHFWCXt302UzwNePLSEMOxyMGFv9URPUo
         nOSKK7DW1nwZoVj5mN59nbexe6df9WXZOc9PH5bqk5kON2F3UPEfjhqIv04gnMzHlmYc
         l0isQvUZOVBicb2RogZeYP7YTsITUXkyaYCmiip762+Ri3KQIjhK/ahX4nLqClDZPAM/
         TEhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653718; x=1797258518;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34YSAmi0Dd0LW2uOqwSvlmoJs3748g/TYdwGmJcgilE=;
        b=0ugwSJZa3oeFnXThYIFMRiPd95inr6yH9Jt/C22+lviSr+e4Ccdr9Jw4JUjRPuW8Zq
         6/FctgF7sqHSfrmmbgZDHw07r7I1Z3ZqhUeANBoJB+XfkDkiKTOA2iukbwO6LJxJkqnZ
         ZMacF7ZE7RSwcNPmrL4PxFpGFp32nka/dE8oEO3R47cWRiA9Ynygmu6R/JqzmQK++Aoh
         1Y1tf3TMNNFZx4LP30f++qK5gen+pMN6jr44bwnZyYFKCl4a3SpR7vwIuX0btN13zhfe
         ca7dOPZiYvGyXYCdBqN7+5MBDkNBNOF4hEY05Dz127DWJQmbeq9Vg3rn+8/XdDExCSnK
         do5Q==
X-Forwarded-Encrypted: i=1; AL+hErEI7hTWtMor7jtcSXJVe3JIED7EdoqDHnH2vPiBnUHG5RHGdoJMspUD6JRb+YWo8DK+VbZCyIdaQpoScEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cpezFUK7FDoAZHuLqZGLXIkueigNQtJvFZvCJAohfLwzA6xHz
	OrtxMnRtJv05kCF7T11FcLMkwzT8deN6F9zKH/p6hBmrkntrH+WYgUwdJR5mfSZPnYw=
X-Gm-Gg: AZFdTZeAeDq/0+AxxZNvSRwgUI7Ime6LgvdCGf9IyJrbjnb5xVELTaX+jwf36rhecrs
	VA3a8PEdnfOqwWl0LqdUl2xMK+/MjkXZHVhV5cOe1hbIsoIruFaG5Tzm5VpwhhaYdVXTuEWwr38
	1Zgo4GzKkI1E95vmlK5j8O3o/eJnVSzRdPX0luTJwo+JhRY0nHD0xRoXlxXzyd11fPgwxse3Ax5
	OtKufcWUj2FySvRKUjQEQTYjl1rgYbK+3seqiu6wuj6yYxinUaW9RgQ3hkzv9ByZg0SILYcMoGc
	73iNrI28tDvcVZN683cPNpjUvf/0QoVQM2DInuIs5f5b8C+KNL/fMACnBC74NAHtHftqqT8hVYl
	+uaCvE6KdxX4yRbrFdBSjAApKPajKiBdTpWt/8G8aIi25COmpySTVnT63kYUIgVBm5Y0+eeTL8z
	NC66QBpX0eYRjs+d56cnr21E8i13OzZ7J3VDK6UMiiiNZj1bjDO/HQmBvKu8IpVTiNywP36kfcA
	kM8MTNEwXc8ndxwz7IDqclc8n+pZ4N+uxckha4ATfDO3XZQ9g0trI9nrYqirazWqgfgVX+G1vbt
	KG71nRH1lGHR9QV7YBW1yJhu09361HARcCZszsQwLQ9r
X-Received: by 2002:a05:600c:3544:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bbeb8bf40bmr217768715e9.6.1796653717998;
        Mon, 07 Dec 2026 06:28:37 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm440451335e9.2.2026.12.07.06.28.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:28:37 -0800 (PST)
Message-ID: <e2c498a7-8647-40a3-b73a-98bcbdf27203@ursulin.net>
Date: Mon, 7 Dec 2026 14:28:37 +0000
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
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
From: Tvrtko Ursulin <tursulin@ursulin.net>
To: Gyeyoung Baek <gye976@gmail.com>, phasta@kernel.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
References: <20261202100555.3122236-1-gye976@gmail.com>
 <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
 <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
 <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
 <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
Content-Language: en-GB
In-Reply-To: <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 07/12/2026 14:26, Tvrtko Ursulin wrote:
> 
> On 06/12/2026 08:34, Gyeyoung Baek wrote:
>> Hi Philipp, Tvrtko,
>>
>>
>> Before answering inline, here is how I see the problem. Please correct
>> me where I'm wrong.
>>
>> In short: the entity-to-scheduler step has drm_sched_pick_best(),
>> and I think the job-to-entity step needs the same kind of selection.
>>
>> 1. Why this need is new
>>
>> - GPUs so far: the hardware spreads the workload of one job over its
>>    cores, or firmware assigns the jobs. So the software abstraction
>>    could be as simple as one FIFO per client (the entity) feeding one
>>    scheduler.
> 
>> - NPUs like rocket: there are N cores and nothing in front of them
>>    that distributes jobs. One job runs on one core. So software has to
>>    spread the jobs of one client over the N cores, and one FIFO can't
>>    do that.
> 
> Some GPU have engines which behave the same. For example video decode 
> engines.
> 
> Different GPUs solve it in different ways but all cases I know the 
> essential part is that there are multiple entities.
> 
>> 2. What follows from an entity being a FIFO
>>
>> The jobs of one entity run one after the other. For example, 3
>> independent jobs in one entity still run one at a time, even with 3
>> idle cores.
>>
>> -> One entity per core is needed, because jobs that should run in
>>     parallel must be in different entities.
> 
> Agreed.
> 
>> -> Each job then needs an entity picked for it. pick_best() can't do
>>     this: it attaches an entity to a scheduler, and putting a job into
>>     an entity happens before that.
>>
>> -> The entity-to-scheduler mapping can then be fixed 1:1. Once the jobs
>>     are spread over the entities, what runs in parallel is decided, and
>>     nothing is left to pick.
>>
>> Tvrtko, you suggested giving all schedulers to all entities and letting
>> drm_sched_pick_best() spread them.
>> The above is why I kept them fixed instead.
> 
> Right, but I don't think we have any disagreement? I did not mean 
> drm_sched_pick_best will solve all your problems, just that you could 
> use it just as well. Or you think it would interfere with something?
> 
> Lets see.. and keep in mind I don't know rocket and have no time to dig 
> into it so maybe you could quickly explain what wouldn't work, or work 
> as well, if you gave all cores to all entities?
> 
> Presumably buffer object dma-resv are already tracking the job fences 
> correctly?
> 
> For illustration purposes let say you do a stupidest implementation and 
> round-robin the entities.
> 
> In your patch you had jobs P, [B1 | B2 | B3]. I assume B* have a read 
> dependency on P and that is.
> 
> * Job P goes to entity 0. BOs marked as "write". Core 0 picked.
> * Job B1 goes to entity 1. Read dependency to BOs from P. Core 1 picked.
> * B2 goes to entity 2, same deps as B1. Core 2 picked.
> * B3 goes to entity 0, same deps as B1 and B2. Core 0 picked since all 
> three have the same score by now.
> * Now P is executing, Bs are blocked.
> * P completes and releases all Bs.
> * And now all Bs are executable simultaneously on separate entities and 
> separate cores.
> 
> At least with N parallel jobs = N cores it seems to work. Perhaps a 
> problem is that if a client submits more work before the previous one 
> had completed the entity to core assignments are stuck due the DRM 
> scheduler implementation. Keeping in mind you round-robin entities on 
> the rocket side maybe that would cause bubbles. In which case it could 
> indeed be better if you handled entities and core assignments 1:1.
> 
> For the DRM scheduler addition, I am not sure how that would work. But I 
> would be interested to read your RFC if it is not too much time to 
> sketch one. Probably from the code it would be easiest to figure out 
> what is the idea.
> 
> And as I said above, this submission model is not new. Many years ago I 
> was looking at same and similar submission patterns which were common in 
> media transcoding. I even wrote a workload simulator to evaluate which 
> balancing strategies work best.
> 
> For example synthetic workload descriptors such as:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/ 
> benchmarks/wsim/media_mfe4_480p.wsim?ref_type=heads
> 
> Or:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/ 
> benchmarks/wsim/frame-split-60fps.wsim?ref_type=heads
> 
> I don't expect you to "grok" the syntax but it is essentially exactly 
> the same problem space of a multi-step computation stream which has to 
> fan out and in between narrower and wider set of GPU engines, from start 
> to completion.
> 
> And then we would load N parallel instances of each such client and see 
> which balancing strategy achieves the highest occupation rate, or 
> highest overall throughput.
> 
>  From memory, what tended to work the best is to look at the engine 
> busyness. And since we are considering to export 
> drm_sched_entity_get_runtime_ns() for driver usage (including rocket 
> fdinfo!) perhaps that is one thing you could try. So have your 1:1 
> entity to core setup and on each job submission pick the entity with 
> smallest usage. Either total or based on some sliding window period.

One more thing I forgot - some sort of a tracepoint visualizer is also 
indispensable when working on this. Or at least something which can 
trace a workload and give you a per core occupation metric so you can 
compare load balancing strategies.

Regards,

Tvrtko

>> On Thu, Dec 3, 2026 at 6:09 PM Philipp Stanner <phasta@mailbox.org> 
>> wrote:
>>
>>> On Thu, 2026-12-03 at 13:12 +0900, Gyeyoung Baek wrote:
>>>>>> In general, the problem with why a single entity does not work 
>>>>>> really is
>>>>>> that drm_sched_entity_select_rq() has this artificial coupling
>>>>>> preventing run queue / scheduler changes while there are queued or
>>>>>> active jobs in the entity. In the ideal world it should work.
>>>>>
>>>>> Scratch this, I got confused due context switching. One entity 
>>>>> shouldn't
>>>>> execute in parallel to itself is fundamental.
>>>>
>>>> Yes. So an entity alone can't run jobs that don't depend on each other
>>>> concurrently on the cores of hardware like rocket.
>>>>
>>>> I think drm_sched needs a new queue object, separate from the entity,
>>>> that orders jobs only by their dependencies:
>>>>
>>>> - An entity orders its jobs in two ways:
>>>>    1. the dependency fences of each job
>>>>    2. the order in which the jobs were queued
>>>
>>> I don't think that's a formally correct description. jobs within an
>>> entity are always ordered as FIFO, hence point 2 from your list.
>>>
>>> Dependency fences merely determine which entity is runnable.
>>
>> Right, I was wrong. The dependency fences only decide whether the head
>> job can go, and the order is FIFO only. The summary above starts from
>> this.
>>
>>>>
>>>> - The problem is 2. Because of it, a job waits for the job queued 
>>>> before
>>>>    it even without a dependency, so rocket had to work around it 
>>>> with one
>>>>    entity per core.
>>>
>>> Can you elaborate a bit more how your hardware works. So what other
>>> drivers call their ring, for you consists of multiple cores, and each
>>> core can process 1 job in parallel?
>>
>> To be exact, there is one ring (drm_gpu_scheduler) per core.
>> A core runs one job at a time, and the cores run in parallel.
>> No hardware or firmware in front of the cores distributes jobs.
>>
>>> If my description above is correct, then it would seem that having one
>>> entity per core is the right thing to do. Or do they then not match the
>>> user(space) queues?
>>
>> Agreed, one entity per core is right.
>>
>> They don't match the userspace queues 1:1. rocket has no queue object;
>> one fd is one submission path. That leaves two ways to spread the jobs
>> over the entities:
>>
>> 1. Expose one queue per core to userspace, and userspace picks a queue
>> for each job.
>> 2. Userspace submits to one path, and the kernel spreads the jobs.
>>
>> The problem with 1 is that userspace can't know which core is idle. The
>> cores are shared by several processes, and only the kernel sees all of
>> the load.
>>
>> So I think 2 is the right abstraction: userspace only submits jobs, and
>> the kernel decides which core runs them. The patch I sent does this.
>>
>>>> - 1 can express 2: if each job depends on the previous one, we get 2.
>>>>    So an interface that orders jobs by 1 alone is the more general one.
>>>>
>>>> I also think drm_sched should provide this, as other multi-core
>>>> accelerators need the same (e.g. the thames driver). I only did it in
>>>> rocket to start small.
>>>>
>>>> Please let me know if I got anything wrong so far. Otherwise I'll send
>>>> an RFC.
>>>
>>> drm_sched is unfortunately not a very stable code base, so if we can
>>> avoid a big rework completely re-conceptualizing the concept of an
>>> entity, that would be kind of nice :(
>>
>> Agreed, I don't want to touch entities or run-queues.
>> What I have in mind now is a small layer on top of entities,
>> which holds one entity per core and picks one for each job.
>>
>> To sum up:
>> the patch I sent implements the job-to-entity selection inside rocket.
>> Other N-core hardware with nothing distributing jobs
>> needs the same logic, so I think it is better placed in drm_sched.
>>
>> If nothing above is wrong, I'll send an RFC in this direction.
>>
> 

