Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003146;
	b=tOI+lGjGoL6mBLZHfejD/4KP8WadNqk12UNmJ0juBs/uHN2J1XqZ84Cqoncrx3OuQ+dF
	 Ya5pjlbI5KzRlVC9dqPBTtTgrgnlVopFdLSQ6WMcSQNxeVLOF71RpSslmiE65bOxHwAP3
	 JQG1cVUlp1MGrVuWMGCktIGVNJ99rGuxWFDmac5w9mu5jHAamMA5Ovoc0XV3DmO9HIVn6
	 hwX8+dh6RGUu/ttZlPhF3LegUn4W/xJRjtMFe18mEZIuVlt4hV9o/prY90vkb0hsdx1FQ
	 SKHYgNaPk2AIgkhjEnoagT3Okrg1MPFZTQgNdnltXm6qkQ8OE9nS21u2RarYhWHU4Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DMWqhhrFfNYzEVr6hEZaQnazYjdnOyRsV2DfupWmhzU=;
	b=rSQqTZNG+cEMwcUiwgLNPnMAJvr5uakK5gVgGZ8gwQ68+jIGGCryxY4waOYIwCCkRmmF
	 lyJMokJc+mleW4lwlaR2IrpE4Bu2AyxgZ7YG0M2oG0WJFhSO4hJC9nthAjxIUDSs2G34o
	 TeeSzxs0PBjk8Yi52uuiIrh/g/4TT5g8Hi2VcLQPeNycGZ0e+8TG3x+YxRHQnvcvJpijz
	 9cZhhdFuQUyCkrasZBiAhq14PA6lZij8QXp2JnXivozZ5xNakBJvT6KYGl8isVFfm4HzH
	 FOk/jmS53EM7ed2lw5t+Apr7qLcVQFjfArD+YQq423eO4BNGmE5cn2HCpEKGRwYVcEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AxKOIIUn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DDD606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AxKOIIUn
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1088242a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003145; cv=none;
        d=google.com; s=arc-20260327;
        b=Ml+MYNXtRPZEQXQi5R2SDEq+GR7qCgDvUgUf4pD7IJXvl8iEvlzFrIJzbMiVnfM2rz
         rUU+0K1far8U5R7MAdszEGfoMLM7gOWjEdGBLMhRVDTDp92mlgQ59hfIXEcwHKMDGSHg
         pKX242h/Vvw6y8jJHSScKHYpLgnPUZV8QXqmlRxH5jGTBShvTwOcx4vS0k0Q9ZqF7J7k
         Ex9FCU+ML5KWpq+EU0u0L143TbcKmSY3e8Li6ZG4kk01E7G5ScmGenSi4WBaVhGpyXlt
         zG1Omw0rk/bk//WzIVRPgIEA90M5VLVAukkuGJCsSifEutynfWNGRr2pfhyuC9xNO53T
         R2Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DMWqhhrFfNYzEVr6hEZaQnazYjdnOyRsV2DfupWmhzU=;
        fh=5R70A/1aVThYNPsEQH699dRoI5lUNVP664FVeGksTnQ=;
        b=M20DeaEc56LOIvZW2BN9Q5kQVaqwnwcAFkjarYYh6VG7hPZxM9/VKtZVxWAOzOm6Rw
         WAJSq3AwVG+MqBUVdTNbjkukrTytrxSk9c8UU+nx4YPhdDuz6UB3g+TmX6iaz5QSKu5h
         B4nFOszBQ3/esvG9McbKyqMh88Q7wtKUcbkKJPqb3j4sz3xXrqiCZnmHpImrx8VFTX3q
         /OnFCKgoLPEGkQtEP027/saQAAkpd8v3cM1TmuohQv9ciPE+Mq6wxz1GCU+UjNIiUq+T
         7vOHqd+pQuyEXjnD+nWJKse7YdqtS243qwja73E4NOE7mfgxDcCGhXxgmJ4MGJLyfJ+L
         sEuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797003145; x=1797607945; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DMWqhhrFfNYzEVr6hEZaQnazYjdnOyRsV2DfupWmhzU=;
        b=AxKOIIUnssm/1sRum1LKbGAg4pcOtgutkodDgWD4pqh/9JzhG9qPfCcrmBeeDZTtgz
         FkpaXUhD3zZ3wljQ5igHl5/ETMFBXVWy2suK1323gYMk1G41SAKDkpurYpWXRhgWWR9B
         mDMHFqVJEcWdYueE0uP0k7J0tRgJ25DF+d7lCOTibQfHxIGl5WxPlQDQ+Fmwyjepuhjm
         gjq5IJVU0KBj8InrevYO9ukfd1UvGofcdsmHOQANCRpXbW128pCHpNWJpvHXTwbv3q89
         uUStlOpNoC55DnzMbLquprBIvf8MDvz9YtjCLdIdnZIWQbPlSzI1LTWj+qD3wm02diQk
         5Agw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003145; x=1797607945;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DMWqhhrFfNYzEVr6hEZaQnazYjdnOyRsV2DfupWmhzU=;
        b=SSVZyMKlVNhqJlCQk6lMuRNqdxW2a3n285ZXsc88QQIBpzleb7/7hBeNCDLZgC5kRP
         q3e082O5tCVo4iSM8NvH0O06vYXdRCS2Cu4qD1Xu8JRxl/fPe/9v5EankFS7wURjj619
         SfOm3jzu+2R6y1fHUm5gMhkjNdoq63UEX7v7iY/tf7HcZ6vUV570IrVR95FBYqocMJQM
         i8peP8qMxZATkvNlzYkjqmz5ll/PkwX0crvcbMLS22OZNfGy+K+rLuGrKTp+DPzKX6lu
         Isxmpjn68k4iVy3syIByTMfhrqfCicV6K0ebXHEeRwetc9hfn0ePAa4FVmcmVb3wE4yv
         PnCg==
