Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040254;
	b=drWnz/W8x4d63DZji/HAV00S61/Ee2tkyDj4iv3CvdDAwrbe+Tavv9He3qNNwoNMwzcI
	 buHr1qoPtTk6OAg1zPyqip6ZbJm4WyWskJaW/GA+EOMThrfwtYuIvTJ+yczYe65rntlL7
	 PS0qhknvLMw9+s8BOB8VHC04X2PDHCRN0s5AR6PPLqfHm/8jGfB1DA4usU8i44kMLsJxa
	 DInyr3Ul3WxeU4iJcPvhesZKLi1Tq3yF/doOHFFmtd6h5AE8j1SvRTQzYox+qfbBB+Zb4
	 A/S38JS4B20XXBoL4YtV6mOB4VnaZ19cHYb1uJkPbPw6D9Pq2wKgCtboTlO0cRNuUnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040254;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CxTEu/tlAAnJ9SN0JmVYPbwW8rIWM8aiENlC4y+rcwc=;
	b=zFkWL+RLfyeBtS9jga2QBgJeD/yrWT7b8zyhQAl7LGb9kAGz4vYlndfMgAQQM+d0gIml
	 Capkl3/4DtXgDrmN3djoL6I/NL7jOc7t9ySGitVIBLN/2Hkcts3LTyw9WUJmZt8Tkn35g
	 O/df124B5MqsLpbHFCA54rsh+uLOvLclCL03DZ7lg/nuXybcHwPb7zn/ZOdBVEY4w66UB
	 rmDNlXmojfib22HrvB0TGwSJlZCYfqwXS+A8Rw+THlVMzU72Ky4R+aWgVqSZ2aUh2kyQF
	 yCf4AEeld88ndIo21B+X0k4GnqwK5DItVTzeNKXL5auoqH6iXtNyRAfRlroT0e81B0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=i01EK2pg;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C100A606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C100A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=i01EK2pg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=CxTEu/tlAAnJ9SN0JmVYPbwW8rIWM8aiENlC4y+rcwc=; b=i01EK2pgDwcYVwo9zeKAgnaFrW
	J7zhenIhVxZ3tf4ZkELD4/NaCFgoxFL+i1P3+d1uQsQ4g+Onl7sSXlpuycrJBM63waGdCHxdJV8kw
	7gmTFfVi6o7EmGczI1hhOGyffIrAehGQ9rkl99d+X5q+ICf3U6qp5ql1uq2R8JzUxiOF5MpFAiCf9
	CB24FPn9K/F0Eb7rD74kWwXNqCQzpBvUSYJIBtBQyw4E4NM1YxhXkWOylNslQEw3cYXYW5MU+2p1l
	D7HuB/tAKQdM+2tRDaUa5J/mcoGg4zfrcXUQo/1dbbU5x/sQv7vUlqeZ0iFp3TAkABi/7AuTJn8Zu
	tArDB+cg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY06q-0000000CDyn-0Nl2;
	Mon, 30 Nov 2026 12:03:52 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id F33733011E4; Mon, 30 Nov 2026 13:03:50 +0100 (CET)
Date: Mon, 30 Nov 2026 13:03:50 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Li kunyu <likunyu@open-hieco.net>
Cc: mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Use atomic_long_sub() in clear_tg_load_avg()
Message-ID: <20261130120350.GM2668804@noisy.programming.kicks-ass.net>
References: <20261130083500.5131-1-likunyu@open-hieco.net>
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
In-Reply-To: <20261130083500.5131-1-likunyu@open-hieco.net>

On Mon, Nov 30, 2026 at 04:34:59PM +0800, Li kunyu wrote:
> clear_tg_load_avg() currently builds negative deltas with temporary
> variables dl and dr, then calls atomic_long_add() to subtract the
> cfs_rq's load and runnable contributions from the task group's shared
> load_avg and runnable_avg.
> 
> Use atomic_long_sub() directly instead. This makes the subtraction
> explicit and drops the temporary variables.
> 
> Signed-off-by: Li kunyu <likunyu@open-hieco.net>
> ---
>  kernel/sched/fair.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..5338ae9b5565 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -5370,7 +5370,6 @@ static inline void update_tg_load_avg(struct cfs_rq *cfs_rq)
>  
>  static inline void clear_tg_load_avg(struct cfs_rq *cfs_rq)
>  {
> -	long dl, dr;
>  	u64 now;
>  
>  	/*
> @@ -5380,10 +5379,8 @@ static inline void clear_tg_load_avg(struct cfs_rq *cfs_rq)
>  		return;
>  
>  	now = rq_clock(rq_of(cfs_rq));
> -	dl = 0 - cfs_rq->tg_load_avg_contrib;
> -	dr = 0 - cfs_rq->tg_runnable_avg_contrib;
> -	atomic_long_add(dl, &cfs_rq->tg->load_avg);
> -	atomic_long_add(dr, &cfs_rq->tg->runnable_avg);
> +	atomic_long_sub(cfs_rq->tg_load_avg_contrib, &cfs_rq->tg->load_avg);
> +	atomic_long_sub(cfs_rq->tg_runnable_avg_contrib, &cfs_rq->tg->runnable_avg);
>  	cfs_rq->tg_load_avg_contrib = 0;
>  	cfs_rq->tg_runnable_avg_contrib = 0;
>  	cfs_rq->last_update_tg_load_avg = now;

Yeah, no. This way the code has the same form as the function above.
