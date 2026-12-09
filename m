Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819686;
	b=2jALpdwUqzykGH8XtaPErE+dlb76P+OC1nRGn5qQ9r6D+5WtQfiD1uA/AUEVCmYRLnrl
	 C6sroAu5AJwoE7Q7asAN2/z5ohy9ATkyysMBzDaqXqoSLHCFbA2z4fo3T+N6PUVWmeCQb
	 TH1Dhgx4r/RY3TnGGjZAo+jjGEcxRBgrCRC7vJGkg4l/3cpNWnLdWKjrekab8XnJsW+mk
	 5CuIMT9FBNzAdv1eKf/wl59adyDuRZogF0VFmF69u8a+tskdFR7nd84dP9FWLWLZyDVJd
	 WVtmYyAaGbwYQE6AKS5ac8jiGCh0pFJ33CzM6Zo/rEtp0PHs2k5zRQazgSkL/cXtVrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
	b=yisPOktwRgEX3Nm/Pca06OMpuTERfcl9QR1bepMouewtxg49gIqAmL/e30bo9xBr5vno
	 2DB5hLqusfEWkO0BrkLSDG1RqUD6Dap8NcDtAJwRonwIoVFkjYcAG2KkC2nTnmFxHj/HL
	 ITDCxtJ8GYwyA6yKJR0qDVO2y4h+3scEeaYCxQ13p75WhGFDLq03949koUPLaryRFj9n7
	 j8iCKxn8zVLfY1yAhbiDct1bi7eySLgXUJZPt3cL1O8Op0ih7EOY+iHBk7bplhSikWDx6
	 Yo+kmL10t+g+zrEq74mbQvYSEmISb4T7c/48k4yhl11n1CeXtqi85MNfTkSk7ArPV8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7juwrvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40865606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40865606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7juwrvA
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1109656a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:34:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819684; cv=none;
        d=google.com; s=arc-20260327;
        b=mPBcSD2BlYquHT7+UaorNKZhnHUFXCSR7589NNMEM4LbvKFLhELDcaIgyBicGOkmPP
         PU6W+hIJ58yAAltpVyonLmvF6wRimgyc2ceqOgdSyG/eMr2bJrBIVLHn8Td+Ro5WgCB1
         WYPR0OEPMBX0lXFl4NfDE4GOqyk6gHhCyMcXFCTWxfWOFl2/cVe567sMOcTx6burzhUy
         VzoNhFu/M6y0YJyAMSDzlH9tWqkMzFLNIWUrzgrJdVCkUdjFoREYqpP8PgrgLH2vzq9T
         xvqE44ec/X/jN98+4r1e7W6Yb2zAa2+z5qOPcGwAWYVOkgb+0lRRXKAD92FXqNLzz+LA
         SBMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        fh=LIqSWrHQQhVU99nCuPfvWspqzlq2IKlZ/u+SIlBXWpE=;
        b=YKIrM/Z6OklOaH8u9AZRJeXkdY0QiZr0pLSjQ3vB57dKFFI1YHLXLJxTkD7Dh7hMT9
         CaIttb59LdCOeOPA+ORej3lmS3YuLj2HgxxyFu7BCQF2D8VRSipKummW6ZQmJ1ziEq34
         ZbBwIBhIEHUKu/QBZP3XfwSC2sOMJAi0wrUKHVNtp2cPdF3lSbVQtrMikvQZ4jU0P93Q
         etgixlQN6gLULuWkEbuRTzXHzhafKRXXXACZ+SBuqF7vTTB6LwNhbyv4DvOhmXCzGZdy
         ptlW+ycWywFz+eAzcfcAIlw7XasFyvFJO4DNjcbnicrV3oIT0urmJuawKy2uRsee2DkH
         2Alg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819684; x=1797424484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        b=Y7juwrvA1Mvg8W7opCxzh/117RVmldTFo5X2jy6YA/Pi+SWK4il/LxBp/eVLYQC78u
         4+mw/SqKMsNBXxUNZYXVk29VqIYqwkJ1W9hrXZZIjM14yWg9GBvxe08ENdEFIGZDTJ04
         cxanhzrXmfMXRy75XDm+IM7FiE3nS6fhvYcjWr3i3IKg1sttlNvPh3QuDcoM55svl9y7
         4J2FxUEHe6Q6KWYRdxQJMxvQfuAzEPFy1HWDn0r1e8uYiBF/tLt2arOXloWqnKifsejx
         YdV8FaQZtpC3QaH1iLH9C3Kddj6PW2dtnFriv5+jRoCyZJJO8IV2z3pbYkByX+t3Zi3a
         pWmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819684; x=1797424484;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        b=qAd/WypG6vLTO77stsN4p1Zo7hWOH5TjW0H0EqhjIQfV8IhEG/4dYdzPNdYXP8gSn1
         h3GjyUEP24zgSO6lSwzDzsh1rB0h+cvOqh/zpWXO1dDT5u53EDbJhZ/cPnjsSnldIH+z
         dEwlS6qM416jZOLD9TLWBoXjHZ7Dl6yI+HP8RNmQakEanhJBPBNcrFaecT7klIQmK1W1
         RBMP1jlHQAk/fq5U+rs6HwYzdxY/JPfind9mEojXzyecz+CFGV+VHUUM9n74unppSmah
         uhHXhPksvduZuhttuRJtjzzvSqJEuQH3QyRbbHtbIISVocL3xQelSGeULFcaPo9lSNzg
         nVGQ==
