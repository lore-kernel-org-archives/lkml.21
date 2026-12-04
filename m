Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411828;
	b=pHolKxberOiTs/xH6WBIjogEwji8dIclNqwKGQcE0Vpphv9SSEGkxy7UE0TsqEUqaY83
	 TSWLrN7TYnr5ttV1acc7FGmNDS0arVG+M4SCDxb+TCpjEDclgg05WBAZ4DYi6dX2NJY6f
	 TvzG9t9094VZ+vOtX045UMjLladFWqWMCQyLl/u4aEDk3i5qwQ942k057UVHmqf8s3Ldi
	 nTMGIHGa1dCxi/Ce9DzWzl+ik8AgvTc0hTWETotTLcRpvWwT5Zh9GC/tNHY8Y4Iw4s5Fd
	 yVvzSCWWtFEQzdIBp9O7pQh5eePiOc219cuy2uFtXSAsJvCbp58zO5D6BGDjNjYnxNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
	b=xqNR9KaGN1yBqD/uMK9gdjPadVs+v6ebSF8RQQWBeGECtZRWzs+MAyticMe1WLODBhGy
	 6Ry8TdETwqKVUIeRwqjH0Dt+jhiGu3L8MPxSjgAQTCnCiEiJ9gW0jNW3xFnK403EHPTSC
	 EO0EFAmSapToeDB+HpjiCUXY4OVOrpudBcjTn3Tlt5PCbW19ExSAf+WOJDh7vJoUPIsuo
	 60o/rxyNdRSwWU8dpYs4s9nX62wy+17thflHNuBurRosZcKZdYh59xsUhZxhIidSC6VOD
	 02KVATLViuBH/IJCSOIsQTgesPy92OO2hXtkjEC2rDRd5gM7ieAnXXUavt7Bf+ms3LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Li94ysva;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DAA606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31DAA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Li94ysva
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so31731cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:17:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411827; cv=none;
        d=google.com; s=arc-20260327;
        b=DwjjN+eTE9ZxwLMphYFBMsgH6SbVDtGJNmwDSat8Vwf/InuTxjSYhm8XGk5Lw7kUDv
         XY0MVb15Vno7SU4UleMBe6CgCf3xL9ckyT5WL7k7ap69PwF2QL1DJzWk2bLPzSCOR4VX
         lPYb15oJuKz8pU1SCJ8cdQ44CZzcRLJL6fXnwHSMF4TtIZJLjg5DKicYSEzcI9ZvDfGK
         J/C0j8WLpc5YcQ5/ZlMKGJ8AympDFzf5nKuskF6RspFrcXZQINHD00bOHMBkutqu7p0p
         xNYMu7HbHxCXy9iupt2q5jnsqPslT+fOghPInFuBU22mF8PUOMRN1wWC9A2MJTh3hN72
         /9Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
        fh=mWVKId2zK2vTlKMSPx/WiDwcJZvSL1YcKkm8+trtFvE=;
        b=GZLM2r1+l3ssPDEBrpGOBodWp10xMKn8A53cV6zuolRLvdU3d+MFUt2CRkS3mUWn5J
         47zBCt9QspZdwqsGOp87v1cFvt8ICli1mzmNwYMHQK91/HS5ZQsUh3iBYE3IiZ6OQ26q
         rdIlvv/0rrxht4y34dJUJ2yQF83dztrxd0433V0TV2Ochh2xTY6MYQZxtiliVu+4v2Zq
         pBuEm8EkubpveGT+d5cIDrnV9mx2+T4+tvio028PRVvVMH876AEi//vcBvd9c5BqEV8b
         rkh8oiEtOlljrGlHQUrIySmgHgn32R1bcdreaBz4+mUwNiQN5zc2Z8+v136T8nvlI0eK
         opoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411827; x=1797016627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
        b=Li94ysvazCbhGbuvKDIKfyeBhcLVgqHJjYa2uL5VVkHAcDqKNorq+Y/8KFs4FmCdqf
         FRM1GlfWcPDBIK6vpcOShON39t1grCO1UuCVPuPZmP1RMGp5dcyXGvfBVQ/CgOiE5eJX
         fXSxB5PK6tPRPIEy8gJzgU6JRXLqSDjWZMHAKyV/f0yR7ZCLW+0b8QmSloTQ9iTW3iF9
         bBGv+z29W291PGsQDZ3VItCHPOuKrhINFbm491wRXUHTBLo4UH+HFLC3O2IeN/OM1uwS
         VQ+OD/07Pb93NozNPR/2vqDbChaIbTvQuKQMyf2dG1myUS99kQCtyL03mbNt280Y+STJ
         8RQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411827; x=1797016627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
        b=n/EzWPyRrNXKSGDx0BD4O5mOs0iHA7b6rnPVnPRE87l5mOSnPRRNZ56JLVYULq+59H
         BVBJFyXGxebXkq/dnHDIRAkGLcj5PxNhmgA55lu7xTczDvp+IlvY7cGqxxxmiR0XNH9S
         SIocXDeERds6kqsdlEhTGrqaB5qpb9swb7f13AkJo1bzCR62IJiE4TKsicQ1iEMu5OTl
         Lvkz1zf5hcOH0rnlwspi2Hfc85H9K5/YemFic9WC9IUO10GJyIs+5lYL4AUZU2MMTxlo
         XraoZ2BXcFQXV1oAIKgsiHDdU4nM5hl6ezdKCZEERe4JGthFwh1a/Gxcatq7PYvjIlk1
         T46g==
