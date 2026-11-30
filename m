Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795999081;
	b=F7Q4SeSXYEf+YOBpVw5wldqT9vvCGbg/B+AsBhpy1WJVihW2CgaQONzD3EqtWgwI/jMO
	 3IMdNzCtV39DO1ZvsuoI/7TH+eqNKiTEdPZIPDM8TC7lKUeg/Fj2VWjq8qK+nA5vecw5N
	 0Q4PwE5hsYilRmbhJV70ic1sDaWKBG5Eq6DfygklirI+x6X8iYpXhIsc5xT+7i3be+cdr
	 sVMy9p1qJZ5QUwm8wySX8k07D72mc7FyH/TqvAjutWtGmEVJHx17wmuXM9lgvOIhX9c7b
	 T5+e+y2OyIJsBZHLlfQDeQlUwjwcY5kR0XEZUxOZY/mmxW1aF4AwHNfmQyO8qJqPtxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
	b=JDTBL1nr79X9uHSqfBn4mAYkElRF7jUTqCFxUhbms5lKzv8EQS5xa/Vv6xyHaCkE2zWH
	 +RYQ+BVfMDemzDMqtg9MxCVFyo50yIfrxzdxFACHVEANy6nNIyf1GC4FM1X9meaSO9XDI
	 4w/bBaLcaJ3HN/MYSsQdpLjWA++Rij948WM6G1lxSZ21/h5QPZnXzLoOh5cah2py21Ffh
	 zjlbOMMU6+RtwWG9SjiC70vaVpuBngdFM+/CBxqawMTEG4ViAkFZSXtghk8dk6+0h+tFi
	 Ia4ffr3Y0VwcTaR2l6jXF0+zUPAyDRRLVWhqzp7KaPB2jazyjEAUB6at00TciTyXpCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGvizKlS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABD5606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABD5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGvizKlS
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55dd1f9b760so472511cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:38:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795999080; cv=none;
        d=google.com; s=arc-20260327;
        b=d0pQNbit3zyMNKHOcNfa0djXCHf1PqkTe8O5y2azoRfnFZFb6EK4YLvevz0RG7iUnT
         c7nYmMgSE8k3xw31MRj8tQJyhXhik27MA4dqhI8k68ZPTiIjjXZsCrX7n13XYhWLVTjn
         gxPAivb6jia3poX0GeXZRU/hmTWv0DwzQuULboOxPrMqClcajR7anFxAac9hGIyckdnZ
         1/zNBIxdhzcLBpDvr+sr4QVom9TGGl96cqN4bqNHjzVjlL2Mid9eMyd6StX9XI+hRk9W
         hoUnPQgQLS5Q6uBBB4WGI5bBJkRNMoWBlEBjp297ViyVYYwCdXfbni27anTE0StWZsOg
         8lLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
        fh=ZUEe6GFZp4iRMxMVQGjBEQWmF6eYFgixYtUHb8STCGE=;
        b=lcC3Li0aCE8ob3yDbutcZHSxx3g99WT8irLDkXO8WZ7VDUGSLWEdX0fq0MrTeUKBbI
         nFg15TX95ITZsmWtMGF4oicZ2oWJ7rlX3gXzHbQa8lBPjLiUZ6JTodKus5KCd8cgyqhz
         FqpPl0FBVX2ZZLwj+t/wIPzsv5WgLhJzcmkjHRSaWPpdIXKDDVbLAj0KM5WZ09pN29eL
         xrN4GdrFi3q9of8HMsC0t0/ktVPqdboEdJiGsIjt7XmJY6+rO/Wd9+P4haquR5X70bca
         87wIbCy+CaHTyl+OMN+JfN1GukNUBsNy6psy8M9YVeJZay1M2g0Yo4uY8cLklViW+eY2
         6qSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795999080; x=1796603880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
        b=CGvizKlSD2iGBxVRpBzbFCogyHuG/bIyk+0Co2gX312S8qCLuC34/IdZSR79kMSRUT
         b1U4xuEJQBHNTTRnCqTm4CxvfVVMy7+wIkDXBZBgir2GeSLF2A78icGJ3cX3iZbRKH1Z
         yG76V0GmBo02N75ggYuw3wVj7NDxnV+4JPgJL00QFbCNDh+8iGm45LTNnBUnmZ2xZnLZ
         jCQCZ0IO9QuaESF4ZTpHux9JWD3n91cZDr/319CgkC7hHF2Kam4C7lZGC5tBeqjs/U8K
         YxhpVqbVVmcpNckToPcaA84J/jKJqlDdznPWHiHJ1BKaDPUz5pDjm8HHa/sHfhUMq0gm
         Punw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999080; x=1796603880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
        b=N+D1vOSIQZOnl3lUzrrXQ0npoPbnJ4Z6ZbC6pQcK0+pCUcFxwVqbNTEMFwk3S5jPOd
         TWAeE+xsLlk9oVo3HQ/vHf3AKfeFgKv9pIW3mr2M1L/TQyNGO2lZ416jpk6qYbEulC77
         CXRYD/rMXCClkoWEDe7nuRDD8xUooSaYmCKG0us7rEICr2QFzXK5V3Z6HxMkpxqQ8XZA
         hzaHf73coBCg8FsnCO/HYalVqBsYuPhc+aTz1jH/Lc5RD0HxIsRH2IZWPSAmDpIv/jq+
         N085OISvnH+lxURvO0vPTGezgB+B0Aqw62FPDZt34/qQY4AJldcLpjidynRXXBMLgUXP
         jv6Q==
