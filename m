Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797547507;
	b=KyHOROOGj0NBE7XpYY6mx7gsxSYZvebTcpyTnH3VkcDOF6IvlyC/gINy5/bvkAA3oWCo
	 +jYP8GmbvsdVLe0ArpdRTf/l+1dcFBBgdz3L5x2uqz7+gEU0oStdTVDD6H98yJqB/m0Xw
	 B9bCQTGL4/HlcbvxU3/2luC+liUBl8kvyMCNMJYbFayVH+q1KnPWObT2EqzUSE0hytPgm
	 FCSVfEqBCq7OLiuk+E5sy9Gxji89t9Cl8SF5pBTusx4f8nAonHVoNlL48+Az802wmWEsb
	 zzCf1ywd0LwRsAlberAV3uOsl1xwHWcD/TFnzxTz5hxbOBgupKX4gEBq91qkszOuZGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
	b=W6yJcPk4/xeit8orKNKS0z7SCEHIyVH83S0t4kbYHOglFtBFfsmxQV3ipywdihyzxDRn
	 x+sC1ike+KktO11sFruFhm7kgWytolaQHOSDUoZjTGoanT3E8eng6yetcPDaM95hncNIa
	 Qwn0Bt0en+2yDta3CR+kSq6Ebd+G7dyVopWwLeyl25NL1AN81khFQ54V3B01qjilTyeDK
	 U6GOzX1Q22fulg1U+P5bSZNhzQ4EqZBDhyc77yWRiLd9qk2sO0Qi/a3emF2tPeZ5FEEAl
	 sMJqClj3abxJlZu4iFTPzWLGfjwtG7iglWbzpQyssd3K8jGKJ50MKpVCR1tTZeytLkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jbel22Dp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A70606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A70606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jbel22Dp
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso21130c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:45:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797547505; cv=none;
        d=google.com; s=arc-20260327;
        b=mCOzf3UchK00LGBrDwUPaF7W3E80G9EagUzyCOWSqnRP2zHiaUDt+xaKnhBnDi+8X1
         thVcEaBtcCgNa6Kapymsnx3kub7a4p5eWsLqvrW+N2omcB+ov6nTXjcIZMwR+Wsm5krU
         eOAWq5jdpofmwCE6rygVPJGDc0VgHTkfMUfmLjamXPG5Uxau/P6Zyp1sHRgDOeO2hMEF
         NasUHx0ARs5hQwN9tRosJ0g1qj51FqcAzb1yigapEdT5oHFYPzC4A2H/8Hsu+J5JInb3
         heU2I7l0EN0Gs5Ig7tZnsolPfiozEQ+TwrztSmo5ofdTCifc9npXnzVTvl3g4NU35mrk
         M1Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
        fh=4tzwyisFDOJ1TD5HLvvsroHPNsI5T2qH2sQ7SPA65xQ=;
        b=DBE0nSzZFvG5eVykB5VQt6W+zFXNvz8oHeFA6dStOMc/gy6u8RYdEhsA7RYKA7VyUW
         HM7g4i3fs7HsdzvA3UGkx77nGyExxkd9D5jj770c/ABcuJvRWVtrayISzyLnA9nd9PPO
         fRQETXAOxEFzPMemJKsrwVXJk8OIJ/rorgg+3vw2NGrQi7ZJJtveJdCMQGGgaJl6TnTd
         fpAP57/QBNSZr158riaQPYxJEAGa87+dtRqfCxs7YcmrsAgFuv5AdJIViyEgCbETi3Qp
         FW/HbBV5V/Abvv8XItEaryeqLHWTEqRxsyunacfE7RBpVg9UTnWTKSlWWiWsBZdVypr9
         6J5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797547505; x=1798152305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
        b=Jbel22DpnXZ/MNC7QrEXlJvuMebCUqUhsqOZuzTAv/ky/RUyoj42cV5osBQaku4DdW
         K00d/DoYQvK7/r8mmrCWmlAYDfg12oTDxiHv2lYjscxPfYAwIX86Tg+zIDt4/LPnv3D5
         RHt3OXNvYPBc8+hnCiLqgTofAwXg5cgD5MggT38WiZr4Awok1bgtRtsu+oH50Y06FzP2
         L0yMDM9Jy41cFooE3JApmgMAKBmaaH2tC1eE4kQoE0RdoPY9dGkDU9sPsEO4HLChRfeQ
         J0u4sIOyEwJy9XkA7nd1o6N/O/+9S9qG62hdk/ir7YyJZEavLvBRqYzYSmHhuJ7/c4AI
         Gv8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547505; x=1798152305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
        b=PCANI3AtOoPnI7rLjWE/4VMkFxd42uiRkZMcbU3OrnsTxI+LEnb+/jhctppTetsl+c
         tmGLpr0Fs0LIquVIP3vKNhLKefL2K/jW9bZX0jsA0TCakAu0d0xdL6yMsBfaewy8E65w
         UaNPAsFwfecO/8KJs4XJTX5cCQtiePQsTZsPJ+EAjmzTQ0Ibiz143uLZCja/l4P4Xw0Q
         FZrVkAz5117GfWeWMlsGXO5rEmg7efQd/oEoB4FF1KNizMI9iCEnEozJYN6GA1xih5lE
         q9wFxF7Es/CtwTvLNQFHhMzcWO8/AlbqNUjBZTjhcFm3w7u4sGn88h3Nb8HcfZFVUJ/I
         rwtw==
