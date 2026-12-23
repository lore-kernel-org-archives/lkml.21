Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798053377;
	b=P874PeFbSIeu4eIY7qI/XlKeKRN2Holn2hwiQyT4ogUSIdfe85feeugphKyTR0V9gI43
	 V+bfqkjZOjn4L4MmJ1lgkkmEKQOd5k337361w13KKY52KWNff2Dn3PlzpaYIz46WpLm6r
	 gkYXAucwK2QyneBVMcsLbdO2X9akoXPdrixQaUi9w56Th/eBBvmBNu7LD6QXMm/FC/8o0
	 zi0KAaGkCOtdkCSL1HGXvBKn8YbqpZwbPpmzIglKkXkgzvIKB9zXRT+omPTQhEuCYQwCr
	 uedVGshuQ4/jxd8+P7dKbZOPpObvbYLHviNL4+E2hFBmDhITTNXcvooG8WALOh22btg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
	b=4aVb9/mwg2s6OmbFCP2vQnVH6x3kJSZz7JmetEVe9np2EPfIe6K2dlfCnRUXQgCCA9xj
	 StxL9la4YJ+n/0POKBLyezbrlOaoPhZ6gvy7mlpTMlN64MLoy0uaboGF+m0M9iF76OMCX
	 KlPuA1HH4rmheqBkR+uvCu1zLqWutBF9BoAe1juuZHY2dEw/x/hDyHFonVUJsaeQP+vEt
	 T1gjRLfQWl5nyAZf1gcmxJXyalCUn7LsSYmyTkOjsXw1wtxyga2atZNBnUQIZrTTILJke
	 FYQdw4Xu4oJXKGwYozIPPXUcMjpsn2vQ8udCjcByHuVCe31H69cnJKYj+6cFRr0A/jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zfJrNo/x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24F0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfJrNo/x
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso15451025ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:16:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798053376; cv=none;
        d=google.com; s=arc-20260327;
        b=lPrMoUf5sCaMytr6EqarTlyKA/EK/mqxpS/pNEyGDpj4zlhvZQpECZ4Pfq6VYZl+L0
         w93/3B2xubKk30nLVAuM1dg0xsPLJabtxUS48hWt9bdimcwFPiL0Sgbw5BzeLpboS6B+
         Cj8UYQlDfM593q3yr0N82o2Mc7Il7N0yI67pqDoIkLMmgGy4S09OMWtQVu4llSrLRIuu
         9ljGwOcUPis7xeFYq3W4DiVt5d6/044EfXFeNU4ZdCNVfVDG/zIeCBw7kOMrrhXZIW27
         q9cRnTAjKAzFQmUe0lB39Y5faB5z/zWbR4kly8vDLO56wdXJLOaD25lQiOMj2Xy3jh5c
         bt8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
        fh=7aaPuo/bWytoS++OC8IoJj8AdmfRRL0gvG3Vrkb55NA=;
        b=mrenG8JOzz1QHX90n87TUt578AwatT7m0ZzQuQC+PX281MduoWMsQRf2njCMPg80g1
         uY0bwDABPcXswXH4e2PBan9/7KniBnEnR88i5779Djic0gfKPdktjaILh+CFHgP04AVK
         fWe36iQCTTVSryngZH3VwT69SMnqK0eIVwOGXRmID3Vt5GVwpR0aq6fzhZNe8G0CJ1Vs
         yyWWzfW1b04x5q+ztP2giMg2bkAuWC0MUINtAL1TH7SyhB+KSla1kD9VuVuTg+Xw3/qx
         9jwCjfRt1ekEhpk/YOV2N+kcKPcftjcocASkphzN7/A91Kb4PN/tqglQEXwEQ97sS44w
         ciJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798053376; x=1798658176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
        b=zfJrNo/xPmFTkY5OFl56Kv5L3C6UOyBfu/7JQl/0x2PbYwKF0h+G0iaa5wp8ep5v38
         ASuZyfTfoLaLaiB1eDPs97skyd/q6eM5nEq9bXCkl2rcchkbthwtEaVcHYkr7jdSNivu
         LQ93Z9xwzBJgT0vBd2yygLPf01Lf9r/PRH2ltn0cuUylNUyYXn4rE74Jiirs8G+EwZ+W
         Ru3lr4r0w6S1dQdSyJFyPuG74Yr1VnL7Ti1hNCpf3ZcNG9xzXTmDEWR5MMbUuDrhlnU4
         cF8I1zIC7NK1D8+UiHwlaZo3oDG+Thpw0IrwT28TYJQPKpP13EX0rs6xTnrF4RcyqM10
         1LxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053376; x=1798658176;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rP+gbDqi73YQS5wwQiHM0Ne7v12WtrwCy1+OmvEOK5U=;
        b=bgMOrHj97KtQ+i/tGfnwfu0KWBt86LttlOALBwZxHrBZdKA4cFzRS8XgT19yTDIML9
         7jhVVXlUsArfreDiKVY79sFkyux8YMvUq3EClysdEmrp+CT4djY/36UufyOSc/crShpM
         7Uv/XvLkLT8VZu6Ujf6Fkvy5XutEfAuQNRYDb9lgBCw5QfMkoZgLXVuoudjkCHo4aZ0E
         YWqmPcfJik1dEWdc7gPqVlBaYHXxpxvefRD/BXSpwtRFkZBCR+I2AQEyjXZWySJQ/sGI
         K+WyVuwx0v9x4Yvb1Ey5IJ8CkOexOYgTU2GvnVqlYkSh8ZwWb28+PNPRg8g+9WkiQi9P
         U02Q==
