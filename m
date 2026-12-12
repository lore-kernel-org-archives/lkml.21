Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088950;
	b=SAkirk3wxnwQQWhPpSf06TOUEVhiJDF6QooqwGBXKo9nD96ZctnQ7CVCIyTUKjlEXJce
	 eIzpyLPVIqtPLhzTJEgDzbWO4iGPA2t+DYgfYhNbi0gKGvAy/uHjx7/DjAW9fzNP770th
	 o1Nr+uRNfT2Gv19vN6JBd3zLVtu0w8f5NiwBbOA8x45XuPWXanqnjr07yLZ9gcURU9uCN
	 nSOk/5oPHiz/K647ahgDVChIWWxooOWLE8/lEN3MtCja74E+C9bFABmdveqClKV3wxAQV
	 1/ELGh+6gi9qTAx2UlPqt/KlHl9TCEsQvbkDYg6ws5/bm8httvpht70esEsNQIE/FNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
	b=rDZNdEZux5rjck3tESIM7C+cOOTnsW8zhGmSxagaHbe7+PLgb5ewGsZoSDgmZU7OzFzu
	 L5RsUPqaYqNZBfefZv1A9Sgv47ASc2iDHzQbSkz4C/hX1uKETUQx9d2j0zAm0Z4BQzsgV
	 WOVmH5pxuUMWNtvR/meJ27eReZa3R/1vCP5/SisGiWyGYv0U0NQ83k7yfdyLemfg2nRQI
	 wPPpH5KmpSQknyppY85T5W1dkdu+vz9J2uMlhlz+hd5sC2AJW/wwcTZK0vh/WznXKym20
	 W3GU+S7lXQi84HAmOMtJH32Mv7REWad3n8NZh/TNiVFwfCnr1qWBOFjzn00p/rvAI3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JJt/w6IW";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AEA606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJt/w6IW
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so1647735e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088948; x=1797693748; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
        b=JJt/w6IW4fxNu6R+dErHjCJrBGdwfULTYUyUhUXf9XelSWekgA2tktvVlgTj4Xbt+H
         Oxfh93B2gX2qZckT/ELpqEsUN1ghYHK/yF3qwR/ucfQD54UEI6tUvhWp0hSnJneoLHIV
         pzmOIfTUoWIaV0krj5P6ryr2jpa0DGvcTw1fszwFvtyI12SD7L3+aSIrVCRke9B2wyI5
         Ti3J7XO2T8RGEXIsSHCDhHpSyaSsNFaB0yiJjJE5qgDJ5zvMSRdT7+r7dl3R4bygP7E+
         dUsdmr242B744pQ6lEe9+R/bPF6r3E3HMR9eZ+TWTP33kqvcd7ojdfhHqfCmksc4Gl2w
         q8Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088948; x=1797693748;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
        b=Nj7h4KvuIhAHGNJSihO2cxBKjIwKWpKAc0pJKbGLryTpwA1KaOJlXGHd8yME1CcJAQ
         aYWwTMpzwF6FSPZaqoqz0U7nZi6eq0vwl/4iEbmkEScDHSK3XJvXu0aSHerQjdsvuBwx
         eokKzf0d/I4bWQr1dGx0Zg9CJtJ8lm8HKmDOS87pNj82LfKDekxejKy/Y9pcZspD+Eej
         7aM15Bxi7XbrN8ucDzQiNPnO4GpCjZzUd0fc1mI4rXvUL9L1g7fbE4wd7UceQxn3dLIY
         78wkF6mRArs4Rut1HykPyA67qOKH6NFssBu7tRLS6J+HfYXywYxHqz3ziOU1emamGXrX
         8vbw==
X-Forwarded-Encrypted: i=1; AL+hErEqTCarl9sObxIHYW4rP6Ro7D+9tt9GyEIsefE68rSvNK8wWZnHt+NeZ4Iiu0dpAj1hlTBRJYH1nRraCc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ghkyg3wUV9tQ022BPc3uyxNsI6M/O9qAgI8V1qn69Gz0CDhex
	lIJ+eRlerzsWWbP6aEDr0PrfHYa5Pj2hzkQTXQ6NXCQ3kBSYkcidsbg/