X-Forwarded-Encrypted: i=1; AL+hErF1ELKWuitvn8LhkYndG1tFlbgG9XgjDYUD/LjpmE0/19mDF3FPER1d+xUFKvx/1tjDimCDv/7OiE/WU5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+EZ4Wq1KEPbg9hFhPdeKLzHgpjtqCKtiLhukcUGsHyxEYA7Bu
	XTEou9k2yGtJPOY/mRMH4DC6+uXkWbPHX+6ZZJgURqHhKFgywBiycfjhZ1luZ0X5N5+IhBGjwEc
	AYeJUqY8O51zo32g9jRjmKUZjGmhntxOR6yGuPHgC
X-Gm-Gg: AZFdTZd28EUVO0qOeSoZxIUNkZBCyFVCGoPevfBk3dh/lsZCdzqpuOLESipIdtl3L5B
	blpW/XKJBKTdd3jV+voLKVxoUv9JmCWbxPixjTQ1q0kyRRMmHDc6BA7+LIyw2xaVBnPWE8UJVvz
	HjrnQeGuR/KOQodevFlsYd7jTTNXfTfNfDXmTyFj1kYOmvQyogfUkpX3Eg0JEgif3S+K9eFHPg5
	Bdvpnru5dUXv7gu2Q9XRbC0lE+KvFP884Cppflprc9CU08NRMPYkKAlIPGq1b6wAcUgasMVoYh1
	4r5/jUn8HoINI15xRiDfhjrFvl1DBDNJegisuW8CnBNjcYZcCcQGwF7n3+1YdzgEvv6ThQ0HS4q
	8ZyU9FoM7DWW/A4eSnVbNwGBCSA9L6RsX+hFMTxzCOjp2Av8SMHf8Gbk3Gy/Mb3H9B9E=
X-Received: by 2002:a05:622a:4ccc:b0:532:9220:a9ae with SMTP id
 d75a77b69052e-55e47eaeb16mr873431cf.6.1796411826309; Fri, 04 Dec 2026
 11:17:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796231664.git.irogers@google.com>
In-Reply-To: <cover.1796231664.git.irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 11:16:53 -0800
X-Gm-Features: Aa3M54o6tRvqkSvqXsgBZ3at7nhbtz58HqeOPWv7SOFOJVu05AF6t6iisrDAPlQ
Message-ID: <CAP-5=fUogcUdYS-9xUyKAV+Cmi65mO+2ZZ-0m4yAra=yPdBWVA@mail.gmail.com>
Subject: Re: [PATCH v2 00/36] perf pmu-events: Intel event/metric fixes and
 TMA 5.32 updates
To: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:40=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> This series updates jevents.py, metric.py, and the Intel x86 vendor
> event/metric JSON tables across 33 models.
>
> Changes in v2 (v1: https://lore.kernel.org/linux-perf-users/cover.1796199=
085.git.irogers@google.com/):
> - Add Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com> to patch 1.
> - Fix Fixes: tags on broadwellx (patch 9), haswellx (patch 18),
>   ivytown (patch 22), and jaketown (patch 23) per Sashiko AI review to
>   cite the commits that stripped ExtSel and QPI_*_BANDWIDTH_TX rather
>   than the earlier commits that added them.
> - Add matching Fixes: tags on cascadelakex (patch 10) and skylakex
>   (patch 34) for the commits that dropped UPI_DATA_BANDWIDTH_TX.
> - No code or JSON changes from v1.

