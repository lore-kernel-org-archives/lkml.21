Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833436;
	b=1wHw0On82C5gxxDqV1zK+BgVcH3db5Fvx/zgjXcTxo6ERGIxk2gZvBO+H5FNm5WD2764
	 vBuXn2R1r6CSH5s30J58B/L+NoX84lRFehp4wy0mnOew7JDlsoSg75bpUV4wpAWXGGBsH
	 VfH43DezMRxKbDQ9UXw9PHLCCFuKMt8Fh+Jl5tenRDjutVjKvzLQNjhR3GyaLZG9Sl4Yc
	 3M4+B3Otfx4SdYb7TIYFpNZm5L12okffyiBcYzy1pPCxGcmOPg2eO8aAQTd0pL9WUmwC2
	 vwY5BeBRwPYo1kDRqjYaEYxjmIvsFHOtxi5VLdRjLtNN9lkfWhIjM6OQOcrv+ngjuyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
	b=gnDAoE/ZmfxxoB2SrfSJ5q0RbCExwHt1q3KPypTxzWKIUJKATYAy58U9Sems9V7IEDQr
	 Nt7a06EaJq2jBuAyn6B2E0f8eNEOt0wIsREwShVXsCGka7zcJaCEBljTKr2VZe6B7skpR
	 WhXniKqlaGRKxUI3nRhBTmFt951LMqZGxMZYx8wkl2rUoZkNg/gnGylGo0b+8QEpnqylK
	 8VCOWR9125mHqW3X2tfEgHXKd0N4kOK9hcmBACIZBRi47HLuLX0EXV9F27m57avmp1vBR
	 06eFY+5+pRJrlsDr5EY0WWaIbRaFu6oUPLawIhZuWvuHNr0EsW86qkGc8uvDWnElfyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFlSxOlU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365A4606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365A4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFlSxOlU
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-675617e81f9so1126861d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796833435; cv=none;
        d=google.com; s=arc-20260327;
        b=oKES8qPNsjpyXOch25zWzqQOkjyzEFQgPt1e9sKjd9mwhqTppcFCl097WdPI+KZpkH
         uqScHIVkyRgBzcbxk0KnmzNTBbHqxSEbVqqVRYVWM/yqOAQ30w5HqU+iErwhyv/oksTz
         EB2myrljhSbvaWBIKKmZyv8wHBAM3h2Vx9At2ALerapADhhdpA0vJeKt9tjybgZj3mN6
         8BQG/zfiREYIYEKu56Ghk2o5DzlFcCCPE4ZvGlJGoM32EAJLwohsJ0phS0aX9jK3yxfZ
         ipf2tX3mSVPWiRoySWyvtIjJiormYneDb6MysfV1zKe7aacop/VkV1RIr9Fpkcqkl4ai
         Lkbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
        fh=bOetE99gVWpGWFlZta89kAy4IogqNFL5dnOdpacuKHs=;
        b=IjTJNvQt75CzKrUQWhBjIc+qvlsm4gt94jzlZTEYQQHJav+GgIREXlsGK5uMBoE5RB
         gCuIHE1lBd7XP+paB3N0JT/h9dgsYV/fXDPuJjE8WoRtWZjOHpPQVnBvzuZHrVuPJ6mF
         Kh3fmDUz/1mX/3pe1UnxFU93OaapSVE2wEI3qt5SsE1PAOTQ+iULYIUqVMrpyHkgcvkH
         TXcxdjlBacz/oPOWKcrJfn7Va7T0MHZ2+HdiaxNmkTJljQZJtIwJ04k+cP/zWPDXS8uB
         ATE3AQgOCFZd0u7y/43TPJR6LnwmnRy6Diz2zLJqt/2MRbIaCdlOOeJDuRG5D/Fd6gTT
         wbYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833435; x=1797438235; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
        b=yFlSxOlUqId6GQyn1yhxneFfwOsWSfr8Rh0QJjIaIr/5SkVk09of4OJLZRpKjXU7I9
         sRMms5UBoubs7/Yrh3mX1HX8QQOyIIFThJYdMCBt5nLF+rXTDnj3fIptvxfKEm30Fybp
         1Vsq8fHEwWCAn8c7AqgYScXT1yKIcR9udc58gtMmaQLJX4qhOFECFyKnPhp18gItJkfg
         246L79euPD6Ej21njwY4BFAy+ktUqt/3/H5+BkGPtbCheE4VVV64Rjg2lbXe+ED3O2/F
         bpiAkq7nTosPSz0Z3HI+b2E+cN+7BW/iu/QJuRcpp1tF2HLpZn4xly/+tCQLXRf4moP+
         3oAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833435; x=1797438235;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
        b=vn3ktVITZefXG14HJ1lgNMCSfEVZL7ZTBzaiQCIVswTqum5xFinTKBEG8qDc0khuHg
         K/pP4wt9h5cL7JWsqV3QLnHxTRQzALxF3/Rhv1yfQP4yavxiNwzaTBGcA5fUrdzWitda
         o8euSZJCofV3p8SEIY1yDZQQ+WtTlokvE1d8/VZ/qhVMFjQ5FLiPc6rDU9anbcdaXcol
         KGRntHK6PdFBayM13EZ2ncZPc3UEcu5VcV2QpBuvtnkDjMp0qNz7GsX5U8GJzZJjRkQc
         VD53f0SElviTwz0sr2JrFgSZuNkq+sIN05VqLEEeW+StqL1VSgXk3gvaYZRv1bCoWnJk
         ZlxA==
