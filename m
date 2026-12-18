Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601241;
	b=ZDJyWo/nvBoLXLRduyPNUYvtxl9AoClsECuU5F85Go644UcvfMlcu+BOadnEQoi8Ivtx
	 UOiOVlB2QZKMRl2fJHbWUGlPq3I/Cf5s+AsVxfDptVe4XK4mBN/ql06fU01FNkk6Ipd7i
	 3wx5J/De7LF35exksnjwrU203TVis2fWXLjkxjO2oecPnC7PskvC4+tbVJM9hTK1n7idj
	 pFT9EBWT7pGLGwVN5Az38LFzY3ht2djsVe2ebGSZ0ms5NtkYCXC1GjMlvhPMdcZrH0ti6
	 Y9ZmJvIA3ruDloKqsgOR0e4ZDb9hs37zenF5l5BUcxBYP0pFSzUVlr6Ho7KnNONQgpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
	b=S7Xjyqj4ZD+TFNjqOxP8lUo/gEbm1B93ryA5+b975WqaXgFZYXExNETs99FG+muM3w0E
	 t0twW4ESGbT1eMvM+N/DwaArrJTD11MrCdIUMFrUz6PhEJgMLvpOC9wKp3Fdpz4jl0j1l
	 u1EujqNu5fyIIKQeB478vG0tNFFZLOiW5c1SuZ0wZXh7sBWAAqb3PrZ6K6TEqcrNdOjqU
	 crzZY8IuJ3ft8iqLuUi5DhY7ga/173uuukv3HjtnxsThx25i0FqFYF3VMZtafmONLlQyl
	 cFzP58F/mjWV+jHlSwcwjbSKkdl/7sBUm2SNtFyphSTnww09R0rTcBUo2skV/HH6Lpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZFvcLSJk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9A0606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9A0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZFvcLSJk
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2584695c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:40:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601239; cv=none;
        d=google.com; s=arc-20260327;
        b=GWz31ReAOn4GBZQARAQZVFDgBJhsqdFMYm3Mjt43gcmji1zWX/Ys5BG8bxyyy+kdQF
         5l/8iUybH9A4OcpPJop+WNts3Wqwg15eP/K1AstfJZ0+aDJ/j7PRurXAJj5aAEhd+tJJ
         /+7yVUga2dObyummIKmQpIvOwKBk+ELFVWIG+zCMe5jKiBjhuPFsntjOQKGZ23KOi4ei
         C5u2e07mDmFY1dVt37V/AxuWoGQ71nyKGGlS4/nRaC//XGfqTpDkbkWh0e8mlw3kIum1
         fY6KDhPSjahNdVArszmrUOGzXmz0UrGjRFXkmjIRQJt+ynoK27f1ANc0DomYqRNvxUi9
         9BxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
        fh=JzCoJkWdILR+dJ0MK01g/y5ULf9yP1q/2NGc4avuCGw=;
        b=Fnduj8YDYjmprl//UZ8KaYX57EDQQHWh3AaYAmQk+i2/xn42NsswV2Z/RtjbWC0ae4
         TIJYPkt5zhxiwaba+ml1r9kmWvvNJxyvjQ8aTvhX5uv7p06u4l0kFZc/AxGY6l3GlGlF
         un6OqIiwO35+7azOWBk4zXZVS1yKJTkbbkoLwW9UBZGNUJEziHa35Da9riBwv29bUxUr
         X8rv1vnRJdZndFOp2sBVOIgoTgy4N0pdE3LnruKnNC3mNwrTnH2KtipuWj3wPX9C0EOX
         oaPjLxk9w3GxHuMjlMSsT0sO1eiXIT0p420/hdcm0L86lcmF1pF7XTuR+wMwahk6qyYs
         DF3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797601239; x=1798206039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
        b=ZFvcLSJkSpRu4JKyCCoo8UezoNKeScM5sLI1xM5irnTtDuqLzUFLdU3JavDQOV4vgV
         0GR8lBZwunXKYIcY42X5JBkenHRknDXmw80VZoX5BcZsihnmHXEssz2mMYkfd6cI0WUk
         TIWzxUJ2j5dmHhXWfFPT71I+3HuiiVPo02FcAc3SK1LvMb3tT9u6iv34G8U2A4gzp+kd
         1zXOramH1Z7C8VzdwBYX3coBjMzWctrXrW6WFR2i5l9ARihj0JLnnUWV/nVueE7QB3gA
         3f8CIbDfbcFj1zDbSGDk0NXV+7ZVDftlKTNwpLrktTl1YoANagmkpFOMYBjIOnGzIXaq
         BIMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601239; x=1798206039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRDmaAfyzV1l0sj8q9sFfjez+oFyYrwQdTddVUQAoNM=;
        b=eLlN400CeAK1bt83MYyFaiMlia/JwpqDcKyn9Y+akLO4yI+HsaY4Q6LpLDQ6D7C8o5
         xH7QFoC9YUjfp6qESpi0YNJJRc9ZvXnvMZdfvWUlNcYmnzgDWLZAv2xnZgbW1apyletj
         jQlTvgoH59+jHNseR6ytyaVjbSupNz26T4j0g0fn839bdchaSBTrwnF2DpycD9WreCzA
         Bc2r9Eu+R1Hgl40fr8NHFXjmlS6v8pK8ddpTu/8G03geHvvh4MBjD+VmNcuNwNtomTqY
         DKe8Ie/9gXjbJY/SHsAPGUlbeqR4BpJFV8sRjqyKi6K8WjRtpEIKCYYz/8xDfgLRBvC8
         GZ9w==
