Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478380;
	b=QOEKeFiXDfE8iJYeKiaRDVoQhREE1mi5WBB9XzRK+SF/DDn/asmlOhwW7ISFMWIfkEQ9
	 pjZ5tYcsWt6vNapbMNqIJeDlBzisciUe6FkqLdNub8Gn6EXFrWDtQJHCV/ldBnFE+ckId
	 t6h6gEzwS93rpeSEU361CPy3r3cb/r7DRLym50HiEfdJmCG5oS1bxS/qWsveAZdFExXkH
	 qCGjPZ0Vb8GnSzNY0Q7T0L/LunVkuh9fJQ1n1Li22kASZipUg3V2WMVQ3xEMHcD4WR18X
	 ihl7VvmDNRobGm2RxdjnkkahAlX7Wpyk5ddyljrwo4BTAoSC7ykPgpQbU4QJjBdNXiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
	b=dQrEhRLIXczQD19wAnzv1dFhAsBwnsXwgK4LjT+P8mzLja1yulajfG3guvvEFJKCw3GC
	 fnN9GdJMFpE1PtFWPoDPbf8njTWYrOU2X5vLfijMk28Fs3WQtGlCG88JbxoLT6O20Mlc1
	 va7mOqzPOj8aGmXACgtKp4g7coY5K0JLtrIdzRMxzcFRyNlxlA+C2csPw4cr27R1NfRKb
	 DFXEWS3EjCvDyYN2vnqhEFVprx6rjASgNbWPNdGOuROzQ0RhbyAbHmI4Pq18Bmn6tBTr9
	 uYXsGTRbSExpLNqObMwLIqhi6myxBTjMeyk+avKpgBBDDuN53tnM7o9wQLPVf3XEqHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kV05lUkG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62529606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62529606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kV05lUkG
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560369c1dbbso158161cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:33:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478379; cv=none;
        d=google.com; s=arc-20260327;
        b=HcuxWMKV0abETsNskb4fFJLI9fd0r+D3VerJ4yqq4OijIxfuK7mJCTStVSMXYPX3eX
         bwMzsS9A9wXAJ6hiCwO6XoFD79F8TvF10NHHHuC9pT2XN52pBwMfNypmX98jnBcOXUpo
         bfcgducLPQq4tCQRpf+N8j2VROrIDSJ9SMJRRZ4ig9+Hqfnohh9AzaDRWX+QF66dMLYQ
         aFam4r1M0Dj7NI3T9dU//mYm6a1iMa0PD0XT2UfCpqEgR266C1VTwV1YUT+4mvt3efPO
         9a6p51Ul2fT/gysN9AJbfu590IKeKBLPJR60wiT0C4bvBhfat0NZ31Q410JXGUA+GPlq
         6fcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
        fh=rJxNGszVFSnNXNVbPbWBm18eeS/6VJjVEJCg8x2Nz00=;
        b=BA7PpC7jMTRLzb11/XNYTWUnc+BlgGcJq7Y51X5ttxkuArYUqwwtkCAouyn05t/FJy
         cRYLt+Cp85q64T7MM84HEAcKSQTIOcNUW7rGatxfGWjdQFqP7yBQRvyA2rR0Ofz/qJQW
         FjkCkXvkd6eqsEeIee280wRE3TEJIJSYGxcrstVdXY1N7olTxn3grSTIFhpKn3kPnge1
         MT9OZ52+kKlIi0R8i2nMkB1lN68qJZr46H152mA+yqPOxJKK6v1WeP8lU4ef7N3hmYf8
         4L+a8WXKpTX0K5GFnJdTpfT+VxJgNvQgfLcPonCzlB1icfe8nLSqPU8vjoGU7+Jgz8fx
         MCcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478379; x=1798083179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
        b=kV05lUkGD4bl1WJRq/qP1fuNA/bPpfdSro96I5bb5eYj/mx+4wEfJQWmFOwGVetOwy
         J+SlnE8CNW/LJHetUmks6tljENBATIh1BNNPJ6PeSBX9APjwil3+bdfgFCOY4bGViD1t
         DA4nDduuBss5vrG3M4sbcm0OC/WMMfEfY/VuUzKur+BKvmyTPvzBILVlpu5IsInGVDFy
         LFMs0JbwWhtOTSy+2Gp7r3CtYGvNbdlJcAC5FvX/QVC/h6FC18NOF6upyxmtqg5faL2V
         b3lkMRtnQGGiwuMTZd0KhwI9lYARaZs3VGCU1zpx2XjgToDR4HnJMDzvVfRwbP6cJTJI
         sXWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478379; x=1798083179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
        b=PmC48l+yLtQu+fQQEzOm9W9d2dW1l+qdSGs6DEQg9WNicjVjQAe9kjmVdNOqArlMJQ
         uuJTVCAtoN7Bw44SOq+b2t8K5GVVTPEECmXoeoNgHo8h9/HfhEZK1p/AdpdgisvbDs0N
         ySaF8eaBF/ElHOX0jkeLQqqDTU5ppBvxBEJ2YxRJ7VmtOzKhxAj6ommIh3gRg+F4rV+L
         z5vSpkMjhde2PqUFGqJ8UG8kT5a2+wcG51reXKfRJnCuao2kSqJrmMtTz6LOYfG8iNue
         C6ZfYSOtT2uw6ABpYwD88CEnknvk/hWr274g+GF8lwtbJnuY07E/IQWn3ox8o8wwI1TN
         0+WA==
