Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798606302;
	b=qlVAlHkm9XYrUoPYxBP27qe8BnLH+ugdBJDW5SIrrOxHvIfgui598CBX97z28aDjoX3D
	 dZAHRYAZ7753iTNESmBNpdzlO36Sd+F/ETSuixFDNAymkp2S6+41eR2G95TW2rsddl68w
	 tCe+dOlLN0jSyLAxuGEAVfPoNevLZjAH2AC22LtG/Cp8XW0EzgakMPEEGf3GZKBIcicYx
	 n+4n4itNraxbn6KtnFAlRnVEdU6EcdgGTL+da00O9e6eQRohWbA1oAokOlnOjXfDsPCGr
	 Amby7CezQRbeIpVsA/kWva1bHY92Lqicps3pN0/zbr/L/2ryXvBaiyhtHJR3Tlz8J7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
	b=NY/DdYtLXWQ7/kIeXQDpqFY/QWyIWVAIc3RMoxMPcL1xQ0ITTHNpIcAiyP5/o9NmDAB/
	 ka4DEM/M9ahS5/lH9Rkygq0SHNIXvmoXk5hxD6VfN+1vM9J6YhFAVBJ2lWy7mx0/Ytq42
	 V7VtTSgiCcx4Bxw1en0EgmQy+LqGKF8wwAHs6PdrrKH0KcG3NzbmqHctasGH0qHQaD5QQ
	 55boCM1y6skCNvCkSBEHXevfjO4dO3mI7TqMzP/fOMzK/pm34l87TSMTIdf2GsI2PWz9O
	 cK8FUi5k9H8O6Q4F2LwrAIy2eJrIFRXKPVt9EFTIIe8Lm6tGL36lNyql7sX+NEEY6dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgqmjQdb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2C2606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2C2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgqmjQdb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adaf3b69aso7378870eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798606301; cv=none;
        d=google.com; s=arc-20260327;
        b=eLe9629GyOWLFnc9gQdRSPFLip1eRmaffb0wwKOquKWdivTUieEFr/08UJNvxdlx6F
         YRTfuVREinC/X6iQh6QItTT2nHvzlJ/Ststr/vAnXqkh7DoAHNIyUIQs1MMVBXfScmgn
         97vX8017nFkM23wNXw6PvWFF4rD/55QK2N0jd0oqu/4tKCSWiL0+/x2zmbH9I02c3L9w
         /3wlY/8tR4M8awZQqb3mwfUDMNLxgaMJDj2NQPrdH8N5OXxtv2oGpzBmNVH/7mLG9BJc
         4HdHpuPrzp5ykgG4aQpsKNSq5DOs9yinkHQpUH/IIYoEFKZ6yuEzlVLhXjbT/cYNdNHi
         Fdfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
        fh=+wTRfjFp3p5lgdrr58OWCLiwc2V4KdBKnYVc1xGGl2o=;
        b=QB4suCfPIi13Ne3e6fWIsBWS7ZwDfEedzseFJkypSiYHqc0rMTM9hSlgR+AGtRKaOG
         UkdJ83upPQFZtjdsZqoE468CgOvllMmnqyRE3b+zoA7kW11KTH4ZlkB3cs4r8UCCv4Du
         4BBLh9yUfpcrU3Kp/x3S1Ly0H+KO/LCyLwZI3UK0dSfqrHC32d7+86YGZmXtcLjT4tXI
         v2trVeMTYhktiOM2Xa9F9VR3EeP9b6JMs+L+h7USRj+pWbmPeX8eAG6Rc9QF9ZYHjX6h
         9ggcuw2nr3GDIrIRQZZBmAb+xvMpkMnDOpLy/VjcGlM+7p0us0+l4A4iN/ouIjibe2oy
         YvaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798606301; x=1799211101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
        b=FgqmjQdbiQ1lMerGRu1SPnYxZ86KWokiOQCHNYP6HS7K3IKgEDxbsipXBmNGSNEeWm
         17cN+7NCfDc58bUt8i1SDzOm0zafg9IUkn28jbpT2rIbUovMeSmCl6QTptFd2BeYBsXm
         TitsH96qinD9WfigTJo+Afe2uY26lM/RY7Kq6qWduCAtkHnPNjlE4/Q3k8OacxucP5zZ
         r/1LqrpOd2LdCLK84JzYmyG8NC/kqZNkc+QJv4zGl0H9VkV7Z7UQ+Nb81mqfrKwKIMPt
         SxGThhvKJeZTv7RcxC0HeNvhmJv0ZlrlI+P4Shi+DGdMK0j6lsfTRBt+vwQGJSDshcU/
         9s/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606301; x=1799211101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
        b=JerqenSTh/QQ0hmi8fiEoJ8vc6Pzcxuau5t3waBa6U52ujOzuWU1gkV4hIub43OnDp
         fEp7xFXqXqrIKR7Q1kFoxO24GAJ27hhQJgB19XSmIR0pvRFBlEJq1Rn5q+XC76b5hLXQ
         3opeQ6QMeAxUPJpON7NK/LJgQWhjnKCP106mWglMwlas5GdgLbGwViViWQa5sffDtAmm
         jpi3EEvnvQFrNCcM6Aic2Tml0674GgNrD6tdDXrfMBx/2uHcEqzfIqumYCBPJ4Et0CgE
         TtkyI6HEjPqF1V1kl7qrpVrM1c6o1woqX9x6HuIuWXxTYjX8RQUeNj5uO/FVdD6wpTX+
         zyJw==
