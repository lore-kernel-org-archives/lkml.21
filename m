Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749557;
	b=m+KTW5WVomclT5ohlEIsfr145lXzMuXrXKGeuHm8z2zXL1v17qaCE70AdYnaHgpm7YIO
	 aiSyBjOmnmLuMSkCU8sHtXxsIfvf63otq/li7NJ9EK1uSvR+HKqF9V+7ubAVJwFCJQS+7
	 lvJP6SpYDjEpcNcVqEi64gHSqo2W8L7SvsP1/e7tY2MTdWAK3RsQNJLqxnfSxspUT0uvp
	 AowgtYeg+iy3Wf6SPiWP3xMk9qo+oMXb1dN4mT/wmdNPWpS6x3gePrMsD9m3YnBtw/cwi
	 CYAq6ZzpsSHhDGV6zO7b0CylHuGlpt8U3A9ccBtFlTE6+IoK14sO1Mt+djuYG3zypMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
	b=hNOualgUow09U3JC1cHvj9IYMCt5+dS9e1xtF1dlQLLYmg7D97S+ld80KkXa/J0ZSmns
	 Ih1p1lezoQlzIBbZHuzu1iIUGDyHL+7AYGocHpdUUWgH5WFXFXUvYMg9Z5u2avCoGOJB+
	 eRBNJxW2K2Xa3yHc6uDI0LenEcItjwqA0mJPvc3Btew74z/DFrKywJphVU+Blvw+6Kg/v
	 Du+4YLIuEWWUrQMadx7yGBOoI/iNw5k8tvjpVP2eU1GqNKt6yqGdwEuVcRbh59TiII8wv
	 rqbYaA3ls7Sf8YJgpTqW2kQ2Zj+vw7SwUbjiX20r0V+5sw7XaJ418hK4WpHjyiW7Vfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1bUP3k3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D7C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1bUP3k3
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so5327052a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796749555; cv=none;
        d=google.com; s=arc-20260327;
        b=TxjE24/d/u8m//bvg16xzog84Uo9J5G/rqayW2Iaw4li9T3n7SjHthHOOZBbkVVkLk
         m60u/cJJtpNChYd4AEBJGGx4pse5zNhGlnLsuGc69Uc7X7Nzi7MzeGV5MhQttmtO8ZGV
         J3ysxz8IZTznmLHb0cVL5JhgwspbNPmugXd7ADLkXYKS+Y9PCbmvcRWQOcUUYsTCJfYV
         Y73mTMDKviyigPw/I/6sUwJuhiIcs13W6t6H02zPrwKDxOb/bt8NKtm4v27thH6B5Ugy
         X449EHqKFAmC55TxNTcZM/iX+YQWgu+NcopWZS3vGnXL9ZZYb0ragx/aDWl8jGrCHPv7
         4ZFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        fh=pOOCa/lmYFeBrs8AFA/m1RaaSCiC0PScUnp1ROd52LI=;
        b=nU0ErsJ4fQ+S4IilflCmCTOpHi4Tr374v/Cxds4AhcrGSlTQx1Zli/aR14pmIRBhQS
         aHLobfit+ip/lmr8td2Fj/zTCPg/i+54osTYt3Bwb1XExdYOGU9TvIE8ARsbEWPvPe0f
         uUwCGOo9b5zMH2ZhW0mmSqK7MEMl3w8gg0vW4ZjFaRHoDjTN3HHSd8O1uz1N4A+YDJy8
         gg070iDfNgn/DO98WAp4Sqs4oRskVk9S2o9Jcl/BWWLk3QU0PTB2JQR+4lEUAbi+QEPE
         XWYiNwE+BRet79NlxYzQ1JO4kpPq2ifdK3TOSIW14KtBo9kXn467Xlk9/aDXgZvqDCoJ
         zU2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749555; x=1797354355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        b=A1bUP3k3cYJCc2x5m0lYJoZN97Hy0iJXUyM0MFwsXHl2CuFwzFJiPKFk1aNVaMUh7r
         61b9Ppiuockny9wobH5ED7zk6ojQPuNRFh1IAF7z3FEdpfqBgD4iXwjDpFiHUA0g9VZK
         zQXfJ2GykSqFdtm4Y4GiKmop+mymXWsolXkpVTo61lDP9dCVfMKV7mKRgRImHiyJenwY
         pDd98hhoNNdoToee4nkzq7pFxHimaKsVPj5rwKE+3ROEuWIx4hUkMWQ4AD5unxhK/oS2
         Flx2ZJVEsnuwOmW0mh/IV89WwOrh5f7NQwno2+rjtQa6vImCI83dK2Rgx1Z74cYkVJux
         QI2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749555; x=1797354355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        b=Vl14mSq0LJk/7B43nTJDitH7UnonCST2cvFkflE68SDKyD56M1zsLad8e2V9sKb9fw
         fzfc2U/U+FraemRefZSbEw8rejihPetIZP0QEUQBI7xj5JPhUcfi7id/RIuPTH8wTzv7
         37Gxjws71vYRfuVALo4+bZdWPoAAjQemswtb+nYGaYxCV8y+3UA6hWLEp0yJpmtgrzgs
         5xCRQbRWoiSIf3RF24H5yfQiwiZ6Fw9AfErxIrHfmAwmWujys3cY4dAQkZf4u38JnWSM
         /iUQlvleyHjG9HYhZHCE/cp08oXrUzAAuDtAfawxMdudnOPqcOqnrF1T0HTYYfv8Gx+O
         Qdbw==
