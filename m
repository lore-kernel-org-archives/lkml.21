Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797550104;
	b=LkoUTEZx/77gNrnQc03N5BLOpGtYPTsmQzFCmraI+8elJOT6AtZW6a3gE/T1/QBjwvHV
	 311BEtABekVmf51pHLxCjtjadIi/cI7iazn0XnlG9U9bL41eBOKoWJQ6zb1iO16UQ4FvU
	 H6cm9hROsyv0yQ3YzbNwyIYVAxAViEBxqW4EjOPhQyr6DuZH5UfOGfRwbLG51yRXJE4e0
	 rBGs9snTJcl1+/wPu7LkhJ5hhpjt/Ekvsi9j6SNUfx8OxTdwVvtSnJSdzzktwhSMZVDRf
	 WwQCXMMee+yN/5N/shksrXRm5tCh4/HHgL5vfbYQ0rZy/EukUSJ1CfCMKipf3GSFULg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/U+Rr4joxuo5vaX92TMt8/LsR7Z7yiI2/skwKw/CGPc=;
	b=KdTd0BGnHQzFmEYgL+hwzcZT4nBkuFMXOrVpPCIFR1NwvVpmur2iLf2W2XIj0i3QC9Qq
	 UcieNGJutHDNBDoD6xhuDnmxxYBTlSELJHRnZs4svQlChvCeTqKr0TY3WeLVlBece9bjZ
	 Ue7RTdlHqxSo4PL4CJAh5JTk6/EsUAjSv+P6nwbogVEM6wY623R+ZozLI1VWT4/cnMPXr
	 TUQqAiSOIr5EfNDNE5HW3ieC7pU90eYGXa56q8fJ56lv0BPChIJb2sfgL0tcDNRa2AyMU
	 EmGl4GZ9lpy7tCwvYsA7M52r+ppVBmlVjlhtVgdGEbXwwc5aKB5RS4kzQDh0ymG6M8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=izDbrPu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ACB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ACB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=izDbrPu5
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-54492d8a988so142151cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:28:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797550103; cv=none;
        d=google.com; s=arc-20260327;
        b=Q7iArKb1qTsyPmFnDEC3b5NBvkPVFouf5OMxV7PztOvXv2SkH8zC4E+FpEYP++BLtO
         +Kp6cwCONixNL5YmG6ujMsz7JMeZ0WFYbokamMmWRH4Kfjnq5qZ97ywKj/wsPHzmfUDo
         QaCnCs1q6/v2Oghdx9TJ7QJSZ7NMGH8kzdJJPaCGTn39bUchKg56DuFvKo733A0cV1B3
         dTg3E5LrGW4qDrEbIaRl2S4XHNH5UOA+5XJuZyhvn4PExOwZjEJYeevIhABrLtYjbTqp
         wgWAd4XOa68FWh3LkA0MwBsjITB1mC7PyyGTiWgdymUbwYlQfJcvjdCPKZTLmCxVWvQ3
         O+Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/U+Rr4joxuo5vaX92TMt8/LsR7Z7yiI2/skwKw/CGPc=;
        fh=5zP9WF+WAlpoLU+ZGeFH83OVwnhz/pGsmPT2zHMAxHI=;
        b=jPvWEksyHx7USYi2nUe2BaRWGW0LTxWax+cXByMs7yaJD6MBdzTNxsSSGAuvuUZM91
         SY8SPD5NRJ12euHxn7jFrklKli6vPHuRzg6HiBI6ndSBpLZ035FpCAXJUTL3SNfBBClK
         6TiwUhvObTuc4JWV9jjn+PxQ5VqXbfhP3GvahnXRIuY256MXm78HizPMDGGS3EuqEfSz
         ofdJ5p/ABWjA+7N9BAdFttUv8EClRaVFgLBwCXYI0X1IK4FwJ2vQH/VtGCW3KbEWI0ar
         9J6GiFhf5UU+kaKqtuEnexrIWQiH7y4//AuMWAc/dAOIgmYrgt+dchRAQ7cht6fmVQkd
         QCIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550103; x=1798154903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/U+Rr4joxuo5vaX92TMt8/LsR7Z7yiI2/skwKw/CGPc=;
        b=izDbrPu5AcbS070mSXEVH/NpiYHP6t/xiASww8rP0yHS5S634YVrlkLWGnj6UBDCfZ
         rKWMLvtAjWomL2TIh3jJjji2b5NCoePc1Apccw2T5hdESgabMocQkGnbMlrAmpC5gdHo
         1jQyXPnKcRdK6sieo81DTY3zL1OF1fxZj9sa1xovD3EoExBK61Ea8pa0qrZ44F6xadg/
         trZF6vtgbEhH8bYPA6Kc4i0KBPLU1SFJ2JprkxfSuGiCjMG0DztfzMDB2OXAvZAPgyOH
         48FjpR1uDkEjQvgB4kIUeNcx1oFTS02ougYJIaAwpluZKIdMPzQstZ0AL7FUpTnGNcKQ
         MUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550103; x=1798154903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+Rr4joxuo5vaX92TMt8/LsR7Z7yiI2/skwKw/CGPc=;
        b=xdH2YPzXePWWYFgPBYL8Yteru4sS2uu7aNt7ulYi+q04Xz+gLQ5ELUM038+KvxapeD
         s4kc/JCmU7rJtjzo/WWY/NQPg+oBb8U82QDQ45aMYOzVnacpVVzaMDVpzN87f6EbboNz
         raSTOD3yKPylV6p+rVlaCrpFAygPXpQRXtEyLYBVM0stbEe/8c/v3LzTiE8LMri36TJx
         plULGlt4VK05ZTOzzbFMEfTpcrcqXnaOH5/hkcfDF0U/+nyKd2CKxzD18FgnVIpC/rui
         M6Ipuk6nxb1RCguuef205o/VvkAhl4z9mWiX9vYbWk8Oz3cnzW7FN0qtf2jfzqUyQWe8
         /8ng==
