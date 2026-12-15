Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343542;
	b=qzi+RK5aa2rGECSPbNeBU67wX+5VN2JCVOmGa/P0itpPJJut4P2SairlxWxX3yOMMVNm
	 Bu+Gw/MKw5lFKQIXApEEToZF5c8LVmQl43SKmgYi96iC9TsWkldhJcYIhBNjYS9D3I3nB
	 SMS/z173JTeHIwBatYCpGRbaZjjMVb67/trNd3gA8mzy0qKQZ5L8TCghDAx+6Omc3rX7U
	 AKN6HzEnaBxvBlne1QnhBAuxoeJEZ4hH2nFQsorp1HQBINUiaTiIJBR0PvldqxugDZjdM
	 H2Q2HBJU/51M9ZlPaiILLW4MJMckKwYqTIwt1lo7kmNWuledPwZqSXE2uYIMhtroqMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
	b=czSCbRuwvzFLBabuoEET5EPWv6MiYh7+yDsG+7Pv1T4lvSBesyoxER4fyMO95pJgDRuP
	 FmRRdIQY9QJ2sRDDlTjY/ln5vTcIboYvr9zY+oQpB7u58WIXcBt/+m97isC2G6AocuM7N
	 cyzlGdVAcR3QDpW+cXMtz0riiv7GICUVABseR7RwMUnSJMHUmrm5bdZJXjlYCgQlf/LT9
	 jNcaAdJnXsPJNDOjsRXnJ8jSWsTHHM364xatGmgtjAWzggHNAMr4Qq1zg6D3nR/I+5QPd
	 yp/guA7gvafQnIc7wPnandpvOxjQAllDPuAaOmd1VRIBdPvoH0VPW7SKm9krF5zwlvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="JGDhiL/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDCC606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDCC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGDhiL/e
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so949255a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:05:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343541; cv=none;
        d=google.com; s=arc-20260327;
        b=fbL9T307lUo/K3oTkRrS/3NbbDd/7TSB1CkMIoo2mfNuuPuUyrrcddH57pvi8q8D1t
         8PMRCVlbFdHOwm0vcdTW521p/r1oKOntCF6LPgrHuv3YUEi6BAWpt6jN5ROp/fRkbs14
         Y3ZQopvMwCno/y887UFsKFuyt3BCt4FjaxR69OLKrakLSbMBwkTFFHDsknvpLRUm49YZ
         vrYyjlw0KqGrhHkNKpvTIHy3fP12exqSzcwGvPTG0Z5YlFwqjk8NfDgAyoc1EW95zgAr
         Aq4Q+CK+Nk7eOI5stFi3SJ/i1MiVyf5o0MQfZ0n8qjtkN3oRqekpryECl+ePQKIKfXbc
         srwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        fh=sBXEuc9UJcTx/oLerjrc/0Q7Mjz+vQIgznPTh1u5aZg=;
        b=pwBEN4HRntiYcp6Ho8ucM5l6x5p35Ng6JXp4vO4GbXNdodGUiuqKJIh01ozNZVGZ5s
         u7F4j/VATXJ4MicgPF+ElMcUCkzObXMb2naB9NTJjlh1QLv8R1VI8Ltb1V4OU6GPlxun
         KPDQOzLsSKfz+tmGNlqN3RNIt9iG6EiXNdBRA0dI9afTCCdO40rMukmOxGirjMpCyPbU
         t46nAlPJxl5787T59EWAfK68966qrSL3LHOGjAM1Q0b/4eHZHBIo9cjG+2VOA5nGTX7D
         A1+5dp+JK/Emi7DuR7yfUGTiKj7bjQYltSx3S1jLZ7h7V9Svfzlm00hqbddRyCl5cZN6
         MaRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797343541; x=1797948341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        b=JGDhiL/ewVf34lw90TjwUB5Uxg+aF0/dzXwz420VhskmYL32mx7cL7BkpjYYOyT/7I
         0W9A2euzGl35tDj0VajgWgYFREFg39uTWw4FWvI4nInrh5WKEqvmePiDLEwWkXWtuZek
         ZT3VTEEOzTXX9Ueu5L07cFO99UGif1ruEOt/Q5Q2nF4emT1kOyUGwj6Y08EUUlcroDr/
         aNAciOPkv3qAm4g25KZPWhPJ2JHn15VN8qMesN2TMbmdEHVwU7EInbbUbtN9fWF+rmHb
         0hYDVYVQCnswThU1iB2q+PsxXzRk75YNKf0fqbieKPcEiNVPSYiGr5AeI/wGB8eTWMcX
         XP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343541; x=1797948341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        b=dfG81gABbdGn+ZaM1pzGs+7UjHzWHKsEWl25SAFHXybYjeeZNCcpK/1oY5H1n0e5d2
         lT46AWxmbxKye+4msF7mMh3qQ+Xsp635KgCqJy5bbdvXXiL/to9/k8VAowO+B1jitOmv
         F6kx4EkdrGbMpxRfJScVnshsnEDh4nYivzZ+ctB3cFbXwiSyivwxPLKn4f2nLHajGjoT
         rPYtDpFFZVGLrO0uz/+neAc54GuEowTgbhXmTpMfmN1BZdUO7vRmNdPwUgfQYGtbGvUo
         n8c471SXNox8+a+oKSgWuDgfDWymcwU/JXAIMmAcZxdgGcq2CvKOsZqA7nbi83XXrnDG
         3rnA==
