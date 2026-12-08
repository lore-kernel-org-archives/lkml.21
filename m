Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796735171;
	b=FcB0V7DBpYG/HLKPFrTY46OeDJrjuaJgzbP974kjQ2VV5r+nN8kkd0EFmJ3qat2Iw+qJ
	 xUo52+vhfm7bDsHzmysTpvrvwQKGohYO1Q4La+Ysk8I/Dv4bYi/aC6vQUNCETkC3r9RSg
	 fvu/VgGfrj0FyVuEK5EZmFj94vIwSgieBoWPm0Ilah21Yo2Njhmla48zrYYRMSIockgUl
	 OUBli6IiWucYK3riogxKs0+oOxgNGBmozAvqPOc2JnjfEW9V9V3AnGm+EK+GiJn2p3yrx
	 dnrUXe/lr27l1KeN7K80xmmKYPTB9inBVbeS5CleHqE6B4Nb81NLuU4C/RK8dovGbng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
	b=Q6M9IQQ9/X3TIdxCq0L84lvY9Uw0D6FaoL5lQoxK8I9E9IIE6zyjh0c4XcP9Ab7mpDuT
	 yrJk/mD6MNMGN2HgOzxZS3U7yKH8KT+whTKSwzVipA9KPRyGxJN1mb4z4esHqMd0SN/y8
	 63ZQbLsN0VoHRbpRKbzoNNQ+bGZPA1CkS/kcSGQKvPBXPJs8B9XO8+jNz7m10pyMgldYx
	 QPFG2mMAnzZgtQloZ90nRK5jMgoDdbs5YuGTz8s8hgp2/5/SbJyW2oZhMYj88N05/ej8V
	 1I5Bcx9W5doecgBqrWBetO247/Ai/e17Ws2u0TFiZTyxv3YYgLNrpTvq9qReqKGW/vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RjZVBf7g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0661606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0661606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RjZVBf7g
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1571417a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:06:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796735168; cv=none;
        d=google.com; s=arc-20260327;
        b=nwm6qaCmJOG5LUj72/y07IOsDcmYUBvaip09htxZBXlZVrA81GoHMlmX8g4CsX27Dv
         wY+sd78+xZT1qtvR9jqvCYnjSZr6hlJQLgI5aeNXamHTS+PTjvh6l0nLrrLwZK9QyMyk
         6Rp5fhzkweXlJpgJDfhSS0Ikr4Ovd9t8QWWs+1DF0D+6cZNla6oXT5JL62ZL7kpySZlk
         YK11EIiwWWJ8iUfbpkkceqWsVAE7arQv9dU2cf7reazuTL95/RiqcohM2nQT/BIs8A+9
         //xIpqRWoNlkJcnSk4G3Zqk43fYfJfdA03N0Wr5b7dtdjcHPZNmVY3HT7jzkj+q4/0yj
         gFAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        fh=EEOh3OC/UcJeujES+cisSARzNhYJBTbWzUsRRPpa7Q0=;
        b=FvuX/C/s9VkwclWa9gt+tYn+1xUgr/o9981D2zzvKsTSL1I5g/RomdagjXHeWxiyiT
         GkYQ6i/xPRUTMtMdDE3fovTwtBb7QHnIz+XQLiv9qn9BLjLHnf32Bk14s5HRurbkkUX4
         Z2xptOEyKWNxwPXVuOXzzoQPnKh9xKJswWjLEu8Jn6hDoNgNcJXZr/U2QF0Swi/4Nmxy
         gb2WpKsS/Enusq3/zWl0frlKGMA0BFxAwIgtik3i/y7IE5hl4NlFu0CT9Ak7itqAKQTU
         IA8nouvGMgkmAY3S7nKuCbbZTmDqCqPuY5jKYkdmzy2BFcB2UOswqhUJ1IY+FEaw43DG
         C+nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796735168; x=1797339968; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        b=RjZVBf7g84ghjwkL3hPkW1i29gMoXUoXolSkdhaZg1Acvxcs0yhb+UtVx2TQxtVe7i
         6udLqPWdY81qMXeYkdTOXC4KT7/NzSE8lf2YhWv/62hbrBsxYGOebbS9s6SAdF/U4jXm
         KO9z0LFOFD3yCDL7i4X03d0ynYVv9ISqrK7npAOjyslZOrHqod45ijBV8Blg9S7wRuEd
         pWGXM+8d7VlXnLhYmKiUfPpL1/AEoDk0GSwx3Yn/laDMseAs4HyTJg4BnHpETwU2CeKe
         4laaIiYXzG9TWX9+T6TEO9PlBuyyYTqEwThHIYYhqlX+wSIIl5P8Ut6hphDc60LuQzH8
         vBXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735168; x=1797339968;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        b=nz4w7zOHUttnDh5p2eO8TTcvrTA6uFHZJuYd7CaC5rqFOd6+W1dHi+OtRGwjrwnRKO
         2BV6L3gWxWTKxBqb2PrcIT6B3fwO0f6dkdyC/Rky3HbtsZp6F1i7OZxDLan5CK6VvILZ
         2fU0x1pUdaXHHntGeTIf94zL2N57lqKR+ilYKC7X6VBpz+uFxLvKWbDQJ++MmhGp5lHM
         SMFMgCcTh3KlZ8xettasplUi+8/alr3aHos19Ck1Dy5V8IA6bQZUCVpbs+9D8bXusrTX
         VtgKDzE08ewLhtLCfe4udorc6c9jvXMxJpZ4OQIreV9OII3FgSZcAKLgSoPP/GTZ27/r
         JrfQ==
