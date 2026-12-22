Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797963150;
	b=pqZeKrclngQx7v1vH4/qGowEXB9M10J5vHhoXUJ0YgEqcmkto9mOOUMOKNS5AnCxvBdY
	 aTLyYJexvrzvXSilOLkgvNOfOxelZ+2YI/fRtOB1VAySDHfutLodtsfkQHSJBY3K9l98j
	 CKXpYCPNgv1lFL6lSAqHYhgZfGCoOrM7IgFHHhgK1G7lb3MD6aJSTeg7ezI3vTBbdCX0u
	 E9KjrY8MZH1Vfg9OOwY9WrJLLqqt3+eoTbse2wiAX8Us33tX5aPWzNqy0k9fK6/BGNEnL
	 gp5GroN/p7uuAKxjtxWXzv9BrHJsK6W/r6hBrR8PDgdE49nEMMCDH727pUJ7p+jJlSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
	b=xnHC6XIUwsTLQ1Dy8J7HmVWhEF/bpJmr8Ek1ZLJ0y0geEb+pd9Ws0HAz8e3ap9bs2if3
	 euvKCj07Wzdd7wCXaF6UC5bek/KEse3pK2/+tLulX8qbcq74YhVBMlpPpvMoV6iyKAuF7
	 mLI+NAH8fW70X9wfyS7bNMXVZXTdht5kX52om8xRYAtf5pS3hFsL7p2g8yo4SWOq36NBe
	 f98+IzIjX7dtgGkx5j1eAHpGpoad1Ie+/9LnlWfBRIwu7QYeU9U4pbENNg0+QEMx2UOCM
	 0BY6D3aQWF7Ym1vHydauZEj5bWYdfaU0X9oJQZfOgHkXCoOifF3/urJiwVBPuC5SA8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIi59aGb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42E4606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42E4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIi59aGb
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c91e29ebaso116640585a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797963149; cv=none;
        d=google.com; s=arc-20260327;
        b=LWhXz+TsxaLmANXvKeqKb35TyOXVAOXDnINKC87EFK2giLEfCuvMiWPcQ34CSxr0aI
         384jbB9NuxfGsmLyKZwrxvV8bRcHBQ2h4ecfeIn9zytQF1N1il6o/FETqLQq+Fxn4U5I
         32lm6vYHbhGv+5SfKya4N6Lv9r4NBw+CIThqCE/coJ89w1d3tv/JLGf/20XrcIYs4KM7
         reomCs87UDMv94a8DlRASQzixMWQs2b6qr1VYLCAgX4tUZh5ItqdvYSZlZ/aLm6ZMYt6
         gFRO8Rf7RGbSCDioJROoW23xv1jhtsw1SCdyT+f+SZWWxR/YTOpMJ0mzoQa+fALZib7Z
         2n2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
        fh=PpnO4ENcH74J0mRUTnCGNzeKXnyClcwhpyVAcoRwuVU=;
        b=WJs4rgkiXGNG52EjRLILFPRJHQjzR/BUX001irQZv6vFgCTvEWr+tsaCdwdGgcuMVv
         pIXbqlA1PW49cpX+ToxZw4pRwNHizG7gE7OiNDdjlfhxxmZUJPXHdI/prplzp29P8brM
         +Q5jKQknN/fbOUxsLOWgZv0q26sPR1QYhs6vEfqp8kZw98zNW8nmwy55LLc48+0PgD6z
         nqBg7WRgzosUtGS9wZdb1i4dq3sRHQbzfBaxEpvNlcaZzUeg2yS1ok3oXZv7OPitdV81
         Fm19ETuJ1KwJXcP4WMEX8XTeqj6gRdBe3oOU2kDKStm6zaqXw1qoBPmbk122qKogx7xR
         kAsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963149; x=1798567949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
        b=FIi59aGbrrX5JU8Z3saWJGlNoequ8NuDz+A8RpnwjOrjnPFnIOHbpc6YZ7LlLUHhsg
         2+VuZ51SoLeBC8336XatZeoYRfCIfyxxOCcVMbhiYp5/OrqgmTpP3Yn3DCG1y9SOUu3L
         h2pN3jioohF33AxZYOwh84GmmOLumYWwsb/RwCZM1a2w5/KoC4hQ/yaBqTXc27TQg3g3
         32TDxHgRsrkkO2D6RFjAYtdDLNUvUm2Gp/KbBm7W/4OZfgB52gHl3rsyPX1cxc8ezDSk
         YVEjPgxidT6U0lK6TrKi4zI5a3coGzUByojp9qcxyqAqJZ3q2PEd7q7aE/Ka1Q+2xPkB
         sabw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963149; x=1798567949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o36llqtKsL1Zj9NgwKu6dDfiQc1f3Wio6a3bNd6B6sk=;
        b=GNpcewql0M/LFmfepDLwWCaH11aRYa0q1zlB4QYMRrwhJwmqQmELkM0kas1Cnc9KQu
         JFTbVuaKO8BaIHNfdu6YyK3TTqjocDlQCxTJVqFjpVrj4TV+jOiX+2rdyCi8al5RTT3C
         Nk5NtXw6daNy2zgW/KUPCytq5ROy1Pdq8ig4gXurEq8ieQl/MNl4L/vvmPEeZR5DC8Z8
         Ub6NNXMz2oYB361KmqKwYQ0UY7/H8VlvFm1Pdx2+9W5TTamZ/i3/6AhNhN0JhJVRrHkw
         +tt5w6QW2KUiw3BTnR2ISWq6mc8arG9BbJ79TCMG1uTmHOqtBxASlJlErSWGz/6BXDW/
         DJxg==
