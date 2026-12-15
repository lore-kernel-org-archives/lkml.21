Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338898;
	b=U62JVuSI1UUwtwXm6vDFOPlz8iOS4xYkXPx10zbhGkp7Q65SKhsWZgFBqbY0OYnGATFq
	 0gZGGGKssBuyk7mxpMwt9A4M/Hz+Zb2v7UenVEernOH1xkV7bB3F5qxRSQgzI9noiw3M2
	 cnAjMNO51jT9OJcmJPn4mKp5rvUrXXHDKlutvCQTf6XfmMN6RNmd8S5VMl6M3J3/Z4dBd
	 XsZq5UDlC5aXeIvZBFI8Wj7UH9QXKeZmf+VbQ38uFwLcBzynx3LBPAiGyx9IPmv0UShXL
	 l+HMzoeil51QI06orWS1WD9vPDmjiLHviwCzRsADqON6FMmviH5sdlgRzTnunwgU+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
	b=0Kh5diZO2cVUng6O5MRWDka9ynn4cyHs0vAPfh/JryDJRG9mheFCCl3HZJMHOTi7QSgO
	 J27QBsn72YM2FMvrVWhp+CtgNtEbAsUFN7QKvBb6Kt/MUR9zBVEoGzxBucl8nXoWbyyi0
	 sDihLk+/XmdJI/+S6Af62OJgXXzbNl907qx+xAs6HkRhjOw5KhBYt8eWWfyOHhvcVLW1A
	 d4cxc/Krgv4Qmu2/owlOKjRsnsorQV31wX9342bA+5YDsYEfGTF4yVCISvdaNKlD3HEzS
	 wb+ABPXRHKJ9+GoqLTwXlYnXFCPAJpRC3e09hqQLuATSPQID6wOO6iQ1e3QwCz56cOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsSBLH0O;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397F7606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsSBLH0O
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490b7266f7bso55355f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338896; x=1797943696; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
        b=rsSBLH0OLHMosStl6ZrfgErk28BK3G2+94VcTg8CTNUZFUPXn1U5MmkQiI7kEsBUIr
         VRUmXkngPhNUd4uYSYIpk4XMTd9+1O1NK0l45aZUrr2+34WgVIVfLo/yek/dlrv2z5IR
         /SBXHf6EEaNINK47M7dExbyg7eVQRYkSRpylYnknmA9ybF21UzNS+OY1B62vlsI/qpAL
         aTY6awPG6SM7W/jm4kt9EoefF6mwd4q09b4Lx4jZrG+wJ0zs0ggsvJ9Mqv01NCcuPMEa
         VovbjQXlkIGUM3WxbvcvsQogGjmNT1MyERtpxGj7IylBRDVImrIlNGRLkqqtRKGyG1hF
         KKcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338896; x=1797943696;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
        b=1ToAkBvR6p/f8Iol6Ebh3HBl0kYNHvi1auf2/E7nHvT/9kIC6i6ouwfdLlnA4u4zFf
         W3HpjR8lrdr3DNzp1/cj2osrsaz+5zB6c/VwQm33e5qU8oBvSGoWgMJyWlriiH8PqSA3
         ltdGBvdeSUUJ3s2aEAM28Kanm32TT/pWMt1Kpd9OM0hTDqeqpYEwnYj9Q9twUprvKO+K
         7/LORMkI7tMJBr8cI+o/qVAq3FwiqRJxsCAoyvJoCcTM+X3I6l87kTBvvXHurCZZ/3ab
         UReWU74wJFHkz4uc8jdVZRIwt86TyxVsrqH3TIPh4ilZHgr3LBT/gPaWcyNHGP6pVmwO
         el9Q==
