Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351926;
	b=D7oMzUeds6EZ3TCOuBzKQT1t5DwZFf4APovCaA3CdWimIQMv2VkegHX1NihyHP5ADER6
	 GZRi6mD3tneGybrombyUz+ovfkv/ZWBXPHjPUYiEFwbRNn00k/v2XRgRwNyRBVv1W5fud
	 /o51GaMeo7FJHfGuvySOvEuszA2YLhAiKdHmPy0wWspvep/vhez5aepV6UyC6Ta6MEvlt
	 VEV2SBz3+S0gJDmht9vrC9HZcbPlk1WWJICmVi68+cu8BAEaOVahP10b0HaKiWX4JkUmz
	 SBuR9LjVkM5oiIPzZOadO+AE/nrTxtQ6fTJR2VCc8N87r2tt/KI+JGKqDUkrKyLaFXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
	b=UvpaXQilXhWJCyX1YlQR6wY5kXtakXiV0doXDPJlHZnC0wqc3rr+9IAJLvsfM63mjjrK
	 r0mgx+YrkIAn0CNTJTR5msMyl8YDsvfUYKUGsqgu5Wu9hX9AkTNaKvxdha2Y6Ii2wWrnm
	 Dgy4WZmnDVdqoeNYrdUvdBq9zwSp6MoDmoFoDmmvS1v27RYJwGLzHP2ASqQ58cd64m4cb
	 ly9gBSQpr9AJY/zost98YMNN6l1+Q+vHkgOsO8w5mcLhroyUm8W3Q6GIjH/yiDt24cBJc
	 TCN7GenmrQRecrnqsJe02hczz99YHdlilPQMO7tW17pOhdIjraubOSVfuexXD/lvNKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EX95Pxyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F5E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EX95Pxyd
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560369c1dbbso175261cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:25:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351925; cv=none;
        d=google.com; s=arc-20260327;
        b=KR3RubzzbHjbODcwcBnpkmnXTMbRg7g+Qm1YS4laiGIcZVVKerTeIhnnJL+vEoSNMT
         PmCbrXVUTy8Oi8ewQF556ISP7wmgutWj+s6QvM3HizvLKGbY7fBKjZCs62RnsCAzOa6f
         rcGKxRjL2coexbPv2MuoZNreKlzmtB7Nh9budy4KQ2+909KUlHVsi0C3hR+mHe6x4jIk
         P26ijMd9mACMfxVpc830PTRxYlIpDzLJNb7NFOoWbN3CZIveEW+6tWDyCuDXRzXVEKEn
         7YLqzmJdNkjCwYHHZkLTvKyPAQwaJwnQVC8g5ndEVWryD6WTHn8YIrAryhnIPfOnaPFN
         ZQDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
        fh=T0CrHPcSWsUEf5ZNt6boqwXK0M8ZYYi6gOA1zgjf990=;
        b=QAi/kXGyRro0e1zq1QEvxEQFPOrG+RFhNjsVRP2anomTXTK5a97oa58s/K22lk2efj
         I8qSyFg+dDoCxGFQivXzMcgzKBN9/h27UYuOhoYHeNW40SgR3jF3Q4xxRQHo98T5PnJp
         T6XmJ/qES3pAHNJnesA/oA0KgiceSfAVIf7Tz4KgHCoPhkdNOVqNN9mxgtK3owF0G0/W
         QAFPzOPhz5qPScWuOlD1dDK5tIlKyd7pUzMHW2dJSJTQZGG1siyUHE8ATTXc+6I/yu2/
         xmi1AfOqQYhZdTipKmSGPEQR6pB/SitfhxF2kmSGozq1arwYqkGRXN4oHb3D3QMF2tqV
         ZnSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797351925; x=1797956725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
        b=EX95PxydSoG7PyBfjNg7wo6JgflUMzsjp/2B57gF58Z+SvfFTTtzgKyc15vOxo2P0F
         ngHCxXgMcdNuPeXhCV9bVriCgesERi19NfxjJJ6L1uJObTFjGuFdYQm70ejLdAyWHvxA
         neQ4FCNT96vX8tb8YmlFM9brqk7Kbrsfy7hW5pDT/Wn18IoAcTCqQzAw0iRNoEpR/l0K
         7kSmch7qzsO9Yh6HtI1SWHoT4xfPjAzpBEElSiRTVk6KxGTk/iMH1P4XeeEI/Ct2+JM4
         vq/uQgEiq6T3Q+IQf7MlJVqTkR5JDGkjWdPE3CWgy8uELgi2kVzsfn8WU1WunQTPgUgZ
         DZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351925; x=1797956725;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fbPkLo8EkUBNpn+j9XAYahl96Yf7PUnPZ81PJ5kM8mM=;
        b=oPVuujBxh2SOOqxOz4Fln4iqzI09LSeV/9oIThM0y+UNt93PGqDz/cH6KTvNOC8U2y
         OTtkUfQo34HIirPlBFRPLUcM1fHnBaoGnliuwJlI0ewTukmegPcmFax67zxHLuOWc8zF
         FEfO9hzKzSbb0PU4PlJUeEiWmap4s/LzG00sedUIIBzeD28Egq3B47ChyLw2FtWDGNez
         /Fw5cq3iYSihKuwKjczcyEaeYJHABOyCRDz5srIJFByFP+cq3V+mAWREgpOa6I1aQp/h
         SxNIY2jvMa5sq6hAZl9m1cGdrstqRjY4wLIOCpNq8n7GZwPD8IieO9/e6JnBVozTuxbe
         5BKQ==
