Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934476;
	b=SCWl4KxQ6P9kEUb7gvttzXpH/T98KIAhO11HIuQKZG0ZlYlL8rxwaILdk8C2e7fHon81
	 E2j2Wr0iWJKy7X8Lj8ksGxHvdMkErE/2mCuq7pmbsj6W7usuub/hFxbTcjKSvPvzSNgjh
	 3lTZ6GITh5Tefke1WeAzNQqLV9U4N63TuDpuZiFKdAwZQI/Xf/rj+vNnA6RdbEMH0xdEG
	 sLRVNeFmXXxvE1NM7M+tzm0e2e4yNhsaBfl7DCwaa/3G2lnSV5njxGiBZXgceuRMruKj/
	 l9TeYyyHHcTTMTROD2wEEYgr2C5B77u0hF8Z16+BySfNR3ni9x9hcI77QihEhY14hOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
	b=l4XDmQpXL+GD+NlnBXL6rq/0JsUPL36LCYvyOuWf03kX3yi5fUDhao/J/qrgqzAavCt4
	 hoGR4D6eHKiZMvqM8NUQXT24F3g5FbblDQyXlh1CItNf54+2NgoFT3uLcewZUyFxLRYTr
	 1U8gcKDKM2nR1NsYIDSz9ax9x657aYswICeymbebueSwJOQMj3pL5I3yNGRRYjShi+QiR
	 llCoTl6z269Spw056v9WcBkek1oHp19+7KNXx5N8R8i2K7g/P+RyGyg5z5u1fBtlie1OX
	 E1Tu+o2SQ3e8nYg0nFqnU5HyGlfp/44O66p2m9jpx5ALIKIQdzR/0GyDHbl85eqVtqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=sgQtqfZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BFC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=sgQtqfZM
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5e346b658so1994167b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:27:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934474; cv=none;
        d=google.com; s=arc-20260327;
        b=V0tUGCTeiaCE6xMHlt+7wufNROV21zqUmxpNx3aXrI5WBErmOjxMaDTsztfEc+CsD0
         0swdQ7UqfIOv6Unn91rOGCQ8mMAQQIP4x6wktesRsBiiVakLeaXbUEHO8hVzkUaSJDf6
         lWjbOBtFa+VoOzloVMYwDDIvYHqUGapmjaspS+nQVL22SQCqmrBxMBthO/acYBK9Jb2c
         INtQR0PWdYQZ/DNAAvmnEyRdtLDnJKzLy90cUN/+FwU+ZrOcTzvE8bOlpS5vCY3G5BWB
         8IhK6gMrKL0D+Hez8ubGCkPzIdygCjA64MFYYHr2X5XPL0BVCjDfkP4vDryQZJH/YL53
         61ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
        fh=SUHWzsk/3bqfDrQxme0Wj1rSOh/lIucB7xOExcNzAwM=;
        b=r3LPp9lJnIQ714RGrO1ezSXkPFXtimr2M1JsK1lbtaSCovRwR7R/g3oJF7i6MBVIeu
         iQ5nGdZ9p63YuJudLcpYlPolUWSoMjnLb7Atfhjj8QcxMaWAviL5Hr5KefnHaVIU57Wu
         pb2XDx+iq3uuXRbuMVYJEn+5LC1PUh800cwX5VKz0ukwrt2ym8BWOnLXAHgPhTlFa551
         JL1BGYmrWUzxkYt+UIHRr45hfQqzayrPe/ZZHh+QlhxboUkxYcLg+TXo2hSyn6XPtU7Y
         wO1KdkDXNo4TKRCLXi/WYhINcwqnPGWjYhSuB0pzI+iJlB29to0IwNZr43nFjicSzmik
         qBGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934474; x=1797539274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
        b=sgQtqfZMLEuf7TUy0g71ZmKm8Wit64OvOLCmHNTOQ5J/FHdYHP/5G+XSJY0reJBg5K
         T7R1YNBEyBeErcsIq0p8DlyUNL1K/TGuz2rhiacLbUJ93XEFi7yk4uF1P93u3q9peyfg
         0+0uq7wyJK4A7z643xrAwl+Lc7IKqh5jMKizw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934474; x=1797539274;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHhP1SUBvHNi5OgUCk2HDeVhueQk/trWgbKjADhKQYg=;
        b=0eceb/qx2MWOGuBs0TbX0wQtH4ZBySiizCn5QXtnnSxkrJdr+T1AiOGdns5bETgV5Y
         kTopbhHs1xt5c3UfBzKuJxkRGBNt3Px0AmFvz9lF71HwMpeMoX8qpdySmIsHDr+jtpKX
         SruR0biolbrTlktwusbMc7P2hlrkpB6lgEK/eMTK5z5Ij3x9j2dNcbUxqfVNRGlTALm1
         CS1oS9jkZbJZTR13FZXMBqWn2FCtmQGlOfsJqFqqjfPMtk2Z1Ab3yQbDAOMZ6MUZMJX0
         nLY5MCW9X+kqj6XTtOpVllozckcBoRDcl3whMoNqu9X+0iCg+xgYLm1uiri90k/xVGHW
         9xoA==