X-Forwarded-Encrypted: i=1; AL+hErGtyo+QH7mvBisc3VT/Hbss7hoorpv54Te3OpLoXTFPL/Se24Xb5sbB+LLOmGPcAeX0HKStxTwJH/7UHa0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZYd9POVpYjy2BMeamBDi/M1eL7UW7ClkDquFASCv8oibG2ry8
	CHpedUyQdw/khRvtqF2hKcRDKu1cJk3Ohy3N1LL+j5C1aEm0/iVNvIVJWfwEaB2ok1ZbDn5nr0m
	WVbCUe4PPPGfcXbLgfunNDj9lvWBJJfM=
X-Gm-Gg: AZFdTZdomHxAQBikVIp9BgTdAmoPN49EZjeeandx+wgpohjY6Czgr/l8I0v3hqRWOpK
	H+kyBiUcRao/OBGPBIAg9DVwCG6aBgvII6HohbqdkdIm86nenIGNlTD04QBet+WCuvzJggTRxHX
	4p53/dNcPlyZFDYbRxRnWcUf2HbuUywEClIFD+oktZBatB1li7w65KgZmWUIaW94f4eSlymvSYw
	I9VJIgtyJiO3SZqD0d1z62lcUaCgqJv0NFfwttXCsvsnpQSr/WsuhZXRwpealwrL1BKZmrZ2xfF
	BSShsn1tnP0RSs8VRjpEcu+k9+yL5FMasNvbowaWgakJBcFgGt6po6TkKlySdN3428+tND2aqfc
	CX5FqC01KBYOofYsDN6/24QojEjLJwt9G6/7Hq3o=
X-Received: by 2002:a05:690e:a49:b0:67d:ad09:ba96 with SMTP id
 956f58d0204a3-6802dad8701mr1220341d50.19.1796833434940; Wed, 09 Dec 2026
 08:23:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com> <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net> <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
 <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com> <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
In-Reply-To: <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 10 Dec 2026 01:23:43 +0900
X-Gm-Features: Aa3M54pUBstzlk8CFn7ujm2Cu1l_WM2SgBGqnDxdF0rRpo5ofKZiyKP5cBJavOc
Message-ID: <CAKbEzntitHCETT9cnN_if7wmmbO1Xq6TiiBQ+6BHJycBAS==sg@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: phasta@kernel.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	Oded Gabbay <ogabbay@kernel.org>, Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Tvrtko,

Thank you very much for the detailed explanation and the pointers,
I really appreciate it.