X-Forwarded-Encrypted: i=1; AL+hErHUjlEPVx0oYR8xiHgU5Fxeyma8mMtnGxzOV005a13VzA5TqaApiDMYFyWDjmL03s1RzvAdjaAColUI24M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gzJNQD6qjjiH+/DSSFc9DTZttWi4ADCUW4GHz7IKB46zKdkmq
	tOWpvY+pDknRN0RdIzDne3bJxX8xJTozUuCLyF13G8JY1kxQigRICY1Ik3N8KeeA/FxdipdAWTl
	JgCLJ+7x8VCEFJA+hVESta9tnq9ugMZ0QamCcEvjE
X-Gm-Gg: AZFdTZd6ZGVPZNA1Ny56GYocBxHeNTnPqTkzDWZTL8QFksg/6gsJQgcrD96w7TbiMnH
	rDJ3zJIr0vRpP3WnN9jfW7AWNxzYsMafMbr92g1mQAojop4szcvYNN1+QrjABe6QLP9VZVKODRY
	17o0epKLwPwtaLhrYkDPh0xvrdpBRl2Z6UV1OJzk0HW0Mo1qu19tvhRYh4nHli+Ii5jivIZrdbl
	SPi9lBtU4mpm59mNvbDMXTmZlvFdGuy04pS/LHq8gPJnR1xDnqw/3A/QDZzaNG7Y+wQV/eU33GS
	CBfOGqkoaZoMOikMFmUzcApODHtoFRmsTkxTYOGpH8upFA038fvov5ST+SD5lelQ1pZe3VMae6w
	n184ZzUh0hcMb5Iqp2649EDiYng182Nplru/y
X-Received: by 2002:ac8:5cd5:0:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55d881708admr135757001cf.5.1795999079768; Sun, 29 Nov 2026
 16:37:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116070038.2968725-1-irogers@google.com> <CAP-5=fU9C5BTqgHXLvXMzo90a2+LA6PmXbvUkXsrjJ2A_mMyWg@mail.gmail.com>
 <A5B66C3D-C42E-4C9F-9C57-B71941F55A40@linux.ibm.com>
In-Reply-To: <A5B66C3D-C42E-4C9F-9C57-B71941F55A40@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Sun, 29 Nov 2026 16:37:48 -0800
X-Gm-Features: Aa3M54rRjLmUDYIJ84FgB8HBzwpXvkZGFiNiiFzQwcAMXg5hvqLOAbBichcSExE
Message-ID: <CAP-5=fX-0XGXDfQiDjz_ngibPUwPgQkm4wtJZwsT8Oirzv=7Ag@mail.gmail.com>
Subject: Re: [PATCH v2 00/10] perf jevents: Block-indexed string compression
 and default JEVENTS_ARCH=all
