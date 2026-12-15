Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353249;
	b=kGTgEh4AePFYKxA/u4T5DQ733A4V5YTlgFzP3E+D3RZZi6twMfO3Exl2IwZUF9l2VsH8
	 pH78zcgrDtuL/2T73sP1IbN76O1ko/nvFy+yI1l1M17Kt6b8QITwpnNNEAlkwHgPdJfJM
	 PugfP+qfT5s3mFBPIIqNT/3ezEfD4iPMo45HXFPoC8DW3NOZCuo1GRBTjFLBr5gD63Zkd
	 o4+Djpk5sRzMcO7EaDF0xNklIvqX4YuLgnX0lGBd64rfLvjJyFs7+WMaMd10V/23t+y1M
	 J1gcNMZqhhfmmeI87ltSmLFboeQrvzf9QpNElgPFsKCsiGYLQ/CfE2D4Vlkfa0nYMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=ENzq3CyhZdx91PStJ4XrMtYtubecpItGwOoiTQnKIGzPzl1mXhEhDDqbiDqjiwH4J5S+
	 Y/hGHna+LPC5zKIM7VY5Vk1dF4MhIKaCnJgNn/u9jCAa1BkC0xZ7IM/RI1B43bMeLW0Es
	 7GmjxZJuZNJazPVXOArJyPDGsrgrlUYF+UN8HlTNv8Qy5WA62NHOD906kfc8IUGIHVXdK
	 T/t3VDYLvCMxF5VWMF/80NneIKOsDRMlOKHFziPODZNFxXtX7KqWTiLtyBMV7J6q1O1aa
	 hMkL5AK95R2rppjMQuQzMgbKjmr9KZCBhnKOrGwFoM179dXY/yI5bpM4Pv4rZMT6EsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X84WRtvL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pGVoEFV1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92214606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92214606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X84WRtvL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pGVoEFV1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797353247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=X84WRtvLljXVH6VZIBZoV0ckmKsIkPRw/K47X+3sJyI0Vmbfh6X17e0kB+R5zq01w+kBvD
	EwRiJbEgGdWXwhk/eiVkjfI3k8d9H0sFV7miFueMVpx9y2g4BQJu8uQKAegglHw8Dgwvuo
	ivCZ38YONo7gwEQDwJnJuqU5kMjc8FI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-450-4riF418-PM6UP9wuRi5p1w-1; Tue, 15 Dec 2026 16:47:25 +0000
X-MC-Unique: 4riF418-PM6UP9wuRi5p1w-1
X-Mimecast-MFC-AGG-ID: 4riF418-PM6UP9wuRi5p1w_1797353244
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso562853f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797353244; x=1797958044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
        b=pGVoEFV1YZZ2PlJ++4GKYZ9h5CEDMvkBmvf8EtxnvsC49UREHeFx2WDGwT7/FI2uxT
         n5k7B/PHBDZ2pKYJQnAZXfRtkeoJO12OTREH0XXAPsMZxoz3iWbgdZhanxd1FJG66CQL
         7C0XYemr5CrPPgN01uLa3owFo0UNha8hstJ7AJz1nNQgE02L+WjRep0C+rIP/fE9f0YM
         5nfrRodtH/ELsDCX3nJd0nbzNbmc7NsrscrWTnTaTRoigGKWhbMXxfi1Ti4JctUlAHPA
         Fhs9KM/r7YqQ91pXl23q0qm85+RtKUaxP0AWAsceB6ZOCX+N2tb7OHBjigvxvXM6279x
         C9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353244; x=1797958044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
        b=n8bn94Xx3D8Dm81zCp63pn4/Tf4LFvFD12SVZjdyvn8b/yIphFGJtrcDvWlFBmw3wo
         VZaonP94wl6CQNppDeKoUrsdQAiiijO3VQQBHBwJiWLVhigCanjyPQDE28MpcXXSAUHS
         x/JyKfw/2X2TigmW/FJGuJAHVEfDS7HdzZqCYecbU8nhcmKka9tfcQfJt2SYtIK42p6R
         tRUpGyqwlCIn0M5JJL4I1bWr9aE0Tv6cBUOwjzOipvSbICiE6RbjJ/NA08waZ3b0971J
         NchvFgikU6hDisyC73Eaz2j8foxFIFWu6Ej6rR9esMJ9P4PlQHNx1c4vjUitHJZfwo4G
         120g==
