Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797879792;
	b=N299bu0dFZj3y5OAcN90P5qk2XO5WLMd4S438yCgWTUep3cXceFQ8zxL1qdTfe1EvSq2
	 /KrzXPwsKUI57KKYX8FT6B38IWTIP8YOajzz/qUGDjI9y83LLrQC8jeUSqxeUwEfb7YUK
	 AKDi/KpSdDj+R9aqTe3VDteU3ecJopk4aMr9fAVp3LjEiZjX0T2OPMd35LeW4xgZj0R3D
	 PzJoSmMHgoTGPo95qK4E9aZIO/V6cvE9kf08Cjw8R2vgTqBLyE5hvIKOecRr26T/G3cT3
	 HILvIQTwGW5wJSotzHwi3pCW2xK992pks15OAWP5mN/sxzMee31pLG8c8e2wGzcu26A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
	b=rYEFopiBlfeQgysP1WZ1k5xA2zT7t6hNoK74DnPneWHMW2EYmRJj38NqFE/Wbk8V1qw1
	 pluckIdWQevfpT3ftscB1C7sdWZPQy8omsjhZQsvfrvyNE7v7zLDtKcX5x4vky4B9hf4J
	 CWNpY7orkS5SX4G9JO3YrqN5zbaVHfit1wdEc30TwEL3r5unBVTmvJ88ITIEeVHZyVzGJ
	 tHKRQ8l5AFcojyuUTs+olZYWYN6vXEQSBaLo/UNeE8RiSAPqgJ8F6OnZwyVpAzLqVvHde
	 b8m8SrfSgowLPPNYK6WfcCJXNbRZdxn8pITVK7uCI4Y4ib9ycW/RoLjGuZegGj6oWJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWgzJawa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104D7607541E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104D7607541E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWgzJawa
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f53bb01f69so612485ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:03:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797879791; cv=none;
        d=google.com; s=arc-20260327;
        b=T+Y3YUUtFMEjiDe6y+IkRJz51ONIPvs6yBpRa+KM/PMUzR+lwfmMGA77YUxmAolmDN
         coKO4sz5YqJDgmM0CXpG9eP0KlOrTccJketnGcdBWr7ZE9VCUEnu8sqEOsMlxBPH2O3I
         +n4D1ceIY6lHZ9MKXB1U+bgtQZCI2YrfqI68c/vv+ZoH1HmaZkytlY78RMIL9T0FIxsa
         rJ2j6zoywDfeLuI4ALwaaJCkfDmUiWS27z/B2C1VexO8qrn3LklIBUK3qv5Y0ZGrcGht
         1dMlR7SheyZqL59ek0ozNIQLyRorvJg8+hiRUAgeg/8yoeohD+/XS62FyvNAvtuwMeno
         ZaVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
        fh=Z7pZIvwGB1bTGm30j/BORyqOVqIkcYF34QAMIbvHpBQ=;
        b=JuWW7YXkIQROyRIPvwkBbXkrrK2uj0eJRdbrNvBz8fAJvESHpKlGuXeAwxCbJmtv3t
         yEZy1ulEaLxnm6NPMxZm7imONHWG78oylQqyOkefdT/kk/aQSfQ6TjltRlG8znVKzoxQ
         31jWt9KrS+QRvwxujn8c+1hL6XYWh5o1x8Ajui3ybg4SYL83UalPUTpryZWBv9ASiVkT
         FuIEuEVJv6hBmPlRm9eJknXpqdoXXkMHiiCBCHUM0zYMs2z/SqCMsWTpQgqamqrfwmC4
         KtOL1D3L/J1Z6s7fYx2KxijyshPb5mxRHIt4NMWFGyrIfPqqc/rMAwecdku8puyQISIr
         1nXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797879791; x=1798484591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
        b=pWgzJawam1YVT5UophhbRRacVDffpGz5apHePGMmQIoI+7ieMJkNUKfCSHlf9fcvbF
         utwwp9kIGWPf8op4cfzMnrU0Y0T2SsXxYaFvRuodN8kGysHA+3kF5n/WbRPgO48mepsQ
         6pi9XEyD/43KZP5m5d8njWGk+ZrtAsdRjTrj1BIhPj09zPweiOoCqzBN+gwuKqeI/MZe
         xMqyZcxWWNvIl7QpNykm3YdZOuA46z+HIyXY9Uvk3FSKgt6Bq8ei6QK3eED1ggOc5CNY
         +QKyqeMp88IyTn/sY8vFBiaRRmmp/+6I4H4CpkuB6+NyWCgXB5gyn/blsHq2hpkxPh3v
         kvUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879791; x=1798484591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbU9910YhHyXqDDb7D5Jza3pGPP0+4ZeKjyB/2aJLdI=;
        b=nfGU1EXwsGbHjChL8YJXKWVN2ZV8dUPG3RTycpCZ17Q0gw/4j7gJ2zu/xmti20cNb9
         VErqT+kus3K/oUcc+OSjr0XfTimIhvCOIprzghWpcJHizD3XMvxSXGNdeTnjXB/sEuxe
         szP7XXiZ1LqZzRG9fZVkS3S/4CoRibnVnJf3qG1MGStMqkupgkqarhK5ooQHjj83Dopc
         h415LY5EDM/uqeXF9wgrSCVs8/Z6QYUAFdhNM3yfYU9+WToJBjHExixi1Tmu/KmMmJWi
         PEB+ZaSksn32Q54YPf6YtBt92EKIugitN/yqPQllg9+BZ7gGnW8FREHT++naPTGDdx1q
         B0+Q==
