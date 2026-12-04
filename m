Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427200;
	b=C9Tsq1GG1EvFm9VOHxR7HlZyfRLE+byzf2MbF0zWrShnLnnAGzjFbo8cLx6ssejMrf9n
	 J6FnANxSoRUZYo5F0A/y5XVBCGwPL22FliabxE59pO/AekHJq8ki18k3TPpASOw7kNiuG
	 U51zMVrfLua+98wM/vUTKOXGwtKHg61IhyhUY1zs9Uj/d4wnJiSqS5x0U6KAp5661Jbq4
	 GF3LgYtQQKWG3XeLcpj6MSHKkBLWdKCdPOgsQ2BTV78JeWZwYemMc/iI59/tiKS82Bd+U
	 N0PbLI7Bt827N1s19MQhwNET62UnwAITobLxU+LEe27CSJZ/XOEm78wqOxiuf/L1i/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427200;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kzQwE0aVpKIGE6570inxsuLSxhFpz6atpsbZxJNsqYQ=;
	b=z6GhnoFy99hEn21BQEJXfqej65Il6wRiAdZ3kqWSkW6R0ffrEGGcKRvSfMQ5/WtKUDtb
	 OPv04j41LJ9DwL1ih+OhIqthzsj/IgAK4EcXVO50ZmFfVL6ujGnxohVshmp9PHyM//1sp
	 58wedxk6NnjxMM8YcGXWcI2GxYZfDci5inPU40We6qBfqlB24Z2ewWPEtVYdCpp9KdNT2
	 K7Ec8YlG4H+w/y1vXLaRGO4daz4k2vg3ErKQYJqJLsT1WLvdjH4vlcDpkSqgN1ZPdnA2f
	 BswtHt/FWLz1oLnB3+2JvMaD6V2RYd86uEDS3HBgtK8Sjh7JQFx4G8VANM4/kvF61uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Vo763sGR;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F033E606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F033E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Vo763sGR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kzQwE0aVpKIGE6570inxsuLSxhFpz6atpsbZxJNsqYQ=; b=Vo763sGRYdmV/z+Jp5UDF4nIfY
	+nXwoPN2cVPPu3+zUN1NUG2okTJATn4lLr+Oce9Uat7FaUEkC+WXVyPQ1haBWkH31C8c5PtWX7U+y
	cndJYzB5ADP/MevV8vxwEMlLxTV2rFHwn8j6XbOSyGNu7wwqOK1gDEFcMXKTIdvx/eR5qJSvVZLId
	ZRhl4t1DbWDF90TGgr/rJ38UNELqEnTOlIFgDZwjUKwGJ788q0zColyi0zJHK+Vi5kFhQ5PtsrSHf
	7R6vBwftyawn72GZRywAZjRvjvj8mkR5KlicQA7+BYPNscjYx5dhiJXlxe6AvX2RE9pzRdZENs/8o
	OQZzUptQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcmA-0000000EsdH-0mGx;
	Fri, 04 Dec 2026 23:33:14 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 22C4B3003DE; Sat, 05 Dec 2026 00:33:13 +0100 (CET)
Date: Sat, 5 Dec 2026 00:33:13 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Use the task's cfs_rq for PELT on delayed
 wakeup
Message-ID: <20261204233313.GP2883950@noisy.programming.kicks-ass.net>
References: <20261204122046.2745532-1-zhouchuyi@bytedance.com>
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
In-Reply-To: <20261204122046.2745532-1-zhouchuyi@bytedance.com>

On Fri, Dec 04, 2026 at 08:20:46PM +0800, Chuyi Zhou wrote:
> A task's PELT averages are tracked on its group's cfs_rq. With CFS
> bandwidth control, that runqueue's PELT clock excludes time spent
> throttled.
> 
> When a task marked for delayed dequeue wakes up, requeue_delayed_entity()
> uses the root cfs_rq for EEVDF placement and also passes it to
> update_load_avg(). If the group was previously throttled, the root clock
> can advance the task's last_update_time past the group clock. The next
> update on the group clock can then see a negative delta and reset the
> timestamp without accumulating load.
> 
> Pass the task's cfs_rq to update_load_avg() on delayed wakeup.
> 
> Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
> Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
>  kernel/sched/fair.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 2d9d3d686261..40b8f96b6b4a 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -8142,7 +8142,7 @@ requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sched_entity *se)
>  		cfs_rq->h_nr_queued++;
>  	}
>  
> -	update_load_avg(cfs_rq, se, 0);
> +	update_load_avg(cfs_rq_of(se), se, 0);
>  	clear_delayed(se);
>  }
>  

Right, so update_load_avg() is normally done by _entity functions on the
hierarchy part -- since we track load in the hierarchy.

However, this function *should* now be called requeue_delayed_task(),
and as you note the root cfs_rq and the task se are given.

So yes; this seems right. I'll apply the patch and munge in the rename
while there.