X-Forwarded-Encrypted: i=1; AL+hErFKjxZT5xBsfBHMOOYbdsO5H1t0U/71igNrhPjeSORhP0ZTTVOA2bMNVOqr0DAq9Q2w8J3yVMErqzIWE7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iJlaYjFXRKaEhtoRqWEtal0l1ucrJBPGsLUNl3Hvezas/fZIa
	dmraQ9fzGTxkMjc6EA+yGJU5R0NvedkHf1evXOlRNO3AJTYn2ye9MlsUIC2Hk8zxUpYRXzOenkM
	Fipzg9B/eSaQQtfPEx1b6RMtbTlMnPzNyw9t14j1A5Q==
X-Gm-Gg: AZFdTZcfLpTTpbA4A2SOXqkwmOwmlb33aYEw69ObgIkEJlr0TOyM9uivpDuTl9ZYe0X
	Blvi9Zpxeuj1XQXE7EJ9AO4pKKseYTbdL3f0ulsJySWTBEvrp+mRFlfiEnpbRxp6l4oV9z/yUo5
	vK/z1UylmM+K17mSALpJFILFjia2SfHZZEa29lcxy02ICCd8Uo+ytoPNL3KPAjgA4Hihv91gx/M
	wHn8UyQEo15xU7rJj5BvSxlRIynLWysXU98O7u7j+28qZKWOb3D4LYJ58U9RKY3HEPnfoPiw2Os
	iMKZWwt68ymSnTnCG41qihPdh5Im/l6+jhLvHBJzCpDeXLdZyRjKLzMuZJm1wSMEPSgn64ssEuB
	VabllaG4PT61R9J0AP7aCjq2qSqer3Qih3z/I7CLHYvvSmUPS00mRsKHoYp+t+L69nGMZTLusL2
	hYLXGJWYqvne06lmY=
X-Received: by 2002:a05:690e:400a:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-680500aa136mr363302d50.17.1796934474140; Thu, 10 Dec 2026
 12:27:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:27:38 -0800
X-Gm-Features: Aa3M54qc49xZxCLXK-8YSt0dkeyNwBYsUt3_VUWBUEY8jR_ygz6Ac0wrnTnVBpk
Message-ID: <CA+w=M=TsT33pbUUO7_Lm62vdG2id=wVDwMAmDfKBJ0OxyD7sNA@mail.gmail.com>
Subject: Re: [PATCH v2 00/26] perf dso: Per-binary-type DSO data cache for
 lazy symbols
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namhyung,

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> * Addressed mailing list feedback from Ian Rogers and Alireza Haghdoost
>   by removing the extra per-DSO lazy lock via consistent lock ordering,
>   reading the symtab type once per batch, and freeing cached symtab
>   pages after full name loading.

Thanks for the quick turnaround. I re-tested v2 on the same base
(114463420e8a) since 24 and 26 changed quite a bit from v1.
I also ran the concurrent lazy lookup and the new
cache tests 40 times under ASan with no failures or hangs.

Same perf script run as before, 3 rounds each:

                       base           v2
  eager time           2.18-3.43 s    2.17 s
  eager max RSS        332 MiB        332 MiB
  lazy time            1.91-2.08 s    1.91-1.97 s
  lazy max RSS         182 MiB        182 MiB
  lazy openat          1,223          52
  lazy pread64         891,775        891,182

Output is identical to base, and the numbers match v1.

So the Tested-by you carried over still holds for v2:

Tested-by: Alireza Haghdoost <haghdoost@uber.com>

