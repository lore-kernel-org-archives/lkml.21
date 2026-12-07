Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653595;
	b=4Jsn+iMJnv3aOFrokM2ls9wXgAJ0xocdBTP5hOOTmeKVmJN+tycf/P7x4tjoyZh6V7iQ
	 5EImPhbuIzNtk7GurZUMGefuohVDdmaIw7sX1dDrEvK5ohJIGHgusIsIfm5SujOhYzeib
	 l02zl50p+kgIa+145XbseT5a9bEBgQbgEi1u08lnBpUopuDt4lTRo44BQEAiaY9YjAP6L
	 C7X1g/9Y5b2RodRzy5Swm7cxKvpFY2qK60Gii0xd7cULwsRYf0o9yTLbEcBgG/HEDkZkm
	 PEvykyX58DzcX05nhjzpFwtqTFrv1zDKQ7c/lQkYic7CrKpAJciUHdT9YOcmAWx0Bmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JEEiAxQq4QOGr3N9nYiBeAaV7BQh+CIVBfdeB3iwrA8=;
	b=IVgXX3Ba3xLs5Afxul7w794raA81lIY8/cj9pHvD8xBWW6IrnlQJRwXfwwSQOJgkh95s
	 DKpjRi6AbgdPzXDIzHoeac1SKD+2N6GU9XpgHjx5rnZnc05LU/8dCuZbvTLWmXZtahUn6
	 pDDink6dDTT/A5MctEXD4h8Ih7p+kGkBXZbBZb83UrJLICJrXnWQw4k7JZYq0F3INz7GR
	 fIWv6NWtOUJz1H8C6RkRZNdmQeIvZlNXBMxbad1Cz3jzYr5ZDoHlyv3Tm3VmOk+wQB+b2
	 /h/chYTvsy4Y1B2EznjE9YqkxeznNYTIysvKgOpzWqWeI8ZgQF+2cKJDH/Y8fpfomew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ursulin.net;
	spf=pass smtp.mailfrom=ursulin.net;
	dkim=pass header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=T6r22mVi;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89AE606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ursulin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ursulin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=T6r22mVi
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so34363745e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ursulin.net; s=google; t=1796653593; x=1797258393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEEiAxQq4QOGr3N9nYiBeAaV7BQh+CIVBfdeB3iwrA8=;
        b=T6r22mViwwflTgUBKGmM+pi364K014M5MUiKy4TS+xOHrG5HjzJz4SnmojiJWc5Mdz
         R88K5QJ0qEEgmcRGzhFclunoPKv4n0itsaQobLK8sRJq/BhHG6EuSJWYYgG/SIQj9r3T
         0UvDTRMfSqkHn5KRt/HCvG6Y9A/PHUiWpU3w0UxCBTVaoXjfXO3x6zZVRHVJEskB1rvk
         AtQf2yNGAijMlu6AgMirxk46U2XZbaFx/ZB+WR+8eyw0VFt4p0JvlQxZRA+pnFow1ZXg
         RJM4neI09VuNaN44y81dIgZ7LgSrKJFI4NZibG2W6AfWd/5V2Z5yDQsHNeS0MDQgC1a6
         7JSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653593; x=1797258393;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEEiAxQq4QOGr3N9nYiBeAaV7BQh+CIVBfdeB3iwrA8=;
        b=MlUHGZaKP1EvVvIYnUHaIjTpf7BfskN1KmgdqnD3ZaTxqN6LMS+ou2Kz2wXC5CzKaW
         Xgkxh/lt4Lm7li1he9n1v3z5vFK7YfHmFp2oewRQOi2+Do4XKuEUzGnqUXYIUl07fQJI
         f2AYwP8cwUVwJBK9jmvjDjlqVHbvirv9nI7abxuOuqKlo+cDMi2yyWwvMCUkIYZpmpwd
         nARa325lRuLT97g+/RVY4hxWNu97NWGh+SeDqExppJYAxciPmRM4XKgxXFn4F5BHiwIT
         DtmGbVBcdEHqlVnhhkkcKMIIyIG4+6GVbYGxTcBzv1MxOdAAxMUFUiHFvBC3Z42FvmoM
         nQpQ==
X-Forwarded-Encrypted: i=1; AL+hErEIG7iKOiQGpfe+DfIRGIOIQeIsByVON4xE+AR8x3qOABFCLO6iBDr89gWGqnRb4EoqcG5veZ0j+Gekxow=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B1JO2slZK2Wc+Xq/+oH3zvvNYD0war35R/yCUIF336qrcK7vJ
	N5tWIDzp9FejoqipphE8A3PH+5zTFWxy3b8WwvgvOxeTQhefQtuaL0Wdlb0GZczWino=
