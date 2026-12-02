Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190465;
	b=TDlrFdWxMlChgKObZHG3kil7mqQ+0QYTV4Uv2aF7CFUi/qyaXdnjzCSesb77wg7JoaiU
	 4XX/L3xNU0MByfST6Mtz84HsO0j4vsEQg3SaSXASrvHlvNt+KR7ROGoapMgfa0yj9slxJ
	 N8uFwWVu7z/x3zMHMeIGsD+s+cs2rS2AUl/oC4hzdVHCVSox2twU5Ohin+47UeCfY1Pwe
	 PdVd3Rr8PYZRuQCmOv3YFAdQemURv1Ii06j4s2NDK0kIGZZrHgGbqjgjNScdv1dZpubiY
	 HGVr6xmjc9dDp+kvIRLn+X+1KboOLjDD16Az0jWjiapRRHJV1x7TUoRjBg3/p+c4AIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RPmh+9y0dRrwGFvFkR7YHZ25DRoDhOWsuleOlrX/f9M=;
	b=DgMHwDu7hn4c+SXeLqxSKGAgnTOsEjLHotyE+CrhaJym2Xx4Z34j+0UoHMHSS+gRGDxI
	 qIwgQlvGadLBL/89zZbX/ScBRol24CeWtD8PBkgaxvK/7+Z/+pq6S3zCNaw7goDDcmlvC
	 bsGb0RgD946sEa9u7/uNdaTZOzryzgkkcq+W7ikYq305ryQz8KyJc1Bw4LKrBpdlZta4+
	 GfpBu8PoFS547/5G/hEbGas905Y1Vo6cR3q0vkKMkcgGVBnh7MsHtuW1Z8DQY3E6pIyG2
	 OBKoN9hHD2pS5wRZ9NmpJUdibtXVJvTOlmNDafQTBmIVmQ/29xCquVcYQXK03Hs80OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sau++h3u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9B2606A683
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9B2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sau++h3u
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so83655325e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:47:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796190462; cv=none;
        d=google.com; s=arc-20260327;
        b=VeQnVmR66DJ9Cg5tpd/gVFFr1AjyjiNsoJaZAM4KhVzlbsdA5/StZmfdYbI9NmyjUK
         AfZBRECa4os22yrStrkzpo3tPllWMACSTpen0u7cj4sAbAEjj5+cra0Ye4JYWW9av6qu
         5sz+RKH5f5GnyhLOQkyOwydmRJY62WtWXRtnsznEzCd8vQfXX7A3fYxJ0cfhYFprn0DI
         rqAIzeTWyG4zpxOgdw+71kkjru5Xcea9Svt35V4GHSOVHxNGtJPUZLiQZEJJ6IKwzJiN
         FnihKgC2EOnGrJ3r1XmEQyK7NxhmIdOQmzHSmLcqwFCzwGsmYqqYL4UOjCpW5JyDrHBV
         e5Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RPmh+9y0dRrwGFvFkR7YHZ25DRoDhOWsuleOlrX/f9M=;
        fh=su9B5sgPyGWm2ZTH5zLYkpNhuVIIZJp+ZIYHQq7TqmQ=;
        b=cvo7QOniwXNT0obZ2OBZV/Z5x4wAaFtQuSlIHIR/HlKkePP/5x6MY8rCl0uAZk338U
         7CS1D0NH2mG7Ub/U7iC4Vrvuoj4Oxoj9rHObqgp+Nd4MOzMN/riuIGpTLgREW9I2tZIO
         CNSu5eGS7cFLHT4qXjB9HHtSoJEi7fnHJz4J6dBD9i6anBtrJIokYfXkF2cTdtS9GcxY
         xFbPzHKeDf/b4nGjR8+y8FxUjdZ29wGV8jsWqeYm10qbSxIMh+SgqlfZIaQczfRoO0C5
         vBj/er8hK+ZWeqgcxm6I0hOqgITYEjaqeeIM0BvghRsBfG/evzsZMjCCexDwqRK91/EQ
         gCtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796190462; x=1796795262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RPmh+9y0dRrwGFvFkR7YHZ25DRoDhOWsuleOlrX/f9M=;
        b=Sau++h3uM7oau8jrcP4yFdZAjvXeTrCp+B4ymP+poGYyoPsNDh3zKnT5Opqk1nAc25
         5fgqpIFJXLk4BkHfDWtZyi72Ven61GYCc14r4frYVdAwfwV927zqxII8b3ckGi6aEIxo
         L1LTe24pBIRa2AbIAXdpnn1y+W+NrQlGjj5M6i4vEcB1hKOWpOUNZrUl2z0tjwggdgIp
         Mlpp/O7Wve7z1oydZqU+X8R5Zyba/iypXCG1/TIDofLC743JuiADiBclxq3fcWT/jcic
         ATZyyJR/4/TwyN4cEaSaG0uOlvQxBHAhglUTlNEiDGGaPSAFesMwX2FZdJfj8sXPtzGK
         xjiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190462; x=1796795262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RPmh+9y0dRrwGFvFkR7YHZ25DRoDhOWsuleOlrX/f9M=;
        b=yGz9BXigqWvk1DMw1nOIrju6beSxpyz0l0zkL3451OhG07X6RsB1Vy8v/y3jJa1QtJ
         6L22BwkY3TCUodD2hI5IRVBnsZpCVQj0CQUPtv0tSHAnIPLp50tu9V/rnXH2l332/fil
         aF2ZclJauCtabofIe5JA02hIFiReHC6+mAS8EqiWwxWw0TnII9ByvURr1Vlmf/nK5/bP
         ruHhHvHXMI4t0Di3a/TM8pAmOofRciKHPkqLHvIJ2Y90NLTTKqTNPkrUIqTjeTlsH26g
         098s76KMdhPdjv3+sTlRuMHQHPgtp+x/tvdSXvNfDqlQ+xAc7Evtn9oXYOxKx+k8QpP/
         IL5A==
