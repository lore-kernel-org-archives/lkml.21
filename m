Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145064;
	b=qjy4w2XNLBsc66cZano9e0YIvoB65QE98E0PCfAwQAQ8iPLOfuKuF9rTRXmSTI6dfZSe
	 r2mtLKkW50SyQJOcABBmG4esWjXvzh+NQbjkuPSMLtnm55EI7CYljzctm6PWb9k/UatbC
	 +nquBPkYiJVEjUPJov5eUzU+yLrY2J/yWLOj0T/ts+NYY3kY4K2HkGCGbW4LFB0gyaK6x
	 FLKCssGtBb2xh8lSfobPEllykwLVDhckz5M9tsF6X8Ei03UFuhEe7m4Rc/fBRFmRRCZWT
	 4Kqa4pAKh+GoARJQg9iisWLLiTj4QgUA//lD0VO2Lkg8ahJ4OBIF+t37oxNqgld/VOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
	b=w0VXV2+oFjfwrX3CG+M1aUDFb2u92jEIXpoNXK8zHNMHE++FCZ7YrrltskrpcOH0kqnj
	 edSa77FjhlZB+ts8vcnpsvSv99iLs9fHKMhuEnaug44WmTLp4kd+qsKg8J/ig1puLlQv5
	 QCJdEHUu1yEt8IWAqT7o9UzjvbN3/NgO5ogj40b5TRnJgzPOx+ml3Ntmcmd+kFppY5ItX
	 KlTMbLvV4tgBcVKD0/wCVE2panr+XtHaJdl/MD2wSsIZ1YqGf2h9ZKxA0mGCRYWlqPVoq
	 z0CmRcOLK3HQZmyI1zDppJx8mgd0TPYj9qHryvTzMzC17uXUTiUl5gMa1Uf0Xa/dCBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LPxLkesf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908E9606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908E9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LPxLkesf
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55df91cf1e0so583961cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145063; cv=none;
        d=google.com; s=arc-20260327;
        b=f4aN4H8QlleE2y7H+6rNZXvMgO2ov/16Td2FKY2exIjQiAJBViAChBHntu+LpvVTSp
         8qUZv0pVBg36DgR8y5755G4D6Npa6Rjc5oeD+mWU1OcP4pn8HmbwHH1FAzavORdux30W
         c0UCVDmhFwxp2wLjkq4KGbAloPsnSEp1giDQFHTRy99krUEA7uNF19bWsbWbEA7HRiH7
         SNU5uN+RiCGkoDjmyFD+t6uALzNndBw1QTMQOfU4b8CXD7R079grUjZLqgnj/Jki2STO
         aI1Mx/vzJdFErB7hcnFhYyyLgLLg6nPDOHSFYEfNGp3pyVFL7ZCcXiQp4cLV5pETYGnK
         zj9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
        fh=9SeWY30GdYIfiKe28fTn6wAqWkold2fRNd4Nnz6Me4g=;
        b=K1KR0PgCPIoBh1kGkba4bnakGUqtM9fqIiHl4+m3B+R0ghF1kkwp8VGVaWIbXJ25Dg
         nGNU8RCwIY7J6XupQUSPTWppmopuJHpAjckg3qq7ibSBB77xBd9tkWXDJ4WisFmR1mwA
         ztWA7+NQtJHBwgjE2R5XkJGpilqKBBqZFokCg3mTkwnuf88lE97g91YPv0wSrPAAVbQG
         PRcwe9fdyHmb8YrshZgXz8WNQ0dxDmgJt9+RfvizHOgimicuY55USIDbcCbbKFQZfnfw
         Cl48wdrLCoMgclxyZz1ey7JhcUZxHBVIwD6ArieGkK28Xx+VaYNWVxwPlh3s9UlSS7SA
         FG/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145063; x=1796749863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
        b=LPxLkesfpVuYmfVUxrg3QRWToOWp6LsIWlMNkeOtKzeg5JA1mLUTy/PK82gOR45wmE
         XaV5UJ0PVmD8hrziIcpaK2RHzYCc6FaHUay4DFZ1nU3Mrmqh9oQ2GAQK2c2B6YQnyaVZ
         xtCxsm6N9nbzs4G8fmJI7tX3zbJR4erjDz1xDcj/angPFQukIhbY/xLWvO8YnzGA0Uwz
         CSqepjfwkwjDHtiEX+YB6OZhLvgI1s3KRGZnX6JG42PYboMPU341lYyCMRjAtBFjl8TC
         Ob8CiIE4mx0R3SCbOyTD4R8LuLoUvxtdIdXmCor6vfsRvOAIw+H6tuP7FFHo6QOznghk
         8pwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145063; x=1796749863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWdsnBVYoyJDl1XJ6K6hFn+wbvV3N1lhHJgwmbiy7gw=;
        b=jQGhmHWuShi1N46Bwx/VaIV6G6RepNALrM2nolJiohxrqy84NP+rjDlPLpxKMN9eov
         1u1drYsYfXHQWVYUI0/bK/VGWZ9KZzc+kujIkkg+K1oKMMC3sYsj9hdkiTFxz7l5jqxT
         2+Z2BELQh5ZOzNoJ5BPTZIL1PtHs58/Bd99l7vqmhAOauhYHd5z58dt0OvP6xudR05Un
         Xx77H40VJgPqA6rsAtVmGBIGXaRmPEfCRBM9uLLC1kleuqhUL4i8IyHT91Cue/tkhzGm
         E9Ck3aX3BH0ts4H7c7VixamJ7FXvKJZFhdfumvf1HvxUgIghR5NYR+ICtY9KhG4Y1Ena
         sVjA==