X-Forwarded-Encrypted: i=1; AL+hErEnWV6eMVxr2XfhEhzMDlNo5pUSZ4EVk+bPfw1nlfIeKOa2weLTNN3u7OafONaLGzeTQ6nygrz6f668TwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZfEc5QJKPYdthvf0PXojce8JfmVNf2jhvequYPWEDPO4ZkZfH
	fzd9vVy6gmh6cn/xCnjTAlsQGQmhmbakdhX2v1MIkq0NOthd6Gmr7WlYkZtLhdwmm6w/hLm1ahz
	hqn1WEHTxBqHEBnlFe0xbdNaGb52nu/s=
X-Gm-Gg: AZFdTZdaZ8FuoRV4GfKXm1egqOC+Lx2uD1ugkNKKwyRyRZA5vWaGSpjNcNv+aUOjqDt
	Q0ea25Iy7DjAdjaA83PDYbpbwjGn2SMrhMbigwC6KTcFJ+2JMWmTdzjY8JXCDIJ1as058egj+nT
	EW8VZ5KiJ8QkLAvxLmGyhG3MQSQPpeDAdPJVjruUBN72gZr/IgD6POK8026UoaIOj6vmvkS9JxF
	fJj3arZPDw+sroZR049ozj9SakkEwWKkslkYnYFMe8XP2GGGMNfZhvOZrPWfkP7rEpyJ2p4Ls+M
	3fanC/R9gc8lLuuTdAPDU2DoTbw/xc/VDj7LKTdMsHfEqHjmvI9dPG5y0Rqhu4y1GOyEUIEcuYn
	mQyLNpJ+3i8ZuaKgmUhr8nfAv2w/Sx0B7MmyqIHCvVfgXDABGIqTT4MTB1HwUkCQYSp/zdA==
X-Received: by 2002:a05:6402:5189:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6be6600592dmr1578020a12.37.1796819683376; Wed, 09 Dec 2026
 04:34:43 -0800 (PST)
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
 <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
 <20261209082121.GC2668564@noisy.programming.kicks-ass.net> <20261209101920.GS2669272@noisy.programming.kicks-ass.net>