X-Forwarded-Encrypted: i=1; AL+hErGm0R557Avb5bv4uk24MhiMFnL3TvyyB9dQBWCnNtYhKB6leyVrSbVtDihGIHMUKV6Gu3QOb9TG8UmzYMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzEgNgT30r28W94pojZ0Wwna5Ffm67FKlToEST5V/5SCaekIle
	q/CUujNZMuV6Z8dpjYB1fsdzk5RrDlylvUl9kWq3uW4wwWrJE0j6x5pyKn/KLkAqzhBNM+dC4DP
	v+jKXBsC/Eblsn12/+13EBLYo9IphJGm9SdveE93D
X-Gm-Gg: AZFdTZcvJ8AfNVXGMzy3IEbNKCTXPQgH8ay17NEVNHGYCh85MZ4WN76eBcTr5bVH8rX
	3DzJq4cm2rzXg08Y7MuRSb7gKsTfCJ7aGS7eisSVsSjOJ2Jl4ZX+ZQj1PL4ZS67GFb6M6TY9Ecd
	8mNw+9YaKpr0iVgrlAmlmDinRNLrYzNsaKvSBi+EpCJCwlJPhKhpt6H9WyfnTXYOaWXP6Y7SFbV
	RyOh9WhS0OSU3HGzbVouNz3HOEJwFHkQeaxgUEeVyE19o+Ri00GNTwOOSSW819J7Q51LLyF8dA1
	3b3ZX+3oSCXmQNg5W9ihZlCQyueV9VqO3UhBcOcuOStUooV4809g8i8gSHWv7m2d5LhdwBVVHHq
	6mzc03fhTy4fDyp0yQg5yxCv4UZSnoWNVnLvN+0uhUQcTJllm/3yHQxdkZ2y71AHbaEsC6obogi
	Fd6jePvpj0Z548
X-Received: by 2002:ac8:690d:0:b0:560:44de:3f5c with SMTP id
 d75a77b69052e-5605c353b74mr3461651cf.22.1797550102170; Thu, 17 Dec 2026
 15:28:22 -0800 (PST)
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
 <CAJpZYjVJ-A-=hdJGAUw4vCpm1nxW1DF3esvZjZfVBeidN91YHQ@mail.gmail.com>
