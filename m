Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236519;
	b=RzTyWgenF5frfVGJf1vxLtdFM+dOcznP4zc7x7LhbN+enArIkgHVTlGzZqz1ohN/5dR0
	 IV1bDB+AR4qz8iCnOSZAMP8KtDE1r5Jc8E/QAirOpItI/ouxaF/3+4EXzBU0u2TFfo/39
	 WXzEvxngjiXBLkQq04TV58xzKL65nyufErWlvHdhjUpNzU74hCd20IT+qSMGjzh4tsT4u
	 Rmpi1eE3EmEoWDZp4UQmJuKEda4H7A3u4B348fsdi7iCICm3vbrtNJ8uWsncGcu8WXl1S
	 VKdlQhSvKTyZFY+hS859IHYi4qhHeTroSK2wacaq/nPeeVvJWQNQODywOxMpZRYSdrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
	b=wRdoSz1kY1uH5W/1IKv8SzXGg4UQI1wcpQAl8avDMZ/SL4RcxAGHT5VXFVLXwx30JEJZ
	 a3GoGBqDSiIs2FzmkRXeshLBUkKQs5JqdZm1BG9RWiCRcJ7i/kkdOlidevcWlkgYnt5ee
	 gqnOL8q7TNxnm93G7hv7zkxGsDlepPnhbMHO19gupchMQPauBeMH1XYmJUZwyj24bh+ea
	 KgiogDMBwRyyrxdxCb9HVdFCEecRWkuCP1C1F655zZkBk6qCghmQ7tau6nzMJVwY9leQF
	 xIqdy4EAZp1WQ3rSl0shllqylQN9Se9MiAXhH+2dphKQsgT6cUOxtNhwIVzFU1l6srA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kXBlsIdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D708606A6B4
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D708606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kXBlsIdA
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so12381cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236517; cv=none;
        d=google.com; s=arc-20260327;
        b=aZhJb3MsT9BRqie5NY6zh7dE5hJCOQEPJDfFAUsqtm1aNampSzOR3Wsi6VVSGFtLJ8
         rJJSfKLaNyuBlH9GZPjc5JymsIcMhRLrcmtMU+WSq3D3L4PTzmIIoDIN5yUf1lw9B5ma
         2bVdu/MG22HRVYVVJfTutiXvwOCAykbrZQh6QUu6UsaJub3Hd7eQEUMGYWZeX629Sal3
         YFXtgP/l9h2Z3mFLTU+AGn6U0RVDUc7pVKv3AdydIDIxhTXWAggqUiLjrOdhB0pvqemj
         08SYowyNDjGSKzem40FS3hWZiBBQecGZf2lmHh6hMVd2rxIu9nsGCWJJpFEQtpeftPcB
         F8yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
        fh=p0HcGDboLN97Rdjlh6q5EYyJsmpUkn8O5ZhSCb17Kl4=;
        b=bh3s0u0liS+ajNCctVB2WroJ/GUWOqMcGBzGCtSFDFg/Y/HeSqK0KV+pwC2bmb6jE8
         ybdBWW6EK2679zVvg+GlrSq1fB+OGC5zdjRRVOrv5jdU1FNz6Dypc5P5hoz4O93Ay6FY
         +zF+zsvHqCuC3s6dpTLFP2MgGENpKdHBQUbmKVfXWHJuzwoVkr2JEpnUsb5nC7y3glM4
         HZ0/OH7kZ31qg4xwXKbQf3slU3ORV/0vQ6FROcEhhk57/sl72W0Zs4rXhPbV8DPkEhxd
         oPdFhkoFxc2BNI/HfX/Vo++v4Fr/h/MYUs59By69FnhNnEl00690rXwDlLjbWF0eyFpT
         RG+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796236517; x=1796841317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
        b=kXBlsIdArSNp6wTqxBa1nAprm3Pa5nhTH01yPLFwb2C0l+C51KwP3lLBhCoixh/nMh
         PAEquKjAVqDXRBmiWmxcQ3IuceYTfS5Nbeg0u65pOoRrk4+pzEUT8vPiHLGfXl4pqVNo
         pCavlPjGUa43p2rn4Gw7nk4my3Kbhs/09lMN6SQDJKn3ppGry6x6ku1w7eLudRrCLosR
         QF1JVnlpGqTI+dyHRojEGUMawd/sq2Zq9eWb+eZQthlQleLEmSdrlKmHgpBuj9Y3Lbtg
         eZlGHaNpHj+tKGXm9u7KM1V00ZvJSzgVEm4kidLik45ZCEpIcdS3cuGoTxQJsyZKnRae
         nrcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236517; x=1796841317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91pjP4rjbGeozwE/DS1KUeHl+lqNnph6RP4r5q7VlyQ=;
        b=B+RpTp0FQ4kHyP5+pAg8eOVzs6QTOsAFBW3p7DQfKLvjhBLucYCpVTS9Z+hCJ9F3tL
         nxiZ5dhAUYpRCwe3mu67nGiYqBL0PD2h+ZgPipa9Xg3kmx0XxM3O3EvSTpcnV96YsiaK
         Ckx3gP0DgENYwJNczbT7MgIYXzTal9XI+0Qy6qthwLsTNMbnvGUQMOYPUnO5DjDqBfjc
         vwZ1b7hhbd0pebQV9b30ohSnLA/VDDHIQlkX3tfe4emOguuKp/U1I0gIfwf6xVUvo7UQ
         ITnQHQEW3MizNVyLmk3htz6VBSBlqJC6SQY6t8kGcTtPp3mO64QhjF7vcgUrbWtHLWLa
         jutw==