X-Forwarded-Encrypted: i=1; AL+hErHBs+ctUE6OEluoT0avzHHfPUjZjtpwU7akdgTl1ECYVdg3tR3hyyBRSmdkz+JgH1HuwM53o9qTxkrlutI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbefPNZCaeW8aPwdACi9hglyZ9Mq7uH10RQgUcJZTNk45/H9O+
	bunIJGVVy0NzSx161Qa3fGmtRj2ijlwTDUoyhQu+8rXMCOwol+zaOE5XJX1FW23x3s8J93aintD
	Jdhqeuwo1tuVhg2gu+aXJTNfzwakGtms=
X-Gm-Gg: AZFdTZcpQINzenEN3bb2jfVY/z8dokK/n6x1OWt9Vexcl51tSzQULgfBWWPpwpoumqN
	o2oI67cNHhguRjn2v/XOoNQGDvqdzu7/nQKaQd80LISFIsV/9ekJYtzjGRbZyb7zivnKweLYEQS
	OSNvPd996vVyz9llD1Ae9/lHTksydilSEHvA9F1x1LK7wLQNHnm7o7x5VvwdWeygWemBA7P3pLG
	Zl3KR/OfO3ewqdZ/tcDk8zLWIdT7o8c/XD6EqdU6UDRGFYVsVfnjZBVfhN/mEDpoagxOMFI07eP
	8PDqUjTVKEiCAU393F4/qyHdF0Oo72pSqueM2dzOL06cdVKu5g9QOE14tzEKK4r18QrpNExrnzL
	uZ/Z/qKZkDSdKFhOVx8J67ubuh0ahqhpo0rPqIOFHPxyBCqiYQ7eNuTWrO/HusJzDAcDIBQ==
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id
 4fb4d7f45d1cf-6bcc1837ac9mr9614289a12.23.1796749555242; Tue, 08 Dec 2026
 09:05:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208081151.347658-2-bestswngs@gmail.com> <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
