Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386350;
	b=fzDmagvja82m2B+RK7/C05MHyRvfdwKFL2FiTSTGXicFvmG0VYhdMZKqof2Wd/THlkW1
	 W7/07nZZJHN1fOT4bBLeqqr5yj9YjADWIxb6kNbWBwyZfXKr1XJ1egK4y6XTbNnuWvcKM
	 gXa3kBnfm6yt1UPMu7eLYU3wpxE1lyqrUrkwW4zW7E9ammJ9Bphi12+ouLLe5HOPK54TW
	 of9vZcqXxVtMdPgJ29T+IC62vnb9qJgR2tcVwuJvzQ9hRxTrSS42hThk3QDqDsd5yNc5U
	 1HvxcUC8vLXLxR98ZiYxVpfhYmS5a2HIr07liTVmlZUklfEDpr419pbpLORIvO6kCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x4VMLG5Md4g+Q5Fk0ArFBU4nNsXBwSqWE9p6F++iuIA=;
	b=H8GtTg3QiYVK82PPnfDlTxlVHXQ+tbF8aOwrEV7gyNVbFtJsnJGV5MVw83llCJmT5rgC
	 z9/7+s6xZweKQKnomRIuli4p+BEJibuzmGMGEaV3KcAqs8ULpCO0HwdJUIY0LJNQYrhCR
	 4F2D3R7wTq4RphDgbOQEZo+4lkIM8sm0Es3y7OLh3oCBwVQmT3Vt0wmKrLdQZ+3w5RUQO
	 VV9WXxLDYpYplbvbU0WOxAwfgM1Mah7Bv6A04w0eNTeGHR+4tY9Tcgql9/qgFRtZRuh8+
	 +K70jJiEoQyK6XFW7LvCgEz4GojTmocDvhFS4UO27LSggXX6aqcaOC6yl7jPuXpMoQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KUOt8PbF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C3E606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C3E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KUOt8PbF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso868387f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797386348; x=1797991148; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4VMLG5Md4g+Q5Fk0ArFBU4nNsXBwSqWE9p6F++iuIA=;
        b=KUOt8PbFbtp2bL8aRY4bitFDCsAwb9CbF9en05Ri9PWFWVaarQSwvEaT85TpeJo31w
         Nt1Oo5jFM8xdZFsKv/Y10zh/wxRVhhats0tFfhPJynuApdwiDf3uO0bHVZkXIHOJTKjD
         Wc4Wv2IueKPcuvDKQqV5YzDLk7rrzhPp7Dob8S7r7N7mLbw7pPZdj4jgeRKa0NLoM6Yx
         8y+KB//HA9xGC3f433059HaeEIAwCdBcOK0+5CoP+s6HrM9gN/xuWPgJdmjGC01oWJMm
         ZvHyBeSz8YLDxTEY60iJAsdbkT4eknrBrbem6fxBMHGkbpPw7PI1L7g3pVcogRx5VWIL
         rvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386348; x=1797991148;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4VMLG5Md4g+Q5Fk0ArFBU4nNsXBwSqWE9p6F++iuIA=;
        b=i+pOvy9CjqrnTCofqpNNt/LiWFUd3Mn7x85JX8fdBpLaF3kkeo/gQ8LWnXbi0Qj9O7
         KgSIOBXpMiC9l6+uzEMS3Yb9hSHXUNX87Xv+QxvrxDfWIiE5e6FnE+UFd0ct7nCJ5M1D
         ibGDx34ktxQRIhsVFEY2oaVYSCyHIyDXzP6zJpL/Q6PmxsSWx7bbnG3AyU7nTmcbvV7R
         v0CXHApXBwsa+MF7hqkfFcYUPWgV8aL7SZKMIfHwbDCqarDq1EHpipRS/+R3x76IEGhL
         1wIw7qFQjcms4jJiOqBgdr8rmT26BHVwHwsFrRlz09pfEAuL0g5rSmunAsSikkcT/tdC
         lRJA==
X-Forwarded-Encrypted: i=1; AL+hErE4cAK0Q7H7j1yPYP0d9ccvkSJ0vyF+2HKd31nl97sLX16PpcAkuFPJq7syGuV8lqlYym1NaAD3rDZFuPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZtvVcFwR+Hfwi2UBZ8K6+3M78eDABsMTJD0TsNH9ROM7lg38h
	bSD9wSR2TD1mB+iweavQB7wzPqfUL0tV/vL49NcMVBHXpviME3W1pgNNUTmw3A3foow=
X-Gm-Gg: AZFdTZdDbqXmYFMnk/Ewso0wRiNaIXqWjyTnBc0zBsJDZbIIUb6mETSQhsUq79pmv9A
	BWu1Bz87mFT8qFrZkjcTjZM2oW6eDcVfo8co2B+JOtgkk/uBD77tSf0ssuat2bDI8vXMOiS+wph
	b1P7YtTmq8qPfvw3qovQZKNojq/QXFiSE4VlsotIHM1gzLOHaulgGm6ukUOyhbEdaWvKWBSmRZ2
	g+02vlIasBxDSpO1GnuJf+bq0kLOQgciZeIYWM07gF9IX9FXZl9xZNtEKdWvgfGtQwxEEP/spbj
	ZWSQG0qPAWf6jB+7zY8qpyjOpYSrZXX0/kzmt5U1N+mVephFeFJPQfr+Syw0rfZa7SOVhvv/rOI
	s0dTDnYHoumWuGdmXkhJRVtAeCR3ZZsku3+E+UTNyAR26cSrk8LLOnD4KcaxTzbLjnHLgmglbuW
	WwzkcVmj8lQ9aijf+AtatYr9y6RTy84WFWPkRy/wYegMKE3TnmMscfgfc3im7FxQOYSqiWLZ8e2
	t+aMmNyS33bnJAoNTV2Kz1r3pwxKnkab3oakrXc9TCMOYR/eoOTmeVymbiqTtxtSsbeX+DT9BGW
	6UFRKP3wsYv4zSMF4SP847sJlfNWAD4yjtSKTGZqGKLJzxkONs4LLlVFjcYUStnHxbGw2n4M53L
	Cs8u6uh3VQoxUCZgbT2paEgf79g==