In-Reply-To: <20261209101920.GS2669272@noisy.programming.kicks-ass.net>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 9 Dec 2026 04:34:06 -0800
X-Gm-Features: Aa3M54rtMJaZCdQPEBsgyisGWzmCibyjw6ISVR_vyR4mPzLaK3qfgRUfX9tubwQ
Message-ID: <CANgPUi0xcOwN5idNnNH6-8NUf_DtcopzV5GEia73RadJVeTskw@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 2:19=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Wed, Dec 09, 2026 at 09:21:21AM +0100, Peter Zijlstra wrote:
> > On Tue, Dec 08, 2026 at 09:05:17AM -0800, Weiming Shi wrote:
> >
> > > This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
> > > pmu_ctx once nr_cgroups drops to 0.
> > >
> > > ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
> > > ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
> > > ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
> > > events that ctx_sched_out() just scheduled out stuck in INACTIVE. Wit=
h
> > > your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
> > > after the cgroup switch.
> >
> > Ah, reading is hard. Let me wake up and think a bit about this.
>
> I have the feeling this is somewhat over engineered, but at the same
> time, it seems we need more checks :-)
>
> Basically, this ensures we always iterate the same set we disabled and
> ensures the flags are consistent throughout.
>
> WDYT?
>
> ---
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
> @@ -1016,6 +1017,7 @@ struct perf_event_context {
>          * nr_active, and the list:
>          */
>         raw_spinlock_t                  lock;
> +       int                             disabled;
>         /*
>          * Protect the list of events.  Locking either mutex or lock
>          * is sufficient to ensure the list doesn't change; to change
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -807,20 +807,28 @@ do {                                               =
                       \
>         ___p;                                                           \
>  })
>
> -static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> -                             enum event_type_t event_type)
> -{
> +static inline bool perf_skip_pmu_ctx(struct perf_event_context *ctx,
> +                                    struct perf_event_pmu_context *pmu_c=
tx,
> +                                    enum event_type_t event_type)
> +{
> +       if (ctx->disabled) {
> +               WARN_ON_ONCE((ctx->disabled & EVENT_FLAGS) !=3D (event_ty=
pe & EVENT_FLAGS));
> +               return !pmu_ctx->disabled;
> +       }
> +
>         if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
>                 return true;
> +
>         if ((event_type & EVENT_GUEST) &&
>             !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
>                 return true;
> +
>         return false;
>  }
>
>  #define for_each_epc(_epc, _ctx, _pmu, _event_type)                    \
>         list_for_each_entry(_epc, &((_ctx)->pmu_ctx_list), pmu_ctx_entry)=
 \
> -               if (perf_skip_pmu_ctx(_epc, _event_type))               \
> +               if (perf_skip_pmu_ctx(_ctx, _epc, _event_type))         \
>                         continue;                                       \
>                 else if (_pmu && _epc->pmu !=3D _pmu)                    =
 \
>                         continue;                                       \
> @@ -831,8 +839,15 @@ static void perf_ctx_disable(struct perf
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       WARN_ON_ONCE(ctx->disabled);
> +
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               WARN_ON_ONCE(pmu_ctx->disabled);
> +               pmu_ctx->disabled =3D 1;
>                 perf_pmu_disable(pmu_ctx->pmu);
> +       }
> +
> +       ctx->disabled =3D EVENT_ALL | (event_type & EVENT_FLAGS);
>  }
>
>  static void perf_ctx_enable(struct perf_event_context *ctx,
> @@ -840,8 +855,12 @@ static void perf_ctx_enable(struct perf_
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               pmu_ctx->disabled =3D 0;
>                 perf_pmu_enable(pmu_ctx->pmu);
> +       }
> +
> +       ctx->disabled =3D 0;
>  }
>
>  static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pm=
u, enum event_type_t event_type);
> @@ -6473,11 +6492,9 @@ void perf_load_guest_context(void)
>         if (cpuctx->task_ctx) {
>                 perf_ctx_disable(cpuctx->task_ctx, EVENT_GUEST);
>                 task_ctx_sched_out(cpuctx->task_ctx, NULL, EVENT_GUEST);
> +               perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
>         }
> -
>         perf_ctx_enable(&cpuctx->ctx, EVENT_GUEST);
> -       if (cpuctx->task_ctx)
> -               perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
>
>         __this_cpu_write(guest_ctx_loaded, true);
>  }


Looks good to me.

Tested-by: Weiming Shi <bestswngs@gmail.com>

Thanks,
Weiming Shi