X-Forwarded-Encrypted: i=1; AL+hErH59hjzuPFFtBXjw14DHPPwp+mGpZA5eu5P1oqY0MRdkPKax7qP550HsD/jhzjYETSqtFuoasWU/93BhHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBMe5gRWlB59Ta6x4YkP+ATF40wuNYJa3SKi8hlUdUj7psGfEg
	v3ZMVZW1sxPcDjJdsIfvqRgcAf78hmt+CmXtFNu71xE3acDZDdHaaG43ofAA498m9dG4qznIgDJ
	MjN7+MtD0eeoxXJZV7JowaqJpyL41D19FtuzjNA4s
X-Gm-Gg: AZFdTZeMX/a6iBkKv6K5DOhYLEMtY6Fyi+PdcpeF9PiQLiv8TKjDU7IafkJ+rvTbeiQ
	lMxMHEM1UJCrDUoIX4zCZWVpr+FJqMZuhBBmSkPR08WjHmOD39XvDW5ur4uYblrwcsCI+up35SV
	V4FUQdpQiofmuFNe3RKfdfAeWSa49sBDrDkoRn2h5wZloN+vQ3ZmR6dzwz38vT9R8Lt7wsSLYfn
	JoSM4GM0GVNpROxWE8+k9uuvQ9kMy+3OfB91kdoMUmJaHgKCYiC5S9+Q67pG/Jw7lO5FdjodV18
	U/JfMTpZ8BOTKF+jmHRR5ykCpurAFn6FAdvH/cyx8INzXXIxgnsDGze4QfE7B7L+5ejqW24/1eU
	p/wN4Fc0vaK0k0i78YecBfVPirV/dI4yzs4QPx3QP9NxhhPB6+A6XsjvQrC05didi2LEbLKJz5s
	sza6wzGHrcEKbqbA==
X-Received: by 2002:a05:622a:5c10:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5603d719a2emr92551cf.5.1797351924069; Tue, 15 Dec 2026 08:25:24
 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com> <20261214234747.2858617-4-irogers@google.com>
 <aa4b2dd3-0ec4-4f25-9192-b37494c2a942@linaro.org>
In-Reply-To: <aa4b2dd3-0ec4-4f25-9192-b37494c2a942@linaro.org>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 08:25:08 -0800
X-Gm-Features: Aa3M54q4QzIFyqvpTxhHCFvxG6iaTTkqVInb9F3prQYdXIwWog6jgyUaeTUXZXg
Message-ID: <CAP-5=fXGYhyeezydUkduwDghM1XuZqva4vu18tg1eazRJWqqCg@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] perf env: Add host_env() singleton
To: James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for spotting this! I'll fix the missing field initializers for v5.