X-Forwarded-Encrypted: i=1; AL+hErHFziVDu2iGybSoTHraRbiq8hEJraCRYcjrEH90sheASc8Fg2EBhQmMk3hGH68NfJvh6TBHXas0VObg8sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwt87eq0Y8FCk0DwAqsS/v++Fq3Try+ixqviU3bf+Xqj7BJb9g
	2fB3nZhBuSILrD6Y4ysHInIPYNDCTPLOe//fyaZCJA1XEHGY81/y7JReIL2y9tt9PSrmLwyoo38
	oDsfpBEPj3ZGXPexEGmc+rPB1zonsvVwqPZrEs6F+VJJT9+hXM6xSGL9FGFhsU6rPzQ==
X-Gm-Gg: AZFdTZe8sqkZa/2e2FCecgsiXEdRaTLM1AcuKCJke4JMXmmxIW3OlUKs83fyx6/LT8E
	0gVQr5f2WRlOLwazXuiFnnKbktpSz6uEt5CDqxh0rPZ2rjLHELqDH9BmpXMnqc5o37QwIcNcjDE
	kUzkmxjqM55DH9zisqG2QOBww3YAG2bmwEjqnEokJP4+TEaRlEiMjcCnHC/bWtvQHUw1BbmNOzy
	WcCcI0Z208TZ2j9NQ38rZEIvfqltCQFjDfYF2b/tCqkV5VUcDbOHhqea6/QTHzwFomJu9jE5khm
	r+hN9FnnlsgbWaUqnoB2oaSJfsup0wegNWTro2lVGYUuBQssJzOlJJp15fFFm358IobzbGDCQoj
	UdC99i4C3EivwDi9DqLtw5g1kVy7Pl9KpIYkt1FDrXr3acogexXnJ3ZBpQEW4xm78RqlHhwv0s1
	DqpvH5Qh07Gq9DUA==
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186548f8f.12.1797353243902;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186466f8f.12.1797353243409;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm4607706f8f.44.2026.12.15.08.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:47:22 -0800 (PST)
Date: Tue, 15 Dec 2026 17:47:19 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <ayFvF3WjBrPnx2mo@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> @@ -1346,6 +1346,14 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	p = dl_task_of(dl_se);
>  	rq = task_rq_lock(p, &rf);
>  
> +	/*
> +	 * The timer was armed again while this handler waited for the rq
> +	 * lock: the task ran and was throttled again. A refill now would come
> +	 * before its next period. Leave the task to the new expiry.
> +	 */
> +	if (hrtimer_is_queued(timer))
> +		goto unlock;
> +

This looks right, but the race seems possible on tip already: a
boosted wakeup lifts the throttle while the handler waits for the rq
lock, then a deboost and a new throttle re-arm the timer, and the
handler refills the task early. Maybe a separate patch with its own
Fixes?

...

> @@ -1363,10 +1371,12 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	}
>  
>  	/*
> -	 * The task might have been boosted by someone else and might be in the
> -	 * boosting/deboosting path, its not throttled.
> +	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
> +	 * boosted task is enqueued, so a queued task needs nothing here. A
> +	 * sleeping task can be boosted and deboosted before it wakes up.
> +	 * Nothing would lift its throttle then, so replenish it below.
>  	 */
> -	if (is_dl_boosted(dl_se))
> +	if (is_dl_boosted(dl_se) && task_on_rq_queued(p))
>  		goto unlock;

I wonder if we need a refill here. For a queued task, enqueue_task_dl()
handles the boost by lifting the throttle, nothing else. Could we do the
same for a sleeping one?

	if (is_dl_boosted(dl_se)) {
		if (!task_on_rq_queued(p))
			dl_se->dl_throttled = 0;
		goto unlock;
	}

The timer fires at the start of the next period, so the deadline has
passed by then. Whenever the task wakes up, boosted or not,
update_dl_entity() starts a new period with the right parameters, as
for any late wakeup. No refill from the donor's parameters while
asleep, so it would also take care of the overrun point already raised
on this patch?

Thanks,
Juri
