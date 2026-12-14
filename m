Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226474;
	b=rEqJjYwvE6Pr9TsdLxNSCVY/nwH5sUx5fv094vnRM9zpOLAje7KpccX7OXLlzbNAe08l
	 juqXLe3LRdo39D1oS0Bg98ZbGnFJeSk1ftQAcJTfvc3p7izKTUp5D7Hk9gBSbG1pA4vV3
	 BGIGF6OEmUEDSWmGbutu6ycDFvAPRiY1O4KruJfjxHQ7FrqTW7k+pqHKBS0coPPVVG+LU
	 Nk7MNz+DZ8ANHbc3ZWy2VA38LtpSrPKEid8eKS9AgDgsFR5GfC1O5eiFBwWd2ARnGsw2r
	 qdkBeUlfdgLgF+qz4IvQVLZcYdao9QkG8w6CwBIMBZRyVbQ67FotLHH8e6y+OBLG2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226474;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LXcKpnb9lK8LG1Y6GrwPpY3dpvYFaY8xG0NI3eQIbhY=;
	b=VuAaW3NGMNNReTs1sh4s65OGn+qLmjNDbZpUJR7LfsSgpua6o2o7f+PR96W4OeIyHsAq
	 7dinPE/K4X4LKg+QENRIu51SdjlDPr30vVCGSa11NOpl5r7yUu13349ruN/ylgNmKKCZR
	 wbkLd+VLoIqfN/zNGECg7Osl3vr2WDVndZZSoYueGu+1gjPCbW+EnLiC4XeAdBcVHoKo3
	 mdHu1yRGz4L+7i2laHrYwjiMh43e9cYN17C3Veen176gIY0h02MSOEnt6H+eL38MvF6TB
	 hhKO/FXso5ABImkM9DIFddSF278/bmyt3geQUx26iZvxbRXeRdUkFwmR0QRTJVpX8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.77
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com [115.124.28.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B48606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07459715|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0329421-0.00985906-0.957199;FP=4319339194339624378|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kNBwIlk_1797226461;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kNBwIlk_1797226461 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 13:34:22 +0800
Message-ID: <6ff464a2-e7b7-4e2c-8063-ab893c59969c@open-hieco.net>
Date: Mon, 14 Dec 2026 13:34:21 +0800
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
Subject: Re: [PATCH v11 1/3] sched/uclamp: Use wrappers instead of open coding
 UCLAMP_FLAG_IDLE
To: Qais Yousef <qyousef@layalina.io>, Ingo Molnar <mingo@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, John Stultz <jstultz@google.com>,
 linux-kernel@vger.kernel.org, Kayra Cizmeci <kayracizmeci@gmail.com>
References: <20261213084820.388080-1-qyousef@layalina.io>
 <20261213084820.388080-2-qyousef@layalina.io>
Content-Language: en-US
From: Li kunyu <likunyu@open-hieco.net>
In-Reply-To: <20261213084820.388080-2-qyousef@layalina.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Qais,

On 12/13/2026 4:48 PM, Qais Yousef wrote:
> We already have uclamp_rq_is_idle(), but it wasn't used everywhere.
> Replace open coding with the function and add new wrapper to set and
> clear the flag which enhances readability.
> 
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> Signed-off-by: Qais Yousef <qyousef@layalina.io>
> ---
>  kernel/sched/core.c  | 14 +++++++-------
>  kernel/sched/sched.h | 10 ++++++++++
>  2 files changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4d6353082339c..0c4a04f62e7be 100644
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

I tested this patch on a Hygon 7447v CPU (Model 7, 384 logical cores), and
everything worked as expected.

Tested-by: Li kunyu <likunyu@open-hieco.net>

>  static void __init init_uclamp(void)
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index c6337416d03d7..e37468e119004 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -3854,6 +3854,16 @@ static inline void uclamp_rq_set(struct rq *rq, enum uclamp_id clamp_id,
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

-- 
thanks,
kunyu