X-Forwarded-Encrypted: i=1; AL+hErEokBbrmaM3m0jZpNhIF4qS8NlqrEDuQuTDzCfz7uNoadwlj+AaF9TCRiqb47rK8l6/qx0h12pFLgPujAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTwnayDfiBC/51Skc/o+mctHnnsSlib9xT4MFVgzedF9HSs4Qw
	YrKEO+1b3+9QtOQzvm9KQQpR6BrlOCwDmv617G/l0dlhpG9zpLkcrGzviuYBoANucqeC7Gko+md
	tbDdPHlMnjcbax3AGsP+gp5J6U3voLQIQjU2Z8VAiBQ==
X-Gm-Gg: AZFdTZeBUZNbljzKwGTB+iCFYUYyhOaldE4xrw+kGIh8VKviXhRFrPtwPDrmix9fq3W
	V+hUDhVu/chEAzzy4lKICAOiMLFURRNgNyBF4q69ax62Enhp455YbNieS7vjc61UH1uI8pqiUli
	kygcpGqjhAO/zlfiRO7hhO69sLNe/s+6MbZknf6HkHZCW9N4i8YzFjSFCMABCqbcGc8eylEP7oZ
	bwmpP6s9DdpRmEVNWPQoJt7CqwrKkuwXIePh5YulOkWpTFpOqMvq5MnqtOzp2L45lKcX5Dm6xV8
	EvEkLG9nrO5iPWsDHUmu6XQaLu+FDPdKgr1j+jyaMT9BWtxPZStKUOcWuiJpiLNoo68uGpDIOjt
	euQJbyrVSy/rWQVobLN4Sogjzpjyjy/xtsCI9enSkMF2XbAM3QNksyrdm/x1QXYg/S3BbpTP2sY
	5jSISFwP8mQf6ktMc=