X-Forwarded-Encrypted: i=1; AL+hErG2+hfoGyZb78Jm0Crg2ha7ASm9dBBv/2F86YKnV+GsNXKVULTiyn3qQT4tlJRYcRp/TH03OzxXBYquUDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0cyPAPgcOK4ELAmfr5dRrJbkrHH51cCr2VwOd42jODqM5RM1+
	Eqe52cFSQ2gbuRxel3V8+FJlQVALQ7m3P/CHLE0Ss8sB4KA0YnACW1Ya
X-Gm-Gg: AZFdTZes54F2rl+wDMvan3LSvO+JZc/iPR1K+EMOuGVGmIMPlWyf4ycaDgTcHF/5WzF
	rItHLYYOBVr0/qk61Nh83gtyM9kZ4SX7bh2Q0MAfgDqKAI6wPwmVxEFKujA96lW6I45rcbu7FPs
	6wkIZDjYUJyN1IFYfUOL7YXoIFrWXNyX2E+rGeTUeI5TLlx6Sziqdbo/AW7+CFXrqGRseIUVG7v
	aPcu9goy8HHetEb3WdJrLMBn32/vobt4jenu906VoK4LMNXlHZejMFFVUTuz2D19UX0c5uFXuaC
	GNdjf5HVa7xHhDVJXdo7XRMDi+uKEaLWuQTUjDqHasGPJHefkuOROO6k7Fvx7HfrS5e50dxFFrp
	ArNdb46WR4T0uS2SYagKf5IjPH18IBhaKzQ2qCsC0ReLoTWMAdaqRaXtO0wsuK+s09Vl0YSN/he
	hlZghy/wKaVVOK+21EsNT6vWGD9M1dr+DVvPMNYgNKFG+XWOdqryL8ElHF10ocdzBxy4SBQgzTW
	o7rMqLM2URO9cgZSwIekBxV6LiNt3hedcfWWggwQKOFEbKpJs8P6rhZ860gqRC404j0ajivNX8R
	nwiT2i70wFYVpH9Qc+gddWSdJYquGkJpA1D52Wr96t6zZX96ciljvmhFz0Pd1nUS/MBuIwPCxti
	b5S3m8yx4QJxiblTUm2NZyyE=
X-Received: by 2002:a05:6000:3112:b0:48e:5d5e:c27b with SMTP id ffacd0b85a97d-4e3e4113360mr22846404f8f.6.1797338893947;
        Tue, 15 Dec 2026 04:48:13 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95802edbbsm3787033f8f.0.2026.12.15.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:48:13 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:09 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle
 cpu
Message-ID: <ayExeq9UAtv8jdDf@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-6-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-6-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> When several tasks wake up simultaneously on an idle CPU but their prev
> CPUs were not idle, their final vlag will depend on the enqueue ordering
> as the first one will lose its lag but not the next ones.
> 
> Reset the lag during the enqueue if no fair task has already been picked
> and set as the running task.
> 
> As a typical example:
> - CPU0 is idle
> - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> 
> Depending which task grabs the lock 1st, the behavior will be different:
>  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> be picked 1st.
>  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> TB will have 0 vlag when eevdf picks next task.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> ---
>  kernel/sched/fair.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b0bfa5d98760..be48bca84081 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -939,12 +939,21 @@ static __always_inline
>  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
>  {
>  	struct sched_entity *se = &p->se;
> +	struct rq *rq;
>  
>  	WARN_ON_ONCE(se->on_rq);
>  
>  	if (unlikely(se->vlag == 0))
>  		return;
>  
> +	rq = rq_of(cfs_rq);
> +
> +	/* You can't claim any lag when waking on idle CPU */
> +	if (rq->curr == rq->idle) {
> +		se->vlag = 0;
> +		return;
> +	}


Shouldn't we do this when there is no fair task in the rq? Instead of
looking at this? Let's say we have only an RT task TB in CPU0 and TA is
waking up there.

In that case this is false, so we don't reset TA's lag. I think we
should, no?

Ugh. I'm going to lose my mind missing too many things in my reviews in a
row :-(.


Thanks,

Kayra