X-Forwarded-Encrypted: i=1; AL+hErHq/3yMVLad8ZJ3lDH60JtvUWX77kaG4p27STYJ5PT5bTAqBv/yyj8S1tu5mkim+2he9eCRH2axxZdQ9Hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHkhIMaKdYdQmk9hsyZyG+X33V54QVNM9w5SHolJUKg+UEbynC
	aXLpJcvUxhKY5djsReor3hHEPkKw97L7Fhb3oyNhcUx6OVFXDeH7qHXLWIGDxJNj1oqLdnoqX7j
	IoiWWXM2YRDYM0tRIwLvgAzMpChV+MncV+jJegi8a
X-Gm-Gg: AZFdTZfOG5DEqMy7vJwQYulthgA73a35UzHcUHlf9bHOlYZLQLNDMxo5TS1IQMro86n
	BGSDYy8m7JeqP7DbSDGlxY7NA4/GbRdNvAMnopc04Q2n0GmG75hBsUlZ6ddFG0Qaqo1rWgGlM5i
	KGwOBFjUbKqAQZe3rDQWQZSrc/zZRMAKKROsuLMlGrd3mU5aynEOqMwv8tfADQjYbqPYTx8qO2S
	SFhF8c4Gb1xk+nU6OK3MRtotGCffNGWO61reDAn46MTE7UN6ALykeGv6Nt6C7xYdClYylZocW8d
	a0mGb4X39fMGu+hx+ozOn9P5yV5cDzOio8ErhLNkmIiiw5l7ch9/VeIVMILizbYsQ8JbOeo6Q9c
	Fb9FwEx5EaHvFpdueflCoqzEhNMZNaW/t7ah2SAcf/wu96Df7GRP+odlPjQ==
X-Received: by 2002:a05:622a:5e0e:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-56049fef42dmr7216281cf.4.1797478378535; Wed, 16 Dec 2026
 19:32:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com> <ayLU4siZtE4vUEzw@google.com>
In-Reply-To: <ayLU4siZtE4vUEzw@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:32:46 -0800
X-Gm-Features: Aa3M54rB6vnaBSo7D6gzqo0YYOmAMLM88sPog8yHgnPjNhYHIwmhMtW0gudfFg0
Message-ID: <CAP-5=fWLHsgdqkdJvvR4q+i+GRkbVrfx4Zw63ZfpcLfyWeg+ig@mail.gmail.com>
Subject: Re: [PATCH 00/16] perf parse-events: Add core, cluster, die, socket,
 and node topology modifiers
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Perry Taylor <perry.taylor@intel.com>, Dapeng Mi <dapeng1.mi@intel.com>, 
	Sandipan Das <sandipan.das@amd.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:13=E2=80=AFAM Namhyung Kim <namhyung@kernel.org>=
 wrote:
>
> Hi Ian,
>
> On Tue, Dec 15, 2026 at 11:44:41PM -0800, Ian Rogers wrote:
> > This series adds CPU topology event modifiers (core, cluster, die,
> > socket, and node) modeled on the existing cpu=3D modifier, together wit=
h
> > the supporting group-splitting, x86 topdown slots, perf stat metric
> > display, and unit test changes needed to use them safely in event
> > groups and metrics.
> >
> > Each new modifier accepts a numeric ID or range/list (for example
> > amd_df/config=3D0x7,socket=3D0/, instructions/socket=3D0,core=3D0/, or
> > cycles/node=3D0-1/) and filters the CPUs an event is opened on by
> > matching core_id, cluster_id, die_id, physical_package_id, or NUMA
> > node. Repeated modifiers of the same dimension are unioned, while
> > distinct dimensions are intersected with each other and with the PMU's
> > CPU mask (or any cpu=3D modifier). If a PMU defines its own sysfs forma=
t
> > attribute or event alias with the same name (such as hv_24x7's "core"
> > format and "core=3D?" parameterized aliases, arm-ccn's "node" format, o=
r
> > legacy "cpu/node/"), the PMU's definition takes precedence so existing
> > events and modifiers are never shadowed or replaced.
>
> Can you please share some examples with full command line and output?
> That'd be helpful to understand what is going on.  I think any user
> visible changes should come with examples. :)

Hi Namhyung,

That's a good suggestion. My current development machine is single
core, single socket, single NUMA node, etc. but I can gather an
example from a larger more complex machine. The intent is that if a
socket is virtual CPUs 0 to 81, then saying `socket=3D0` will match
saying `cpu=3D0-81` which is an existing functionality.

Thanks,
Ian