X-Forwarded-Encrypted: i=1; AL+hErGVnoUW7IYAS3ooLpdHVGyYpeSSchOWAVHxXlv3jqKrL7PQk0DWk2gu4D0KE7I1Cf+yOFdx6qqrXu8NH1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkp5Wfh1n6aEkPemNtd1WrCJDOFtyIWlbaxcntG/LQEbEMHTcZ
	3dcV9SWMfwgbKz+r4ne8Uknpd20FXuRJj+Zt4tjR93eyP4ACZEku3ks0pI/9A4YeCE9fL80ftC1
	nisCI97bsclhVQdISBJu0QY5uN4PHZA8=
X-Gm-Gg: AZFdTZe2ivDL3qVY93rh6HYLc1oSxviF7OSujx2rA06bTS91pqZuQWQQWrVciz5aaPe
	0y2CnMsii4k8DBPkaGsv5FGsUmDQAmpPIQQtgikOosMnXoJYC84oGJwf9S6SlEXBdJe7NQZ5SGK
	dCzulzhKdSlokdwDjCRCGDBLhNNve+m4QZAp8QPw4AO5JrHUK2nu862ldO/fek1xMpEBOpT2hOv
	y46MngtGxzJc0limC52YCkC9n8YHEBqWfiaObyu40gJGgNkfgUSG5aYBTnMBSeMIwmec/Vgoun+
	CxF/COn97ioVSfQjxyBjp9uzd+JiswQHPyniF0AzFqSsWhv9GzJ5i5qF6kCvAJnCcxlPot4K5ka
	1bdTDSwWfdE+jGbQGUchXpcbEirjYaykr/QcAqf91Y9nY7XP49uJQRl2ToopM9bHUVswwwbBw53
	DAWs5LAaCzU9RcMe4=
X-Received: by 2002:a17:902:e812:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f59104bdddmr75866075ad.54.1797879791121; Mon, 21 Dec 2026
 11:03:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
 <ayW51e97LOUj2bL2@pavilion.home>
In-Reply-To: <ayW51e97LOUj2bL2@pavilion.home>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Tue, 22 Dec 2026 03:03:01 +0800
X-Gm-Features: Aa3M54ofHAgtQtTtxLGnG7c3_UXLLT4etn6tWZNZ0dt3cGJkpEmlmhWcHvND6Wg
Message-ID: <CAD_b050L0MX-3P2OBOFo14nJLdptLLBVtDsk_E0A+90n1GiBHA@mail.gmail.com>
Subject: Re: [PATCH] sched/cputime: Account for softirq preemption on PREEMPT_RT
To: Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Thomas Gleixner <tglx@kernel.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frederic, Sebastian,

