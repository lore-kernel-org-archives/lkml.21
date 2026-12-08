Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761889;
	b=hIckTdwFNax3R8R8+4fyklTL7ewa74CNEPPYUJTsL0eRqed5MTe4OZjy+2IRwdKYMdCq
	 pfRLrR+TgxHqazlKdrtqPpF+bjZCvzaSELOB8NQOonXaVGOuflYjEX9wdaLFmjg8+l2M/
	 2f+68ecvBbK0v4+O+0gSJBNnhEpZ+QtaFcrpFrNjdslWpVJjO07rgqnNjvAYPpuouJZTq
	 kbjmrMEY2pKZOj0bdXEeTO5xdpqA2JTpRP1HZCvujxOX4RKCmM1dc71zyVZwyH9PXhi55
	 ZitO84A4kkzZob4UiTdotFqqtsyYHx2/9Fcfa8K2F8/j58SCHSD6S2cruNSZKUE+4DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
	b=qaHVj+4OuumiNmG4EUI2ab6+H5eDOMC8n/DgcGiVqM4wr+mf+KQ4lXfJdwq518IUuDca
	 /vP5WG7UtbujWddJNxreq9LMAbCJQKLCwAvvdNzN7xE+Z5tNx9s/LHHly1TLot1r+0lVc
	 uCHpoABOOZHldL6p58fdaZnU/aZY042E6UQePSP+B2wwkTpxTghu1CSJbY04I5B+4CQHx
	 Ufnl4sqoA1pE6ASxv8+cX+f6UOcezpOX1w91wCDknHV0yege6FWlJnEgCR/2lPFIpjsPL
	 egRh+CTaXDZeN2HY0GCJ1lBaFIC7wK31PDzpkJKLn9S96MbCpLwYK1/xtJ0e9y7YgPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J26Ez0rI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5728C606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5728C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J26Ez0rI
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c7445cf85so62881cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761888; cv=none;
        d=google.com; s=arc-20260327;
        b=h4A+incyB6pqXzSpmZtUR5ClLVp6ua8LpKUETPydDhsACpGShLcr7YvV6KgGWLEZWQ
         KQYAfjoqG4EKaIaTEN0rfxdWpub7V9hy1xQWrLn3+7uZPEwZ55s00mQYSAtN9bJeL0p/
         ZZgFWc/gU5+h338aUyi61D9tWq8Mm8xdEJAwf7q10fuMog1JwuPaqGirvYhHogyNg1q/
         uRexBFhIB5OqY1PPsYpvUZC4g1+vU7iVkm1hWWf3S7uGzkgsPkHnOWR9pm+5ct3RT7Ti
         4sX3Fj2JMG4x1QyKzgl065j/iKjW+7bJHgLpnkIlR5N7Xs/GpnEyoKWfnZ345dnFtf3o
         Bjsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        fh=xKOJAfskAtqoPvdr4gGaUo8xJrxjGAmkN/MIGAP2cek=;
        b=qtAf1IbHuBmklNlr5tB3XGuRFUdewOWDeQaVtqc3QbO8R1n0ffUFRHh9vxrXjWJcDq
         NKrAgvH+aA37/1SNCZqLV2NqMl7GpEb5DbkEHidcaqEE8JtxUg2kahGWThSw7LlsKYnh
         UkyGIyO0qhqBrqIoTVeHIYAMi93pWJ0mWIw1siChM9e0wFfMr0LRf+Z8z4FhTyNER0Vo
         TZx3RyA1DU2hzafKUVhoBdZPzADbxbnpODXJwPsSdHtAr0RwTGJhM+bQ0RaHAM4JPYXv
         CqN45Zh7S6SNid5klal7NUspqWsMX5zeGkIRJc/6uHh1MG2c3+71tP2VUfSPmjI0hs2u
         56LQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796761888; x=1797366688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        b=J26Ez0rIRLgMxIpo2AewimdtSsmVG/H8dryih5nvqoNtiAoFpBQ8xQ2F6X3NeOyDdt
         c4fsLl3Bk34AEkwCwG8R31NyaVjheqSSuoU3GDW9eQxBpnqLDhOTW+bZH/4ZXjekXd7j
         F8DBnurBptAK89lNZNZ9rjfvubvstZE0WMutSBL0A9oA6BbtzO0/d7qxEJFZhZrgldiy
         4u9Bwbs4l2N0XABdybSg7E1rI7NdmDKv4fa734m5G+IWmeqUlRAxTd/7TwaFU5/I+HYf
         jgSJ2OlGEZCBO8nd/C6yxBbY88lxM1JoJ83Ntx6W+51olCmyRseOLH+FcgTMA2zMmG5X
         Le0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761888; x=1797366688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJzIWXGA1rmOy51qhU5fcOoCH1qlCsNBUd4Kr0/lR3g=;
        b=nBLuJ19Ek8tMcVAr6g7FQ8WxMNsjYBdeZUVMFegpxM5+M1VTX/6eUuZJq/Rsy708X+
         tbO0U5NzJsismZN0qJTQQJiZJ3kPVGL2BbSjjf3vq2uXnhYJ+PUa72WM36jRw8K1EC/H
         HgapPyR0/5zvTy/VFUVLD4qGAEoWjh8C91aXhcqSrnmD48YroX/bN96RyhENvlD1BaVS
         IVjj+8ab6qxVa5rGyQrkg8t5sch2biTHImseR5qJeSjxL+BCkMGpDuuY7P9oPV2xFDJR
         v698PujwEi2kicw6We6Frxj7pe1UmOmylZvls8o1Bm+HMjtMW9Ss5Eez9FqFlbHf3EQj
         hwBQ==