In-Reply-To: <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 8 Dec 2026 09:05:17 -0800
X-Gm-Features: Aa3M54rl4QqhrmfjgpvFnHV7pp9na82PwAZRSlpt6Bp8tgu0cMMm09xHz1S95FI
Message-ID: <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
Subject: Re: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across perf_cgroup_switch()
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+6bf73c6ff8ad908c@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:26=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 12:11:52AM -0800, Weiming Shi wrote:
> > perf_cgroup_switch() brackets ctx_sched_out() and ctx_sched_in() with
> > perf_ctx_disable() and perf_ctx_enable() using EVENT_CGROUP, where
> > perf_skip_pmu_ctx() skips any pmu_ctx with !pmu_ctx->nr_cgroups. Inside
> > that bracket, perf_cgroup_event_disable() can drop pmu_ctx->nr_cgroups
> > to 0 via event_sched_out() consuming event->pending_disable or
> > merge_sched_in() disabling an inactive pinned cgroup event. Subsequent
> > EVENT_CGROUP walks then skip that pmu_ctx, leaving scheduled-out
> > non-cgroup per-CPU events inactive and leaking pmu_disable_count. On
> > x86, a later active hardware event never gets hw.idx assigned by
> > x86_pmu_enable(), so x86_pmu_del() accesses hw.idx =3D=3D -1:
> >
> >   BUG: KASAN: wild-memory-access in x86_pmu_del (arch/x86/events/core.c=
:1818)
> >   Write of size 8 at addr 1fff88806c829440 by task cgroup_pmu_test/129
> >   Call Trace:
> >    x86_pmu_del (arch/x86/events/core.c:1818)
> >    event_sched_out (kernel/events/core.c:2503)
> >    group_sched_out (kernel/events/core.c:2536)
> >    __perf_event_disable.part.0 (kernel/events/core.c:2724)
> >    event_function (kernel/events/core.c:320)
> >    remote_function (kernel/events/core.c:96 kernel/events/core.c:76)
> >    ...
> >    event_function_call (kernel/events/core.c:157 kernel/events/core.c:3=
48)
> >    perf_event_for_each_child (kernel/events/core.c:6529)
> >    _perf_ioctl (kernel/events/core.c:6751)
> >    perf_ioctl (kernel/events/core.c:6768)
> >    __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall=
_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >
> > Mark each disabled pmu_ctx in pmu_ctx->cgrp_switch during
> > perf_ctx_disable(), do not skip it in perf_skip_pmu_ctx(), and clear
> > cgrp_switch in perf_ctx_enable().
> >
> > Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>
>
> How about something like so? This makes is less about
> perf_cgroup_switch() and more about perf_skip_pmu_ctx() filter
> conditions.
>
> Note that we have the exact pattern with EVENT_GUEST as well; except of
> course that condition is currently unlikely to change between
> disable/enable.
>
> ---
>
> It is possible for the perf_skip_pmu_ctx() filter conditions to change
> between perf_ctx_{dis,en}able()), causing an imbalance in
> perf_pmu_{dis,en}able() calls.
>
> Therefore mark each disabled pmu_ctx and double check the state on
> enable.
>
> Signed-off-by: Peter Zijlstra <peterz@infradead.org>
> ---
>
> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index b52348eca6ef..e21abd652350 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -972,6 +972,7 @@ struct perf_event_pmu_context {
>
>         /* Used to identify the per-cpu perf_event_pmu_context */
>         unsigned int                    embedded : 1;
> +       unsigned int                    disabled : 1;
>
>         unsigned int                    nr_events;
>         unsigned int                    nr_cgroups;
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index b9053434ad0a..9f465d022f51 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -807,8 +807,8 @@ do {                                                 =
                       \
>         ___p;                                                           \
>  })
>
> -static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> -                             enum event_type_t event_type)
> +static inline bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_=
ctx,
> +                                    enum event_type_t event_type)
>  {
>         if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
>                 return true;
> @@ -831,8 +831,11 @@ static void perf_ctx_disable(struct perf_event_conte=
xt *ctx,
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               WARN_ON_ONCE(pmu_ctx->disabled);
> +               pmu_ctx->disabled =3D 1;
>                 perf_pmu_disable(pmu_ctx->pmu);
> +       }
>  }
>
>  static void perf_ctx_enable(struct perf_event_context *ctx,
> @@ -840,8 +843,18 @@ static void perf_ctx_enable(struct perf_event_contex=
t *ctx,
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, 0) {
> +               if (!pmu_ctx->disabled) {
> +                       /*
> +                        * Warn if we would want to enable a context that
> +                        * wasn't disabled first.
> +                        */
> +                       WARN_ON_ONCE(!perf_skip_pmu_ctx(pmu_ctx, event_ty=
pe));
> +                       continue;
> +               }
> +               pmu_ctx->disabled =3D 0;
>                 perf_pmu_enable(pmu_ctx->pmu);
> +       }
>  }
>
>  static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pm=
u, enum event_type_t event_type);


Hi,

This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
pmu_ctx once nr_cgroups drops to 0.

ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
events that ctx_sched_out() just scheduled out stuck in INACTIVE. With
your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
after the cgroup switch.

Checking pmu_ctx->disabled in perf_skip_pmu_ctx() too fixes that:

    if (pmu_ctx->disabled)
        return false;

The WARN_ON_ONCE() in perf_ctx_enable() is under !pmu_ctx->disabled, so
it still tests the filter condition as intended.

Thanks,
Weiming