In-Reply-To: <CAJpZYjVJ-A-=hdJGAUw4vCpm1nxW1DF3esvZjZfVBeidN91YHQ@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 15:28:11 -0800
X-Gm-Features: Aa3M54pTIKJeIaBHubjVjs_9NsBNVTKQbnVob98tkDAYcQw2gCK5CFXsYpwX2Yc
Message-ID: <CAP-5=fUL9BhXye6Ovj3-DnfU-SPv5iva7C1v=sNU2Q9UhScnCQ@mail.gmail.com>
Subject: Re: [PATCH v8] perf stat: Include PMU name and split uncore events
 per PMU in metric-only JSON output
To: Chun-Tse Shao <ctshao@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:45=E2=80=AFPM Chun-Tse Shao <ctshao@google.com> w=
rote:
>
> On Wed, Nov 18, 2026 at 11:27=E2=80=AFPM Namhyung Kim <namhyung@kernel.or=
g> wrote:
> >
> > Hi CT,
> >
> > On Wed, Nov 11, 2026 at 10:32:09AM -0800, Chun-Tse Shao wrote:
> > > When running `perf stat` with `-A` (--no-aggr) and `--metric-only` in
> > > JSON output mode (`-j`), `perf stat` evaluates metric expressions
> > > across all matching PMUs (including uncore PMUs like `uncore_iio_0`,
> > > `uncore_iio_1`, etc.).
> >
> > What about other outputs like stdio and csv?
> >
> > Thanks,
> > Namhyung
>
> Hi Namhyung,
>
> Sorry for the late reply. I would like to focus on JSON output first
> which I am more familiar with. Will take a look csv and stdio later to
> see what can be done.
>
> To Ian, can you help me to review it?

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> Thanks,
> CT
>
> >
> > >
> > > However, `perf stat` previously formatted JSON output by printing onl=
y
> > > "cpu" : "<id>" and grouping all metric values on a single line per CP=
U
> > > without identifying which PMU instance evaluated each metric. As a
> > > result, when an uncore event spans multiple PMU boxes, `perf stat`
> > > printed repeated, ambiguous metric keys without PMU names.
> > >
> > > Fix this by:
> > > 1. Including "pmu" : "<pmu_name>" in print_aggr_id_json in metric-onl=
y
> > >    AGGR_NONE mode (-A) when evsel->pmu is a non-core hardware or hybr=
id
> > >    PMU. Software and tool events don't belong to a hardware PMU insta=
nce
> > >    and so are not labeled.
> > > 2. Starting a new JSON metric line in AGGR_NONE mode (-A) whenever th=
e
> > >    PMU name changes, so that a line only has metrics from the PMU it =
is
> > >    labeled with.
> > > 3. Opening a metric line only for events that have a metric, as other
> > >    events print nothing in metric-only mode. This avoids spurious lin=
es
> > >    like {"cpu" : "0", "pmu" : "tool"} for events like user_time, whil=
e
> > >    metrics on tool events, like tma_info_system_time (duration_time),
> > >    are still printed with the line prefix.
> > > 4. Updating perf_json_output_lint.py to recognize the new "pmu" key i=
n
> > >    the JSON test suite.
> > >
> > > Before the fix:
> > >   $ perf stat -M iio_bandwidth_read -a -A --metric-only -j -I 1000
> > >   {"interval" : 1.001017947, "cpu" : "0", "MB/s  iio_bandwidth_read" =
: "0.0", "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "=
22.5", "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.=
2", "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.0",=
 "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.0", "M=
B/s  iio_bandwidth_read" : "0.0"}
> > >
> > > There is no way to determine which uncore device generated the metric=
s.
> > >
> > > After:
> > >   $ perf stat -M iio_bandwidth_read -a -A --metric-only -j -I 1000
> > >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_0", "MB=
/s  iio_bandwidth_read" : "0.0"}
> > >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_1", "MB=
/s  iio_bandwidth_read" : "0.1"}
> > >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_11", "M=
B/s  iio_bandwidth_read" : "0.0"}
> > >   ...
> > >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_0", "M=
B/s  iio_bandwidth_read" : "0.0"}
> > >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_1", "M=
B/s  iio_bandwidth_read" : "0.0"}
> > >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_11", "=
MB/s  iio_bandwidth_read" : "0.0"}
> > >
> > > Assisted-by: Gemini:gemini-3.1-pro-preview
> > > Signed-off-by: Chun-Tse Shao <ctshao@google.com>
> > > ---
> > > v8:
> > >   - Gate "pmu" output in print_aggr_id_json() on metric-only mode and
> > >     skip software PMUs via perf_pmu__is_software(), keeping plain
> > >     `perf stat -a -A -j` unchanged and avoiding splitting default
> > >     metrics onto a separate "software" line. (Hang Zhengyang)
> > >   - Rebase onto the latest perf-tools-next.
> > > v7: lore.kernel.org/20261030192537.3079368-1-ctshao@google.com
> > >   - Pass the evsel to print_metric_begin() explicitly from all caller=
s
> > >     instead of falling back to evlist__first(). (Ian)
> > > v6: lore.kernel.org/20261027203115.2647914-1-ctshao@google.com
> > >   - Open metric lines for events that have a metric instead of skippi=
ng
> > >     tool events, so metrics on tool events (e.g. tma_info_system_time=
)
> > >     keep the line prefix and are terminated properly. (Sashiko)
> > >   - Split JSON lines only when the shown PMU name changes. Tool event
> > >     metrics are no longer mislabeled with an uncore PMU name, and the
> > >     STD and CSV output are no longer split.
> > >   - Rebase onto the latest perf-tools-next.
> > > v5: lore.kernel.org/20260811230518.3360-2-ctshao@google.com
> > >   - Fix perf test "perf stat JSON output linter" failure.
> > > v4: lore.kernel.org/20260804210659.112192-1-ctshao@google.com
> > >   - Fix the line splitting issue, causing spurious empty {"pmu": "too=
l"}
> > >     objects and order-dependent PMU mislabeling.
> > > v3: lore.kernel.org/20260729170416.41904-1-ctshao@google.com
> > >   - Add before the fix output.
> > > v2: lore.kernel.org/20260715203055.2981363-1-ctshao@google.com
> > >   - Fix print_metric_begin() initialization in print_no_aggr_metric()
> > >     to ensure tool events always open lines cleanly.
> > >
> > >  .../tests/shell/lib/perf_json_output_lint.py  |  1 +
> > >  tools/perf/util/stat-display.c                | 79 ++++++++++++++++-=
--
> > >  2 files changed, 68 insertions(+), 12 deletions(-)
> > >
> > > diff --git a/tools/perf/tests/shell/lib/perf_json_output_lint.py b/to=
ols/perf/tests/shell/lib/perf_json_output_lint.py
> > > index 8cde22ac9d97..0a16cae92766 100644
> > > --- a/tools/perf/tests/shell/lib/perf_json_output_lint.py
> > > +++ b/tools/perf/tests/shell/lib/perf_json_output_lint.py
> > > @@ -65,6 +65,7 @@ def check_json_output(expected_count):
> > >        'metricgroup': lambda x: True,
> > >        'node': lambda x: True,
> > >        'pcnt-running': isfloat,
> > > +      'pmu': lambda x: True,
> > >        'socket': lambda x: True,
> > >        'thread': lambda x: True,
> > >        'unit': lambda x: True,
> > > diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-di=
splay.c
> > > index b337cc23f413..6c9358b64b38 100644
> > > --- a/tools/perf/util/stat-display.c
> > > +++ b/tools/perf/util/stat-display.c
> > > @@ -1,6 +1,7 @@
> > >  #include <stdlib.h>
> > >  #include <stdio.h>
> > >  #include <inttypes.h>
> > > +#include <string.h>
> > >  #include <linux/string.h>
> > >  #include <linux/time64.h>
> > >  #include <math.h>
> > > @@ -23,6 +24,7 @@
> > >  #include "pmu.h"
> > >  #include "pmus.h"
> > >  #include "tool_pmu.h"
> > > +#include "metricgroup.h"
> > >
> > >  #define CNTR_NOT_SUPPORTED   "<not supported>"
> > >  #define CNTR_NOT_COUNTED     "<not counted>"
> > > @@ -361,9 +363,34 @@ static void print_aggr_id_csv(struct perf_stat_c=
onfig *config,
> > >       }
> > >  }
> > >
> > > +/*
> > > + * In no-aggregation metric-only mode, JSON output includes the PMU =
name of
> > > + * non-core hardware and hybrid events so that metrics from differen=
t PMU
> > > + * instances, like uncore_iio_0 and uncore_iio_1, can be told apart.=
 Software
> > > + * and tool events don't belong to a hardware PMU instance and so ar=
e not
> > > + * labeled.
> > > + */
> > > +static const char *json_pmu_name(const struct evsel *evsel)
> > > +{
> > > +     if (!evsel || !evsel->pmu || perf_pmu__is_software(evsel->pmu))
> > > +             return NULL;
> > > +     if (evsel->pmu->is_core && !evsel__is_hybrid(evsel))
> > > +             return NULL;
> > > +     return evsel->pmu->name;
> > > +}
> > > +
> > > +static bool json_pmu_name_changed(const char *name, const char *prev=
)
> > > +{
> > > +     if (!name || !prev)
> > > +             return name !=3D prev;
> > > +     return strcmp(name, prev) !=3D 0;
> > > +}
> > > +
> > >  static void print_aggr_id_json(struct perf_stat_config *config, stru=
ct outstate *os,
> > >                              struct evsel *evsel, struct aggr_cpu_id =
id, int aggr_nr)
> > >  {
> > > +     const char *pmu_name;
> > > +
> > >       switch (config->aggr_mode) {
> > >       case AGGR_CORE:
> > >               json_out(os, "\"core\" : \"S%d-D%d-C%d\", \"counters\" =
: %d",
> > > @@ -397,6 +424,11 @@ static void print_aggr_id_json(struct perf_stat_=
config *config, struct outstate
> > >                       json_out(os, "\"cpu\" : \"%d\"",
> > >                               id.cpu.cpu);
> > >               }
> > > +             if (config->metric_only) {
> > > +                     pmu_name =3D json_pmu_name(evsel);
> > > +                     if (pmu_name)
> > > +                             json_out(os, "\"pmu\" : \"%s\"", pmu_na=
me);
> > > +             }
> > >               break;
> > >       case AGGR_THREAD:
> > >               json_out(os, "\"thread\" : \"%s-%d\"",
> > > @@ -1010,13 +1042,16 @@ static void print_counter_aggrdata(struct per=
f_stat_config *config,
> > >               fputc('\n', output);
> > >  }
> > >
> > > +/*
> > > + * Start a metric-only line. @evsel only provides the line prefix: t=
he
> > > + * aggregation id, the PMU name in JSON (see json_pmu_name()) and th=
e cgroup.
> > > + */
> > >  static void print_metric_begin(struct perf_stat_config *config,
> > > -                            struct evlist *evlist,
> > > +                            struct evsel *evsel,
> > >                              struct outstate *os, int aggr_idx)
> > >  {
> > >       struct perf_stat_aggr *aggr;
> > >       struct aggr_cpu_id id;
> > > -     struct evsel *evsel;
> > >
> > >       os->first =3D true;
> > >       if (!config->metric_only)
> > > @@ -1031,7 +1066,6 @@ static void print_metric_begin(struct perf_stat=
_config *config,
> > >               else
> > >                       fprintf(config->output, "%s", os->timestamp);
> > >       }
> > > -     evsel =3D evlist__first(evlist);
> > >       id =3D config->aggr_map->map[aggr_idx];
> > >       aggr =3D &evsel->stats->aggr[aggr_idx];
> > >       aggr_printout(config, os, evsel, id, aggr->nr);
> > > @@ -1069,7 +1103,7 @@ static void print_aggr(struct perf_stat_config =
*config,
> > >        * Without each counter has its own line.
> > >        */
> > >       cpu_aggr_map__for_each_idx(aggr_idx, config->aggr_map) {
> > > -             print_metric_begin(config, evlist, os, aggr_idx);
> > > +             print_metric_begin(config, evlist__first(evlist), os, a=
ggr_idx);
> > >
> > >               evlist__for_each_entry(evlist, counter) {
> > >                       print_counter_aggrdata(config, counter, aggr_id=
x, os);
> > > @@ -1095,7 +1129,7 @@ static void print_aggr_cgroup(struct perf_stat_=
config *config,
> > >               os->cgrp =3D evsel->cgrp;
> > >
> > >               cpu_aggr_map__for_each_idx(aggr_idx, config->aggr_map) =
{
> > > -                     print_metric_begin(config, evlist, os, aggr_idx=
);
> > > +                     print_metric_begin(config, evsel, os, aggr_idx)=
;
> > >
> > >                       evlist__for_each_entry(evlist, counter) {
> > >                               if (counter->cgrp !=3D os->cgrp)
> > > @@ -1131,7 +1165,8 @@ static void print_no_aggr_metric(struct perf_st=
at_config *config,
> > >
> > >       perf_cpu_map__for_each_cpu(cpu, all_idx, evlist__core(evlist)->=
user_requested_cpus) {
> > >               struct evsel *counter;
> > > -             bool first =3D true;
> > > +             const char *line_pmu =3D NULL;
> > > +             bool line_open =3D false;
> > >
> > >               evlist__for_each_entry(evlist, counter) {
> > >                       u64 ena, run, val;
> > > @@ -1146,12 +1181,32 @@ static void print_no_aggr_metric(struct perf_=
stat_config *config,
> > >                               if (config->aggr_map->map[aggr_idx].cpu=
.cpu =3D=3D cpu.cpu)
> > >                                       break;
> > >                       }
> > > +                     if (aggr_idx >=3D config->aggr_map->nr)
> > > +                             continue;
> > >
> > >                       os->evsel =3D counter;
> > >                       os->id =3D aggr_cpu_id__cpu(cpu, /*data=3D*/NUL=
L);
> > > -                     if (first) {
> > > -                             print_metric_begin(config, evlist, os, =
aggr_idx);
> > > -                             first =3D false;
> > > +
> > > +                     /*
> > > +                      * Only events with a metric print something in=
 metric-only
> > > +                      * mode, so let the first of them open the line=
. For JSON,
> > > +                      * start a new line when the PMU name changes s=
o that all
> > > +                      * metrics on a line share the same "cpu" and "=
pmu" prefix.
> > > +                      */
> > > +                     if (config->iostat_run ||
> > > +                         metricgroup__lookup(evlist__metric_events(e=
vlist), counter, false)) {
> > > +                             const char *pmu_name =3D json_pmu_name(=
counter);
> > > +
> > > +                             if (line_open && config->json_output &&
> > > +                                 json_pmu_name_changed(pmu_name, lin=
e_pmu)) {
> > > +                                     print_metric_end(config, os);
> > > +                                     line_open =3D false;
> > > +                             }
> > > +                             if (!line_open) {
> > > +                                     print_metric_begin(config, coun=
ter, os, aggr_idx);
> > > +                                     line_pmu =3D pmu_name;
> > > +                                     line_open =3D true;
> > > +                             }
> > >                       }
> > >                       val =3D ps->aggr[aggr_idx].counts.val;
> > >                       ena =3D ps->aggr[aggr_idx].counts.ena;
> > > @@ -1160,7 +1215,7 @@ static void print_no_aggr_metric(struct perf_st=
at_config *config,
> > >                       uval =3D val * counter->scale;
> > >                       printout(config, os, uval, run, ena, 1.0, aggr_=
idx);
> > >               }
> > > -             if (!first)
> > > +             if (line_open)
> > >                       print_metric_end(config, os);
> > >       }
> > >  }
> > > @@ -1523,7 +1578,7 @@ static void print_cgroup_counter(struct perf_st=
at_config *config, struct evlist
> > >                               print_metric_end(config, os);
> > >
> > >                       os->cgrp =3D counter->cgrp;
> > > -                     print_metric_begin(config, evlist, os, /*aggr_i=
dx=3D*/0);
> > > +                     print_metric_begin(config, counter, os, /*aggr_=
idx=3D*/0);
> > >               }
> > >
> > >               print_counter(config, counter, os);
> > > @@ -1573,7 +1628,7 @@ void evlist__print_counters(struct evlist *evli=
st, struct perf_stat_config *conf
> > >               } else if (config->cgroup_list) {
> > >                       print_cgroup_counter(config, evlist, &os);
> > >               } else {
> > > -                     print_metric_begin(config, evlist, &os, /*aggr_=
idx=3D*/0);
> > > +                     print_metric_begin(config, evlist__first(evlist=
), &os, /*aggr_idx=3D*/0);
> > >                       evlist__for_each_entry(evlist, counter) {
> > >                               print_counter(config, counter, &os);
> > >                       }
> > > --
> > > 2.56.0.542.g3ef89b7020-goog
> > >