X-Forwarded-Encrypted: i=1; AL+hErF3XnkT74eGOrPUrSSP+eqn6feblxcV0g/JZ3dVw134V/pfU4J1QeKOc9AJSXEuPNYz2M8TJG1lBAkeniI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnW+NZOQV0g4C6GzrqsuGBnwekCw2qvxpXmGeyCIDHeSPLGuUI
	5nNfIY9PSw+/QvIPZ0cwxr1nHTzEa8EcTzgKBdIS57OWmQYHZx46iHQj+dHpvNpZEfxPkm7npF5
	oKKRUZq5MSwHzIK9diJNmujZ9zrRsU7Y=
X-Gm-Gg: AZFdTZflED0NXnMnpJNQw2a3vCsbiV9b7q+v8zIIA95YkL0FIjwHTW7lGcgzuj86CxQ
	rj81ucOSS4vi2Qq8+rjbZwUvQ8IaNYQWDS4AHZ7oGCgH7vRzSFJ3ij78or8dbr93QpKnoP5CeeS
	LVQNV1kVkpCQjHByzpamrWT4Pomovnx4U2bQYVB90nJYro3Jl9Om07XbV/QcRbYHB/wbRhTkNh7
	/FCdVsjWtVGbR0BV+l4FcD8uhLBEafvG+qbZvsUBaUIqqJuwnqRpaplvilcyEUnB/YM6sBOZZQk
	wW/DZl1P1zTI0DlVlF0FirsgM44pbQNqCaOSbuv3FlCeISTGE1e+hl75FbxcxW6mE32yMoeKY1O
	Ylh5otFaLkNq4DmqozQsEBgfxZKelvNtMT6AEAw6lWocn4KpxH9708rhBPLMxW41p00KBay11C2
	TGve9/Q2T1gPWeZsWDxz8KEKEV+K5nrs0GA3Pv5b19jvU4ZU/oZzvCEKuNwy0=
X-Received: by 2002:a05:620a:454c:b0:953:de73:456d with SMTP id
 af79cd13be357-9562b55358bmr512142385a.16.1797963148638; Tue, 22 Dec 2026
 10:12:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