X-Forwarded-Encrypted: i=1; AL+hErHfeKL9a8VbrfL0ianQYkHoPGzuG2lKTUfRgwBJKbjS5dNdSMk/eV9pWqi32tL9r9MgB5hcxRsOrql1y2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHehQansr3ogqxf5CMrqRWbzE+JA7QmY+WxQy+fdBjqCm+zel4W
	/XGhY6U7QgMQQwvLYFVJTDp+xyVzRnRnz3CUEMGDhEA0Xn2lQaqGvyrnNSLMBfp8oVgR3g9lHRO
	ZfxDUT8waTqaZuP3HfVBqX+NrrzroPH5MFzZowkt8
X-Gm-Gg: AZFdTZdxEKd3q+LqXfIx+kHaVdha0PlxjN+d2LvFYiyL1z7FeUyr1uO0s5MdvYm8mYy
	UkcYoPabq/PARa7z1u83TOb0eFbYTLeWbTTnlABLxCys+O0yGYyYCyO17h9S3Yuo+2b4PCmkuHH
	E9PWysSurwcbkFdyLbQeTS4+CX58Uat9ukM/b0b5+Bz822AugWSfY2lyvAs10U27hY6leJFa7rx
	ZcS13ThlSf8dD0MTCA7o0jVfk+7hxDfza6CqVMXiyxcJwUzloGhMKR6/l0Qllfzn6NgdIU8xOPp
	NznmVBpoe1vBmc20DEE3MYcivO7X50RE+ohOA8naUl2/htvniIFz3foYz650mzTHoKspINO56at
	QCq6HfzrTPLRYZKcsTSS2QcM9o5I0Q3CnBsY+38t0FDq81RULipXUUh5Vve549w+zb0BQ7WgZhO
	e92MiU8nOK9BoQ
X-Received: by 2002:a05:701a:cc10:20b0:1b5:43d8:b82a with SMTP id
 a92af1059eb24-1be979383abmr1843309c88.9.1797601238291; Fri, 18 Dec 2026
 05:40:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-6-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-6-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:40:00 +0100
X-Gm-Features: Aa3M54qWDPHWtw6-oz-cLaNZ0XBHfNPPA9uDHFwO-0_MPzKYbtwSJ6vyFE-NtFc
Message-ID: <CAG_fn=XViAi0zWayELdXeYCSCMZmGC3KwPUsPxArxN5QZ0bP-g@mail.gmail.com>
Subject: Re: [PATCH v5 5/6] sched/core: Pause KCOV in try_to_wake_up()
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Marco Elver <elver@google.com>, 
	Bradley Morgan <brads@mainlining.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 2:17=E2=80=AFPM Karl Mehltretter <kmehltretter@gmail=
.com> wrote:
>
> try_to_wake_up() is built without KCOV instrumentation, but it calls
> helpers instrumented with KCOV, such as kthread_is_per_cpu(), CPU
> capacity helpers and SCHED_HRTICK arming. They can record into current
> while in_task() is true.
>
> During task-context wakeups such as a pipe write waking a reader, these
> helpers record coverage that depends on the target task and runqueue
> state into the waking task. Before commit feb5c9a2447a ("softirq:
> Preserve interrupt context on return from interrupt"), the IRQ-exit
> ktimersd wakeup under PREEMPT_RT also ran in task context and failed

Nit: I couldn't find references to ktimersd in the code, was it renamed?

> CONFIG_KCOV_SELFTEST in kthread_is_per_cpu().
>
> Pause the wakeup body with kcov_pause_scope(). Take it before the
> preemption guard so preemption is re-enabled while KCOV remains paused.
> Wrapping only select_task_rq() would miss SCHED_HRTICK arming during
> enqueue.
>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Reviewed-by: Alexander Potapenko <glider@google.com>
