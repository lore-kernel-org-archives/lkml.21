Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000797;
	b=sD3fDa6M5BnCSxXqmxXfXaqNNxt+J5ScLa0Fo0sulYbt+8q//3KX2eDcR1Y/KwUe4yFg
	 iQQwXhV99ij3qcSQ98hJpNZY7wHqv1PrKXpTizlYfJrJH58Djb5X0GzKStQg515RK6SNu
	 Y9uORYyotzMGlChDpLigZJbEzx592e3Bhi6scZB7xQnY1dvNmtbZ8pJT+3X5KJEwZqnT8
	 e62MjAEVs4xz6YzVMa33KwWfckn+SHLDuExRGXnBHabo4LyvkRz/ezbfiZ+EaxWvRmYji
	 v6EVR7z8MRccXJJvETlzwI1izn2s6W0JWQ50KMewoERqYxB1SzMhzzFAJGHdEkaZyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+pLaolYsp90WHLuf0u/YI/BnJCB6nCUlur25GOW0dmc=;
	b=UagSP1YiMp4jDAMn1uNUlrfhaXkUAzGo+f5+epb/6riGBgkG+cwNjFDFPBAB0FC7IGx9
	 WUwscb3SaEVkY4/Nz1M4wMinqT1LDDbqX1kMSBe7sJXf3aR/wygkqRq24HFI5uebgPuR+
	 citPsHv0ORaolgtUBdvfASG+6YK8R+q7MHNcgmzl9c1vVlLTpYRyadjPJb+XkjCALBfQt
	 9CTPdVGu43VtcKCnzPCmRH6J9R053J6DRq207kn/neVff83YRzgrMvVDLV5NO1IMi2aV4
	 wS9/x78U96hOGIuCWZyynJzxabeurqZfYgOcw+4BukcOo/bduSYJZZe/c6yyaB5pjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjajEsnF;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E028A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E028A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjajEsnF
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso713885e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000795; x=1797605595; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+pLaolYsp90WHLuf0u/YI/BnJCB6nCUlur25GOW0dmc=;
        b=rjajEsnFTwo1CXovovTd2PvMqdJB14ddGvehAASJ7Z2u5ooJzL4pmYaI8/mui4Afsv
         /hkpg0ZYKHq8aYAZ80Ry+HwiSpBXj/l9K9sV1T70eG8RrKW8GeJBIObS/gk/lrX902wR
         aYeAxfzc8KZOcFINgClhj5SaNUG1sgX5HVOZ1zJIjNzR1D5p6XraqQXZLJz37m4GNxNr
         CNgTBQwVUmdAx1kxGRdRqClAiwIK1OIFpZrKCpXjVjPu4KCi7o5T5aw8S2EqFCdMoPVp
         ucP1YJAbNSNl34Yr7hAUoJ15K+7X54SqReRV4du2ngVbVuKvS/xDlyxeMd6iGnAKptVe
         x/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000795; x=1797605595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pLaolYsp90WHLuf0u/YI/BnJCB6nCUlur25GOW0dmc=;
        b=X9VuUCoFlmm+1zHTLR0BIrHdVsa38UHAjjcXs8OxKYUne3XiK4BKtIPa+dJsyVd4V5
         tyzaMwRFa0zh1XM8S5tJWDmA/2pwsBKxI/ClvGCMQ27Pz0dk2tg02DNWpVACCYVTxayS
         qDZ+VgthtEyE6+bnX91nmm78lTatkXoWcqofPedkc1acJ1afHgNXuNaKMUPKQP4eUGQm
         iCSI15NQSGpeZP0Qel5FOZ18OdC9YzDnQ+GLxbz8hmSO2yDTuXbgm/74MOmAHKxru9d5
         ySuQZ+wedo/IFy1v2F4XkwslnsW9S4ZY6pF1bLhNREOQhZsXJe8AdA0/XMquDWZfQgmQ
         T1aw==
X-Forwarded-Encrypted: i=1; AL+hErGktbKk/Wy+W7yHocl5UkQpHVUSfOQRJRh7PKHTxALhP7jb+zMRnOJzrLGYhrqVggJXcX/wNFxrXLYjx54=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+yBkyWP1/LyULBxt59pgk7DZV0SzhSYV6MOBPVMIc3NmP6lsv
	Fne7XD0kIpgQHDVNI6hTFFRcBBKSp8zRxz9zZEjgIr9k5lfnipMvyEyG