> Thanks,
> Namhyung
>
> >
> > Overview of the patches:
> >
> > - Patches 1-2 (cpumap helpers):
> >   Add cpu_map__filter() for predicate-based CPU map filtering, and make
> >   cpu__setup_cpunode_map() idempotent and lazily initialized from
> >   cpu__get_node() so event parsing can query NUMA nodes without prior
> >   explicit setup.
> >
> > - Patches 3-6 (per-event CPU maps, group splitting, and topdown slots):
> >   Intersect user_cpus with non-uncore pmu_cpus in __add_event() so
> >   parse-time passes see effective CPUs; ensure
> >   __perf_evlist__propagate_maps() initializes empty pmu_cpus even when
> >   evsel->cpus is already set; track group_cpus so hardware groups split
> >   when event CPUs differ; and insert x86 topdown slots events per PMU
> >   and CPU map.
> >
> > - Patches 7-10 (parse-events plumbing and topology modifiers):
> >   Isolate parse errors across multi-PMU probing; support cpu=3D on
> >   breakpoints and reject missing values; support PE_TERM values and
> >   fallback term names in PMU config; and implement core, cluster, die,
> >   socket, and node modifiers with PMU format/event precedence and
> >   perf-list.txt documentation.
> >
> > - Patches 11-12 (perf stat display for split-CPU metrics):
> >   Gate the NMI watchdog hint on counters actually monitoring the querie=
d
> >   aggr_cpu_id, and cache per-evsel monitored aggregation bitmaps on
> >   struct perf_stat_evsel so should_skip_zero_counter() preserves a
> >   metric's primary display counter when constituent metric events
> >   monitored the queried bucket without repeated evlist scans.
> >
> > - Patches 13-16 (tests):
> >   Add unit tests for CPU-based group splitting, topology modifier
> >   parsing, synthetic-sysfs PMU modifier precedence, and split-CPU
> >   metric display.
> >
> > Testing:
> > - Verified with normal and ASAN WERROR=3D1 builds, per-commit bisect
> >   builds, checkpatch.pl, kernel-doc -none, ASAN/LSAN unit tests, and
> >   perf test as root on a single-socket hybrid x86 machine (cpu_core +
> >   cpu_atom).
> > - Live multi-socket hardware (e.g. perf stat -a --per-socket on a 2P+
> >   system) was not directly tested; multi-socket metric display behavior
> >   is covered via synthetic aggregation unit tests in
> >   tools/perf/tests/parse-metric.c.
> >
> > Tool-assisted development (Documentation/process/generated-content.rst)=
:
> > - Drafted and iterated with an AI coding assistant across the
> >   implementation, kernel-doc comments, unit tests, and cover letter,
> >   following design review and testing by the author.
> >
> > Ian Rogers (16):
> >   perf cpumap: Add cpu_map__filter()
> >   perf cpumap: Make cpu__setup_cpunode_map() idempotent and call lazily
> >   perf parse-events: Intersect user CPUs with non-uncore PMU CPUs in
> >     __add_event()
> >   libperf evlist: Populate empty pmu_cpus even when evsel->cpus is set
> >   perf parse-events: Split hardware groups when event CPUs differ
> >   perf x86 evlist: Insert topdown slots per PMU and CPU map
> >   perf parse-events: Isolate parse errors across multi-PMU probing
> >   perf parse-events: Support cpu=3D on breakpoints and check missing
> >     values
> >   perf parse-events: Support PE_TERM values and fallback term names in
> >     PMU config
> >   perf parse-events: Add core, cluster, die, socket, and node modifiers
> >   perf stat: Gate NMI watchdog hint on counter matching aggr id
> >   perf stat: Check metric constituent events in
> >     should_skip_zero_counter()
> >   perf tests parse-events: Add tests for CPU-based group splitting
> >   perf tests parse-events: Add tests for topology modifiers
> >   perf tests pmu: Add tests for PMU topology modifier precedence
> >   perf tests parse-metric: Test metric display with split-CPU events
> >
> >  tools/lib/perf/evlist.c                |  15 +-
> >  tools/perf/Documentation/perf-list.txt |  20 +
> >  tools/perf/arch/x86/util/evlist.c      |  64 ++-
> >  tools/perf/tests/parse-events.c        | 547 ++++++++++++++++++
> >  tools/perf/tests/parse-metric.c        | 220 ++++++++
> >  tools/perf/tests/pmu.c                 | 308 +++++++++-
> >  tools/perf/util/cpumap.c               |  85 ++-
> >  tools/perf/util/cpumap.h               |   3 +
> >  tools/perf/util/evsel.c                |   4 +
> >  tools/perf/util/evsel.h                |   2 +
> >  tools/perf/util/parse-events.c         | 754 ++++++++++++++++++++++---
> >  tools/perf/util/parse-events.h         |   6 +
> >  tools/perf/util/parse-events.l         |   5 +
> >  tools/perf/util/parse-events.y         |  19 +
> >  tools/perf/util/pmu.c                  |  26 +-
> >  tools/perf/util/stat-display.c         | 339 ++++++++++-
> >  tools/perf/util/stat.c                 |   8 +
> >  tools/perf/util/stat.h                 |  32 +-
> >  18 files changed, 2302 insertions(+), 155 deletions(-)
> >
> >
> > base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
