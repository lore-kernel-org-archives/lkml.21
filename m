Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915210;
	b=n8uS6QDrgHJs5EG9oLXK+i8WPjNrKTAJ4UA15xe1ZL0SIxgSl81RnP6YNQeHTuDxysi1
	 1W8WBsE+rNbCwrkPh/l3SOnhtiruQT/1NZC+r8HAdxHjFx1eNyUHCzhdO2p4WjDucz5LO
	 ofLXvWXS3pvZJrCpoR1mgVRTIP7Y6DFn1dq6f4Eo6YKybSFn4mTpET8rRI6+rYRAko1GT
	 cMSZwD4IWQ7BXsr61HtrkeiT7gKzI5VSbyg8uvZTsXu4N7mFpIXkiFkm+mKwn6hxOzWMV
	 ot/4O0ZsnGSXkhLsQ6wzHQ6mhpuvTICUKAGCZFmRClJt9uxqjGErqNFYS3Mm/CDU4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=olZUcWmHZtbEwkPiD7EFLM3ooJpxA7HFH/Ozn31l6Vo=;
	b=VB6JvCNSUmjtP0t9gq/5PQLEsQ8rkLTEIxHRagmZuzJj+8EgHLTwEYZJAUT2q0YFEbEp
	 7ObGQzoGfK2nwqXdVmKZrZY1K4sXTtFTs979X+lNNwgksq7EHlvkh76bh/RWtQU2muM8O
	 U6hBRU2dcmsrbw/06dHlGvUSFqRHFU4KDRIe+BwPk3st16u5ni+O0R8Ww69S0SLCxnyVw
	 UbWrdi0Eux1qlV6eYDy44DNLRq8xt/quV3dNFno6yW9HFyGGFRxjgIV3bguF78auPqDTF
	 szil4SluAe8dfsGSvLx16GXRfbg7boVIjIlxGXxY0lTQkBjRfeD+XAidWee0225P1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBTCg6Zx;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708AA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBTCg6Zx
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so1465885e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915209; x=1797520009; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=olZUcWmHZtbEwkPiD7EFLM3ooJpxA7HFH/Ozn31l6Vo=;
        b=nBTCg6ZxVJKijBN+z8bty8hQSlbTpseaxdRQDEC89EPNRY2VmD6Nf9G5/djedQbEKR
         SnzaWhwzaMJ3GdZHg/Q7eNv0aTN6K5uSPJm9E7lFD7cDVqIvhQer5yzRdW2EnlwfyBCB
         Tchm9QD3fJUUC86TeorJzAqk76vqN0GlL/k4O9BA5PjBXn9sQHv12CFiFeTzyClT+Xti
         sX6yQ4brzQbzF4jtSE4FTiOBV89fUF3jMuwJrAH4M1J8nNF+yRbylzvCQNcyo6Bv39Rl
         JnQuHB8H2i8mfDiwx5BLJt8+4BDT6R7qveeIUeaEL6lrMtfeZFsYb/Y0aIXwoLuVW9sr
         VSPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915209; x=1797520009;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olZUcWmHZtbEwkPiD7EFLM3ooJpxA7HFH/Ozn31l6Vo=;
        b=XmuDdQKX2sFnTT3YARlL1Eugn+Uqw3HZuWqaFeK9Fbe9WtetbFLchLpsImnKjW3qth
         VGanHfEDHytqCBTlIZRTYUDpyY5kKLwfa/aFdn729uK01Y0qAaVZrgRX3iPVA4CbHviO
         FgInx78dUw+XnUkqeqIwZQItYu0rtexuSxgN0K1ewfmY4D/8qoEnEoDaqrZdJ7i9eV8S
         pbV6sbwD7exY1MeC+be77/kk9c1vDUN/awGJzEVvx0NBgnsMEQhYRQ+zZ8vuwrpOG1gQ
         7KMqyggHVrwx3N83VmJJqQzJXkLbtMeS5PkMGAHGcV3SdO7lhyj0ART+VLz0R4474W4t
         fgKQ==