To: Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 9:41=E2=80=AFAM Athira Rajeev <atrajeev@linux.ibm.c=
om> wrote:
>
> > On 25 Nov 2026, at 3:22=E2=80=AFAM, Ian Rogers <irogers@google.com> wro=
te:
> >
> > On Sun, Nov 15, 2026 at 11:00=E2=80=AFPM Ian Rogers <irogers@google.com=
> wrote:
> >>
> >> Compiled-in PMU event and metric tables (pmu-events-in.o) currently
> >> store ~6.9 MiB of uncompressed string data in .rodata on x86 alone,
> >> causing JEVENTS_ARCH to default to $(SRCARCH) rather than all and
> >> preventing out-of-the-box cross-architecture perf.data event/metric
> >> resolution unless explicitly built with JEVENTS_ARCH=3Dall.
> >>
> >> Compressing big_c_string as a single whole-table stream would force pe=
rf
> >> to allocate and decompress megabytes of unused CPU models' strings on
> >> startup just to resolve a single event, whereas compressing individual
> >> short strings suffers from poor compression ratios and per-string
> >> framing overhead.
> >>
> >> Instead, this series introduces "block-indexed string compression":
> >> sorted, suffix-folded event and metric byte records are packed into
> >> ~8 KiB blocks without splitting records across block boundaries, each
> >> block is compressed independently (sharing a single preset or trained
> >> dictionary across blocks so ~8 KiB blocks retain high compression
> >> ratios), and every uint32_t string offset is encoded as
> >> (block_id << 16) | sub_offset. An ~8 KiB target block size sits at the
> >> knee of the compression vs. random-access curve (smaller 1-4 KiB block=
s
> >> pay 22-128% more .rodata for per-block entropy headers and index
> >> entries, while larger 16-64 KiB blocks yield <15% extra savings at 2-8=
x
> >> higher decompression and page-fault cost per binary-search probe). At
> >> runtime, pmu_events__get_string() uses a lock-free atomic block pointe=
r
> >> cache to decompress only the touched ~8 KiB blocks on demand, leaving
> >> untouched CPU models' and non-host architectures' blocks compressed in
> >> .rodata at zero runtime CPU or heap cost.
> >>
> >> The series starts with a standalone BigCString raw-byte fix for
> >> describe_metricgroup() binary-search ordering, prepares the string and
> >> PMU table layout, adds the zlib, lzma, and zstd block compression
> >> backends, and switches the default JEVENTS_ARCH to all:
> >>
> >> - Bug fix, string layout, and hot-path isolation (Patches 1-4):
> >>  - Patch 1 stores raw NUL-delimited UTF-8 bytes in BigCString instead
> >>    of C-escaped strings, fixing suffix folding and describe_metricgrou=
p()
> >>    binary-search ordering on prefix-overlapping names (such as "Bad" v=
s
> >>    "BadSpec"; Fixes: 66c6e0c10027) without changing empty-pmu-events.c
> >>    so it can be cherry-picked standalone.
> >>  - Patch 2 partitions non-folded BigCString event strings before metri=
c
> >>    strings and sorts entries lexicographically by their raw UTF-8 byte
> >>    sequence within each partition so identically prefixed event names,
> >>    encodings, descriptions, and metric expressions cluster into
> >>    adjacent ~8 KiB blocks, improving block compression ratios by
> >>    ~20-23%.
> >>  - Patch 3 stores PMU names directly as const char *pmu_name string
> >>    literals in struct pmu_table_entry (only 68 unique PMU names / 536 =
B
> >>    across ~443 rows across all architectures, already in .data.rel.ro)
> >>    so the compiler/linker merge them in .rodata.str1.1 and hot PMU
> >>    wildcard scans never touch big_c_string or trigger block
> >>    decompression.
> >>  - Patch 4 encapsulates big_c_string offset lookups behind
> >>    pmu_events__get_string(uint32_t offset) across pmu-events.c and
> >>    pmu-events-string.c.
> >> - On-demand block decompression backends (Patches 5-8):
> >>  - Patch 5 packs big_c_string into ~8 KiB record-aligned blocks indexe=
d
> >>    by (block_id << 16) | sub_offset, adds lock-free thread-safe atomic
> >>    per-block decompression on demand, and adds --compress=3Dzlib using
> >>    raw Deflate with a <=3D 32 KiB preset dictionary.
> >>  - Patch 6 adds --compress=3Dlzma using raw LZMA2 per block with a 64 =
KiB
> >>    dictionary window.
> >>  - Patch 7 adds --compress=3Dzstd using ZSTD_decompress_usingDDict() p=
er
> >>    block with a once-digested shared 64 KiB ZSTD_DDict (~26% smaller
> >>    .rodata than dictionary-free ~8 KiB zstd blocks).
> >>  - Patch 8 wires JEVENTS_COMPRESS into Makefile.perf and
> >>    pmu-events/Build, preferring zstd, then zlib, then lzma, and fallin=
g
> >>    back to none.
> >> - Testing and JEVENTS_ARCH=3Dall default (Patches 9-10):
> >>  - Patch 9 adds prefix-overlapping metricgroups.json test coverage and
> >>    an 8-thread concurrent event/metric/metricgroup stress test in
> >>    perf test pmu-events.
> >>  - Patch 10 switches the default JEVENTS_ARCH to all. Bundling all
> >>    architectures (x86, arm64, powerpc, riscv, s390, nds32) with zstd
> >>    shrinks pmu-events-in.o from 7.16 MiB (x86 + none) to 1.11 MiB
> >>    (all + zstd, -84.5%) and cuts the stripped perf binary from
> >>    13.32 MiB to 7.28 MiB (-45.4%), with ~3 ms median wall-clock
> >>    overhead on 'perf stat true'.
> >
> > Ping. Sashiko reviewed the patches, and they are clean:
> > https://sashiko.dev/#/patchset/20261116070038.2968725-1-irogers%40googl=
e.com
> > The series adds a small decompression cost but yields much smaller
> > binaries and cross-architecture JSON event/metric support (still
> > optional but defaulted on given the cost is now minimal).
>
> Hi Ian
>
> I have an observation while trying this on powerpc.
>
> =E2=80=9Cmake=E2=80=9D is picking all arch, logs showed json under pmu-ev=
ents/arch/x86 and other arch as well which is good.
> But perf list on powerpc shows "Memory_BW: [Grouping from Top-down Microa=
rchitecture Analysis Metrics spreadsheet]=E2=80=9D
>
> Below iis difference in =E2=80=9Cperf list=E2=80=9D, without/with this pa=
tchset:
>
> --- cmp1 2026-11-25 17:24:21.433570078 -0500
> +++ cmp2 2026-11-25 17:24:29.133570078 -0500
> @@ -31,7 +31,7 @@ Instruction_Stats
>  LOCAL_NODE_PUMP_RETRY_RATIO_P01
>  LOCAL_NODE_PUMP_RETRY_RATIO_P23
>  Memory
> -Memory_BW
> +Memory_BW [Grouping from Top-down Microarchitecture Analysis Metrics spr=
eadsheet]
>  Others
>  PowerBUS_Frequency
>  REMOTE_NODE_PUMPS_RETRIES_RATIO_P01
>
> powerpc's nest_metrics.json uses Memory_BW with no description of its own=
, so I think it picks up x86=E2=80=99s.
> Do we need update in describe_metricgroup() to handle this Ian ?
>
> Note: While trying this on top of tmp.perf-tools-next,  patch 8 and patch=
 10 has conflict on =E2=80=99tests/make=E2=80=9D, I applied it.

Hi Athira,

That looks like a bug in how we are handling metric group descriptions
when they are shared across architectures. Since the description is
being picked up from x86, we should update describe_metricgroup() to
ensure it only uses the description if it's explicitly defined for
that architecture or handle the overlap more gracefully. I'll look
into a fix for this.

Thanks for catching this and letting me know! I'll also address the
merge conflict.

Thanks,
Ian

> >
> > Thanks,
> > Ian
>
>
