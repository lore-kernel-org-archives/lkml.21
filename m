Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342799;
	b=zhUhBTgIkqCrg5ds1/xhwwrmrexH3plXzKNDQ5elMw79kC52usuIEH8Ppbv04fLHen6g
	 fSnEXvgtgMFdZeu+v29droy08p7hZJpbd2QSWaSsOy2Kd1QD+lVYaPwv/xDfAN+Qcpmdn
	 BGeDCkfo3wtzXgWhBGSoG8c5YfI6OvBhIYd8dAMdT/E1nv2FjIRynjn8m5YPSuyH0axuQ
	 QpdveuvNDkyiJNjPSDLOnivDybrwjeLmxot9uexOCUIyYsc7NSxsbN4A7pHdGQcQq53kH
	 uQfY6ua3RBTCJTzJ+9w4/2HwBjpCdIBFQAYYHdvGfA9ZgnVZh1CnCVFzt0HhuLWLCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
	b=DjnQjJhLC5uR2G+LS0bFVICIoZ8Lccdhyo8KCOAtFkihf9hAmTCPe0EshQrsn6s0NWbh
	 Xm/dinAHwHMjAvF9Jy0UzXlpl2DX7POqbapQ6DubFMOa+AmWSKhqWoho4RZk8PxaSi5LM
	 7df9aPPF03T/7g9rrCfekXZ9YQKL82rjYpl18xNOhatts+jF6BEaBJOKOr0mZ797+X2Om
	 PnCkskFzaTXFcwfOhWhJW6j3vNJOUmUwdRGhkB4Y/4PvtQxmO+yyWwCtXitAQ8VrBMcHy
	 ao1n7ttTcgeUDsWphVznkKKHg/3pg3EFk1OL1QKXCMZn1n80KCFv2oF7GYIs4F1yFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KnDec/n5";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F77606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnDec/n5
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49355a50d11so42032f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342797; x=1797947597; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
        b=KnDec/n5Ln2sKVuiJMh4lm6kvSLLYx5XjalQSffmCkEzlq4SKaN+UYbb4mgQ0dlRfN
         TbuRJYD7PV0QsvaCtxh377g/2fuHiO9V0xdpNqd5mjz/STdI6kjEhsfzMZ7C6/MbYcmy
         c0ZEI81tBRGs5Tu9/9fPazxK3awrvC+Ehyqw1yfbwIzpMxNcD+cdux3ZNMi3mdlXmehb
         3fs/VWzzpIs3asIKRMGjNAnPkbrOgU+03IALLBxjHpLk9ZwEgLTxWBnBak/vUDuuSldC
         T9WI60H8NIW391tBkP3IQdKen0bPhk3w9EroALwaK9W/Uw4lWIE5T4CFbFg7fc/taEau
         x6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342797; x=1797947597;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
        b=G2a2/Remq7W13BglbGPXtvCo6x4yzcOKBQHPVGCF5XkGOK7chE6d3Q2x6VloeGJC2C
         SMT4KSOj0scLiZsd7sBKhEgKxL7erd25tTcrVh7jemLHNcHBUUwnxm67eODKIlpy9Uum
         abKEL6Ej8keNrHfDrC1HiqQuZClUaH1iSlWck/A7T4ya7kWF3jJ5Q/bdPrzWRNmP1GVI
         E80GvgI1CyEJ59W2AFg3YjJdcXGmTrmqxZWw42UPBHagTDUZvfwKV4GGtYYXX1MY/8UJ
         Y4D0MkV0HA+9qJD/s2kqrJorj5pzseZrGMFEj1ssKqxLbRjyf9pueYOJG9SkdTMccX9K
         Jh7A==
X-Forwarded-Encrypted: i=1; AL+hErGG4n4Nzu4d9P2wcV6xUF5t/9ZzKgBdosyJ9Qblnl6KRUBg8fkvWCn4DOZQWoZKMWS4j/V9VHN2pILgcaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHzdh/4ZhzPY8bJSfMjeSTDwfqBYTfJZeFhPIXzcrsgGvd9S7U
	nyCyEdxSFxNN7FCSJ2Bbpj/5KshXcRZO8a6EovutwdqavvI+yRj+h5L4