X-Gm-Gg: AZFdTZf0+XTCkpnjt5VvCzvmVffLXaoV20z9weLkxu4ISo3+deTIPDE2xlenI8gJidk
	wFUZdEUow5BLZ/JuDQ6ZP6PlwGEnB5RMfqsrGU5B8tbhaS7MAUQ/dd/s9gxxQMifptyepMnNtu2
	kSnVYAKiYdN5n7znM1nKtW4agRop1LcjKLDPkN0mO1bmIbG20GiiR+IV5mPvzjfdTXyhdZsQMAO
	ePqyuZpo5D5fdo9EuhOtRckzpY0wHdWIw3ZZaO3bxhrPGR4tPbe7JRrGM7/ERddiJdFCH8R088x
	inWTo1BCyH1YEKSSvkB+LPTkgTCePLr+ZnEHFerAr9lPQaNQMrU43FDxijwnAfMO2QNfJw3SZ/x
	4uRzqq/sbFNLPm+t/YLSjvQc65XQ1a2AQIsOtw0GTFhduttaBxO5QaB1rLNP/mWlOI0qkrbPANt
	2VtsVewJki+g6XZowpYfKcZbyM8eK97QDaUw/R4ool9xWz1tMHuO2kK4zBNZIiWpGJuqz7aA6gI
	Bsy0Vo+8is/Osi9u+oQsQM1kAHTuChr8zsTGzT9WFtQdnfvp2brUPJHrNZu2X3w0M/lfvFUd37c
	msiWCZmvHacdhCxaIUgcdYU5HVSZa6dFYjM4SSFrlZNQjGUQGg19kOgV2N+pEChUaw==
X-Received: by 2002:a05:600c:310b:b0:4bb:e992:1dd7 with SMTP id 5b1f17b1804b1-4bbeb8cf9d5mr223416215e9.14.1796653592318;
        Mon, 07 Dec 2026 06:26:32 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm243774525e9.15.2026.12.07.06.26.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:26:31 -0800 (PST)
Message-ID: <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
Date: Mon, 7 Dec 2026 14:26:31 +0000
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
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 06/12/2026 08:34, Gyeyoung Baek wrote:
> Hi Philipp, Tvrtko,
> 
> 
> Before answering inline, here is how I see the problem. Please correct
> me where I'm wrong.
> 
> In short: the entity-to-scheduler step has drm_sched_pick_best(),
> and I think the job-to-entity step needs the same kind of selection.
> 
> 1. Why this need is new
> 
> - GPUs so far: the hardware spreads the workload of one job over its
>    cores, or firmware assigns the jobs. So the software abstraction
>    could be as simple as one FIFO per client (the entity) feeding one
>    scheduler.

> - NPUs like rocket: there are N cores and nothing in front of them
>    that distributes jobs. One job runs on one core. So software has to
>    spread the jobs of one client over the N cores, and one FIFO can't
>    do that.

Some GPU have engines which behave the same. For example video decode 
engines.

Different GPUs solve it in different ways but all cases I know the 
essential part is that there are multiple entities.

> 2. What follows from an entity being a FIFO
> 
> The jobs of one entity run one after the other. For example, 3
> independent jobs in one entity still run one at a time, even with 3
> idle cores.
> 
> -> One entity per core is needed, because jobs that should run in
>     parallel must be in different entities.

Agreed.

> -> Each job then needs an entity picked for it. pick_best() can't do
>     this: it attaches an entity to a scheduler, and putting a job into
>     an entity happens before that.
> 
> -> The entity-to-scheduler mapping can then be fixed 1:1. Once the jobs
>     are spread over the entities, what runs in parallel is decided, and
>     nothing is left to pick.
> 
> Tvrtko, you suggested giving all schedulers to all entities and letting
> drm_sched_pick_best() spread them.
> The above is why I kept them fixed instead.

Right, but I don't think we have any disagreement? I did not mean 
drm_sched_pick_best will solve all your problems, just that you could 
use it just as well. Or you think it would interfere with something?

Lets see.. and keep in mind I don't know rocket and have no time to dig 
into it so maybe you could quickly explain what wouldn't work, or work 
as well, if you gave all cores to all entities?

Presumably buffer object dma-resv are already tracking the job fences 
correctly?

For illustration purposes let say you do a stupidest implementation and 
round-robin the entities.

In your patch you had jobs P, [B1 | B2 | B3]. I assume B* have a read 
dependency on P and that is.

* Job P goes to entity 0. BOs marked as "write". Core 0 picked.
* Job B1 goes to entity 1. Read dependency to BOs from P. Core 1 picked.
* B2 goes to entity 2, same deps as B1. Core 2 picked.
* B3 goes to entity 0, same deps as B1 and B2. Core 0 picked since all 
three have the same score by now.
* Now P is executing, Bs are blocked.
* P completes and releases all Bs.
* And now all Bs are executable simultaneously on separate entities and 
separate cores.

At least with N parallel jobs = N cores it seems to work. Perhaps a 
problem is that if a client submits more work before the previous one 
had completed the entity to core assignments are stuck due the DRM 
scheduler implementation. Keeping in mind you round-robin entities on 
the rocket side maybe that would cause bubbles. In which case it could 
indeed be better if you handled entities and core assignments 1:1.

