Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483789;
	b=I3LDn5lZ1rpFxQnULaNubH7YzNPrwV+WFn7bUveLIIWEqXXVUTriEz3XwYqgxCR5vjvh
	 CLeEGUKvA/QmXAH4qMfclHswEFmXClXHVk4aAt2AZNt96RcZEMjhylY9C+rntMTfMPKUm
	 j8THy1rYuCi1ByE5iq6nLyDjJRn7M6tC3ftGg4T0iW56XHzarayRtNnp1vyQSkSINXPzN
	 fJ+KCw8Mo9imytts4Ob05+zmMFLxVBJHVpMZO25DVDIXBY/TyrWCEgPaCE60NV0k1nkvi
	 0SQ42B079ignFcv3X7AgFkQXHOVfoJ6CCuVzxSiEIuU2NpHVB0H3ByJT0hb9HrHeWRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vY2o60PDi/2OvSyP6ZX4YNlaVToR8wt6EM7pCFLaYYw=;
	b=OkcDgrXItsDJdwACBpIS9G9xW2X4w2/YbS3MX5QejZo6SM/Qvrg3IHTc2VkFV6ecp7SR
	 N9vUa0CtL9btO5gq23JW4mXPkIL1uYonAbBuOEDyS9BCZu3mUyuW9uP/enIsUIB5qKkve
	 BGUNTWf1GgLteek7503PxhbvgYqSDJ+9iq3l+SCtEDF+B0WYDHEfINpd54eVGAa/Wlwui
	 BE4WM7gLQVQB0wwh1565V9KSeHIOVDGkhfh51TANjZ+PoixEHrr4hU6ziXu30uvcJScRB
	 E+fkz8dzLPmBRyiIRhAjM4BDhQ2xCsoAqbXOcATBfoqHwnRqLGNqeynImhyeZBE/YJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ikk6DMn3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395CD606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ikk6DMn3
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56020306a65so154781cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:03:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483788; cv=none;
        d=google.com; s=arc-20260327;
        b=BE9rqeJnnzFRHwAZQI9XwKJEsJYYW4mNfEr56Dtx6OKJb3fuo5LWJaL35Byjl2azQM
         bhWShFohYmpcRwsvbWDrk2drmi39jE02GbwSwD9oqcQ0urNW/Tx6HCqOQ0H7Q7lRH5px
         bPtSa1kjSRRW4tV+21ZKR/LnGXR+n0CIzEX+pYktUDBwoKNQdh5rjBkH1RADsitAeFOj
         JVrQE4fRpGy21dvN3fWVfO4gfC5LmykmRFfVSBQSjXuwnCBq6zJPvYVaZ8qiMYf6wZ0x
         /e5pqAE8LDp7Zs/UtddXbWUEPw01NCXpzmQ4rSTeaSrjoDKGRXTgj4NL2J+3LKIGBiOn
         DyhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vY2o60PDi/2OvSyP6ZX4YNlaVToR8wt6EM7pCFLaYYw=;
        fh=8XCv4BReS/MA9tB/mUaljt8UcxW2F23+2ImkOmQAdIQ=;
        b=AtefIV08Vewapi4EQhrwdi8MV1QsFQK0pFbhfdr8WBTROCzlsxfecy6RL23LfQxU1l
         Uu+zQ1VWZxS90K6Hu0Y4CcB5zWIF8izNgHoRW1GfdD/Yo/F8/ys1XJ0ieovbf2qJNuU4
         NCzndt/lkYT0FadS+nl2StGwfWgWcuGZrWHD/WIP5IfjJvlHr5VaOJh90POckfDgOHi/
         xK1ExGn24l0O96hNzu7XKnGNFfvDSsoCbOgMGr1/4kXalmII2tNGnVGkrJenMQAntyUZ
         6dTS+1aWVtWyL+5lX3IlLDfqIr01dqz093mTTtAoXNI9MUPvBagyvCDQCnWr364KiIh4
         QT7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797483788; x=1798088588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vY2o60PDi/2OvSyP6ZX4YNlaVToR8wt6EM7pCFLaYYw=;
        b=ikk6DMn393md8IfuakvzhZuuphu+q+taCrxaBxy84Q7UvY7XYaCsHz4wybR/bZHEUC
         7ISy4GS2KCr/AAQtUkVNcNalGdX4ItwNbFjyvh5MhpAtsGVq8o0WNp9Uuoki6zweODaT
         1VW7Oh3NzVS/xvZN025HiooVxAfIWPQZ6yt4ozg1YBZgkkx1OUrIGDJnwH4K1cF7aUpA
         +KQAbECb7YcT8zIh1Z0pl77X/xocWc0tML7HOLilb1X6HChwlKxe86vWCfD/K3Yh1Kaw
         KOWqXbprLqzXXnkKe2ZI6FleYnAHz+HW1t9qFn/tUN4zGc65hfLoPlOOM1g+E1/2dixE
         WF1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483788; x=1798088588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vY2o60PDi/2OvSyP6ZX4YNlaVToR8wt6EM7pCFLaYYw=;
        b=eMcyFxUGUGYcarenjMbzurmcc15F9Z08kchYPHqi90z3RbpomxVv6+phjltdfT14rO
         TYfyjWQ6TgJo40v8SZJKfaqjmGaJ6X3nPvh2JveMzvCx2fQy6nnN2wU6RMIx4pC6LAqn
         0tKFWToQitS2nqTm2lY1yqiw5ACCNNlG1wE/GhXBrxagIuHUEak8W3J4cUmNxzAj5spN
         pgNbMVVek31ji/fSsWHMhhkF9TjP6QC5Vozs/3lmy8x12HqVFTdAGPnrWdsw6HgXZGj4
         e8oTB4Ph4RTISWipyN1l35+bU2PIzJ1QdwK64NkfWSjBKBSxHPZJEtVMTFv7JCX6GUi+
         dCdw==