X-Forwarded-Encrypted: i=1; AL+hErExOpWvlvirLBjNFOPn99km/CbvNfeSfPCN9lo90pS61UdANkQoCef/yrxMakdn8Bug+BOsI4xLaQ2fG5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRAiu2CIJt9GeEiwWSL6I0fi3K6tm3qCGGESIma/N2gtPGHsgy
	DUyBvO5X40rS4BhnKzLNHLtuyujXKWd8OiB7oG6yIXvXLBbjK7jMRW0Y4vC0QTDk0L4KHpSDBIc
	Qhj1hVCHznYJQcQcS09DxGAAwJ2tZ4bYJsSMNtmM40/WICb16mpVUANP+yTY=
X-Gm-Gg: AZFdTZccse32fkntqhQ7/Y4Ol7AwT7b35K9Dup/ZVSkjqMgeGjbWwas77oxUrtx8Qwm
	30BHSwkqHnsvXZzfu/w1VyYQWDMRgCb3X7hjF1PaN6SuEuCe5olgxUIR8zk1niigpbQcGdARp+B
	THnf9BMtaZY3s3MTPT+ExpPJkUZ4TGB5nF+/JtQhhLG2F+flJUzXGdGLeRPjRL1Fh4LRLrz86H5
	nnSVDM0q4PKln/wcNTkw/5NCSJxEmPHhFYuaar66WlrYzoyo4f6R6T+q/0XajtSpQ9a1CjVY8KM
	lYcJLWR9LJS9Zd/8vsT1mN/yWBh+wwac5HfaPw5B+LMBmy6Y5z5x9BrlweQ/6lOcmZmY3RVOs74
	GdCbGxxHzzp0k8Gmhjlsh4u6pwa2r1w1MAUcrTX+4XpGYP9lKMX3Cz0LZ
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38b277f529amr36236218eec.32.1798606300433; Tue, 29 Dec 2026
 20:51:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260716043223.388233-1-irogers@google.com> <20260716070303.507066-1-irogers@google.com>
 <allf2kCJcc72HTRo@google.com> <CAP-5=fXwNMcowMfoikd_m=njNkn2H9rmY-kVK5K5dnpORC0F5w@mail.gmail.com>
In-Reply-To: <CAP-5=fXwNMcowMfoikd_m=njNkn2H9rmY-kVK5K5dnpORC0F5w@mail.gmail.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Tue, 29 Dec 2026 20:51:03 -0800
X-Gm-Features: Aa3M54pTjqIxSf5iYmR0_kcWPBoD_s-g03vlAMMUXYC-kxMCjQcqPj_y_0Hmd04
Message-ID: <CAJpZYjVFqkf6rpzsKK=m4eCq9xfAae+Luk=CZcnyu=Acd=Hd_w@mail.gmail.com>
Subject: Re: [PATCH v4 00/14] perf stat: Decouple and modularize display formatting
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, acme@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, jolsa@kernel.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, mingo@redhat.com, peterz@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ian,

Checking in on the status of this patchset. Are you still planning to
move forward with it? I have an idea to redesign `perf stat
--metric-only` for readability, and I think my change should sit on
top of this series since it fundamentally decouples the formatting.

If this is currently on your backlog, I'm happy to pick it up and help
get it landed. Let me know what you think. Thanks!

-CT