On Wed, Dec 9, 2026 at 11:49=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Hello,
>
> The DSO data cache currently keeps a single file descriptor, page cache,
> file size, and error state per DSO, assuming all reads target the same
> binary type.  In practice, a DSO may need cached access to more than one
> backing file -- for example, the runtime binary for annotation or trace
> decoding alongside a separate debuginfo/symtab file for lazy symbol name
> loading.
>
> To avoid interfering with the cached runtime binary, lazy symbol loading
> previously reopened, read, and closed the symbol table file on every
> lookup.
>
> This series generalizes the DSO data cache to track independent state
> per binary type and switches lazy symbol loading to use it:
>
> 1. Lockless type lookup and lighter cache locking (patches 1-4):
>    Make binary-type lookups lockless once resolved, switch DSO data
>    locking to a reader-writer lock that avoids locking overhead in
>    single-threaded runs, and include related prep fixes.
>
> 2. Clean interfaces and post-load type resolution (patches 5-9):
>    Encapsulate DSO data state behind helpers and defer binary-type
>    resolution until after map loading so types are not guessed too
>    early.
>
> 3. Per-binary-type data cache (patches 10-18):
>    Split cached descriptors, pages, sizes, and error states by binary
>    type, thread the type through the data cache APIs, and add tests for
>    multi-type caching and eviction.
>
> 4. Lazy symbol loading over the DSO data cache (patches 19-26):
>    Handle standalone DSOs and transient fd exhaustion cleanly, establish
>    a single lock order between the DSO lock and the global open-file
>    lock (avoiding an extra per-DSO mutex), reuse the cached symbol table
>    file for lazy lookups, release its cached pages once all names are
>    loaded, and add corresponding tests.
>
> Changes in v2:
> * Addressed Sashiko v1 feedback by adding a lockless binary-type lookup
>   path, moving DSO data locking to a reader-writer lock, resolving
>   binary types after map loading, fixing fd self-eviction and errno
>   handling, avoiding 64-bit atomics, and tightening the new tests.
> * Addressed mailing list feedback from Ian Rogers and Alireza Haghdoost
>   by removing the extra per-DSO lazy lock via consistent lock ordering,
>   reading the symtab type once per batch, and freeing cached symtab
>   pages after full name loading.
>
> v1: https://lore.kernel.org/r/20261206224731.3306351-1-namhyung@kernel.or=
g
>
> Testing:
> * checkpatch.pl: 0 errors (only two pre-existing conditional-indent
>   warnings around HAVE_LIBBPF_SUPPORT in dso.c).
> * Builds: clang (WARN_CONTEXT_ANALYSIS=3D1), gcc, and NO_LIBELF=3D1
>   (gcc and NO_LIBELF=3D1 ran before the final test-only update in
>   patch 26).
> * perf test: "DSO data", "lazy", "Namespace", and "dwarf unwind" passed
>   (patch 26 re-verified with "Lazy symbol loading").
>
> AI assistance disclosure:
> Developed and revised with Gemini under my direction (refactoring,
> addressing v1 review comments, updating tests, and drafting commit
> messages and this cover letter).  I reviewed the changes and ran the
> builds and tests above.
>
> Thanks,
> Namhyung
>
>
> Namhyung Kim (26):
>   perf dso: Add lockless fast path in dso__find_binary_type()
>   perf intel-pt: Defer auxtrace cache allocation until cache add
>   perf dso: Save errno before pr_debug() in do_open()
>   perf dso: Use rw_semaphore for dso_data locking
>   perf dso: Add dso__data_status() helper
>   perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
>   perf dso: Make dso__data_file_size() static
>   perf dso: Add dso__data_set_file_size() helper
>   perf dso: Add dso__data_is_open() helper
>   perf dso: Pass binary type to internal dso data helpers
>   perf dso: Maintain separate fd and cache per binary type
>   perf dso: Pass binary type to dso__data_get_fd()
>   perf dso: Pass binary type to dso__data_size()
>   perf dso: Pass binary type to dso__data_read_offset()
>   perf dso: Pass binary type to dso__data_read_addr()
>   perf dso: Pass binary type to dso__data_write_cache_*()
>   perf test: Add tests for multiple binary types in DSO data cache
>   perf dso: Reuse resolved binary_type in unwind and intel-pt
>   perf dso: Allow standalone DSOs in dso__list_add()
>   perf dso: Do not mark permanent error on EMFILE
>   perf dso: Order dso__lock() before dso__data_open_lock
>   perf dso: Add locked variants of dso__data_size() and
>     dso__data_read_offset()
>   perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed
>     test
>   perf symbols: Use dso data cache in dso__load_symbol_names()
>   perf dso: Free symtab data cache in dso__named_symbols()
>   perf test: Add lazy symbol DSO data cache test
>
>  tools/perf/builtin-script.c        |   6 +-
>  tools/perf/tests/code-reading.c    |   1 +
>  tools/perf/tests/dso-data.c        | 439 +++++++++++++-
>  tools/perf/tests/namespaces.c      |   3 +-
>  tools/perf/tests/symbol-lazy.c     | 120 +++-
>  tools/perf/util/auxtrace.c         |   6 +-
>  tools/perf/util/cs-etm.c           |   5 +-
>  tools/perf/util/disasm.c           |   7 +-
>  tools/perf/util/dlfilter.c         |   4 +-
>  tools/perf/util/dso.c              | 888 +++++++++++++++++++++--------
>  tools/perf/util/dso.h              |  61 +-
>  tools/perf/util/intel-pt.c         |  40 +-
>  tools/perf/util/machine.c          |   4 +-
>  tools/perf/util/symbol-elf.c       |  79 ++-
>  tools/perf/util/symbol.c           |   1 +
>  tools/perf/util/thread.c           |   7 +-
>  tools/perf/util/unwind-libdw.c     |   4 +-
>  tools/perf/util/unwind-libunwind.c |  30 +-
>  18 files changed, 1347 insertions(+), 358 deletions(-)
>
> --
> 2.56.1.987.g2ec0ab4260-goog
>