X-Gm-Gg: AZFdTZevpPt4zVYuqwvZjhMNw7vmMWmrdVAcJmB2c5CA69IBbNbsHJWYiSVvTi/SngR
	/thg5aue5MP9Eq0H8cD31W2s7S7zluDvwau8XrF/s0aZxYViXCVuTm+d1+uNn7GmWbL99D3yhQP
	AT8ZuXFMizZoOs1sXoyDuyTdvDmRKiSL649ZFnE0V9dm3hwJOSaZuk0BUsxdLshlw6FxxRvT4nl
	Bqdgzj4OE7M8Erf+Wi58/MPmWlTR/18FrzoQdO0iAv5OzHFhIJd4UIc2wEas9QZqPyha4GU6SLo
	FRfZIOrumA3AojOvrOfjDUsyxE3VqaIRbNMCFV6lwvT3BQYtL5wKJ8rV9awb9PUWIZFygIDsra7
	L5d0iMIGmWP7r2nJkAKTT7K8obxLFymRbfxBgRKbEcp1zM8JP7zp6y7iTfMK94NPSxJ6CT1HydE
	nMgMFRGaSChK/QMLyqYe+81kblfG07TipKIX1uvs3KLcsYvcZ83FUCHEYbn5H1eeK90tytXXIg0
	g0+cMrwlKNNEWslck6HOxiPiPzEKyPVZQ9dvP2dhobhg1Fmxzg+WdHinarlOKAoXNLeDuYZvD51
	1sJBRDZr9KHybRy5vTJkigAY4yfFcwzzzXa1jwejskyU2gye3TRCQ3aTyihKmGKijclJonPGoLd
	GroWPaNAKPWcxs7lhz+MbXeM=
X-Received: by 2002:a05:600c:5397:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc318500f5mr55879665e9.0.1797088947974;
        Sat, 12 Dec 2026 07:22:27 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm44969445e9.9.2026.12.12.07.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:22:26 -0800 (PST)
Date: Sat, 12 Dec 2026 18:22:22 +0300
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
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when
 migrated
Message-ID: <ax1iOMho4R5xnBeW@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-2-vincent.guittot@linaro.org>

Hi Vincent,

On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> Make sure that se->exec_start is always cleared when task migrates even
> when migrating on a throttled cfs.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>


Well this needs a Fixes tag, no?

I already told this at the old version, here:
https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/


> ---
>  kernel/sched/fair.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea90e0c3d0ce..f36aa3f31ddf 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
>  
>  	account_entity_enqueue(cfs_rq, se);
>  
> -	/* Entity has migrated, no longer consider this task hot */
> -	if (flags & ENQUEUE_MIGRATED)
> -		se->exec_start = 0;
> -
>  	check_schedstat_required();
>  	update_stats_enqueue_fair(cfs_rq, se, flags);
>  	se->on_rq = 1;
> @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  	unsigned long weight;
>  	bool curr;
>  
> +	/* Always clear exec_start when task migrated even for throttled one */
> +	if (flags & ENQUEUE_MIGRATED)
> +		se->exec_start = 0;
> +
>  	if (task_is_throttled(p) && enqueue_throttled_task(p))
>  		return;
>  
> -- 
> 2.53.0
> 

Yeah. Well something like this happens:

We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
TB in CPU1. They are in the same cgroup.

Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
throtteld, and it's going to CPU1 which is again, throttled for it's
cgroup.

So we enter the fast path in enqueue_task_fair() and leave without
resetting exec_start.

So later when TA gets unthrottled and unpinned we have a window. From
the point that it got unthrottled to the point that it gets picked again
and works.

And if in that window, we try to migrate TA task_hot() could read the
old and wrong exec_start for TA, resulting in bad 'n wrong results for
it.

I was normally going to test this, but I have a fever. So, I'll just
trust my reading skills. And test later if I can...

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Thanks,

Kayra