X-Received: by 2002:a5d:5958:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ea5ccbee1amr1158735f8f.55.1797386347560;
        Tue, 15 Dec 2026 17:59:07 -0800 (PST)
Received: from aerith (host86-135-109-125.range86-135.btcentralplus.com. [86.135.109.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm2085490f8f.49.2026.12.15.17.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:59:07 -0800 (PST)
Date: Wed, 16 Dec 2026 01:59:04 +0000
From: Qais Yousef <qyousef@layalina.io>
To: Li kunyu <likunyu@open-hieco.net>
Cc: Ingo Molnar <mingo@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Christian Loehle <christian.loehle@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org, 
	Kayra Cizmeci <kayracizmeci@gmail.com>
Subject: Re: [PATCH v11 1/3] sched/uclamp: Use wrappers instead of open
 coding UCLAMP_FLAG_IDLE
Message-ID: <ayHwV2UFWQWGsalP@aerith>
References: <20261213084820.388080-1-qyousef@layalina.io>
 <20261213084820.388080-2-qyousef@layalina.io>
 <6ff464a2-e7b7-4e2c-8063-ab893c59969c@open-hieco.net>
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
In-Reply-To: <6ff464a2-e7b7-4e2c-8063-ab893c59969c@open-hieco.net>

On 12/14/26 13:34, Li kunyu wrote:
> Hi Qais,
> 
> On 12/13/2026 4:48 PM, Qais Yousef wrote:
> > We already have uclamp_rq_is_idle(), but it wasn't used everywhere.
> > Replace open coding with the function and add new wrapper to set and
> > clear the flag which enhances readability.
> > 
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> > Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> > Signed-off-by: Qais Yousef <qyousef@layalina.io>
> > ---
> >  kernel/sched/core.c  | 14 +++++++-------
> >  kernel/sched/sched.h | 10 ++++++++++
> >  2 files changed, 17 insertions(+), 7 deletions(-)
> > 
> > diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> > index 4d6353082339c..0c4a04f62e7be 100644
> > --- a/kernel/sched/core.c
> > +++ b/kernel/sched/core.c
> > @@ -1654,7 +1654,7 @@ uclamp_idle_value(struct rq *rq, enum uclamp_id clamp_id,
> >  	 * max-clamp.
> >  	 */
> >  	if (clamp_id == UCLAMP_MAX) {
> > -		rq->uclamp_flags |= UCLAMP_FLAG_IDLE;
> > +		uclamp_rq_set_idle(rq);
> >  		return clamp_value;
> >  	}
> >  
> > @@ -1665,7 +1665,7 @@ static inline void uclamp_idle_reset(struct rq *rq, enum uclamp_id clamp_id,
> >  				     unsigned int clamp_value)
> >  {
> >  	/* Reset max-clamp retention only on idle exit */
> > -	if (!(rq->uclamp_flags & UCLAMP_FLAG_IDLE))
> > +	if (!uclamp_rq_is_idle(rq))
> >  		return;
> >  
> >  	uclamp_rq_set(rq, clamp_id, clamp_value);
> > @@ -1918,8 +1918,8 @@ static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags
> >  		uclamp_rq_inc_id(rq, p, clamp_id);
> >  
> >  	/* Reset clamp idle holding when there is one RUNNABLE task */
> > -	if (rq->uclamp_flags & UCLAMP_FLAG_IDLE)
> > -		rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
> > +	if (uclamp_rq_is_idle(rq))
> > +		uclamp_rq_clear_idle(rq);
> >  }
> >  
> >  static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p)
> > @@ -1958,8 +1958,8 @@ static inline void uclamp_rq_reinc_id(struct rq *rq, struct task_struct *p,
> >  	 * Make sure to clear the idle flag if we've transiently reached 0
> >  	 * active tasks on rq.
> >  	 */
> > -	if (clamp_id == UCLAMP_MAX && (rq->uclamp_flags & UCLAMP_FLAG_IDLE))
> > -		rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
> > +	if (clamp_id == UCLAMP_MAX && uclamp_rq_is_idle(rq))
> > +		uclamp_rq_clear_idle(rq);
> >  }
> >  
> >  static inline void
> > @@ -2150,7 +2150,7 @@ static void __init init_uclamp_rq(struct rq *rq)
> >  		};
> >  	}
> >  
> > -	rq->uclamp_flags = UCLAMP_FLAG_IDLE;
> > +	uclamp_rq_set_idle(rq);
> >  }
> 
> I tested this patch on a Hygon 7447v CPU (Model 7, 384 logical cores), and
> everything worked as expected.
> 
> Tested-by: Li kunyu <likunyu@open-hieco.net>

Thanks for testing.