X-Forwarded-Encrypted: i=1; AL+hErGYLo2InhK028uqqOvj0VmL2dwi2aX1l/eN9Flc5HkSBl75PhsTmTSYY2WpVAylOIqHeasA7PDGxZcVHR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrYebWDGn2a3VRsYONU4srK9ptNiCm6uX6jd0cB7qVNNP+L85+
	46eOFEBkzAgX88J9VUruFK+4Q6+4QmoaYr5BWUl72Ynx419U6ZUAt0nUIC1SnFfRwpNaFieRA3R
	iBj/NyXnuxddvXT2jYPp7aWcZDVYrA8lyyRFG4u08QQ==
X-Gm-Gg: AZFdTZciIAYCkcN9u9jqJe0nR9JZLaEPOYn8ps38aY2duvbBdppfkVSq+K6yQvax+gu
	NPqLo1JMGyG2SokogQypfv6CVx9GZKcXXqfzhK4JUDpWHHF7V6xM1AHqFUYGnoMbIYSFwa9jO7Y
	pZXbpk8Nw7Wehkg7dQogoRDez/wKHMTzbpeltwDP5aZu/QbYMUr6PO9qcfPuLEWks5DWVGS8fBr
	A0scNfX9rBtsG0UtGkljE5WohpwNMnRmO+mMESjG1NtxER1LruOytphMSpDIGnlIJ0dni1UBQBy
	g+4WBJNJqwpSDsxJWaW49ftDQfIoBuWLJ7+mtqxB/i5403WUENzhIoMtGDpgj6UiMBslR3KNfsF
	6yudB7k6CXLo+l2pMPuUVS4Q+mn8BGwGVVfo3hBpjVzPfmOR3ZXa0rnqoWk6Tp4CiYysGw0H6ay
	V7fDvFWEcMo7drWEA=
X-Received: by 2002:a05:6402:2115:b0:6bb:579a:c506 with SMTP id
 4fb4d7f45d1cf-6bd699e1608mr1983827a12.2.1796735168126; Tue, 08 Dec 2026
 05:06:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122015729.2512645-1-penghuang@google.com>
 <cover.1795462673.git.penghuang@google.com> <2b1ef28e12d12a1f894827b951910c1979d54d45.1795462673.git.penghuang@google.com>
 <CAKfTPtAkNzqFbNsw2YKoNCsqzpC0wEs_LTrV0S_TU-FvDPu21g@mail.gmail.com> <20261208113623.GW2668564@noisy.programming.kicks-ass.net>