Thanks,
Ian

On Tue, Dec 15, 2026 at 8:17=E2=80=AFAM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 14/12/2026 23:47, Ian Rogers wrote:
> > Add host_env() to provide a statically initialized singleton
> > struct perf_env representing the live host environment, replacing
> > ad-hoc stack and static host_env instances across subcommands,
> > utilities, benchmarks, and tests.
> >
> > Populate and clean up host_env()'s command line in run_builtin() (and
> > route the direct 'trace' alias in main() through
> > handle_internal_command() so it uses run_builtin() too), and always
> > write HEADER_CMDLINE from host_env() so commands such as 'perf inject'
> > record their own invocation rather than duplicating perf_exe() onto an
> > input file's command line.
> >
> > Drop the redundant struct perf_env * parameter from
> > machine__new_host(), machine__new_kallsyms(), machine__new_live(),
> > and __perf_session__new().
> >
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> >   tools/perf/bench/maps.c               |  11 +--
> >   tools/perf/bench/synthesize.c         |  29 +++----
> >   tools/perf/builtin-buildid-list.c     |   5 +-
> >   tools/perf/builtin-inject.c           |   3 +-
> >   tools/perf/builtin-kallsyms.c         |  12 +--
> >   tools/perf/builtin-kvm.c              |   8 +-
> >   tools/perf/builtin-lock.c             |   6 +-
> >   tools/perf/builtin-top.c              |  17 +---
> >   tools/perf/builtin-trace.c            |  18 +----
> >   tools/perf/perf.c                     |   9 ++-
> >   tools/perf/tests/code-reading.c       |   5 +-
> >   tools/perf/tests/dlfilter-test.c      |   5 +-
> >   tools/perf/tests/dwarf-unwind.c       |   5 +-
> >   tools/perf/tests/maps.c               |  21 +----
> >   tools/perf/tests/mmap-thread-lookup.c |   5 +-
> >   tools/perf/tests/namespaces.c         |   6 +-
> >   tools/perf/tests/symbol-lazy.c        |   6 +-
> >   tools/perf/tests/symbols.c            |   7 +-
> >   tools/perf/util/debug.c               |   6 +-
> >   tools/perf/util/env.c                 | 110 ++++++++++++++++++-------=
-
> >   tools/perf/util/env.h                 |  10 +++
> >   tools/perf/util/header.c              |   2 +-
> >   tools/perf/util/machine.c             |  16 ++--
> >   tools/perf/util/machine.h             |  28 ++++++-
> >   tools/perf/util/parse-events.c        |   9 +--
> >   tools/perf/util/probe-event.c         |   5 +-
> >   tools/perf/util/rwsem.h               |   6 ++
> >   tools/perf/util/session.c             |   6 +-
> >   tools/perf/util/session.h             |  22 +++++-
> >   29 files changed, 199 insertions(+), 199 deletions(-)
> >
>
> [...]
>
> >
> > +static struct perf_env __host_env =3D {
> > +#ifdef HAVE_LIBBPF_SUPPORT
> > +     .bpf_progs =3D {
> > +             .lock =3D __PERF_RWSEM_INITIALIZER,
> > +             .infos =3D RB_ROOT,
> > +             .btfs =3D RB_ROOT,
> > +     },
> > +#endif
> > +     .cgroups =3D {
> > +             .lock =3D __PERF_RWSEM_INITIALIZER,
> > +             .tree =3D RB_ROOT,
> > +     },
> > +     .kernel_is_64_bit =3D -1,
> > +     .lock =3D { .lock =3D __PERF_MUTEX_INITIALIZER },
> > +};
> > +
>
> I think some missing fields here give this error on arm64 gcc 9.5:
>
>    util/env.c:257:2: error: missing initializer for field 'btfs_cnt' of
> 'struct <anonymous>' [-Werror=3Dmissing-field-initializers]
>