For the DRM scheduler addition, I am not sure how that would work. But I 
would be interested to read your RFC if it is not too much time to 
sketch one. Probably from the code it would be easiest to figure out 
what is the idea.

And as I said above, this submission model is not new. Many years ago I 
was looking at same and similar submission patterns which were common in 
media transcoding. I even wrote a workload simulator to evaluate which 
balancing strategies work best.

For example synthetic workload descriptors such as:
https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/media_mfe4_480p.wsim?ref_type=heads

Or:
https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/frame-split-60fps.wsim?ref_type=heads

I don't expect you to "grok" the syntax but it is essentially exactly 
the same problem space of a multi-step computation stream which has to 
fan out and in between narrower and wider set of GPU engines, from start 
to completion.

And then we would load N parallel instances of each such client and see 
which balancing strategy achieves the highest occupation rate, or 
highest overall throughput.

 From memory, what tended to work the best is to look at the engine 
busyness. And since we are considering to export 
drm_sched_entity_get_runtime_ns() for driver usage (including rocket 
fdinfo!) perhaps that is one thing you could try. So have your 1:1 
entity to core setup and on each job submission pick the entity with 
smallest usage. Either total or based on some sliding window period.

Tvrtko

> On Thu, Dec 3, 2026 at 6:09 PM Philipp Stanner <phasta@mailbox.org> wrote:
> 
>> On Thu, 2026-12-03 at 13:12 +0900, Gyeyoung Baek wrote:
>>>>> In general, the problem with why a single entity does not work really is
>>>>> that drm_sched_entity_select_rq() has this artificial coupling
>>>>> preventing run queue / scheduler changes while there are queued or
>>>>> active jobs in the entity. In the ideal world it should work.
>>>>
>>>> Scratch this, I got confused due context switching. One entity shouldn't
>>>> execute in parallel to itself is fundamental.
>>>
>>> Yes. So an entity alone can't run jobs that don't depend on each other
>>> concurrently on the cores of hardware like rocket.
>>>
>>> I think drm_sched needs a new queue object, separate from the entity,
>>> that orders jobs only by their dependencies:
>>>
>>> - An entity orders its jobs in two ways:
>>>    1. the dependency fences of each job
>>>    2. the order in which the jobs were queued
>>
>> I don't think that's a formally correct description. jobs within an
>> entity are always ordered as FIFO, hence point 2 from your list.
>>
>> Dependency fences merely determine which entity is runnable.
> 
> Right, I was wrong. The dependency fences only decide whether the head
> job can go, and the order is FIFO only. The summary above starts from
> this.
> 
>>>
>>> - The problem is 2. Because of it, a job waits for the job queued before
>>>    it even without a dependency, so rocket had to work around it with one
>>>    entity per core.
>>
>> Can you elaborate a bit more how your hardware works. So what other
>> drivers call their ring, for you consists of multiple cores, and each
>> core can process 1 job in parallel?
> 
> To be exact, there is one ring (drm_gpu_scheduler) per core.
> A core runs one job at a time, and the cores run in parallel.
> No hardware or firmware in front of the cores distributes jobs.
> 
>> If my description above is correct, then it would seem that having one
>> entity per core is the right thing to do. Or do they then not match the
>> user(space) queues?
> 
> Agreed, one entity per core is right.
> 
> They don't match the userspace queues 1:1. rocket has no queue object;
> one fd is one submission path. That leaves two ways to spread the jobs
> over the entities:
> 
> 1. Expose one queue per core to userspace, and userspace picks a queue
> for each job.
> 2. Userspace submits to one path, and the kernel spreads the jobs.
> 
> The problem with 1 is that userspace can't know which core is idle. The
> cores are shared by several processes, and only the kernel sees all of
> the load.
> 
> So I think 2 is the right abstraction: userspace only submits jobs, and
> the kernel decides which core runs them. The patch I sent does this.
> 
>>> - 1 can express 2: if each job depends on the previous one, we get 2.
>>>    So an interface that orders jobs by 1 alone is the more general one.
>>>
>>> I also think drm_sched should provide this, as other multi-core
>>> accelerators need the same (e.g. the thames driver). I only did it in
>>> rocket to start small.
>>>
>>> Please let me know if I got anything wrong so far. Otherwise I'll send
>>> an RFC.
>>
>> drm_sched is unfortunately not a very stable code base, so if we can
>> avoid a big rework completely re-conceptualizing the concept of an
>> entity, that would be kind of nice :(
> 
> Agreed, I don't want to touch entities or run-queues.
> What I have in mind now is a small layer on top of entities,
> which holds one entity per core and picks one for each job.
> 
> To sum up:
> the patch I sent implements the job-to-entity selection inside rocket.
> Other N-core hardware with nothing distributing jobs
> needs the same logic, so I think it is better placed in drm_sched.
> 
> If nothing above is wrong, I'll send an RFC in this direction.
> 