On Thu, Jul 16, 2026 at 5:23=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> On Thu, Jul 16, 2026 at 3:49=E2=80=AFPM Namhyung Kim <namhyung@kernel.org=
> wrote:
> >
> > On Thu, Jul 16, 2026 at 12:02:49AM -0700, Ian Rogers wrote:
> > > This patch set decouples and modularizes `perf stat` metric and event
> > > counter display processing into a unified traversal engine supporting
> > > pluggable, format-specific callbacks for standard (STD), CSV, and JSO=
N
> > > outputs via the new `--new` flag.
> >
> > Thanks for working on this!
> >
> > I'm not sure the goal is to produce the exactly same output or not.
> > If so, we need to verify that by comparing outputs before and after.
> > Probably you can use perf stat record and report.
> >
> > If not, please show the output here.
> >
> > Actually I cannot say I like the name of the flag, but it's ok if we
> > want to keep it for a short period time and eventually get rid of it.
>
> I don't like the flag name either :-) I wanted the output generated
> with `--new` to pass all the existing perf stat tests, which requires
> the output to be as close as possible. Only the json output changes
> things as the order of results matters less with json. The csv and std
> printing buffer events and metrics to make sure the output matches
> without relying on a particular printing an event, then printing a
> metric, etc. order from the caller. My hope in doing things this way
> was that we could land `--new`, another patch can make it the default,
> another patch series can delete the old code and another patch can
> remove the flag. Once we are happy with the --new version of the code
> we can change what CSV and std output looks like without worrying
> about the existing stat output code, etc.
>
> Thanks,
> Ian
>
> > Thanks,
> > Namhyung
> >
> > >
> > > Changes in v4:
> > > - Squash all multi-metric column padding, zero-skip logic, and format=
ting
> > >   fixes directly into their introducing commits for a perfectly bisec=
table,
> > >   pristine Git history.
> > > - Avoid newlines before signed-off-by, assisted-by, and acked-by tags=
,
> > >   organizing all contributor tags into a single, contiguous block for=
 strict
> > >   checkpatch and LKML compliance.
> > > - Introduce strict, grid-based column padding to perfectly align mult=
i-metric
> > >   events (e.g. TopdownL1) across both standard and metric-only CSV ro=
ws, guaranteeing
> > >   perfect 6-comma and 7-comma parsing compliance by external DataFram=
e engines.
> > > - Refactor the PMU and hybrid metric event printer to propagate ident=
ical zero-counter
> > >   skipping semantics in alignment with the legacy abs_printout path.
> > > - Re-run all STD, JSON, and CSV linter test suites to achieve 100% pa=
ssing status.
> > >
> > > Ian Rogers (14):
> > >   perf stat: Introduce core generic print traversal engine and header
> > >     stubs
> > >   perf stat: Implement standard console (STD) formatting callbacks
> > >   perf stat: Extend STD output linter to test basic New API checks
> > >   perf stat: Extend STD output linter to test core aggregation checks
> > >   perf stat: Extend STD output linter to test advanced PMU checks
> > >   perf stat: Extend STD output linter to test metric-only checks
> > >   perf stat: Implement CSV formatting callbacks
> > >   perf stat: Extend CSV output linter to test core aggregation checks
> > >   perf stat: Extend CSV output linter to test advanced PMU and
> > >     metric-only checks
> > >   perf stat: Implement streaming JSON formatting callbacks
> > >   perf stat: Extend JSON output linter to test core aggregation check=
s
> > >   perf stat: Extend JSON output linter to test advanced PMU and
> > >     metric-only checks
> > >   perf stat: Add --new support to PMU metrics Python validator
> > >   perf stat: Extend PMU metrics value linter to validate --new output=
s
> > >
> > >  tools/perf/builtin-stat.c                     |  96 +-
> > >  .../tests/shell/lib/perf_metric_validation.py |  12 +-
> > >  tools/perf/tests/shell/stat+csv_output.sh     |  19 +
> > >  tools/perf/tests/shell/stat+json_output.sh    |  74 +-
> > >  tools/perf/tests/shell/stat+std_output.sh     |  18 +
> > >  tools/perf/tests/shell/stat_metrics_values.sh |  22 +-
> > >  tools/perf/util/Build                         |   4 +
> > >  tools/perf/util/stat-display.c                |  12 +-
> > >  tools/perf/util/stat-print-csv.c              | 677 ++++++++++++++
> > >  tools/perf/util/stat-print-json.c             | 339 +++++++
> > >  tools/perf/util/stat-print-std.c              | 854 ++++++++++++++++=
++
> > >  tools/perf/util/stat-print.c                  | 500 ++++++++++
> > >  tools/perf/util/stat-print.h                  | 137 +++
> > >  tools/perf/util/stat.h                        |   6 +
> > >  14 files changed, 2688 insertions(+), 82 deletions(-)
> > >  create mode 100644 tools/perf/util/stat-print-csv.c
> > >  create mode 100644 tools/perf/util/stat-print-json.c
> > >  create mode 100644 tools/perf/util/stat-print-std.c
> > >  create mode 100644 tools/perf/util/stat-print.c
> > >  create mode 100644 tools/perf/util/stat-print.h
> > >
> > > --
> > > 2.55.0.141.g00534a21ce-goog
> > >
