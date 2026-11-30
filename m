Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997192;
	b=kJa2T0067jNZTDDjWX91/jitU2NSzS+DrfWGebHv/qx+cWf2SYt65S35eHfxdPVNaij4
	 1DlyQBaWpiiOewrILqlUfibK/yHWmYfOmw7qi0niF6hTX/G6RoC0pInevBXAKo91hSUl1
	 RLVtwwMUi05mdleBHL87KesATaZDMkYn16eZd33nUXlvQVbaKJLchj+sYF4r08iM7D4na
	 Q43ePWSxXyt2Vc8gEqr7MEDLeQ4Q60jUFFhtPuHvoLE2kLIKwZ0wQC9AlxqdjdLExzjv8
	 ir74/LHB69KWrVrSG6Kq2AfXXYbJrqH9ZwjS7ktveswdK7+i7/1iX9FZrlV4UxNFIhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997192;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MBCNqmiaQhexg5yvWbhXLAogU1Yl9Vc23WQ2mRypDdg=;
	b=Wk4u9hm4LLeW6qlVlVkFEXR28eYuCqelJhNlpg+HHqtQtfH7q2V6F4ZkzcXooCj74/qL
	 GlpbG248OQFRHQDvQQ0e9XALBp4jfO8dJQXN/cnR7MiKZP++3rqM0sCAR2uYbu4fgQh8J
	 K8dsrxzzlhwzScm7Eiluq/Uv7foW5+ZEjRrQjRrEnd+IEJUJ7GklyizppeDrvrbg8Plua
	 lkq2290BFxNq40igmHsOhZ9a4mMleNHNSLLOjlrEnfg/P31ozMTg4y3eMPlPnHzl9Fg+a
	 Uz4kM5TijVvVhGEgVTDX0TCtbTjLZhzGm/XKx73C9QmqUqDmEh5H8RZsBBPwJgIejoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pD7NTct6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1026606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1026606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pD7NTct6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F16071575;
	Sun, 29 Nov 2026 16:06:26 -0800 (PST)
Received: from [10.57.71.175] (unknown [10.57.71.175])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C26FD3F632;
	Sun, 29 Nov 2026 16:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795997189; bh=dF1Ju+u51KwBt4xXAx+Ueyty8cdnxVrkuLv45tVFgWc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=pD7NTct6cOGXtvdYSIojyyDZEARUcss8QTCBvUb6sldZ7Cmg97RcYFT9gAa9yDV/P
	 zk7m/V15u6tEnzj8YhONF7gzspD7Hv3e84AMrbZdcarbVbgBrlI/ohxk2WZQ3BFb/n
	 e6qPykpfCQQeBwnVLoDkn6SVXkJtdiQziHpfieUk=
Message-ID: <ff6c2384-dafc-4b4e-accb-62088bf19f80@arm.com>
Date: Mon, 30 Nov 2026 00:06:25 +0000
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
Subject: Re: [PATCH v9 1/3] sched/uclamp: Use wrappers instead of open coding
 UCLAMP_FLAG_IDLE
To: Qais Yousef <qyousef@layalina.io>, Ingo Molnar <mingo@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, John Stultz <jstultz@google.com>,
 linux-kernel@vger.kernel.org, Kayra Cizmeci <kayracizmeci@gmail.com>
References: <20261129184052.15594-1-qyousef@layalina.io>
 <20261129184052.15594-2-qyousef@layalina.io>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261129184052.15594-2-qyousef@layalina.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 18:40, Qais Yousef wrote:
> We already have uclamp_rq_is_idle(), but it wasn't used everywhere.
> Replace open coding with the function and add new wrapper to set and
> clear the flag which enhances readability.
> 
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> Signed-off-by: Qais Yousef <qyousef@layalina.io>

Reviewed-by: Christian Loehle <christian.loehle@arm.com>

> ---
>  kernel/sched/core.c  | 14 +++++++-------
>  kernel/sched/sched.h | 10 ++++++++++
>  2 files changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index ea89471d4743c..0062df1fdaaba 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -1654,7 +1654,7 @@ uclamp_idle_value(struct rq *rq, enum uclamp_id clamp_id,
>  	 * max-clamp.
>  	 */
>  	if (clamp_id == UCLAMP_MAX) {
> -		rq->uclamp_flags |= UCLAMP_FLAG_IDLE;
> +		uclamp_rq_set_idle(rq);
>  		return clamp_value;
>  	}
>  
> @@ -1665,7 +1665,7 @@ static inline void uclamp_idle_reset(struct rq *rq, enum uclamp_id clamp_id,
>  				     unsigned int clamp_value)
>  {
>  	/* Reset max-clamp retention only on idle exit */
> -	if (!(rq->uclamp_flags & UCLAMP_FLAG_IDLE))
> +	if (!uclamp_rq_is_idle(rq))
>  		return;
>  
>  	uclamp_rq_set(rq, clamp_id, clamp_value);
> @@ -1918,8 +1918,8 @@ static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags
>  		uclamp_rq_inc_id(rq, p, clamp_id);
>  
>  	/* Reset clamp idle holding when there is one RUNNABLE task */
> -	if (rq->uclamp_flags & UCLAMP_FLAG_IDLE)
> -		rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
> +	if (uclamp_rq_is_idle(rq))
> +		uclamp_rq_clear_idle(rq);
>  }
>  
>  static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p)
> @@ -1958,8 +1958,8 @@ static inline void uclamp_rq_reinc_id(struct rq *rq, struct task_struct *p,
>  	 * Make sure to clear the idle flag if we've transiently reached 0
>  	 * active tasks on rq.
>  	 */
> -	if (clamp_id == UCLAMP_MAX && (rq->uclamp_flags & UCLAMP_FLAG_IDLE))
> -		rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
> +	if (clamp_id == UCLAMP_MAX && uclamp_rq_is_idle(rq))
> +		uclamp_rq_clear_idle(rq);
>  }
>  
>  static inline void
> @@ -2150,7 +2150,7 @@ static void __init init_uclamp_rq(struct rq *rq)
>  		};
>  	}
>  
> -	rq->uclamp_flags = UCLAMP_FLAG_IDLE;
> +	uclamp_rq_set_idle(rq);
>  }
>  
>  static void __init init_uclamp(void)
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index 32f76551a0c5e..7b7291da1fde4 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -3853,6 +3853,16 @@ static inline void uclamp_rq_set(struct rq *rq, enum uclamp_id clamp_id,
>  	WRITE_ONCE(rq->uclamp[clamp_id].value, value);
>  }
>  
> +static inline void uclamp_rq_set_idle(struct rq *rq)
> +{
> +	rq->uclamp_flags |= UCLAMP_FLAG_IDLE;
> +}
> +
> +static inline void uclamp_rq_clear_idle(struct rq *rq)
> +{
> +	rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
> +}
> +
>  static inline bool uclamp_rq_is_idle(struct rq *rq)
>  {
>  	return rq->uclamp_flags & UCLAMP_FLAG_IDLE;