X-Forwarded-Encrypted: i=1; AL+hErFUaYYEmF/zY1awE28gbA83pYltKWuPY1gIcemiCxOdIWLM3wIzAW9tYRL3vNLiVTBiDYikmNkOFbclapA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw4xtpQvT+UUb3eb8Iyu2XQIAOMSRn9mw5IMjHt3jXmhHpPqx0
	FEajKD14X+PrZFE1bLPEZtY4ZRpf99DF6O/Wg0RmvKsJT0KZC8dhf9GKLjuw7STA+zxIG4anfpl
	988qg89k4ExuWjEi9yT0GYgAk5zK9ZSg=
X-Gm-Gg: AZFdTZfLk/3cSMMic82c5oksn91emikhgzV8vrKc4uRLD7Bu46fkqFFJ/XXIlJN1JRn
	4kG+AMP5PM3oO1dJB8F/EqR/5wU3lgc2Ne5N/TDNDwNIGFglf3p2cuqH23RwmF+8N6WcnB8iDoq
	bmEYViD289m/5cej8G45J8cBJixpo61n3O785XQowBn4bDhT2uWLznxqjBKTtryWpXVjy3/l76L
	SEPCyaSw81KLS5yUbreb8Kp9cqHd1WOoaOK09xZBod66YQEBdmUBJHkRGDYR3UC7bMOPVvABx03
	Sfr4t98qrujikGuudGDuRbfn4gS92q21iyxx3a9oMZeUFFfi7s98Pl8bjBqg13Kg3BlEsPFm+Ni
	ndU3ROeqdaz4PZCuGd4APzo+cmeg5zsdyCSLi/vLTOqr/jkSicbh4XUrg6VsNcC2lPYxCnRCX/r
	JzunEUfW9t10LF2ZTL37Ud5GQbMkKSCOEkp1B/jw==
X-Received: by 2002:a17:902:e54e:b0:2e8:e17d:c8c3 with SMTP id
 d9443c01a7336-2f7723891fbmr59550865ad.62.1798053375719; Wed, 23 Dec 2026
 11:16:15 -0800 (PST)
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
 <ayW51e97LOUj2bL2@pavilion.home> <20261222084104.iyJ2x4-5@linutronix.de>
In-Reply-To: <20261222084104.iyJ2x4-5@linutronix.de>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Thu, 24 Dec 2026 03:16:03 +0800
X-Gm-Features: Aa3M54p3VFg22pFHBhGDYUqK8GLh_MqTX5lkNC0HSuFGpqBJk5DUeroGDtHoWLA
Message-ID: <CAD_b053sp6XEdfbuHeJNkZ-m5NRSun4xV_58ptBrLKkuTjFBDw@mail.gmail.com>
Subject: Re: [PATCH] sched/cputime: Account for softirq preemption on PREEMPT_RT
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Frederic Weisbecker <frederic@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, 
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sebastian,

On Tue, Dec 22, 2026 at 4:41=E2=80=AFPM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
> On !PREEMPT_RT you have a task running, a hard-IRQ comes in. The task is
> on CPU but is not doing "its" work but the hard-IRQ is served instead.
> After that the softirq-IRQ comes in and the task does nothing while it
> still on CPU. By looking at the time of a task we see how much time it
> spent doing its thing and how much did it do other things such serving
> hard- or soft-IRQ.
>
> On PREEMPT_RT we don't have the same situation. Hard-IRQs are mostly
> reduced to waking the IRQ-thread. This is accounted properly.
> Soft-IRQs never run as piggy-back on a user-task. Soft-IRQs run either
> at the end of the interrupt-thread or within ksofirqd/ktimers and
> *never* within an actual user task. Soft-IRQ does not steal time from an
> actual task that was on the CPU by chance.

Thanks for your comments. I agree that softirqs are no longer
processed on IRQ exit in the context of an arbitrary interrupted
task on PREEMPT_RT.

However, looking at __local_bh_enable_ip(), it seems that a user
task can still process pending softirqs inline when leaving the
outermost BH-disabled section in a preemptible context.

For example, in the __dev_queue_xmit() path, __qdisc_run() can
schedule NET_TX_SOFTIRQ via __netif_schedule() when its quota is
exhausted. The subsequent rcu_read_unlock_bh() could then lead to
__do_softirq() being called in the context of the sending task.

Am I missing something here, or is this the intended behavior on
PREEMPT_RT?

> Therefore I don't think this needs to be accounted somehow or we miss
> something.

>
> > Thanks.
>
> Sebastian

Even setting user tasks aside, I think the accounting issue addressed
by this patch still deserves attention.

With IRQ time accounting enabled, softirqs processed by ktimers and
forced IRQ threads are still accounted in irqtime_account_irq(),
which only excludes ksoftirqd from softirq accounting.

If a task serving softirqs is preempted or blocks and later resumes
without any intervening irqtime updates, the time spent running
other tasks will be incorrectly charged as softirq time.

This has at least two consequences:
1. It leads to incorrect CPUTIME_SOFTIRQ accounting in kcpustat,
   skewing the softirq time reported through /proc/stat.
2. The misattributed time is also added to irqtime->total and
   subsequently deducted from the task clock in
   update_rq_clock_task(). Since any excess IRQ time is carried
   over to subsequent updates, this can lead to under-accounting
   of other tasks' runtime and potentially affect scheduling
   decisions, e.g. by causing vruntime to advance too slowly.

I think this is worth fixing independently of how we decide to
account for softirq time in ksoftirqd and ktimers.

Thanks,
Yiyang
