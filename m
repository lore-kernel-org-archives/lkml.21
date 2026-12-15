Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341771;
	b=UWYpe2bBMHw+1o4+k7/Gn2gSoZ8KxhnwW3+nEvVdI611U8hEJ6PlVIhIlrXrcUQvAwcn
	 mMwmWuGDMROxxxbSY+AH7DxqiqSS04luH7yR+jsJOqYL/97UrtQ+J3IoqXLLrk9YdSgMc
	 C5Rata78p+Opr3doLW0UBpz3HTKlRgGlEf4nrqt/WQjoM3tBNQjPvxgqZ+0qusSUL94Om
	 xiN3WH1Q9/YKNSkoKunAYXcbhemRQdT+HBSL1zg8k++W7/FaagMKQNNYLo5ZG4EuE0MfA
	 S52zCDeSyP1+awl3JxuPal+1rAM+7niAwz+enReMpwkQ7xwneES0lapuhNKiyBwZmqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
	b=Gl3onTPpdXHQnFvdP6XnfhzjsIGXiXyKDOX7vCeza5e9YwgnYuvW6jIkp/izSETxwutW
	 Ny9DgIInpQqFEurST9kve5JE64qSzR+qEASGxIUSWFz7oareEPp7hbhP1Djoq1Pui98il
	 pE852UjW3lF+5fpAvtX/K4gnSoKFa6tYUcgpuYvFbBm8kRu4uowKNwzGHS7b44shoNGJU
	 VIoS0O/RBiJwCj2O9du5g/dTnaipJEc9e35T5UNQkZwKWsNaS8Gef/G4RZPDSTeN9ROTw
	 e9Plgs1s0qIUHWf0HLYT+/5BzEX6+lClkuxFvfMzTJZLnUYQ2d5aHvs92tstez+21Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tBxGxcXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E19D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E19D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tBxGxcXv
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1936589a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341769; cv=none;
        d=google.com; s=arc-20260327;
        b=UFFMr5uv9tp6nJXQnqdYiw1bqUNYw3/IwmROEg+3+DD+YU7kGmKoC8rr7Q/cbyLXzN
         pzksWz+QByOpvZaZCP6zZ1d8FhxvrEXZlDcCtnUA7FchETHzni1OxtzTVyAVPedxwEcr
         EZaeg2AkaRFwad1NU36cHKCm9qjtsPFRe6Dj0rLMgt2XXfvDNus04xIsNlKJMEdRwdJE
         KRagoswkgTRBv+uidENheYP4I3YQKzQAx4b8m7PD/Fvi/vSzEloHjDblYzP311Jzi1hq
         9s8L/IP+JQkQZNhyCc3uCDFuvcSADChQ/bP//QEloxFX5KBOU1DRRONT3IcKGhKCOPwp
         WAAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        fh=F3clouhhUq5fC8nOj0maZJ0yPma1Z5o7KjQNn3TRy+4=;
        b=ZX92VvusTqWseamXJ7KFXjWPTugh/E7dDUBdf2WX22hR1M0x76PROqybWnDeZUV/6L
         fdl25X8S2VwUDwtvDbrhvHo0KoA8rRVYeFyltmWny2l8RYsOolp3RQ9fda74RX2N6BQ2
         Zmf1oR3mX8qggYb5iT3FDXveFTcH9fIwNpAxw8YHeiIpI91CYomw/NTyE9bbdYoRmpTa
         NTcU+iF0uu2JeH59EG/KbCpH4HFyUrk+eKeibIJJPZJ4Aj7eIPnG1UueOsr6RR2uqPvQ
         WK+AWQf+Cg8LtlCGcY+jUFk+BFhCDADaH6pbvrSjWUDP2gU0SYyjyAaL+tKViHHVgXdR
         aeaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341769; x=1797946569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        b=tBxGxcXvRFplS1wxS6DwSVahQ7iDOihq+q5hp7beENNfX0QNF2IpwWXR0sRWOzjw5a
         nohvnFVmrrdriIwclV7frLm5ezNMwYg/79BzELfpEzIOLO8dq3loZGPxM08Mvn7Hngd3
         ZwWihiFl5+IKlKIg7JcHBbIgczIAlWTyOx3mvlehdrRghHNbi+pQg0h4gklypRoqkNd2
         Uls8ekAEjoR0wyF8Xrso9UuW7NFPLWpCM0+MguilKlq8aNDwYDlua79Gu7jCHw2nR/3Z
         FBZcwNJNHupLXTx+1dwE/BpwL7FZx4ppM5QpGZbbd7GkuASEEWYonmXlhwU63cokMrn0
         tjSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341769; x=1797946569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        b=vsmP2eQ3HbQV0RinFksH4aH7tNFJPWahr3y13JwqgokLSCCeiRU4iwE55wNX8AmQ2a
         9Nc9LpOlH5FF83LguamFpa0laebF2df+sVOLtYlSzBHH7+JVtpDSWsxhIrprVWfqWPDk
         5lRyU/uYPfFLXaunlZloSMhRGghEuW6RIK49hBcall9+EIq4/9LcXQ+umE99UjNwQ9ZS
         anL4IgPseHYF1g2OahE1bIyeqKBVuqi2naFwxkl+SEc0oN9ljgBL/oClWLpWdBNZCbk3
         DILGzQSTN3FPlcstBf8qYyY451X0jyrMykFnnAzkuXUYQ/7lnHjM6KrzxDiWZVo7rc0P
         XvJA==