X-Forwarded-Encrypted: i=1; AL+hErGRwljBrypnlOpYqWk4l4prKe9yt3GcankmBODhLZoRWOHIAtrvnUxly4KNB6kTskkIkDfp7GVa3T8KFec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbcxGPD53Plbxnz4lG/no132o9fjJeZrHmRhjxMxYmfBb+zhjh
	h6tosUDxO5/D/TtOzL1KedxVcGiGjTBos+o/bJUOL6aVS8AAtkyv3zbjWMajHOKw4ge/+oCWpzo
	b8/UDJbHWTqF38xiacBcCcsTcuPRwlyqLOnTO7ahJ
X-Gm-Gg: AZFdTZem0dR5ntwW9BxDFRUK8XMsoYfmOlb9UEajOnsekGlHlXzEiVVQtsIyhrP/JPe
	8XNyiCoIKIehWjEoMH3NtbQ/Fz2FK1xctd2fh4RaQPt0wsQAckV52+irWBx7l0NECwGocK27lL/
	+Q78MNz2nEMdj4S4SfLP2sHZRSLINPxRdVQYFlc9ifa4qlU/wCiFG692ihRo3stqZjijh89NT6z
	40vw563zig/sRd15mFZB9/97WYAs7sAGz0jD41mXSxfEGpzZnXJzQW0L8CO+e4Nqf9OiJFv6kLY
	nihYRmyFVGHVrEgg74pl24WLiDJRM7ggYeYFsIs34K614DPKSsI9CYENVZpR5xq9LeCj7sGUgBo
	NegKd0X7+1jtSc3f6kVRQlzNJ9yHPZMFKjITOy09lfLW2n/pefWM8xqz5mQ==
X-Received: by 2002:a05:622a:1f0d:b0:55e:369e:5cd9 with SMTP id
 d75a77b69052e-5604aecf5d5mr6695451cf.16.1797483787332; Wed, 16 Dec 2026
 21:03:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <ayM7pgYnAnQ1eLXT@google.com>
In-Reply-To: <ayM7pgYnAnQ1eLXT@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:02:56 -0800
X-Gm-Features: Aa3M54ozuWKYWTmL2oz5Gz7zsW9zAAtHxDRBo3vgVaFzMqlC2JReW4NMx08dPuw
Message-ID: <CAP-5=fU17B7=ZZX4TDqFR1yVdpZcD1DtAzCqJVeFovdXaRfhxA@mail.gmail.com>
Subject: Re: [PATCH v7 00/29] perf dso: Per-binary-type DSO data cache for
 lazy symbols
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:32=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> On Wed, Dec 16, 2026 at 01:03:28PM -0800, Namhyung Kim wrote:
> > Hello,
> >
> > The DSO data cache currently keeps a single file descriptor, page cache=
,
> > file size, and error state per DSO, assuming all reads target the same
> > binary type.  In practice, a DSO may need cached access to more than on=
e
> > backing file -- for example, the runtime binary for annotation or trace
> > decoding alongside a separate debuginfo/symtab file for lazy symbol nam=
e
> > loading.
> >
> > To avoid interfering with the cached runtime binary, lazy symbol loadin=
g
> > previously reopened, read, and closed the symbol table file on every
> > lookup.
> >
> > This series generalizes the DSO data cache to track independent state
> > per binary type and switches lazy symbol loading to use it:
> >
> > 1. Lockless type lookup and lighter cache locking (patches 1-4):
> >    Make binary-type lookups lockless once resolved, switch DSO data
> >    locking to a reader-writer lock to reduce contention, and include
> >    related prep fixes.
> >
> > 2. Data cache state encapsulation (patches 5-10):
> >    Hide DSO data status, size, and open state behind helper interfaces
> >    so callers do not reach into internal fields directly.
>
> Ok, I think it's ok to merge up to this point.  Will address other
> issues in v8.  Please tell me if you have concerns.