X-Gm-Message-State: APuU4Z9v8YR0uqTaXu52+zIbIBD2V8QebdemN/NQc3KBkeV8MmL51CSC
	VLjx7ekAnbj1wcJQquDjHnMkM5PTN/tNHtjZT1EQL+Xa6HQGoUFNnWKCrm2nq8jB+gc0dneD6vj
	RjYn+qoPpgs2bf/IC9yTAyDPJfaBhISNZvvGMgpk=
X-Gm-Gg: AZFdTZeaFNvf32axM20I7X/3pFzqKrKNOP7wrFO6IHIxYSrQkGKvMw2m4jG5R9Ooiwv
	YpJDFMVin1+E8SnlUv/A42FuVaAx8rnsxQm2y/C4HeQLJGRvDzVzI+JK68j7YTJdCZ4BzkmAaXD
	aFDyz2RA6y9B9CbMS+QOu8du8i6HufRKG4KUoJf2yM7222KW1ioe67f0wt8kT7zLfRqk3uAdcNW
	j6Ncv8cc4Y4Xk+3sW4JwITlAEBGcdpYNKZgTIa/Ak2yBdeAaAlu6NxQeBVDNpUl//SRyUUIH3ng
	0wCDsKnI1X/mCCdoYJJAEp9OfxN5b36WNn0ZQ9Nd8Qd/MDn/l8a6Wc3bfg9fmxFNNbewtWVG4sp
	XBoblv0vDgAm4ZshEd/jqTfZDUbJAtGaBZkJ+KAldVKC0gcd6PrF9I9oTqVWKW+xS4hP5sLV7Ix
	gznKgS9J3CXKBVg8ESbBvBFAumGpamsK2tFIVhqIW4UZ9IFGttjjxQY9OW8KpHkcM7YLPEDqizh
	Q+Oug9dT1ySMnr3WaeoWLxAnM08doBF9XfF0ay8ahX3QZTnbu/g
X-Received: by 2002:a05:600c:19d0:b0:4bb:ac6c:de67 with SMTP id
 5b1f17b1804b1-4bbac6ce1aemr387531355e9.14.1796190461981; Tue, 01 Dec 2026
 21:47:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-4-jstultz@google.com>
 <03af50f0-fa65-4abb-8053-79b65318ebd8@amd.com>
In-Reply-To: <03af50f0-fa65-4abb-8053-79b65318ebd8@amd.com>
From: John Stultz <jstultz@google.com>
Date: Tue, 1 Dec 2026 21:47:29 -0800
X-Gm-Features: Aa3M54pa7YB7gOyjAVrRlk2ubodxaMXvRcJk8yNaNuiCdKpzuKZWSz85poWsKMc
Message-ID: <CANDhNCpy2ExnzFyMEN-KGx5+RqneDB3=w9Epj0UT-F49foMPHg@mail.gmail.com>
Subject: Re: [PATCH v34 03/14] sched/proxy: Reschedule when a blocked task is
 woken under a proxy
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:00=E2=80=AFPM K Prateek Nayak <kprateek.nayak@amd.=
com> wrote:
> On 12/2/2026 9:22 AM, John Stultz wrote:
> > diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> > index 181d0e70c88d4..9ba25925c928a 100644
> > --- a/kernel/sched/core.c
> > +++ b/kernel/sched/core.c
> > @@ -3981,6 +3981,14 @@ static int ttwu_runnable(struct task_struct *p, =
int wake_flags)
> >       if (p->is_blocked) {
> >               if (p->se.sched_delayed)
> >                       enqueue_task(rq, p, ENQUEUE_NOCLOCK | ENQUEUE_DEL=
AYED);
> > +             /*
> > +              * If we're waking a blocked task and we are
> > +              * currently proxying, force a resched in case
> > +              * the woken task p is in the current donor chain
> > +              */
> > +             if (rq->donor !=3D rq->curr)
> > +                     resched_curr(rq);
> > +
>
> Principally, I don't have problem with this approach but being able
> to keep all the proxy related handling contained in
> proxy_needs_return() below would be nice :-)

Yeah. Hrmm.. I had the same suggestion to Mathieu when he sent the
patch, and I'm not sure why I didn't do it myself here. I feel like
there was some reconsideration I had but I think I may have just been
doing too many things at once at the time.

I'll go ahead and push it down now and if I recall or re-learn a
reason it shouldn't be there I'll be sure to write it down. :P

thanks
-john