X-Forwarded-Encrypted: i=1; AL+hErEHiHzpzhLGLEV/BJPfE9JKOV5QiNz+BX9gQWfHaLQVshSAlq1VUn6ONDswhxoyfAynWaEntgNSxaOq/+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z862/pQrq7sJP3dSvhZyIeSfSDnr+/86GTF1p0thmfJAS7lApUE
	uk3BbNMv/bKCKoXdczfW9cxqK/I3miZNxg7odmhNWyknsTGIJ/YcxBdG11FWbdyGLt3jXP1Ns5f
	ozGMQznWZUuAieFDAzJnoyRYIdVwNoTAcbe9lNTt2
X-Gm-Gg: AZFdTZd4hl4zD3GQtK4P1S0B8b6tiCKmxFU7jNj1tQQkBPK1nfm1mCQYvzoxhKdF/jE
	k/8vMOxqQYcSFfrh1Mc7k+rYyF6PToEZAV1V/eo0oDfdZZi1bzt5vfJo5FL3sHHgK8yAFwLubYJ
	P7Mvt/j/G+ehysAANdIq82l/3CEifL4jSY3HwdEzBsEuS214N0p7w9c6B75GKGXm//jBEHiB8YA
	lXpwvDE2oc8PMaH3EgEkpYzZVP1sPi7WgoRB8aa4Pl24FfTbg6bDdA0yjmw0lHRz0UugB0PEQlb
	6ZFw71PYG+sE9GFiyCtiZz+yqqb/PNoJU7H86o+R4hsX29sAw2pAReXdT2LxpRrtWw9Ux2esLwz
	nMGLR/quOwWejF7C6zYsOqvbZHz64h29MZuugWYAZYEWDfftk5vOiVNJkQ6BA4qZwGYE=
X-Received: by 2002:a05:622a:4d0e:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-55e26f09717mr40161cf.4.1796236516854; Wed, 02 Dec 2026 10:35:16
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
References: <80d983c5713537f5743b69e9b35ced1177e4732e.1795589380.git.irogers@google.com>
 <254fb7a2a935c44c62654f3eaefbbc73e23b455b.1795589380.git.irogers@google.com> <20261202141307.GL2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202141307.GL2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Wed, 2 Dec 2026 10:35:04 -0800