X-Received: by 2002:a05:6402:42c7:b0:6bd:2fdd:4d2d with SMTP id
 4fb4d7f45d1cf-6c16d6565eamr1952712a12.45.1797003144619; Fri, 11 Dec 2026
 07:32:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211100907.680042-1-christian.loehle@arm.com> <20261211110402.701512-1-christian.loehle@arm.com>
In-Reply-To: <20261211110402.701512-1-christian.loehle@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Fri, 11 Dec 2026 16:32:12 +0100
X-Gm-Features: Aa3M54pO43yPlQkmaj5RAGFuDlgv83CBkyR0STw4W95YYJxJv_guLNGVX5l9teU
Message-ID: <CAKfTPtBHNkqixwO+aTwkP6cFXE2oCJVd9pMEo9E1kRJLYUNd9Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] sched/fair: Update blocked PELT on CPUs without
 balance domains
To: Christian Loehle <christian.loehle@arm.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 12:04, Christian Loehle <christian.loehle@arm.com> wrote:
>
> When a runqueue has no sched_domain, sched_balance_trigger() returns
> before raising SCHED_SOFTIRQ. On UP this prevents periodic decay of
> blocked PELT averages, so schedutil can retain stale utilization after
> a task stops running. The same problem affects CPUs without a domain
> on SMP.
>
> Raise SCHED_SOFTIRQ on active CPUs with a NULL domain so its handler
> updates blocked averages with the usual runqueue locking. Since
> sched_balance_domains() cannot advance rq->next_balance without a
> domain, set the next deadline to one PELT period in the trigger. This
> avoids raising the softirq on every tick and also covers HZ_PERIODIC
> kernels, where rq->has_blocked_load is not maintained.
>
> Exclude CPUs outside the domain or kernel-noise housekeeping masks to
> avoid periodic softirqs on isolated CPUs. On a housekeeping NULL-domain
> CPU with a running tick, the softirq still fires every PELT period even
> without blocked load (including idle UP with nohz=off); suppressing the
> tick also stops the periodic trigger.
>
> Fixes: cac5cefbade9 ("sched/smp: Make SMP unconditional") # UP
> Fixes: 9ee474f55664 ("sched: Maintain the load contribution of blocked entities") # SMP
> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Signed-off-by: Christian Loehle <christian.loehle@arm.com>
> ---
>  kernel/sched/fair.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 8a55571b9719..3b942b0533f8 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -15037,17 +15037,25 @@ static __latent_entropy void sched_balance_softirq(void)
>  }
>
>  /*
> - * Trigger the SCHED_SOFTIRQ if it is time to do periodic load balancing.
> + * Trigger the SCHED_SOFTIRQ for periodic balancing or blocked load updates.
>   */
>  void sched_balance_trigger(struct rq *rq)
>  {
> -       /*
> -        * Don't need to rebalance while attached to NULL domain or
> -        * runqueue CPU is not active
> -        */
> -       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
> +       if (unlikely(!cpu_active(cpu_of(rq))))
>                 return;
>
> +       if (unlikely(on_null_domain(rq))) {
> +               if (!housekeeping_cpu(cpu_of(rq), HK_TYPE_DOMAIN) ||

maybe using cpu_is_isolated(cpu_of(rq)) would make is easier to get

> +                   !housekeeping_cpu(cpu_of(rq), HK_TYPE_KERNEL_NOISE))

and tick_nohz_full_cpu(cpu_of(rq))

Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>

> +                       return;
> +
> +               if (time_after_eq(jiffies, rq->next_balance)) {
> +                       rq->next_balance = jiffies + msecs_to_jiffies(LOAD_AVG_PERIOD);
> +                       raise_softirq(SCHED_SOFTIRQ);
> +               }
> +               return;
> +       }
> +
>         if (time_after_eq(jiffies, rq->next_balance))
>                 raise_softirq(SCHED_SOFTIRQ);
>
> --
> 2.34.1
>
