Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400527;
	b=alftCO8BnIHTW/Vwg+78uWrNJh/p/mCHqLWzYamWeXAfn6BWAft21kctntG+TzEs2tqu
	 FTc+Py4O4q/gLuVwg8iwvjcZ5FU+sObd/zWm2oAXu/TRp05Fm/VBsGtvP1kienp3Hqe/F
	 BDeng8njt+tbaCTpo9+o7uGFfnH813+EBpRlVI0eUaqMkEnOW1AnWPuN0lqpEeWbciR6b
	 2HXIjma82qoET28yPkEKZysogec+pwbI2TbU25FKBJ9siR+tsPUnGqgWuB2ZNwImHaJ92
	 nNAKVQuEpsuvBJLzGHdYMojK+SPgMNU2LrdXk5c6ndCj7Nn/egAAdloSsO6Zbi9Cv7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
	b=uFveSmr4Ojtr/HDZNXl7OSQ2su6T0CfhiYUaHDGDJB8l44EfSWwO1boWFk39naxHdYqo
	 9F3RQvxzsyDHBh2jbW9svXVfFEiwiMhNX/jsAiG0Ub5rNqtUuJayG6LDTsJBHQMkkc0gt
	 tOuoGBS30pW22UUB99+y4Inb+XmQzich/qSY7PTm3GMCHbTRRqcup6ZXbnDEtnLr6xiYg
	 lcu0khD2bzNWRWpNCZZrwzRL3RR6SgRdvefgL43CGyLV7BfeREmC4+4Y8WXlD0+c5gtQr
	 TdvJemSkwcVXnnCJMj5ZVppG3ZcUivy0E4u2mB+5BT9g2D+yDqQwhlbhSMnaVlEHD5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TIOnmOgu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26EE606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TIOnmOgu
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560369c1dbbso132581cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:55:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400526; cv=none;
        d=google.com; s=arc-20260327;
        b=Ulk0k9tx71CZR4zp3l9BNavxAQ7P0ddhT41J/FGgMohMpYa5V7KR1FNOvrQ4F3cGrK
         jEo8OIQiszasuGh2v77JrbSebkKPChleLI0SZHoWawwxIM8yRkKQy7zCkwtVxsHxodc1
         xQVPVOlCYJQPWP+SlGmpaibJ9fZVR5i0jDbZezQygD1DrSbMB0LpoFnG6Y5Lvem/jt03
         TovP4aI//9KG5MdmTztwk1KGPK4L/OtzffZve8Smc12zKV90lnQfXRxqrhZOGXaIdL47
         1M++oxAf+jD71DKLwRsIoLNqt28eDAayOxRdjI6xiWPOzG82IIAH3LI+KEjDAw1EW8WL
         WEwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
        fh=Byp4k9VfXuIZSq4Jt4F/ZDhVljcv7dnmsvJoCbYfptM=;
        b=m0VdOoJ+/Z4NbsXx0FHVs3qd+Ebab3M2LWAWrVN3BKGdJLLqqeznTDk+d1LS2OWjgF
         RIQtYV7Wk46GZNavFyjGQNPZ2RdynjIdZI7IYgWJ3uUMWFktDnkU5f3b6jGLuc0sJriy
         HfzN6wG4fgzuVET7IN3wVcYv4yoCg1jbUo1Ntxkx+CGE3aHVWZnmFCQs13ra13CGMZ1F
         rvKK2ApdsK1+93kBH/ESmkJnIXxo7ne36DiszkiWEtvrLpAQigQVx2AKUR6K3KNcaVan
         T8HXRuH7VE1u4xFC6wGhkdSkONDOPapfXEGEA0lvIvH8PMHs9hhW7rsa4TEkXQ6sPvad
         D14w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400526; x=1798005326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
        b=TIOnmOgu3DShNxdJtsc+ElIXuPzFjvTI+WUXVFpcowUYpHyFRAF1fJIHV5TgD6x9e1
         GopIGmX37DGdtCqNi/rzcb+2BHrgjYhy/5bwCOUBpFYip37xGw4c2unLh0o9lnDXiOEa
         94NiI1S9Z7YbWXPBu8Nvu6uhw70c8lb+UURw4VwBD894pxdH9usoyPSFImT8uNS6wgmB
         0TKyI1TPi7JM4yPglO4bL53f7jBM4x2QraGpL3pUvZk29d2HnRcHlWjEInn0nPJMR8dS
         OkMEc3mdD786o77a3Wc+qtitGyfGMaUIsBd6LaaQwaQCaRcIxSa5z0FJsBVclwfI56gJ
         7llw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400526; x=1798005326;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DSNM8Zg7ih2WGe16pU+9A3TD08ZOpDy1nd5XmXvNtwU=;
        b=WtAEFNvuH3lvls79N7k160nbKR81FciC5uzgv9WRTw/PhiHjQZoR4zsO3q7cTBw43g
         IThl1dLeGmBQ19fxVWivYE1+tqRCNJ4Pzvaj+hPgpRpQSexH0IDEyLdMqly8pvnrbI7G
         iLAKcj3kTH3eiYkE00Hh8zjZvgA5s4YC2hLrFinUaJx5p8zLKJFfsXUpKEjoLLqePqyq
         kAn+gZ7stz1hGUuy9DqPM70vkzV2v2p6ErBlJV526V3s0lRFN7FPF4gtT6QL1v4S4lIT
         AGOVxg6RR58Tn8meStcSH4zE2QbKY3Br6gSnlR/HhSV07bHIJDbPyvo5P5nANB9s7fgr
         5NUQ==