X-Forwarded-Encrypted: i=1; AL+hErECaWNrRb7ljuH9gWhNTBDaGf4IHolIRyUqGTrK8fo9nEDW6nRfWDtYTC+4Qh7S1eLyTwiI0CO1LwmuD6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeo0tMVx7dXNG7aYQ2w0gnolQHrtIzusb0/IcSZP3nJtze1b9i
	9StWq+Ikeb6D8dG5RN61CNxp5qKXLLaw9nMmBeMd8twkZHn8vOUKmhvvT2u0GL4zgrcHxCh43IZ
	idQ5cmZ/KR37dDZeBBydX8eFFpsSiYLZroQeg198PMg==
X-Gm-Gg: AZFdTZdO8AnsZOcko7DKu4KiFXkfMRpIblltEbYkFMPWfp+oubKovMXJOjhm/vwAwfL
	sxhHC5ZudhwTYJai41LAnEhSvvYCiS9PKf6VhwVu2nenNhFX3fGpuNJB73qrIW9aeXwlqu801CS
	ftaRODU4dYbVXQ1+Jq8Huwd3WdwAtqQ/exm8031NmwnQ35s2G1JlkpLNa1UHqG6arVrlCjrVJlV
	oePSMshpTzljR3G4NVeleUIzljvyXm2zDl/1hvV2+fP6rhxsbWBg9+3t1i0RhnM+QvNSvVc0bi/
	WPeymjiHQEjJ8VbUpRTdY/BHec5Do+ERGmRrtur9Ol7EU+02puw5sP5M++/TZdYpwfLO9GUscpU
	swQY/bEE/MnVoUK44Ii1nsf85PWBSkA5uCSg1fZbFj2xYrryPLxbRWxe9opy3QJ8IaGGVIJ/WeU
	3R3MGeaP5xPGIyng==
X-Received: by 2002:a05:6402:249e:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6c7c9ef6ff9mr1711795a12.18.1797341769335; Tue, 15 Dec 2026
 05:36:09 -0800 (PST)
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
 <20261211141119.1442608-6-vincent.guittot@linaro.org> <ayExeq9UAtv8jdDf@scheduler.schedules>
In-Reply-To: <ayExeq9UAtv8jdDf@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:35:57 +0100
X-Gm-Features: Aa3M54pF1-5ATgT41EY8np-CJN3QqscH8kfwDAjAHjtFmZnn6VR163ZcVA33ssU
Message-ID: <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle cpu
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 13:48, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> > When several tasks wake up simultaneously on an idle CPU but their prev
> > CPUs were not idle, their final vlag will depend on the enqueue ordering
> > as the first one will lose its lag but not the next ones.
> >
> > Reset the lag during the enqueue if no fair task has already been picked
> > and set as the running task.
> >
> > As a typical example:
> > - CPU0 is idle
> > - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> >
> > Depending which task grabs the lock 1st, the behavior will be different:
> >  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> > be picked 1st.
> >  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> > TB will have 0 vlag when eevdf picks next task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> > ---
> >  kernel/sched/fair.c | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index b0bfa5d98760..be48bca84081 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -939,12 +939,21 @@ static __always_inline
> >  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> >  {
> >       struct sched_entity *se = &p->se;
> > +     struct rq *rq;
> >
> >       WARN_ON_ONCE(se->on_rq);
> >
> >       if (unlikely(se->vlag == 0))
> >               return;
> >
> > +     rq = rq_of(cfs_rq);
> > +
> > +     /* You can't claim any lag when waking on idle CPU */
> > +     if (rq->curr == rq->idle) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
>
>
> Shouldn't we do this when there is no fair task in the rq? Instead of
> looking at this? Let's say we have only an RT task TB in CPU0 and TA is
> waking up there.
>
> In that case this is false, so we don't reset TA's lag. I think we
> should, no?

This change is really useful when there are more than one task wakes
up and is queued simultaneously. So for the 2nd fair taks being
enqueued after 1st task wakeup and enqueue but before sched switch
happens, there is a cfs task enqueued

>
> Ugh. I'm going to lose my mind missing too many things in my reviews in a
> row :-(.
>
>
> Thanks,
>
> Kayra