In-Reply-To: <20261208113623.GW2668564@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 8 Dec 2026 14:05:56 +0100
X-Gm-Features: Aa3M54pxMqi-VatmQMXlzlcGyaamw5K2C5b-ozyYM4hylkZA37Ji3JPhO5RnSr0
Message-ID: <CAKfTPtA2AjcrbKxesBuZaX+iM+k9JnO1efPyxd1m24Y7ACFLnw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] sched_ext, sched/fair: Drain blocked load on scx_switched_all
To: Peter Zijlstra <peterz@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 12:36, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 02:35:13PM +0100, Vincent Guittot wrote:
> > On Mon, 23 Nov 2026 at 21:13, Peng Huang <penghuang@google.com> wrote:
> > >
> > > Tasks that exit or migrate while sleeping queue their PELT load and
> > > utilization in cfs_rq->removed rather than deducting and propagating
> > > immediately. When scx_enable() switches all fair tasks to sched_ext,
> > > switched_from_fair() only visits cfs_rq chains that still hold live
> > > fair tasks, leaving unvisited leaf cfs_rqs undrained in rq->cfs.avg.
> > >
> > > Once __scx_switched_all is enabled, scheduler_tick() skips
> > > sched_balance_trigger() and fair_sched_class is bypassed, freezing
> > > blocked-load updates. Stale rq->cfs.avg.util_sum can then combine with
> > > active RT/DL util_sum in update_idle_rq_clock_pelt() to exceed divider,
> > > inflating rq->lost_idle_time and stalling rq_clock_pelt().
> > >
> > > Export __sched_balance_update_blocked_averages() and call it on each
> > > CPU in scx_enable()'s per-CPU scx_switched_all() loop so pending
> > > cfs_rq->removed entries and task-group propagations are drained cleanly.
> > >
> > > Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> > > Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Peng Huang <penghuang@google.com>
> >
> > Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> >
> > > ---
> > >  kernel/sched/ext/ext.c | 9 ++++-----
> > >  kernel/sched/fair.c    | 7 ++++++-
> > >  kernel/sched/sched.h   | 1 +
> > >  3 files changed, 11 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> > > index 10de6bd865e8..f7c573092e17 100644
> > > --- a/kernel/sched/ext/ext.c
> > > +++ b/kernel/sched/ext/ext.c
> > > @@ -9013,11 +9013,9 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> > >                 static_branch_enable(&__scx_switched_all);
> > >
> > >         /*
> > > -        * Detach the fair_server bandwidth reservation now that the switch
> > > -        * is fully committed. In full mode (!SCX_OPS_SWITCH_PARTIAL) no
> > > -        * task will ever run in the fair class, so give that bandwidth
> > > -        * back to the RT class. The matching ext_server attach already
> > > -        * happened earlier; this only releases bandwidth and cannot fail.
> > > +        * Detach the fair_server bandwidth reservation and drain any
> > > +        * remaining blocked or removed fair load now that the switch is
> > > +        * fully committed and periodic fair blocked-load updates stop.
> > >          *
> > >          * In partial mode keep fair_server attached.
> > >          */
> > > @@ -9028,6 +9026,7 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> > >                         guard(rq_lock_irqsave)(rq);
> > >                         update_rq_clock(rq);
> > >                         dl_server_detach_bw(&rq->fair_server);
> > > +                       __sched_balance_update_blocked_averages(rq);
> > >                 }
> > >         }
> > >
>
> I am a little confused; what guarantees this is called until
> rq->has_blocked_load == 0?

Nothing but rq->has_blocked_load is not used scx_switched_all() case.
This patch wants to make sure that the util_avg of the root cfs_rq is
back to 0. __sched_balance_update_blocked_averages() will iterate all
task groups up to the root and propagate the util_avg == 0