Hi Dapeng,

I added your tag to patch 1 since you replied to it, but maybe you
meant it for the series? The v2 series here is missing tags for
everything other than patch 1 so it would be great if you or Zide
could take a look.

Thanks,
Ian


> Patches 1-3 fix pmu-events tooling bugs and clean up obsolete logic:
> - Map "cpu_lowpower" in jevents.py (matching arch/x86/events/intel/core.c=
)
>   and accept uppercase "0X" hex prefixes in is_zero()/canonicalize_value(=
).
> - Fix constant folding and Function.Equals() bugs in metric.py and add
>   unit tests.
> - Remove the obsolete "0 * slots" simplification exception in metric.py
>   now that parse-events.c automatically injects slots for Intel topdown
>   metric events (commit 8dcd27b1b866).
>
> Patches 4-36 re-generate Intel vendor events and metrics per model using
> the updated intel/perfmon create_perf_json.py scripts (pushed to
> https://github.com/captain5050/perfmon/tree/create-perf-json-fixes):
> - Update TMA metrics to v5.32 (TMA_Metrics-full.csv v5.3-full /
>   5.320-full) across 24 models and add Diamond Rapids TMA/cstate metrics.
> - Bring in upstream event releases for Emerald Rapids (v1.26) and
>   Sapphire Rapids (v1.41).
> - Align uncore PMU unit names and event encodings with
>   arch/x86/events/intel/ drivers (HAC_CBOX, MDF_SBO, DMR cbo and CXLCM
>   port_en=3D0xf, KNL iMC, QPI ExtSel, lowercase 0x hex normalization,
>   mixed-case QPI/UPI bandwidth events, zero-valued PortMask/FCMask
>   cleanup, and counter.json count initialization).
> - Align cstate metrics with arch/x86/events/intel/cstate.c (including
>   cstate_module), escape '=3D' in hybrid msr@tsc\,cpu\=3D<unit>@ expressi=
ons,
>   adopt aggr_nr() for uncore frequency/occupancy metrics, drop bogus
>   "Available PDIST counters" text on non-precise events, filter TMA
>   Related metrics / Sample-with references to available entries, and
>   prune unused metric groups from metricgroups.json.
>
> Tested with metric_test.py, mypy, checkpatch.pl, and `perf test` as root
> on an Intel Core i7-14700 (GenuineIntel-6-B7-1): all 104 PMU JSON event
> tests, x86 topdown tests, jevents unknown-key check, perf all PMU test,
> perf all metricgroups test, perf all metrics test, and perf metrics
> value validation passed.
>
> Ian Rogers (36):
>   perf jevents: Map cpu_lowpower unit and handle uppercase 0X hex values
>   perf pmu-events: Fix Simplify() and Equals() bugs in metric.py
>   perf pmu-events: Remove 0 * slots simplification exception in
>     metric.py
>   perf vendor events intel: Update alderlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update alderlaken events and metrics
>   perf vendor events intel: Update arrowlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update broadwell events and TMA metrics to
>     5.32
>   perf vendor events intel: Update broadwellde metrics to TMA 5.32
>   perf vendor events intel: Update broadwellx events and TMA metrics to
>     5.32
>   perf vendor events intel: Update cascadelakex events and TMA metrics
>     to 5.32
>   perf vendor events intel: Update clearwaterforest events and metrics
>   perf vendor events intel: Add diamondrapids TMA 5.32 metrics and
>     update events
>   perf vendor events intel: Update elkhartlake events
>   perf vendor events intel: Update emeraldrapids events to 1.26 and TMA
>     metrics to 5.32
>   perf vendor events intel: Update grandridge events and metrics
>   perf vendor events intel: Update graniterapids events and TMA metrics
>     to 5.32
>   perf vendor events intel: Update haswell events and TMA metrics to
>     5.32
>   perf vendor events intel: Update haswellx events and TMA metrics to
>     5.32
>   perf vendor events intel: Update icelake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update icelakex events and TMA metrics to
>     5.32
>   perf vendor events intel: Update ivybridge metrics to TMA 5.32
>   perf vendor events intel: Update ivytown events and TMA metrics to
>     5.32
>   perf vendor events intel: Update jaketown events and TMA metrics to
>     5.32
>   perf vendor events intel: Update knightslanding events
>   perf vendor events intel: Update lunarlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update meteorlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update novalake events
>   perf vendor events intel: Update pantherlake events
>   perf vendor events intel: Update rocketlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update sandybridge metrics to TMA 5.32
>   perf vendor events intel: Update sapphirerapids events to 1.41 and TMA
>     metrics to 5.32
>   perf vendor events intel: Update sierraforest events and metrics
>   perf vendor events intel: Update skylake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update skylakex events and TMA metrics to
>     5.32
>   perf vendor events intel: Update snowridgex events
>   perf vendor events intel: Update tigerlake events and TMA metrics to
>     5.32
>
>  .../arch/x86/alderlake/adl-metrics.json       |   62 +-
>  .../pmu-events/arch/x86/alderlake/cache.json  |   29 -
>  .../pmu-events/arch/x86/alderlake/memory.json |   13 -
>  .../arch/x86/alderlake/metricgroups.json      |    5 -
>  .../pmu-events/arch/x86/alderlake/other.json  |    4 -
>  .../pmu-events/arch/x86/alderlaken/cache.json |   21 -
>  .../arch/x86/alderlaken/memory.json           |   10 -
>  .../arch/x86/alderlaken/metricgroups.json     |    1 -
>  .../pmu-events/arch/x86/alderlaken/other.json |    3 -
>  .../arch/x86/arrowlake/arl-metrics.json       |   80 +-
>  .../pmu-events/arch/x86/arrowlake/cache.json  |    8 -
>  .../pmu-events/arch/x86/arrowlake/memory.json |    3 -
>  .../arch/x86/arrowlake/metricgroups.json      |    8 -
>  .../pmu-events/arch/x86/arrowlake/other.json  |    4 -
>  .../arch/x86/arrowlake/uncore-cache.json      |    4 +-
>  .../arch/x86/broadwell/bdw-metrics.json       |   53 +-
>  .../arch/x86/broadwell/counter.json           |    2 +-
>  .../arch/x86/broadwell/metricgroups.json      |   14 -
>  .../arch/x86/broadwellde/bdwde-metrics.json   |  105 +-
>  .../arch/x86/broadwellde/metricgroups.json    |   14 -
>  .../arch/x86/broadwellx/bdx-metrics.json      |   59 +-
>  .../arch/x86/broadwellx/metricgroups.json     |   12 -
>  .../arch/x86/broadwellx/uncore-cache.json     |    2 +-
>  .../x86/broadwellx/uncore-interconnect.json   |  140 ++
>  .../arch/x86/cascadelakex/clx-metrics.json    |   68 +-
>  .../arch/x86/cascadelakex/metricgroups.json   |    3 -
>  .../arch/x86/cascadelakex/uncore-cache.json   |   24 +-
>  .../x86/cascadelakex/uncore-interconnect.json |   11 +
>  .../arch/x86/cascadelakex/uncore-io.json      |    2 -
>  .../arch/x86/clearwaterforest/cache.json      |    2 -
>  .../arch/x86/clearwaterforest/counter.json    |   14 +-
>  .../x86/clearwaterforest/cwf-metrics.json     |   15 +-
>  .../arch/x86/clearwaterforest/memory.json     |    5 -
>  .../x86/clearwaterforest/uncore-cache.json    |    4 -
>  .../arch/x86/clearwaterforest/uncore-cxl.json |    1 -
>  .../clearwaterforest/uncore-interconnect.json |    2 +-
>  .../arch/x86/clearwaterforest/uncore-io.json  |   26 -
>  .../arch/x86/diamondrapids/counter.json       |    2 +-
>  .../arch/x86/diamondrapids/dmr-metrics.json   | 2166 +++++++++++++++++
>  .../arch/x86/diamondrapids/memory.json        |    3 -
>  .../arch/x86/diamondrapids/metricgroups.json  |  142 ++
>  .../arch/x86/diamondrapids/other.json         |   46 -
>  .../arch/x86/diamondrapids/uncore-cache.json  |   58 +-
>  .../arch/x86/diamondrapids/uncore-cxl.json    |    6 +-
>  .../arch/x86/elkhartlake/cache.json           |  261 +-
>  .../arch/x86/elkhartlake/memory.json          |  171 +-
>  .../arch/x86/elkhartlake/other.json           |   30 +-
>  .../arch/x86/emeraldrapids/cache.json         |   38 -
>  .../arch/x86/emeraldrapids/emr-metrics.json   |   75 +-
>  .../arch/x86/emeraldrapids/memory.json        |   29 +-
>  .../arch/x86/emeraldrapids/metricgroups.json  |    3 -
>  .../arch/x86/emeraldrapids/other.json         |    1 -
>  .../arch/x86/emeraldrapids/uncore-cache.json  |   51 +-
>  .../emeraldrapids/uncore-interconnect.json    |   62 +-
>  .../arch/x86/emeraldrapids/uncore-io.json     |   70 +-
>  .../arch/x86/emeraldrapids/uncore-memory.json |   90 -
>  .../pmu-events/arch/x86/grandridge/cache.json |    5 -
>  .../arch/x86/grandridge/grr-metrics.json      |   43 +-
>  .../arch/x86/grandridge/memory.json           |    2 -
>  .../pmu-events/arch/x86/grandridge/other.json |    1 -
>  .../arch/x86/grandridge/uncore-cache.json     |    3 -
>  .../arch/x86/grandridge/uncore-io.json        |   13 -
>  .../arch/x86/graniterapids/cache.json         |   35 -
>  .../arch/x86/graniterapids/counter.json       |   12 +-
>  .../arch/x86/graniterapids/gnr-metrics.json   |   69 +-
>  .../arch/x86/graniterapids/memory.json        |   19 -
>  .../arch/x86/graniterapids/metricgroups.json  |    3 -
>  .../arch/x86/graniterapids/other.json         |    1 -
>  .../arch/x86/graniterapids/uncore-cache.json  |    4 -
>  .../arch/x86/graniterapids/uncore-cxl.json    |    1 -
>  .../graniterapids/uncore-interconnect.json    |   74 +-
>  .../arch/x86/graniterapids/uncore-io.json     |   26 -
>  .../pmu-events/arch/x86/haswell/counter.json  |    2 +-
>  .../arch/x86/haswell/hsw-metrics.json         |   45 +-
>  .../arch/x86/haswell/metricgroups.json        |   21 -
>  .../arch/x86/haswellx/hsx-metrics.json        |   53 +-
>  .../arch/x86/haswellx/metricgroups.json       |   19 -
>  .../arch/x86/haswellx/uncore-cache.json       |    2 +-
>  .../x86/haswellx/uncore-interconnect.json     |  140 ++
>  .../pmu-events/arch/x86/icelake/counter.json  |    2 +-
>  .../arch/x86/icelake/icl-metrics.json         |   45 +-
>  .../arch/x86/icelake/metricgroups.json        |    5 -
>  .../pmu-events/arch/x86/icelakex/counter.json |    2 +-
>  .../arch/x86/icelakex/icx-metrics.json        |   59 +-
>  .../arch/x86/icelakex/metricgroups.json       |    3 -
>  .../arch/x86/ivybridge/ivb-metrics.json       |   53 +-
>  .../arch/x86/ivybridge/metricgroups.json      |   17 -
>  .../arch/x86/ivytown/ivt-metrics.json         |   67 +-
>  .../arch/x86/ivytown/metricgroups.json        |   15 -
>  .../arch/x86/ivytown/uncore-interconnect.json |  169 ++
>  .../arch/x86/jaketown/jkt-metrics.json        |   38 +-
>  .../arch/x86/jaketown/metricgroups.json       |   37 +-
>  .../x86/jaketown/uncore-interconnect.json     |   48 +
>  .../arch/x86/knightslanding/counter.json      |    4 +-
>  .../x86/knightslanding/uncore-memory.json     |    8 +-
>  .../pmu-events/arch/x86/lunarlake/cache.json  |   15 -
>  .../arch/x86/lunarlake/lnl-metrics.json       |   67 +-
>  .../pmu-events/arch/x86/lunarlake/memory.json |    9 -
>  .../arch/x86/lunarlake/metricgroups.json      |    8 -
>  .../pmu-events/arch/x86/lunarlake/other.json  |    5 -
>  tools/perf/pmu-events/arch/x86/mapfile.csv    |    4 +-
>  .../pmu-events/arch/x86/meteorlake/cache.json |   21 -
>  .../arch/x86/meteorlake/memory.json           |    9 -
>  .../arch/x86/meteorlake/metricgroups.json     |    5 -
>  .../arch/x86/meteorlake/mtl-metrics.json      |   64 +-
>  .../pmu-events/arch/x86/meteorlake/other.json |    4 -
>  .../arch/x86/meteorlake/uncore-cache.json     |    4 +-
>  .../pmu-events/arch/x86/novalake/counter.json |    2 +-
>  .../pmu-events/arch/x86/novalake/memory.json  |    3 -
>  .../pmu-events/arch/x86/novalake/other.json   |   14 -
>  .../arch/x86/pantherlake/cache.json           |   10 -
>  .../arch/x86/pantherlake/counter.json         |    2 +-
>  .../arch/x86/pantherlake/memory.json          |    6 -
>  .../arch/x86/pantherlake/other.json           |    1 -
>  .../arch/x86/rocketlake/counter.json          |    2 +-
>  .../arch/x86/rocketlake/metricgroups.json     |    5 -
>  .../arch/x86/rocketlake/rkl-metrics.json      |   45 +-
>  .../arch/x86/sandybridge/metricgroups.json    |   37 +-
>  .../arch/x86/sandybridge/snb-metrics.json     |   32 +-
>  .../arch/x86/sapphirerapids/cache.json        |   43 -
>  .../arch/x86/sapphirerapids/memory.json       |   29 +-
>  .../arch/x86/sapphirerapids/metricgroups.json |    3 -
>  .../arch/x86/sapphirerapids/other.json        |    1 -
>  .../arch/x86/sapphirerapids/spr-metrics.json  |   71 +-
>  .../arch/x86/sapphirerapids/uncore-cache.json |   39 +-
>  .../sapphirerapids/uncore-interconnect.json   |   62 +-
>  .../arch/x86/sapphirerapids/uncore-io.json    |   70 +-
>  .../x86/sapphirerapids/uncore-memory.json     |   90 -
>  .../arch/x86/sierraforest/cache.json          |    5 -
>  .../arch/x86/sierraforest/memory.json         |    4 -
>  .../arch/x86/sierraforest/other.json          |    1 -
>  .../arch/x86/sierraforest/srf-metrics.json    |   41 +-
>  .../arch/x86/sierraforest/uncore-cache.json   |    4 -
>  .../arch/x86/sierraforest/uncore-cxl.json     |    1 -
>  .../x86/sierraforest/uncore-interconnect.json |    2 +-
>  .../arch/x86/sierraforest/uncore-io.json      |   26 -
>  .../pmu-events/arch/x86/skylake/counter.json  |    2 +-
>  .../arch/x86/skylake/metricgroups.json        |    7 -
>  .../arch/x86/skylake/skl-metrics.json         |   54 +-
>  .../arch/x86/skylakex/metricgroups.json       |    4 -
>  .../arch/x86/skylakex/skx-metrics.json        |   58 +-
>  .../arch/x86/skylakex/uncore-cache.json       |   24 +-
>  .../x86/skylakex/uncore-interconnect.json     |   11 +
>  .../arch/x86/skylakex/uncore-io.json          |    2 -
>  .../pmu-events/arch/x86/snowridgex/cache.json |  261 +-
>  .../arch/x86/snowridgex/counter.json          |    2 +-
>  .../arch/x86/snowridgex/memory.json           |  171 +-
>  .../pmu-events/arch/x86/snowridgex/other.json |   30 +-
>  .../arch/x86/snowridgex/uncore-io.json        |    2 -
>  .../arch/x86/tigerlake/counter.json           |    2 +-
>  .../arch/x86/tigerlake/metricgroups.json      |    5 -
>  .../arch/x86/tigerlake/tgl-metrics.json       |   45 +-
>  tools/perf/pmu-events/jevents.py              |    5 +-
>  tools/perf/pmu-events/metric.py               |   55 +-
>  tools/perf/pmu-events/metric_test.py          |   43 +-
>  155 files changed, 4261 insertions(+), 2690 deletions(-)
>  create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metr=
ics.json
>  create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/metricgr=
oups.json
>
>
> base-commit: 419442c00c667d33e27db4fef9733fa966e6a149
> --
> 2.56.1.915.g69d5ec7298-goog
>