X-Gm-Gg: AZFdTZeOcP9ChbV8jrfyoOVQHlih6RK+I4g0WFzU02hqw0dzPD9WYU+/WYYjtOr2lgi
	QNzBIP9aKKo4R2gKwDjAaz1oSMXeh+OZNXqdQ+/iTIiTISKLMP06Q77uKdlEB16X3JAH6zr6v5L
	ZdTTYnmcRGwBhTBPSAnedohu8L+e4k8ZwXKqB4cd98oBO4CJ81vXA0shPsA2wkokR/YPV/kUNwE
	nSg9De257ehiP7g4+oVDoWoE+3vdoP0GFT5h+lcR+YTVz+wX81HEKcQ8IszxpLJpsdXg1xVr3yL
	1h1jVkowP1IXSuMxGm+obL77ipBp8GqaqgGAVFaQ+PihSIwhFEtLLZ1kBP7jaLYdcZuv5Pl9rZC
	nmf2pYa3+MChEeYBfx0K/y4ikSxAUAw5Rl36NesscSwH3NfP/MptCXjtiEzASqx0WxSgJg8P8PJ
	2AQCAEy1DHHbbTKPSOSotVzw4X9QPnNsJZx46naZleaukuyWGlws5qBenSsmauZTachEReoh/ex
	pv1dYN7pbKKw/8EKLYdzyGwjdRotcsykhAe4TdjCzqZfdjf/BbkhPgetkSO3bQ+rbFYT0cek5Il
	kClkv5JNXg2dD3aCa/m3AJiAPI26CTLW9goLApfzi+bKusVziKMCT8y5AlrruCvDB3FMxmH0II/
	AcQ==
X-Received: by 2002:a05:6000:40c8:b0:48d:f4e6:7b2 with SMTP id ffacd0b85a97d-4e9242b43c1mr3706110f8f.3.1797342797172;
        Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429a11sm4055628f8f.18.2026.12.15.05.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:53:16 -0800 (PST)
Date: Tue, 15 Dec 2026 16:53:13 +0300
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
Message-ID: <ayFCvPLyIojWh8wi@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-6-vincent.guittot@linaro.org>
 <ayExeq9UAtv8jdDf@scheduler.schedules>
 <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>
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
In-Reply-To: <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>

On Tue, Dec 15, 2026 at 02:35:57PM +0100, Vincent Guittot wrote:
> On Tue, 15 Dec 2026 at 13:48, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
> >
> > On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> > > When several tasks wake up simultaneously on an idle CPU but their prev
> > > CPUs were not idle, their final vlag will depend on the enqueue ordering
> > > as the first one will lose its lag but not the next ones.
> > >
> > > Reset the lag during the enqueue if no fair task has already been picked
> > > and set as the running task.
> > >
> > > As a typical example:
> > > - CPU0 is idle
> > > - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> > >
> > > Depending which task grabs the lock 1st, the behavior will be different:
> > >  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> > > be picked 1st.
> > >  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> > > TB will have 0 vlag when eevdf picks next task.
> > >
> > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> > > ---
> > >  kernel/sched/fair.c | 9 +++++++++
> > >  1 file changed, 9 insertions(+)
> > >
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index b0bfa5d98760..be48bca84081 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -939,12 +939,21 @@ static __always_inline
> > >  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > >  {
> > >       struct sched_entity *se = &p->se;
> > > +     struct rq *rq;
> > >
> > >       WARN_ON_ONCE(se->on_rq);
> > >
> > >       if (unlikely(se->vlag == 0))
> > >               return;
> > >
> > > +     rq = rq_of(cfs_rq);
> > > +
> > > +     /* You can't claim any lag when waking on idle CPU */
> > > +     if (rq->curr == rq->idle) {
> > > +             se->vlag = 0;
> > > +             return;
> > > +     }
> >
> >
> > Shouldn't we do this when there is no fair task in the rq? Instead of
> > looking at this? Let's say we have only an RT task TB in CPU0 and TA is
> > waking up there.
> >
> > In that case this is false, so we don't reset TA's lag. I think we
> > should, no?
> 
> This change is really useful when there are more than one task wakes
> up and is queued simultaneously. So for the 2nd fair taks being
> enqueued after 1st task wakeup and enqueue but before sched switch
> happens, there is a cfs task enqueued
> 

I didn't mean to really look if there is no fair task in the rq. If we
really look at that your case comes back. English is annoying.

Although, in any case I still find not resetting the lag in above case
wrong.


Thanks,

Kayra