X-Forwarded-Encrypted: i=1; AL+hErGTBVnXs2V2CJ6gCstWG6qFQ+g4edqUf/LKLruH7dQiuVAvqsxT4f+d3nAUVn8CG/qg3MiVFKoGdJ0Zj1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R4RXgjz/OOy3Cfd5YjwkKpfXG/mSH6s2Vu1KwRKqhDjPiB8Q4
	13EZnW+nMtT14LaGgysq2sDgwtrwLuWBNbNjGabFsykT35WHl2JQizKasYRg2UH0RkZDvyMSjVh
	07dEGn8GFUaZdayioOtZkF9O7X926JjLvL/uSHN88
X-Gm-Gg: AZFdTZeA1qCfP+Nciicmb5YHTbeyoUJQAqwPiEWm8QUU5Glmrc0uVp8Yd3HK4gOT7WB
	nfBjvHPKSvA7qNVP+Uja1FL/3oEhr27PSwPsgZGKoFuKiUpk1Zds3bX6YtQNLPuOlFZFBOIRTPj
	Wtbg4h5opSHlVgpNLIi2j7CzFiuyACHBQZsR7lOOQ+cLc3WZRyIaBjRyUE+wLD3a1DFN+qll1W2
	l4rIom03YmlVBMHSud7fHD0N+Td0Z9Q2RTlVpWW+y+bFQFxYX4a8LF63rvRT/072qvOeHFcT24r
	I0ZIo2N8A6VwTyyuUU+NP5QFHGR4jNQDF3VokDi9msbYTOx4IZF2b77QEcGjEhi1Tn82MHI32EN
	96sf9VrGB266yg6KhayVf4AUzmhaDsL6zDbJGeVjPMtDUjuXSTg1fAURTmTMXXZpuREJXzhjQLh
	TyGMzOwJb9Edc4
X-Received: by 2002:ac8:610d:0:b0:55e:36fa:2730 with SMTP id
 d75a77b69052e-55e6a0b0559mr13904161cf.31.1796761887427; Tue, 08 Dec 2026
 12:31:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201071653.827828-1-irogers@google.com>
In-Reply-To: <20261201071653.827828-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 12:31:16 -0800
X-Gm-Features: Aa3M54pkRrCr9jMrysDuN1u_5072qGPEEts_F9pDe63W_4B-iHsNuBzFDO-FgnA
Message-ID: <CAP-5=fU6guHtGCvhoKiFUCwBAHbUW6WXa-VHWCx+f5xxXSaQcA@mail.gmail.com>
Subject: Re: [PATCH v1 0/2] perf/bpf: Fix BPF program inheritance and overflow races
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:17=E2=80=AFPM Ian Rogers <irogers@google.com> wr=
ote:
>
> This two-patch series fixes pre-existing races, cookie handling, and a
> reference leak in how perf_event handles BPF programs attached to
> non-tracing and tracing events:

Ping.

Thanks,
Ian

> 1. perf_event_alloc() / perf_event_set_bpf_handler() /
>    perf_event_free_bpf_handler():
>    - Skip inheriting parent_event->prog on tracing events (tracepoints,
>      kprobes, uprobes), where copying event->prog without attaching to
>      tp_event->prog_array caused child teardown to detach the parent's
>      program.
>    - Protect lockless inheritance of parent_event->prog with
>      rcu_tasks_trace + rcu read locks, smp_load_acquire()/
>      smp_store_release(), xchg(), synchronize_rcu() for sleepable
>      programs, and bpf_prog_inc_not_zero().
>    - Preserve parent_event->bpf_cookie across event inheritance.
>    - Move perf_event_free_bpf_prog() into __free_event() so
>      perf_event_alloc() error paths cannot leak the inherited bpf_prog
>      reference.
>
> 2. __perf_event_overflow() / bpf_overflow_handler():
>    - Avoid dereferencing event->prog->type outside an RCU read-side
>      critical section in __perf_event_overflow().
>    - Check prog->type =3D=3D BPF_PROG_TYPE_PERF_EVENT under rcu_read_lock=
()
>      using smp_load_acquire(), returning 1 if event->prog was
>      concurrently cleared so samples are not dropped.
>
> These issues were identified via code audit and Sashiko automated
> review while developing perf/BPF changes; the fixes, regression tests,
> and changelogs were drafted with an AI coding assistant.
>
> Testing:
> - Build-tested kernel/events/core.o across x86_64, arm64, riscv,
>   loongarch, CONFIG_BPF_SYSCALL=3Dn (W=3D1 clean), and
>   CONFIG_BPF_SYSCALL=3Dy + CONFIG_EVENT_TRACING=3Dy + CONFIG_BPF_EVENTS=
=3Dn.
> - Runtime-tested in x86_64 QEMU/KVM with CONFIG_PROVE_LOCKING=3Dy and
>   CONFIG_PROVE_RCU=3Dy using targeted C regression tests covering:
>   (1) inherited tracepoint BPF program continuing to fire after an
>       inherited child exits,
>   (2) bpf_get_attach_cookie_pe() returning the parent's cookie on an
>       inherited child event, and
>   (3) concurrent sampling overflow and bpf_perf_link_release() detach
>       stress loops (40 iterations, zero lockdep/RCU splats).
>
> Both patches are based on torvalds/master (and apply cleanly to
> tip/perf/urgent).
>
> Ian Rogers (2):
>   perf/bpf: Fix BPF program inheritance races, cookie, and leak in
>     perf_event_alloc()
>   perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()
>
>  kernel/events/core.c | 84 ++++++++++++++++++++++++++++++++++----------
>  1 file changed, 65 insertions(+), 19 deletions(-)
>
>
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> --
> 2.56.1.839.g22a8290db9-goog
>