X-Forwarded-Encrypted: i=1; AL+hErHBGeLmbCdVXePybuK6Q1Ho9eS31SYO9ytMIVjhKo8VeAEiKvokD2ZuZDWHRRcdnkkE2mq1WwQpJnkiJTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOH/MvApvpwybksHUHoQsg7x/n+AUq5iOakGMqO8stHKir9wdR
	8yPkydtxZPkH6AtmybTLktUidYgb+mJp60g6LJ/SIczLT9MgJh6LUdBaPxw+BKuMwzJCFsDbDE0
	m/8667FMJJ8nI7yyOZwjTno0cxTD7EGt0izRK7hcS
X-Gm-Gg: AZFdTZfJH3JmHwdQa1SAic0AnacRIoBrpJSLzB5zaFfdpJgeKViqgPb56Y6hlQGBj1/
	Zr68250XGk/sXUvQh9fPBqMn6DnvEab26LW2mqoNxuJThuNmuhuHxty+AMOa5g1kVT7g2Pz2EhD
	GXrZNj5ctJXC+0ihG3pImt57uexIrporPMvvlvRJXSqoacq9WO7CzIMYWTd4330ns0QOUuddcfu
	ZqiDFKrDBKijT4D2WMaamPNU+JXyjNa+BQdNn/dw5GM4fcwXKINITHiBchbx+h2D7Ia7u6VGvA9
	59zEKTUTMGFeMLefHGJPPf85A10jDoNk9Z+iiJPl1ORfLXdoiwOFRbmgKcNcp77u5Ut4xYjJqdy
	n6MkH8x0b8LKKW0V21xAYy5Lo5+1zBOhZ81x8PlqaeCAhkA8YCbncVYyJ2A==
X-Received: by 2002:a05:622a:1f8c:b0:55e:ddf1:a6c0 with SMTP id
 d75a77b69052e-5603e3ea815mr6009371cf.30.1797400525188; Tue, 15 Dec 2026
 21:55:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com> <ayHSmCZI0vCQmQQV@google.com>