On Sat, Dec 19, 2026 at 6:55=E2=80=AFAM Frederic Weisbecker <frederic@kerne=
l.org> wrote:
>
> Le Wed, Dec 02, 2026 at 02:06:42AM +0800, Yiyang Chen a =C3=A9crit :
> > IRQ time accounting uses a per-CPU timestamp and assumes that a task
> > serving a softirq cannot be scheduled out. On PREEMPT_RT, softirq
> > execution is preemptible, so another task can run on the CPU without
> > an intervening irqtime update.
> >
> > If the softirq task resumes without an intervening hardirq or softirq,
> > time spent in the other task is charged to CPUTIME_SOFTIRQ. Conversely,
> > if a hardirq arrives while the other task runs, IRQ entry sees that the
> > interrupted task is not serving a softirq and advances the timestamp
> > without charging CPUTIME_SOFTIRQ, losing the prior softirq time.
> >
> > Account the elapsed softirq time on entry to __schedule(), before
> > update_rq_clock() reads the IRQ time total. Advance the timestamp
> > before local interrupts are re-enabled when resuming a task serving a
> > softirq. Do this also when the scheduler picks the same task, so that
> > time spent selecting it is excluded from softirq time.
> >
> > Fixes: 8b1c04acad08 ("softirq: Make softirq control and processing RT a=
ware")
> > Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>
> > ---
> >  include/linux/vtime.h | 17 +++++++++++++++++
> >  kernel/sched/core.c   |  3 +++
> >  2 files changed, 20 insertions(+)
> >
> > diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> > index 82825e775499..d8fe56bc9af6 100644
> > --- a/include/linux/vtime.h
> > +++ b/include/linux/vtime.h
> > @@ -176,4 +176,21 @@ static inline void account_hardirq_exit(struct tas=
k_struct *tsk)
> >       irqtime_account_irq(tsk, 0);
> >  }
> >
> > +#ifdef CONFIG_PREEMPT_RT
> > +static inline void account_softirq_sched_out(void)
> > +{
> > +     if (unlikely(in_serving_softirq()))
> > +             account_softirq_exit(current);
> > +}
>
> Right, but then irqtime_account_irq() discards that time
> if current is ksoftirqd.
>
> Does that mean softirq time is never accounted on RT?
>

It is accounted on RT. In the tick-based accounting path with IRQ
time accounting enabled, irqtime_account_process_tick() charges all
the CPU time it attributes to ksoftirqd to both CPUTIME_SOFTIRQ
and ksoftirqd's stime via account_system_index_time(), even if the
tick hits outside handle_softirqs().

What seems odd to me is that the accuracy of CPUTIME_SOFTIRQ depends
on which thread runs the softirq. If ksoftirqd wakes up, handles a
batch of softirqs and goes back to sleep between two ticks, the tick
path misses the whole batch, whereas in ktimerd or a forced IRQ
thread we measure the elapsed time directly.

> The comment states that:
>
>         /*
>          * We do not account for softirq time from ksoftirqd here.
>          * We want to continue accounting softirq time to ksoftirqd threa=
d
>          * in that case, so as not to confuse scheduler with a special ta=
sk
>          * that do not consume any time, but still wants to run.
>          */
>
> Not sure that makes sense, but assuming it does, then what about softirqs
> executing at the end of threaded hardirqs through
> irq_forced_thread_fn() -> local_bh_enable() ?
>
> And what about timerds ?

Both cases bypass the ksoftirqd exception in irqtime_account_irq()
and are affected by the preemption issue addressed by this patch.

That also raises an interesting question about whether ktimerd
should get scheduler runtime for the softirqs it handles, just
like ksoftirqd does.

>
> I think this patch fixes the problem outlined in the comment above and th=
en
> the current =3D=3D ksoftirqd condition should be removed from irqtime_acc=
ount_irq()

I was wondering if we could account for ksoftirqd's softirq time
directly in irqtime_account_irq() as well, charging it to both
CPUTIME_SOFTIRQ and the thread's stime, while avoiding double
accounting in the tick path.

I think the time ksoftirqd spends handling softirqs should continue
to count towards its sum_exec_runtime. Simply dropping the check
would exclude that time from its runtime even if ksoftirqd is never
preempted. See commit 25e2d8c1b9e3 ("sched/cputime: Fix ksoftirqd
cputime accounting regression").

>
> It's a bit of a semantic change to irqtime though, but probably for the b=
est
> given that it was broken?
>
> Sebastian, what do you think?
>
> Thanks.
>
> --
> Frederic Weisbecker
> SUSE Labs

Thanks,
Yiyang