X-Forwarded-Encrypted: i=1; AL+hErGylOzjdfFO10NEWqSQgkQWMFFMLmvllBIchM0/GFvSmwMGT1g+yefHmsCfDq0GkBXWTnx9Mc4QL7E5Njo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGTr3swfXNcwxC69qU+D73tIJEPQPGLe6nkJ1v0t6joOOQewer
	sycCNH89K34q1A9OXlIWbOgWdKhATHgEyrerc0rj6YLIyb+Fax4G53vxqL2lF8GSb9+rYvCWzah
	rp53aNMYFtjHOZzCnxFRsIlesm82xJPAnUSJYdDiZzg==
X-Gm-Gg: AZFdTZf6uBJmraniMmtiicjOUDVUxkFoENWPJyaNgZJrO1V+k5LJcSVGR50QU96HkX6
	U7FyiHMbRogTf2y3aJKa4duFHJ8yJGuOs0UkW68FTrOG0R6xuRbsDk4jd7wX/ySBA+7rubPKZWr
	TfAhdvFYcz6jc/YHdakEZA02ckXATiI5JavK3VZsgCHTg5yRJCYJbXFlgeJ9jOOGnAhL2Vw5EZT
	O2T+Y+qdMHExjhDJ+762I1Btr4HFaUE3xyGjo1XmBCLuqUWGreb9xyc5Zz28McLUtg0k6d/iwlp
	KnH+Re5q9k2f0/b9VVobdvFG2F8CARChywQnG1+owIJgP2EM5UA7bY/uoUa2HMT12xYJ75Wq7qP
	E1AGxZywazlt/1z7Q8iUJf9ZtRJSp/5CZ3D/DZFwGFo5OYiXMIbVUQdCKMPsm3VLf+yCLj6Z2rt
	UPRpWCXjRf+6Llaw==
X-Received: by 2002:a05:6402:1f88:b0:6c7:2194:ce60 with SMTP id
 4fb4d7f45d1cf-6c721a41141mr3134274a12.45.1797343540057; Tue, 15 Dec 2026
 06:05:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-17-vincent.guittot@linaro.org> <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
 <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com> <20261215135657.GC2160990@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215135657.GC2160990@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 15:05:27 +0100
X-Gm-Features: Aa3M54o_I0i5uLHRl3Z0VNXWUHVUSv3ZRwCqjd0_Fe6mdMLNtwg5xDg5t-q4FHc
Message-ID: <CAKfTPtAMO629GOrWFRoSKoBh41-qW6Bmh3nXaVo=B1Z5Q2Kmpw@mail.gmail.com>
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 14:57, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Dec 15, 2026 at 02:30:49PM +0100, Vincent Guittot wrote:
> > On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead.org> wrote:
> > >
> > > On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> > > > When a task is put back in the runnable list, we check if we should try to
> > > > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > > > the task is preempted by another fair task.
> > > >
> > > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > > ---
> > > >  kernel/sched/fair.c | 17 +++++++++++++++++
> > > >  1 file changed, 17 insertions(+)
> > > >
> > > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > > index 9599645b8cb5..1272226c7c3e 100644
> > > > --- a/kernel/sched/fair.c
> > > > +++ b/kernel/sched/fair.c
> > > > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
> > > >       return false;
> > > >  }
> > > >
> > > > +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> > > > +{
> > > > +     int cpu = cpu_of(rq);
> > > > +
> > > > +     if (!sched_asym_cpucap_active())
> > > > +             return false;
> > > > +
> > > > +     if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> > > > +         !task_fits_cpu(p, cpu))
> > > > +             return true;
> > > > +
> > > > +     return false;
> > > > +}
> > >
> > > Ah, this is misfit stuff. But doesn't this wholly duplicate the the
> > > existing misfit thing?
> >
> > It's faster than the current misfit because it doesn't need to wait
> > for a periodic load balance and it prevents cpu from being set to
> > overutilized. We might even consider that the one in periodic load
> > balance would be not needed anymore but we are not yet there
>
> The only 'problem' is that we're building a new CONFIG_HZ dependency
> again. Because now people who run HZ=1000 will get more frequent
> balancing over those that run HZ=100 and we're back at that game.
>
> That is, I thought we wanted to remove things from the tick. We spoke
> about moving load-balance softirq trigger into a (hr)timer as well.

Qais raised this while we were discussing moving arm64 to HZ=1000 by default.