In-Reply-To: <ayHSmCZI0vCQmQQV@google.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 21:55:13 -0800
X-Gm-Features: Aa3M54oWnXZNdbTS9A4WUdvT8prE70TK4t8VEovDx_P0JWXtwUDH0vNffGZrGf4
Message-ID: <CAP-5=fUjALBF+78oSP3MBBeZwPmSxsDqcSe5My8k9aOEKC9JjA@mail.gmail.com>
Subject: Re: [PATCH v13 00/15] perf symbol: Add DSO/symbol shrinking and
 lazy-loading improvements
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:51=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Hi Ian,
>
> On Mon, Dec 14, 2026 at 10:29:04AM -0800, Ian Rogers wrote:
> > Following v12 and human/automated review feedback on LKML:
> > - Dropped the final patch enabling lazy symbol loading by default per
> >   Alireza's feedback so eager loading stays the default for now while
> >   lazy loading gains wider production use.
> > - Placed four standalone bug fixes first for easy cherry-picking
> >   (Patches 1-4), including Reviewed-by tags from Alireza on Patches 1-3
> >   and a new fix in Patch 4 avoiding cross-DSO symbol pointer UAFs in
> >   struct ins_operands.
> > - Hardened the symbol/DSO memory shrinking and session-scoped allocatio=
n
> >   infrastructure (Patches 5-12) against bitfield data races, lock
> >   contention, annotation lock inversions, TOCTOU races, and concurrent
> >   OOM retry drops.
> > - Added three standalone lazy symbol loading improvements (Patches 13-1=
5)
> >   addressing symtab reopen validation (O_PATH + fstat + /proc/self/fd),
> >   eliminating per-symbol pread() in both bulk dso__named_symbols() walk=
s
> >   and load-time .symtab/.dynsym alias deduplication via in-memory
> >   Elf_Data buffers, and adding core.lazy-load-symbols in perfconfig plu=
s
> >   --[no-]lazy-load-symbols CLI options across subcommands.
> >
> > Overview:
> > - Patches 1-4 (standalone bug fixes):
> >   - Patch 1 updates dso__next_symbol_by_name() to call
> >     dso__named_symbols() for consistency with dso__find_symbol_by_name(=
)
> >     and dso__sort_by_name() (Reviewed-by: Alireza Haghdoost).
> >   - Patch 2 updates match_chain_dso_addresses() to compare DSOs with
> >     RC_CHK_EQUAL() and deterministic dso__name() ordering instead of ra=
w
> >     pointer inequality/comparison (Reviewed-by: Alireza Haghdoost).
> >   - Patch 3 normalizes per-invocation /tmp/perf-vdso.so-XXXXXX temp
> >     filenames in lazy_load_symbols.sh when perf report -vv prints long
> >     DSO names for [vdso] frames, and prints diff -u on mismatch
> >     (Reviewed-by: Alireza Haghdoost).
> >   - Patch 4 avoids storing raw cross-DSO struct symbol * pointers in
> >     struct ins_operands (checking RC_CHK_EQUAL(src_dso, target_dso)) so
> >     cross-DSO disassembly targets cannot become dangling pointers if th=
e
> >     target DSO is shrunk or evicted without introducing DSO refcount
> >     cycles.
>
> I think this part is ready.
>
>
> > - Patches 5-9 (DSO/symbol shrinking and tests):
> >   - Patch 5 adds down_write_trylock() to rwsem, introduces a dedicated
> >     rw_semaphore (dso->data.cache_lock) to synchronize dso->data.cache
> >     in a single critical section (preserving the perf_singlethreaded
> >     fast path and avoiding stalling hot instruction decoders behind
> >     dso__load() / addr2line), and makes dso->loaded, dso->binary_type,
> >     and dso->bintype_searched atomic (with a lockless acquire fast path
> >     in dso__find_binary_type()).
> >   - Patch 6 adds down_read_trylock(), non-blocking symbols__shrink() an=
d
> >     symbols__try_delete_unannotated() using batched non-blocking
> >     symbols__any_annotated() and symbol__delete_unannotated() (avoiding
> >     annotations_lock() contention in shrink paths).
> >   - Patch 7 moves dso->kernel out of the shared bitfield into _Atomic u=
8,
> >     and adds non-blocking dso__shrink() and dso__try_evict() with
> >     inline_nodes__any_annotated() / inlines__tree_delete_unannotated(),
> >     acquire-fence ordering after refcount_read() =3D=3D 1 prior to bitf=
ield
> >     and table reads, lazy_names reset on symbol eviction, and accurate
> >     heap-freed accounting.
> >   - Patch 8 adds dsos__shrink(), machine__shrink(), machines__shrink()
> >     (using down_read_trylock(&machines->lock) and calling malloc_trim(0=
)
> >     once after dropping locks), and perf_session__shrink().
> >   - Patch 9 adds unit tests covering symbol shrinking, DSO eviction
> >     (including hit, kernel, header_build_id, and annotated DSOs),
> >     dso_symbol pinning, inline/srcline teardown ordering, and lazy-symb=
ol
> >     shrink + transparent reload.
> > - Patches 10-12 (session allocation wrappers and tests):
> >   - Patch 10 adds dso__session(), perf_session__shrink_gen(),
> >     perf_session__try_shrink_since(), perf_session__try_shrink(),
> >     perf_session__{malloc,zalloc,calloc,realloc,strdup}(), and
> >     machines->shrink_lock + 32-bit-safe atomic_ulong shrink_gen
> >     serialization so concurrent OOM callers coalesce and close the
> >     concurrent-shrink TOCTOU window.
> >   - Patch 11 wires perf_session__*alloc() and
> >     perf_session__try_shrink_since() into verified unlocked allocation
> >     paths (dso_cache__populate, dsos__findnew_id_build_id,
> >     hist_entry__new/init, machine__findnew_thread) without
> >     unsynchronized thread__maps() reads.
> >   - Patch 12 adds session allocation, perf_session__try_shrink(), and
> >     multithreaded lock contention / perf_session__e_machine() regressio=
n
> >     tests using private mkdtemp() temp directories.
> > - Patches 13-15 (lazy symbol loading improvements):
> >   - Patch 13 caches the validated symtab path and (st_dev, st_ino) on
> >     struct dso so lazy name reloads avoid repeated DEBUGLINK ELF
> >     re-parsing, validates is_regular_file() on the chroot fallback, and
> >     reopens via O_PATH | O_CLOEXEC -> fstat() -> /proc/self/fd/<fd>
> >     (O_RDONLY | O_CLOEXEC) -> fstat() to eliminate path-swap TOCTOU and
> >     symlink/FIFO hazards without O_NONBLOCK (with unit tests).
> >   - Patch 14 eliminates per-symbol pread() calls during bulk lazy-name
> >     loading (sorting by ascending name_off and reading through a 32 KiB
> >     sequential pread() buffer -- cutting perf probe --funcs --filter '*=
'
> >     on 14k-symbol perf from 13,343 pread64() / 34.1 ms to 19 pread64() =
/
> >     27.4 ms vs 26.5 ms eager, and on 56k-symbol libLLVM.so.21.1 from
> >     56,105 pread64() / 129.5 ms to 127 pread64() / 101.5 ms vs 105.5 ms
> >     eager) and eliminates per-symbol pread() and eager demangling for
> >     identical .symtab/.dynsym duplicates in dso__load_alias_names() by
> >     inspecting syms_ss's already-loaded .strtab/.dynstr Elf_Data buffer=
s
> >     directly (cutting lazy load time 8.3x from 21.51 ms to 2.58 ms and
> >     pread64 calls 2,000x from 40,015 to 20 on a 10k-symbol unstripped
> >     C++ .so, preserving STT_GNU_IFUNC alias propagation, with unit test=
s
> >     covering non-monotonic offsets and >32 KiB symbol names).
> >   - Patch 15 adds core.lazy-load-symbols in perfconfig (defaulting to
> >     false) and --[no-]lazy-load-symbols CLI options and documentation t=
o
> >     perf annotate, c2c report, diff, probe, trace, and bench internals
> >     symbols, and isolates perf test from ~/.perfconfig.
>
> Can you please move this before the shrinking or separate?  I think
> Alireze's comment in the patch 13 makes sense.  I'll update my dso cache
> patchset soon.

Thanks Namhyung! In v14 I've reordered all the standalone fixes and
lazy symbol loading improvements to the front (Patches 1-11,
independent of shrinking) so you can pick those up first, and dropped
v13 Patch 13's per-lookup symtab reopen caching (keeping only the
standalone is_regular_file() chroot fallback fix in Patch 8) so your
DSO data cache series can handle cached opens cleanly on top.

Thanks,
Ian

> Thanks,
> Namhyung