X-Forwarded-Encrypted: i=1; AL+hErG0ZONZ5PZdQ+NI91zx7OKpacfmYBeMUmJBKhEchASmAzZX4lJ+vT1N9n10XU5KOrO2AOKlmR9+3HYx8uI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsjvmnQmw1Nu4Tfj3v03+P+LwyHu+eXntrhFEgsPp5OrByUfDA
	f0DQwtGLiu6TB9MFGVc0ePzi27P47PIPP1ikuZPMVwDrX3O8v5lz7L9WcPB5fo/sE9/VEXpkSDF
	sHJHlcJd6UO/YHHkSXLttOkdoQ6AIbp+UNjFj5MyS
X-Gm-Gg: AZFdTZd4Jf9m9hqawFSr9c/XeCe/WmykMNWkFbZo93ntgF/JCZ/6oM3L8DWP00dzzRA
	7OvzaC/F/vmdkjwwNVgiB3kI+GjejONvqbIWmWfHZ+g3sJFtEGq/05N0awNRz7ee515dDjUcWx/
	Rg8GTyx1zsJzcSDOmntdn0NMtfuvjh9RY517nPf5I6OTAYPYzVI3bwpXTE97s7cGgNQJ+mVgPcL
	anwsnod0HI6n8mKi5bwdtLb3CAeKKUAGuG51y7dZKvLkK+JqPqHDjEZ6cD+Hvs6gjeWGHQV8uHB
	XoWFHAmsFqHlouvhjP202RIokCgk4Vg9OMSME7u/WdKHZB3732cxmfgXeo+MCk4OG81w2Fq93PW
	QPMzNXeh/yrhrEyo1gYQM+w/zZ/bsb1eIge7VvIcZvzM1oPpT5qOXX4pQYbzDeuCvrkeTMi26rN
	qcHQ==
X-Received: by 2002:a05:701b:4586:20b0:1b6:f9b:bdf9 with SMTP id
 a92af1059eb24-1bad0c0347dmr4568219c88.11.1797547504013; Thu, 17 Dec 2026
 14:45:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111183209.1892421-1-ctshao@google.com> <av6k5QSkHPLjCyp7@google.com>