Sgtm. Other than nits, for 1 to 10:

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> Thanks,
> Namhyung
>
> >
> > 3. Per-binary-type data cache (patches 11-20):
> >    Split cached descriptors, pages, sizes, and error states by binary
> >    type, track open/error states locklessly using per-type bitmasks,
> >    add a single-lock read fast path, thread the type through the data
> >    cache APIs, add multi-type cache tests, and reuse resolved binary
> >    types in existing callers.
> >
> > 4. Lazy symbol loading over the DSO data cache (patches 21-29):
> >    Handle standalone DSOs and transient fd exhaustion cleanly, establis=
h
> >    a single lock order between the DSO lock and the global open-file
> >    lock (avoiding an extra per-DSO mutex), preserve cached file sizes
> >    across LRU fd eviction so cached pages stay off the global open
> >    lock, reuse the cached symbol table file for lazy lookups, release
> >    its cached pages once all names are loaded, and add corresponding
> >    tests.
> >
> > Changes in v7:
> >
> > * No changes, just rebased onto the perf-tools-next
> >
> > v6: https://lore.kernel.org/r/20261216175141.1175133-1-namhyung@kernel.=
org
> >
> > * Rebased on top of Ian's lazy-loading fixes and improvements,
> >   integrating buffered bulk lazy symbol name reads with the DSO data
> >   cache.
> >
> > * Addressed Sashiko v5 review feedback:
> >   - Clamped cached read sizes to the remaining file size in the read
> >     fast path so reads crossing EOF (such as 4 KiB-aligned symbol
> >     tables) return cleanly without entering cached_io() at EOF.
> >   - Bounded consecutive -EMFILE open retries per entry before falling
> >     back to DSO_DATA_STATUS_ERROR, and updated the lazy open_failed
> >     test to cover the bounded retry fallback.
> >
> > * Intentionally left unchanged in this series:
> >   - Global open-file lock serialization on uncached open/stat/read
> >     syscalls, which is an existing property of the DSO data cache and
> >     left for separate follow-up work (cache hits already avoid it).
> >   - Unbounded per-DSO cached symbol-table pages on single-symbol lookup
> >     paths that do not trigger a full name load, as well as purging
> >     shared cache pages when symtab and binary types coincide.
> >   - The corner case where a host and container binary sharing a build-I=
D
> >     overwrites dso->nsinfo.
> >
> > v5: https://lore.kernel.org/r/20261216060030.1035826-1-namhyung@kernel.=
org
> >
> > * Addressed Sashiko v4 review feedback on thread-safety annotations,
> >   lockless per-type status bitmasks, commit splitting, preserving
> >   file sizes across LRU descriptor eviction, and symbol name read
> >   bounds.
> >
> > v4: https://lore.kernel.org/r/20261214000421.407395-1-namhyung@kernel.o=
rg
> >
> > * Addressed Sashiko v3 review feedback on size allocation error
> >   handling, single-lock cache-hit reads, canonical open locking,
> >   debuglink EMFILE retries, and avoiding stale unresolved binary types.
> >
> > v3: https://lore.kernel.org/r/20261212051736.195902-1-namhyung@kernel.o=
rg
> >
> > * Addressed Sashiko v2 review feedback on lockless type lookup, bounded
> >   open namespace switching, error propagation, and gcc warnings; applie=
d
> >   Reviewed-by and Tested-by tags from Alireza Haghdoost.
> >
> > v2: https://lore.kernel.org/r/20261210074926.84472-1-namhyung@kernel.or=
g
> >
> > * Addressed Sashiko v1, Ian Rogers, and Alireza Haghdoost feedback on
> >   lockless binary-type lookup, rwsem locking, canonical lock ordering,
> >   batch symtab_type reads, and freeing cached symtab pages.
> >
> > v1: https://lore.kernel.org/r/20261206224731.3306351-1-namhyung@kernel.=
org
> >
> > Testing:
> > * checkpatch.pl: 0 errors.
> > * Builds: clang (WARN_CONTEXT_ANALYSIS=3D1), gcc (-Wall -Werror), and
> >   NO_LIBELF=3D1 (-Wall -Werror).
> > * perf test: "DSO data" (5 subtests), "Lazy symbol" (7 subtests),
> >   "Lazy symbol loading parity with eager loading", "Lazy symbol loading
> >   tests", and "dso_needs_ns" passed with clang and gcc; "DSO data",
> >   "Duplicate selection without names", and "dso_needs_ns" passed with
> >   NO_LIBELF=3D1 (2 ELF shell tests skipped). "Object code reading" fail=
ed
> >   unprivileged due to kptr_restrict=3D1.
> > * perf bench internals symbols -i 3 -n 10 --lazy-load-symbols passed
> >   with clang.
> >
> > AI assistance disclosure:
> > Developed and revised with Gemini under my direction (rebasing onto
> > tmp.perf-tools-next, resolving conflicts, addressing review feedback,
> > updating tests, and drafting this cover letter).  I reviewed all change=
s
> > and ran the builds and tests above.
> >
> > Thanks,
> > Namhyung
> >
> >
> > Namhyung Kim (29):
> >   perf dso: Add lockless fast path in dso__find_binary_type()
> >   perf intel-pt: Defer auxtrace cache allocation until cache add
> >   perf dso: Save errno before pr_debug() in do_open()
> >   perf dso: Use rw_semaphore for dso_data locking
> >   perf dso: Add dso__data_status() helper
> >   perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
> >   perf dso: Make dso__data_file_size() static
> >   perf dso: Add dso__data_set_file_size() helper
> >   perf dso: Add dso__data_is_open() helper
> >   perf dso: Pass binary type to internal dso data helpers
> >   perf dso: Track DSO data status per binary type using bitmasks
> >   perf dso: Maintain separate fd and cache per binary type
> >   perf dso: Add read fast path to data_read_write_offset()
> >   perf dso: Pass binary type to dso__data_get_fd()
> >   perf dso: Pass binary type to dso__data_size()
> >   perf dso: Pass binary type to dso__data_read_offset()
> >   perf dso: Pass binary type to dso__data_read_addr()
> >   perf dso: Pass binary type to dso__data_write_cache_*()
> >   perf test: Add tests for multiple binary types in DSO data cache
> >   perf dso: Reuse resolved binary_type in unwind and intel-pt
> >   perf dso: Allow standalone DSOs in dso__list_add()
> >   perf dso: Do not mark permanent error on EMFILE
> >   perf dso: Order dso__lock() before dso__data_open_lock
> >   perf dso: Add locked variants of dso__data_size() and
> >     dso__data_read_offset()
> >   perf dso: Preserve file size on LRU fd eviction
> >   perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_faile=
d
> >     test
> >   perf symbols: Use dso data cache in dso__load_symbol_names()
> >   perf dso: Free symtab data cache in dso__named_symbols()
> >   perf test: Add lazy symbol DSO data cache test
> >
> >  tools/perf/builtin-script.c        |   6 +-
> >  tools/perf/tests/code-reading.c    |   1 +
> >  tools/perf/tests/dso-data.c        | 477 +++++++++++++-
> >  tools/perf/tests/namespaces.c      |   3 +-
> >  tools/perf/tests/symbol-lazy.c     | 156 ++++-
> >  tools/perf/util/auxtrace.c         |   6 +-
> >  tools/perf/util/cs-etm.c           |   5 +-
> >  tools/perf/util/disasm.c           |   7 +-
> >  tools/perf/util/dlfilter.c         |   4 +-
> >  tools/perf/util/dso.c              | 955 ++++++++++++++++++++---------
> >  tools/perf/util/dso.h              |  68 +-
> >  tools/perf/util/intel-pt.c         |  40 +-
> >  tools/perf/util/machine.c          |   6 +-
> >  tools/perf/util/symbol-elf.c       | 125 ++--
> >  tools/perf/util/symbol.c           |   1 +
> >  tools/perf/util/thread.c           |   7 +-
> >  tools/perf/util/unwind-libdw.c     |   4 +-
> >  tools/perf/util/unwind-libunwind.c |  30 +-
> >  18 files changed, 1485 insertions(+), 416 deletions(-)
> >
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