On Mon, Dec 7, 2026 at 11:26 PM Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>
>
> On 06/12/2026 08:34, Gyeyoung Baek wrote:
> > Hi Philipp, Tvrtko,
> >
> >
> > Before answering inline, here is how I see the problem. Please correct
> > me where I'm wrong.
> >
> > In short: the entity-to-scheduler step has drm_sched_pick_best(),
> > and I think the job-to-entity step needs the same kind of selection.
> >
> > 1. Why this need is new
> >
> > - GPUs so far: the hardware spreads the workload of one job over its
> >    cores, or firmware assigns the jobs. So the software abstraction
> >    could be as simple as one FIFO per client (the entity) feeding one
> >    scheduler.
>
> > - NPUs like rocket: there are N cores and nothing in front of them
> >    that distributes jobs. One job runs on one core. So software has to
> >    spread the jobs of one client over the N cores, and one FIFO can't
> >    do that.
>
> Some GPU have engines which behave the same. For example video decode
> engines.
>
> Different GPUs solve it in different ways but all cases I know the
> essential part is that there are multiple entities.

Right. "New" was wrong, I take that back.

As far as I understand, the only difference seems to be who decides
which entity a job goes to:
- amdgpu, v3d (the ones I looked at): contexts or queues are exposed in
  the uAPI, so userspace seems to decide.
- rocket: no queue in the uAPI, so the driver decides for each job.

Adding a queue to the uAPI would also be an option, but uAPI can't be
removed once added. So starting in the driver, where it can still be
undone, seemed better to me.


> >
> > Tvrtko, you suggested giving all schedulers to all entities and letting
> > drm_sched_pick_best() spread them.
> > The above is why I kept them fixed instead.
>
> Right, but I don't think we have any disagreement? I did not mean
> drm_sched_pick_best will solve all your problems, just that you could
> use it just as well. Or you think it would interfere with something?

No disagreement. Nothing interferes, and it should work. Why I still kept
it 1:1 is below.

> Lets see.. and keep in mind I don't know rocket and have no time to dig
> into it so maybe you could quickly explain what wouldn't work, or work
> as well, if you gave all cores to all entities?
>
> Presumably buffer object dma-resv are already tracking the job fences
> correctly?

Yes, they are.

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

Right. rocket queues several jobs in one submit, and the entities
can't change cores during that time. So picking the entity without
looking at the load, like round-robin, causes the bubbles you describe.

To avoid them, the entity of a job has to be picked by load. But then:
- the core selection of the entity-to-core step moves up to the
  job-to-entity step,
- picking again at the entity-to-core step duplicates that selection.

So I fixed the entities to the cores 1:1. This is what I meant by "the
job-to-entity step needs the same kind of selection" in my previous
mail.

> For the DRM scheduler addition, I am not sure how that would work. But I
> would be interested to read your RFC if it is not too much time to
> sketch one. Probably from the code it would be easiest to figure out
> what is the idea.

Agreed. I'll show it with a small RFC.

> And as I said above, this submission model is not new. Many years ago I
> was looking at same and similar submission patterns which were common in
> media transcoding. I even wrote a workload simulator to evaluate which
> balancing strategies work best.
>
> For example synthetic workload descriptors such as:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/media_mfe4_480p.wsim?ref_type=heads
>
> Or:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/frame-split-60fps.wsim?ref_type=heads
>
> I don't expect you to "grok" the syntax but it is essentially exactly
> the same problem space of a multi-step computation stream which has to
> fan out and in between narrower and wider set of GPU engines, from start
> to completion.
>
> And then we would load N parallel instances of each such client and see
> which balancing strategy achieves the highest occupation rate, or
> highest overall throughput.

I didn't know about this, thank you for telling me. I'll look into wsim.

>  From memory, what tended to work the best is to look at the engine
> busyness. And since we are considering to export
> drm_sched_entity_get_runtime_ns() for driver usage (including rocket
> fdinfo!) perhaps that is one thing you could try. So have your 1:1
> entity to core setup and on each job submission pick the entity with
> smallest usage. Either total or based on some sliding window period.

Thank you for the suggestion, I'll measure it along with the other
strategies.

One thing I'd expect: the runtime is updated when a job finishes, while
rocket queues several jobs in one submit. Those jobs would all see the
same value, so with the runtime alone they might all end up on one
entity. It probably needs to be combined with another metric, such as
the queued load.

I also agree on the measurement tooling from your follow-up. The RFC
will include the per-core occupancy along with the inference time.

--
Thanks,
Gyeyoung