In-Reply-To: <av6k5QSkHPLjCyp7@google.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Thu, 17 Dec 2026 14:44:26 -0800
X-Gm-Features: Aa3M54qedc1pWwvCRPq669AHa2OT5py0Px4LY2h2fX9nsxsy6dCX2JTRqmfCm9A
Message-ID: <CAJpZYjVJ-A-=hdJGAUw4vCpm1nxW1DF3esvZjZfVBeidN91YHQ@mail.gmail.com>
Subject: Re: [PATCH v8] perf stat: Include PMU name and split uncore events
 per PMU in metric-only JSON output
To: Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:27=E2=80=AFPM Namhyung Kim <namhyung@kernel.org>=
 wrote:
>
> Hi CT,
>
> On Wed, Nov 11, 2026 at 10:32:09AM -0800, Chun-Tse Shao wrote:
> > When running `perf stat` with `-A` (--no-aggr) and `--metric-only` in
> > JSON output mode (`-j`), `perf stat` evaluates metric expressions
> > across all matching PMUs (including uncore PMUs like `uncore_iio_0`,
> > `uncore_iio_1`, etc.).
>
> What about other outputs like stdio and csv?
>
> Thanks,
> Namhyung

Hi Namhyung,

Sorry for the late reply. I would like to focus on JSON output first
which I am more familiar with. Will take a look csv and stdio later to
see what can be done.

To Ian, can you help me to review it?

Thanks,
CT