X-Forwarded-Encrypted: i=1; AL+hErERQ+HdyV21lSFuYRCgiRqzClY3h7nxmTtPee+13409avI+nP/M+iWgvxmCs+c7vlZRAH8uM6MwWe4pdHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rpGblD3EosKknek5xMNjQtMXwH5XwWQcqXaIdeZOdM87HyQ+l
	XUQ7Fx1Ar5nfizTZfQ0J7R8dpX086gtDcdhTCyeoeIwptNpPBbc1V3kVT50emaZmqZZnhyNkPYk
	Y9arrRfjEShwkBLCTbGA7IoW/bfICSWFxZvtoldWl
X-Gm-Gg: AZFdTZfO80B8lFao9Nm31U0gtCur23tpArG7ixLp5KMGweAMxDqkV0A4nGlCNPWhfUp
	WDEIMiaZQN8yxYjd/uH7w85MKFPUMDGTZBl5CApiYh8GI1WH835DqkRYfPL377iZK+RYIhXhcMC
	SbcgRFhrnfpsfQcbQAbKUL+x76ILtOmgbewuPNZ1CpG7p1wTPKUYHuSXUpsoVO8+j1CSZ3VLRVb
	ga24YERgZjgU2JEaIipo5BWeRC3TqSLX0om/uAjYZkwWLS2bJqtowSJBVdPNp6YS4PkMASJ1keO
	W3MHhmhkueriTlBeps252RWA1xMn9qMTAogo0pnYl84nHv8j/R+Ijtv/OOMatYi5cp3/lrmvhvt
	+IKnYZ6tSAkbymJ0Mck5+jfXkSTwkF9mranrc/kOIUTI56fh68hThQwyDBzLHLuGHfDY=
X-Received: by 2002:a05:622a:2598:b0:533:9731:f0f1 with SMTP id
 d75a77b69052e-55d890363cbmr4337491cf.10.1796145062531; Tue, 01 Dec 2026
 09:11:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125005108.1020003-1-irogers@google.com> <20261125005108.1020003-4-irogers@google.com>
 <20261125132512.GB2668804@noisy.programming.kicks-ass.net>
 <awdW_Al_OhIVCimV@google.com> <20261130193846.3582553-1-irogers@google.com> <20261201081435.GD2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201081435.GD2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 09:10:49 -0800
X-Gm-Features: Aa3M54qMzzFWqJ4GjuQNfgwGEfGcDAiivj0v7UZvKcoXnOkw0uMeApiehCtpGzo
Message-ID: <CAP-5=fUoXm-5=8-Oy4ri=v44+5LZF7Yrbj37QS_VE-By6-PApQ@mail.gmail.com>
Subject: Re: [PATCH v4 03/19] perf/uapi: Add BUILD_ID_OFFSET sample types to UAPI
To: Peter Zijlstra <peterz@infradead.org>
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Athira Rajeev <atrajeev@linux.ibm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Leo Yan <leo.yan@linux.dev>, Dmitry Vyukov <dvyukov@google.com>, 
	"Steinar H . Gunderson" <sesse@google.com>, Stephen Brennan <stephen.s.brennan@oracle.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:14=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:38:46AM -0800, Ian Rogers wrote:
> > On Wed, Nov 25, 2026 at 01:45:32PM -0800, Namhyung Kim wrote:
> > > On Wed, Nov 25, 2026 at 02:25:12PM +0100, Peter Zijlstra wrote:
> > > > > 64-bit offsets whose top 8 bits encode the 1-based build ID index=
 (or
> > > > > 0x00 for unresolved user addresses and 0xff for kernel/context en=
tries).
> > > > > In common cases where multiple callchain frames belong to the sam=
e
> > > > > binary, each unique build ID is encoded only once.
> > > >
> > > > Why ?!? This is insane
> > >
> > > This is basically to save space for callchains.  When multiple entrie=
s
> > > fall into the same binary, it can have a table of binaries/build-ids
> > > and use indices instead of repeating full build-id for each entry.
> > >
> > > It'd be great if it could have a global (or per-session) table.  This=
 is
> > > a per-sample table.  Please let us know if you have a better idea.
> >
> > For context on how we arrived here: in v1/v2 each callchain frame was
> > simply a fixed 32-byte { struct perf_build_id bid; u64 offset; } entry
> > (4x larger than raw u64 IPs, ~4 KiB for a 127-frame stack). The
> > per-sample table + 8-bit index in v3/v4 was an attempt to cut that size
> > overhead while keeping each sample self-contained.
> >
> > Fair enough if the bit-packing / per-sample table complexity is too
> > ugly for UAPI. Before spinning v5, what direction would you prefer?
>
> Personally, I would much prefer buildid to cease existing ;-) It is an
> abomination.
>
> > Some alternatives:
> >
> > 1. Simple fixed-size entries per frame (no table, no bit-packing):
> >    back to { struct perf_build_id bid; u64 offset; } per entry, trading
> >    extra ring-buffer bytes for a trivial UAPI and kernel path.
> >
> > 2. Per-sample table without bit-packing into offsets: e.g. fixed
> >    struct perf_build_id build_ids[nr_build_ids] plus explicit
> >    { u64 offset; u32 bid_idx; u32 reserved; } (or separate u8/u16
> >    index array) so 64-bit offsets/addresses stay untouched.
> >
> > 3. A session/ring-buffer sideband record (e.g. assigning a monotonic
> >    ID per build ID when first encountered, or emitting a build-ID table
> >    record) so samples only carry { id, offset } instead of repeating
> >    20-byte build IDs across samples.
> >
> > Which aspect is the main objection here -- the 8-bit/56-bit packing,
> > the per-sample deduplication in the kernel, or repeating build IDs per
> > sample instead of a sideband mapping?
>
> Like I just replied; I don't see why we need it at all; we already have
> buildid in the mmap sideband data. That is sufficient to reconstruct at
> post processing.

The point of having build ID + offset in samples is to avoid needing
MMAP2 sideband and /proc synthesis altogether -- with a symbol server /
debuginfod, samples carry everything needed to symbolize without
tracking every process's address space.

Relying on MMAP2 sideband only gives new mappings; for system-wide
profiling, perf still has to crawl /proc/<pid>/maps for every existing
task at startup and record every subsequent mmap/fork across the
machine, even for processes that are never sampled. On large
consolidated servers that overhead is substantial:

- For infrequent system-wide events (e.g. bus lock), synthesizing and
  recording all system-wide mmaps dwarfs the cost and size of the
  actual samples.
- Even for high-frequency events like cycles, on a large server with
  lots of consolidated work we see over half of perf.data consisting of
  mmap events, and that share keeps growing as more work (including
  guest VMs / containers) is consolidated onto larger machines.
- On a loaded machine, just allocating the procfs inodes to scan
  /proc/<pid>/maps at perf startup can trigger memory reclaim and
  latency spikes -- worst when you are profiling a machine because it
  is already under stress.

So build ID + offset samples make sense today for infrequent
system-wide events (like bus lock) and for profiling machines under
stress without an upfront synthesis storm (reusing the kernel's
existing stack_map_get_build_id_offset() helper via defer_callchain).

Longer term, for general profiling this also lets us optimize sideband
overhead by running two events -- one with build ID + offset and one
with raw virtual addresses -- starting with build-ID samples while
lazily synthesizing mappings in the background, then switching over to
compact virtual-address samples once mappings are ready.

Given those use cases, is your objection specifically to the packed
table encoding in v4 (where a simpler UAPI layout could work), or to
having build-ID + offset samples in perf at all?

Thanks,
Ian