X-Gm-Features: Aa3M54qOOxTGFII9PaUM4kNWCP9WCyXZ5hNuwC3hvhD2WICpKArdIhWtuSPyuas
Message-ID: <CAP-5=fW6L6X7M8r7qX+itSgrf1Z=7D-p6e1Myxn3Dkr-Fs5V6Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] perf test: Add filtered event enabled time tests
 to event-times
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Andi Kleen <ak@linux.intel.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Kan Liang <kan.liang@linux.intel.com>, Thomas Falcon <thomas.falcon@intel.com>, 
	Stephane Eranian <eranian@google.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:13=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Tue, Nov 24, 2026 at 10:52:29PM -0800, Ian Rogers wrote:
> > Extend the "Event times" test suite (tools/perf/tests/event-times.c)
> > with subtests verifying that filtered-out events stay in
> > PERF_EVENT_STATE_ON and do not accrue bogus total_time_enabled:
> >
> > - Task and CPU filtered event times: open a cpu-clock event targeting
> >   both the current thread and one CPU, verifying zero enabled/running
> >   time when enabled on a non-matching CPU (including the mmap userpage)=
,
> >   matching enabled and running times on the target CPU, zero time
> >   accrued after migrating away, and matching times across fork()
> >   inheritance.
> > - Hybrid PMU filtered event times: on systems with multiple core PMUs
> >   (including >2 core types), iterate all core PMUs and verify per-task
> >   core PMU events accrue zero enabled time while running on CPUs
> >   belonging to any other core PMU.
> > - Multiplexed and group filtered event times: iterate core PMUs and
> >   verify flexible events and groups in PERF_EVENT_STATE_INACTIVE
> >   (including siblings promoted to group leader on leader close)
> >   transition back to PERF_EVENT_STATE_ON on context switch and accrue
> >   zero enabled time after migrating to a filtered-out CPU.
> >
> > Reuse struct affinity from tools/perf/util/affinity.{c,h}, hardening
> > affinity__setup() to retry on EINVAL for large kernel cpumasks, adding
> > affinity__has_cpu(), and returning an error status from affinity__set()=
.
> >
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> > v3:
> >   - Try PERF_TYPE_HARDWARE with PERF_COUNT_HW_CPU_CYCLES first on
> >     non-hybrid systems (perf_pmus__num_core_pmus() <=3D 1) in
> >     open_core_pmu_event() before falling back to raw PMU configs, as
> >     spotted by Sashiko on v2:
> >     https://lore.kernel.org/linux-perf-users/c41f98313862f6545863598dcd=
e871cfb80aba59.1795582691.git.irogers@google.com/
> >   - Loop over candidate configs in open_core_pmu_event() and iterate al=
l
> >     core PMUs via perf_pmus__scan_core() in the hybrid and multiplexing
> >     subtests to support hybrid machines with >2 CPU types.
>
> Can the perf build system please also mention the various NO_foo flags
> along with the libs it wants that I'm not going to install?
>
> I always have to grep for a minute before I can build a new perf :/
>
> Build command of the day ended up being:
>
>   make NO_SLANG=3D1 NO_BPF=3D1 NO_PYTHON_MODULE=3D1 NO_JEVENTS=3D1

Sure, I'll put together a patch for tools/perf/Makefile.config so the
missing-library warnings/errors also mention the corresponding NO_* /
BUILD_* flags (they're documented at the top of Makefile.perf, but
having them right in the message avoids grepping).

As a quick note: NO_SLANG, NO_PYTHON_MODULE (when Python/Python.h is
missing), and NO_LIBBPF / BUILD_BPF_SKEL=3D0 (there isn't actually a
NO_BPF flag) are supposed to auto-disable with a warning rather than
failing the build =E2=80=94 only NO_LIBELF=3D1, NO_LIBTRACEEVENT=3D1, NO_JE=
VENTS=3D1
(missing/old Python), and Python < 3.9 for NO_PYTHON_MODULE=3D1 should be
hard errors. If any of those actually failed the build rather than just
warning, let me know which error you hit so I can fix the auto-detection
too.

Thanks,
Ian