X-Forwarded-Encrypted: i=1; AL+hErFspXxay51fQnMXRvzTCfHrEco9VIEgzoXK4OuWUvFtq/p1yrsn+X1aZwjkNpIEklqDiMHpdqaKa343iY0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Af+aqnpKDsTN30/mGZPtQQQGZoT1tKE8/W+cE4TWQLL7a+EAp
	k6NR1ruJjEpQtrjdhMAXgoO/XlqIYWsj/6SRkLDGr2+wuGByYXk/5Jd7
X-Gm-Gg: AZFdTZeZXNMAw2qPuFYHWW6eQPYCXCad7RbKDJURsa7eMwVsBoNE7Cm5YzLclc7MZ5/
	xkoa+IkMZdF7p8Uuh3CGMT0C+xXHFPNEMaH+U+ubvbMDSlFyXfJ4WHjIfk8KOxCUmq0OmprpFvj
	8/nrATQNgUSRaSdRtdS02RFyOuwNWBnImwOnUScEZx4BDVvylSeB+TE5dG8EdrjO6Q1AKYuIMm3
	0lYOGjgsR0g7XEgJmBYnZU8d+CnVvNwewjeDmNELUCvg4RTtVwv70D9MM4iG7t5QIQQwAiRhaxE
	y+hSeOgRq+ByLWgjzWk24Gc1CP8mb5hSzR4HDclfbMlUN2mKFMq+PtE2roVCTCzDT63d+s23FGZ
	X//6+6STw9v4rUZHtk6FvqdUIsqSmbMPvvEihdbnQHF/LTaqtO3X1m5F1HrSFg/d0eiLzRToNzf
	e6Ic1ebGAHU7nU0GpvD1YmPBWVGAP1fLpihdRDZEa9OPDk07FTi4nZQlHR4BJIlv4VaASwUYVZ8
	NTcgSA2+ITOXxaMlPeme5f/2DIGpU2MLlhHKjZRinhU0Wzu8sIIFy0U7Xde/goZiDXdTax+zJx5
	swHOa9YsOLjKGOMrxhS+B0lEL7eGyQ43CV4zwd0c3rnqnZScLIMOMz1t
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr80936475e9.2.1796915208624;
        Thu, 10 Dec 2026 07:06:48 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm14609146f8f.54.2026.12.10.07.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:06:48 -0800 (PST)
Date: Thu, 10 Dec 2026 18:06:45 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Christian Loehle <christian.loehle@arm.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] sched/fair: Update blocked PELT on CPUs without
 balance domains
Message-ID: <axqddIjTGs99yfIw@scheduler.schedules>
References: <20261210112251.143643-1-christian.loehle@arm.com>
 <20261210112251.143643-2-christian.loehle@arm.com>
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
In-Reply-To: <20261210112251.143643-2-christian.loehle@arm.com>

Hi Christian!

Yesterday, my head split open while I was playing chess.
Anyways, now I have 2 metal staples in my head.

The reason that I'm telling this to you is that there may be
brain-damage that my doctor missed. But I'm still doing reviews, so I
should be okay :-).

On Thu, Dec 10, 2026 at 11:22:50AM +0000, Christian Loehle wrote:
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
> Fixes: cac5cefbade9 ("sched/smp: Make SMP unconditional")

This tag covers the UP part of the fix. But on SMP
it was wrong even before this, no?

Just saying so you know.

> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Signed-off-by: Christian Loehle <christian.loehle@arm.com>
> ---
>  kernel/sched/fair.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 8a55571b9719..1cafcdd8abe6 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -15037,17 +15037,21 @@ static __latent_entropy void sched_balance_softirq(void)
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


Yeah, AFAICT next_balance doesn't get updated normally when we are on a
NULL domain. Most of the updates do not run. The ones that do only
make it earlier.

So ya know, makes sense to me.

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Cheers,

Kayra