From: Matthew Wood <thepacketgeek@gmail.com>
Date: Tue, 22 Dec 2026 10:12:17 -0800
X-Gm-Features: Aa3M54ogB7davvSzZQ0o9yc4OKwGpH4ubDOHs1BdSl6hCTRE4Tv0pXOrHOLmQ6U
Message-ID: <CADvopvaFcBSJhb-q+dWV5ciAoEiPrgRb2RXojircAe8YFD2=qQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] perf unwind: Skip symbol lookup for map-only callers
To: Dhruva Gole <goledhruva@gmail.com>
Cc: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com, 
	james.clark@linaro.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:03=E2=80=AFAM Dhruva Gole <goledhruva@gmail.com>=
 wrote:
>
> Abstract
> ********
>
> Skip symbol lookup when perf only needs to know which binaries are
> on the stack, without losing libdw's separate debug-file lookup.
>
> Summary
> *******
>
> Since v6.17, build-id marking at the end of perf record walks sampled
> callchains. On arm64, even frame-pointer callchains use a short DWARF
> unwind to recover the leaf function's caller. Matthew Wood reported
> that demangling a C++ symbol in this path left perf record unable to
> finish writing perf.data after the workload exited.
>
> V3 reused part of the symbol loader because skipping symbol lookup
> also meant losing two things the loader found: separate debug files
> and build-ids. Following Namhyung's review [0], v4 uses perf's existing
> debug-info search for libdw instead.
>
> That search was not yet a drop-in replacement. It missed perf's
> build-id cache, and adding the cache paths did not help if the
> one-time search ran before the build-id was known. Even when it found
> a file, it could pick a stale one or overlook a usable file with
> only .debug_frame. Patches 1=E2=80=934 close those gaps without letting
> unwind-only files hide full debug info from annotate or probe.
>
> Patch 5 lets libdw find separate debug files without loading
> symbols and prevents that lookup from hanging on a named pipe.
> Patch 6 can then skip symbol lookup when only mappings are needed.
>
> Limitations
> ***********
>
> The opt-in libunwind backend keeps its .gnu_debuglink fallback. With
> symbols disabled, it can miss callers when unwind tables are only in
> a separate file found by build-id.
>
> Changelog
> *********
>
> Changes since v3:
> - Following Namhyung's review [0], replace dso__load_symsrc() with
>   dso__find_dbginfo_type() for libdw.
> - Patches 1-5 let libdw find separate unwind tables when patch 6
>   skips symbols. Without those tables, unwinding can stop at a
>   library and build-id marking can miss binaries higher up the stack.
> - Keep Matthew's optional symbol lookup in patch 6.
> - Link:
> https://lore.kernel.org/r/20261030193237.1440673-1-thepacketgeek@gmail.co=
m
>
>
> Changes since v2:
> - V3 reused the symbol loader's file search, kept the build-id reader
>   in perf inject and added a comparison of unwinds with and without
>   symbols.
> - Link:
> https://lore.kernel.org/r/20261017000158.1178269-1-thepacketgeek@gmail.co=
m
>
> Changes since v1:
> - V2 reworked the approach based on review feedback.
> - Link:
> https://lore.kernel.org/r/20261014151326.4142140-1-thepacketgeek@gmail.co=
m
>
> [0] https://lore.kernel.org/r/au18AJ94dUsE5PaQ@google.com
>
> Dhruva Gole (5):
>   perf dso: Look for debug info in perf's build-id cache
>   perf dso: Read a missing build-id before looking for debug info
>   perf dso: Check the build-id of debug info candidates
>   perf dso: Fall back to a debug file that only has .debug_frame
>   perf unwind: Find separate debug info without loading symbols
>
> Matthew Wood (1):
>   perf unwind: Don't look up symbols when the caller doesn't want them
>
>  tools/perf/builtin-inject.c                   |  31 +----
>  tools/perf/tests/dwarf-unwind.c               |  51 +++++++-
>  .../util/arm64-frame-pointer-unwind-support.c |   4 +-
>  tools/perf/util/debuginfo.c                   |  13 +-
>  tools/perf/util/dso.c                         | 120 ++++++++++++++++--
>  tools/perf/util/dso.h                         |  24 ++++
>  tools/perf/util/machine.c                     |   7 +-
>  tools/perf/util/unwind-libdw.c                |  44 +++++--
>  tools/perf/util/unwind-libdw.h                |   1 +
>  tools/perf/util/unwind-libunwind.c            |  15 ++-
>  tools/perf/util/unwind.c                      |   7 +-
>  tools/perf/util/unwind.h                      |   8 +-
>  12 files changed, 253 insertions(+), 72 deletions(-)
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.53.1-Meta
>