X-Gm-Gg: AZFdTZdCcgZQy0D2A8IpoTxE5HTYyEAUllfVCzv46n3hY/fdUiYw32cr7/1ukz46pXO
	c/+fxOh73PXdke1azMpQ6FTl5uMp0NAmaKfmhrirLnnF/sQiSkfbJk0QiZbLN6/fhRSnQ5ciN8M
	CofjYrKwnwXtsT+oiRpYVJjeFKfO1sVW0qMp8ovW4sfMchHjHW3gafutgz+oM1W76bYTGs2os+Y
	eANuvOPz82wYCb7PAKIZV1fb/oat5+m9PCnVV9aVuswpebCwu6Y7YjE6BTFzPUyS3csvAjrnt63
	blLLCoV+e0BkMQDf3USjl/tnFYzk8DJ8sYOXMa2mIVciRSESRD7tazQ2u9OzOzcowQNcMYZ71RO
	/Lwa+BKNxR5OOL3szTU1hutyNpydCflz0h6LD8mTJ/HVn71mF1i4k5YIyOz5NvARrBBIkxmzHV/
	r5OOgZO8oJpr9BAYPia/Rwsw6INkccBwdign4jO0S/Wb7Dt/OoOBdkIypWHZXrEPCUQ18fRFB53
	qQRRM33SkFing57MEkCwj25NAk0IY/Eyc2MhjabpsnM2DI3WWWUKXzFp2ZnB2xJnoLj5pLBtQww
	YEPiU1a5kVsc6iMrkDPIZ3nSuc9zfw2ozo9eedx3bngRCSoCfmZqQ+JdzGiHdwBfhP+1MgSCUVg
	KJA==
X-Received: by 2002:a05:600c:55d0:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc27a0548bmr37941555e9.2.1797000794770;
        Fri, 11 Dec 2026 06:53:14 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm5659059f8f.46.2026.12.11.06.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:14 -0800 (PST)
Date: Fri, 11 Dec 2026 17:53:09 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Christian Loehle <christian.loehle@arm.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] sched/fair: Update blocked PELT on CPUs without
 balance domains
Message-ID: <axvjEAcbwgLBtIJ7@scheduler.schedules>
References: <20261211100907.680042-1-christian.loehle@arm.com>
 <20261211110402.701512-1-christian.loehle@arm.com>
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
In-Reply-To: <20261211110402.701512-1-christian.loehle@arm.com>

Hi Christian,

On Fri, Dec 11, 2026 at 11:04:02AM +0000, Christian Loehle wrote:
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

IDK if there is a format like this on Fixes tags... Sashiko
says it's a problem. Tho, again IDK.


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
> -	/*
> -	 * Don't need to rebalance while attached to NULL domain or
> -	 * runqueue CPU is not active
> -	 */
> -	if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
> +	if (unlikely(!cpu_active(cpu_of(rq))))
>  		return;
>  
> +	if (unlikely(on_null_domain(rq))) {
> +		if (!housekeeping_cpu(cpu_of(rq), HK_TYPE_DOMAIN) ||
> +		    !housekeeping_cpu(cpu_of(rq), HK_TYPE_KERNEL_NOISE))
> +			return;
> +
> +		if (time_after_eq(jiffies, rq->next_balance)) {
> +			rq->next_balance = jiffies + msecs_to_jiffies(LOAD_AVG_PERIOD);
> +			raise_softirq(SCHED_SOFTIRQ);
> +		}
> +		return;
> +	}
> +
>  	if (time_after_eq(jiffies, rq->next_balance))
>  		raise_softirq(SCHED_SOFTIRQ);
>  
> -- 
> 2.34.1
> 

Yeah. Well now the problem that we are trying to solve is still there on isolcpus,
no? Is it out of scope for this patch? If so, what is the plan for it?

Other than that tho, everything looks correct to me.

So I should probably do:

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>

And I should probably drink some coffee.

Cheers,

Kayra