>
> >
> > However, `perf stat` previously formatted JSON output by printing only
> > "cpu" : "<id>" and grouping all metric values on a single line per CPU
> > without identifying which PMU instance evaluated each metric. As a
> > result, when an uncore event spans multiple PMU boxes, `perf stat`
> > printed repeated, ambiguous metric keys without PMU names.
> >
> > Fix this by:
> > 1. Including "pmu" : "<pmu_name>" in print_aggr_id_json in metric-only
> >    AGGR_NONE mode (-A) when evsel->pmu is a non-core hardware or hybrid
> >    PMU. Software and tool events don't belong to a hardware PMU instanc=
e
> >    and so are not labeled.
> > 2. Starting a new JSON metric line in AGGR_NONE mode (-A) whenever the
> >    PMU name changes, so that a line only has metrics from the PMU it is
> >    labeled with.
> > 3. Opening a metric line only for events that have a metric, as other
> >    events print nothing in metric-only mode. This avoids spurious lines
> >    like {"cpu" : "0", "pmu" : "tool"} for events like user_time, while
> >    metrics on tool events, like tma_info_system_time (duration_time),
> >    are still printed with the line prefix.
> > 4. Updating perf_json_output_lint.py to recognize the new "pmu" key in
> >    the JSON test suite.
> >
> > Before the fix:
> >   $ perf stat -M iio_bandwidth_read -a -A --metric-only -j -I 1000
> >   {"interval" : 1.001017947, "cpu" : "0", "MB/s  iio_bandwidth_read" : =
"0.0", "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "22=
.5", "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.2"=
, "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.0", "=
MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.0", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >
> > There is no way to determine which uncore device generated the metrics.
> >
> > After:
> >   $ perf stat -M iio_bandwidth_read -a -A --metric-only -j -I 1000
> >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_0", "MB/s=
  iio_bandwidth_read" : "0.0"}
> >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_1", "MB/s=
  iio_bandwidth_read" : "0.1"}
> >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_11", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >   ...
> >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_0", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_1", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_11", "MB=
/s  iio_bandwidth_read" : "0.0"}
> >
> > Assisted-by: Gemini:gemini-3.1-pro-preview
> > Signed-off-by: Chun-Tse Shao <ctshao@google.com>
> > ---
> > v8:
> >   - Gate "pmu" output in print_aggr_id_json() on metric-only mode and
> >     skip software PMUs via perf_pmu__is_software(), keeping plain
> >     `perf stat -a -A -j` unchanged and avoiding splitting default
> >     metrics onto a separate "software" line. (Hang Zhengyang)
> >   - Rebase onto the latest perf-tools-next.
> > v7: lore.kernel.org/20261030192537.3079368-1-ctshao@google.com
> >   - Pass the evsel to print_metric_begin() explicitly from all callers
> >     instead of falling back to evlist__first(). (Ian)
> > v6: lore.kernel.org/20261027203115.2647914-1-ctshao@google.com
> >   - Open metric lines for events that have a metric instead of skipping
> >     tool events, so metrics on tool events (e.g. tma_info_system_time)
> >     keep the line prefix and are terminated properly. (Sashiko)
> >   - Split JSON lines only when the shown PMU name changes. Tool event
> >     metrics are no longer mislabeled with an uncore PMU name, and the
> >     STD and CSV output are no longer split.
> >   - Rebase onto the latest perf-tools-next.
> > v5: lore.kernel.org/20260811230518.3360-2-ctshao@google.com
> >   - Fix perf test "perf stat JSON output linter" failure.
> > v4: lore.kernel.org/20260804210659.112192-1-ctshao@google.com
> >   - Fix the line splitting issue, causing spurious empty {"pmu": "tool"=
}
> >     objects and order-dependent PMU mislabeling.
> > v3: lore.kernel.org/20260729170416.41904-1-ctshao@google.com
> >   - Add before the fix output.
> > v2: lore.kernel.org/20260715203055.2981363-1-ctshao@google.com
> >   - Fix print_metric_begin() initialization in print_no_aggr_metric()
> >     to ensure tool events always open lines cleanly.
> >
> >  .../tests/shell/lib/perf_json_output_lint.py  |  1 +
> >  tools/perf/util/stat-display.c                | 79 ++++++++++++++++---
> >  2 files changed, 68 insertions(+), 12 deletions(-)
> >
> > diff --git a/tools/perf/tests/shell/lib/perf_json_output_lint.py b/tool=
s/perf/tests/shell/lib/perf_json_output_lint.py
> > index 8cde22ac9d97..0a16cae92766 100644
> > --- a/tools/perf/tests/shell/lib/perf_json_output_lint.py
> > +++ b/tools/perf/tests/shell/lib/perf_json_output_lint.py
> > @@ -65,6 +65,7 @@ def check_json_output(expected_count):
> >        'metricgroup': lambda x: True,
> >        'node': lambda x: True,
> >        'pcnt-running': isfloat,
> > +      'pmu': lambda x: True,
> >        'socket': lambda x: True,
> >        'thread': lambda x: True,
> >        'unit': lambda x: True,
> > diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-disp=
lay.c
> > index b337cc23f413..6c9358b64b38 100644
> > --- a/tools/perf/util/stat-display.c
> > +++ b/tools/perf/util/stat-display.c
> > @@ -1,6 +1,7 @@
> >  #include <stdlib.h>
> >  #include <stdio.h>
> >  #include <inttypes.h>
> > +#include <string.h>
> >  #include <linux/string.h>
> >  #include <linux/time64.h>
> >  #include <math.h>
> > @@ -23,6 +24,7 @@
> >  #include "pmu.h"
> >  #include "pmus.h"
> >  #include "tool_pmu.h"
> > +#include "metricgroup.h"
> >
> >  #define CNTR_NOT_SUPPORTED   "<not supported>"
> >  #define CNTR_NOT_COUNTED     "<not counted>"
> > @@ -361,9 +363,34 @@ static void print_aggr_id_csv(struct perf_stat_con=
fig *config,
> >       }
> >  }
> >
> > +/*
> > + * In no-aggregation metric-only mode, JSON output includes the PMU na=
me of
> > + * non-core hardware and hybrid events so that metrics from different =
PMU
> > + * instances, like uncore_iio_0 and uncore_iio_1, can be told apart. S=
oftware
> > + * and tool events don't belong to a hardware PMU instance and so are =
not
> > + * labeled.
> > + */
> > +static const char *json_pmu_name(const struct evsel *evsel)
> > +{
> > +     if (!evsel || !evsel->pmu || perf_pmu__is_software(evsel->pmu))
> > +             return NULL;
> > +     if (evsel->pmu->is_core && !evsel__is_hybrid(evsel))
> > +             return NULL;
> > +     return evsel->pmu->name;
> > +}
> > +
> > +static bool json_pmu_name_changed(const char *name, const char *prev)
> > +{
> > +     if (!name || !prev)
> > +             return name !=3D prev;
> > +     return strcmp(name, prev) !=3D 0;
> > +}
> > +
> >  static void print_aggr_id_json(struct perf_stat_config *config, struct=
 outstate *os,
> >                              struct evsel *evsel, struct aggr_cpu_id id=
, int aggr_nr)
> >  {
> > +     const char *pmu_name;
> > +
> >       switch (config->aggr_mode) {
> >       case AGGR_CORE:
> >               json_out(os, "\"core\" : \"S%d-D%d-C%d\", \"counters\" : =
%d",
> > @@ -397,6 +424,11 @@ static void print_aggr_id_json(struct perf_stat_co=
nfig *config, struct outstate
> >                       json_out(os, "\"cpu\" : \"%d\"",
> >                               id.cpu.cpu);
> >               }
> > +             if (config->metric_only) {
> > +                     pmu_name =3D json_pmu_name(evsel);
> > +                     if (pmu_name)
> > +                             json_out(os, "\"pmu\" : \"%s\"", pmu_name=
);
> > +             }
> >               break;
> >       case AGGR_THREAD:
> >               json_out(os, "\"thread\" : \"%s-%d\"",
> > @@ -1010,13 +1042,16 @@ static void print_counter_aggrdata(struct perf_=
stat_config *config,
> >               fputc('\n', output);
> >  }
> >
> > +/*
> > + * Start a metric-only line. @evsel only provides the line prefix: the
> > + * aggregation id, the PMU name in JSON (see json_pmu_name()) and the =
cgroup.
> > + */
> >  static void print_metric_begin(struct perf_stat_config *config,
> > -                            struct evlist *evlist,
> > +                            struct evsel *evsel,
> >                              struct outstate *os, int aggr_idx)
> >  {
> >       struct perf_stat_aggr *aggr;
> >       struct aggr_cpu_id id;
> > -     struct evsel *evsel;
> >
> >       os->first =3D true;
> >       if (!config->metric_only)
> > @@ -1031,7 +1066,6 @@ static void print_metric_begin(struct perf_stat_c=
onfig *config,
> >               else
> >                       fprintf(config->output, "%s", os->timestamp);
> >       }
> > -     evsel =3D evlist__first(evlist);
> >       id =3D config->aggr_map->map[aggr_idx];
> >       aggr =3D &evsel->stats->aggr[aggr_idx];
> >       aggr_printout(config, os, evsel, id, aggr->nr);
> > @@ -1069,7 +1103,7 @@ static void print_aggr(struct perf_stat_config *c=
onfig,
> >        * Without each counter has its own line.
> >        */
> >       cpu_aggr_map__for_each_idx(aggr_idx, config->aggr_map) {
> > -             print_metric_begin(config, evlist, os, aggr_idx);
> > +             print_metric_begin(config, evlist__first(evlist), os, agg=
r_idx);
> >
> >               evlist__for_each_entry(evlist, counter) {
> >                       print_counter_aggrdata(config, counter, aggr_idx,=
 os);
> > @@ -1095,7 +1129,7 @@ static void print_aggr_cgroup(struct perf_stat_co=
nfig *config,
> >               os->cgrp =3D evsel->cgrp;
> >
> >               cpu_aggr_map__for_each_idx(aggr_idx, config->aggr_map) {
> > -                     print_metric_begin(config, evlist, os, aggr_idx);
> > +                     print_metric_begin(config, evsel, os, aggr_idx);
> >
> >                       evlist__for_each_entry(evlist, counter) {
> >                               if (counter->cgrp !=3D os->cgrp)
> > @@ -1131,7 +1165,8 @@ static void print_no_aggr_metric(struct perf_stat=
_config *config,
> >
> >       perf_cpu_map__for_each_cpu(cpu, all_idx, evlist__core(evlist)->us=
er_requested_cpus) {
> >               struct evsel *counter;
> > -             bool first =3D true;
> > +             const char *line_pmu =3D NULL;
> > +             bool line_open =3D false;
> >
> >               evlist__for_each_entry(evlist, counter) {
> >                       u64 ena, run, val;
> > @@ -1146,12 +1181,32 @@ static void print_no_aggr_metric(struct perf_st=
at_config *config,
> >                               if (config->aggr_map->map[aggr_idx].cpu.c=
pu =3D=3D cpu.cpu)
> >                                       break;
> >                       }
> > +                     if (aggr_idx >=3D config->aggr_map->nr)
> > +                             continue;
> >
> >                       os->evsel =3D counter;
> >                       os->id =3D aggr_cpu_id__cpu(cpu, /*data=3D*/NULL)=
;
> > -                     if (first) {
> > -                             print_metric_begin(config, evlist, os, ag=
gr_idx);
> > -                             first =3D false;
> > +
> > +                     /*
> > +                      * Only events with a metric print something in m=
etric-only
> > +                      * mode, so let the first of them open the line. =
For JSON,
> > +                      * start a new line when the PMU name changes so =
that all
> > +                      * metrics on a line share the same "cpu" and "pm=
u" prefix.
> > +                      */
> > +                     if (config->iostat_run ||
> > +                         metricgroup__lookup(evlist__metric_events(evl=
ist), counter, false)) {
> > +                             const char *pmu_name =3D json_pmu_name(co=
unter);
> > +
> > +                             if (line_open && config->json_output &&
> > +                                 json_pmu_name_changed(pmu_name, line_=
pmu)) {
> > +                                     print_metric_end(config, os);
> > +                                     line_open =3D false;
> > +                             }
> > +                             if (!line_open) {
> > +                                     print_metric_begin(config, counte=
r, os, aggr_idx);
> > +                                     line_pmu =3D pmu_name;
> > +                                     line_open =3D true;
> > +                             }
> >                       }
> >                       val =3D ps->aggr[aggr_idx].counts.val;
> >                       ena =3D ps->aggr[aggr_idx].counts.ena;
> > @@ -1160,7 +1215,7 @@ static void print_no_aggr_metric(struct perf_stat=
_config *config,
> >                       uval =3D val * counter->scale;
> >                       printout(config, os, uval, run, ena, 1.0, aggr_id=
x);
> >               }
> > -             if (!first)
> > +             if (line_open)
> >                       print_metric_end(config, os);
> >       }
> >  }
> > @@ -1523,7 +1578,7 @@ static void print_cgroup_counter(struct perf_stat=
_config *config, struct evlist
> >                               print_metric_end(config, os);
> >
> >                       os->cgrp =3D counter->cgrp;
> > -                     print_metric_begin(config, evlist, os, /*aggr_idx=
=3D*/0);
> > +                     print_metric_begin(config, counter, os, /*aggr_id=
x=3D*/0);
> >               }
> >
> >               print_counter(config, counter, os);
> > @@ -1573,7 +1628,7 @@ void evlist__print_counters(struct evlist *evlist=
, struct perf_stat_config *conf
> >               } else if (config->cgroup_list) {
> >                       print_cgroup_counter(config, evlist, &os);
> >               } else {
> > -                     print_metric_begin(config, evlist, &os, /*aggr_id=
x=3D*/0);
> > +                     print_metric_begin(config, evlist__first(evlist),=
 &os, /*aggr_idx=3D*/0);
> >                       evlist__for_each_entry(evlist, counter) {
> >                               print_counter(config, counter, &os);
> >                       }
> > --
> > 2.56.0.542.g3ef89b7020-goog
> >