I've tested this series on x86 and arm64:

## perf test

Results are identical between base and patched on
both architectures.

    Test                                          x86_64     arm64
    vmlinux symtab matches kallsyms               Ok         Ok
    DSO data tests (read/cache/reopen)            Ok         Ok
    Symbols / Kallsyms symbol ends                Ok         Ok
    Test dwarf unwind                             Ok         Ok
    test addr2line inline unwinding               Ok         FAILED (1)
    perf annotate basic tests                     Ok         Ok
    build id cache operations                     Ok         Ok
    perf inject to convert DWARF callchains       Ok         Ok
    perf inject --aslr test                       Ok         Ok
    perf pipe recording and injection test        Ok         Ok
    probe libc's inet_pton & backtrace it         Ok         FAILED (2)
    perf record tests                             FAILED (3) FAILED (3)
    test perf probe of function from different CU Ok         Ok
    Test libdw unwinding of multi-threaded procs  Ok         Skip

The failures are existing and happen on the base, with the same failing sub=
test:

    (1) Failure to open event 'task-clock:uH' on PMU 'software'
    (2) perf record failed to write perf.data
    (3) "Uid sampling [Failed to record]"

On x86_64 the LIBUNWIND=3D1 build of the patched tree also passes
"Test dwarf unwind", "DSO data tests" and "Symbols".


## Reproducing the build-id marking stall

The tested workload spins in one function, but its demangled name doubles
with each nesting level (P<T,T> substitution chain, ~2^N characters). At N=
=3D28
the mangled name is 203 characters and demangles to 2.28 GB, which takes
about 11 s and 2.2 GB RSS in __cxa_demangle(). At N=3D30 the demangle fails
with a 16 GB memory cap.

    workload: gcc -O2 -g -fno-omit-frame-pointer, function named via
              __asm__("_Z4spinP1PI" + "S_I"*(N-1) + "iiE" + "S0_E" ...
"S{N-2}_E")
    command:  perf record -e cycles:u --call-graph {fp,dwarf} -- ./workload

"overhead" is perf record's wall time minus the workload's own runtime,
i.e. roughly the time perf spends after the workload exits:

    arch    call-graph  N   base overhead  patched overhead
    arm64   fp          28  11.8 s         0.5 s
    arm64   dwarf       28  12.1 s         0.6 s
    x86_64  dwarf       24   1.3 s         0.5 s
    x86_64  dwarf       26   3.7 s         0.5 s
    x86_64  dwarf       28  13.5 s         0.5 s
    x86_64  fp          28   0.5 s         0.5 s

On arm64, base perf is stuck demangling at build-id marking even with
frame-pointer callchains, through get_leaf_frame_caller_aarch64(). Base
overhead grows exponentially with N; with a deeper name it doesn't
finish at all. Patched overhead stays constant and as expected, x86_64 fp
callchains are unaffected in both builds.

The build-id list (`perf buildid-list`) of each recording is identical
between base and patched: the workload, libc and ld.so. perf report
gives the same top symbol and the same callchain
(_start -> __libc_start_main -> __libc_start_call_main -> main -> spin)
for recordings from both builds.


Tested-by: Matthew Wood <thepacketgeek@gmail.com>
