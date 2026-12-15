Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339539;
	b=rE7FiWVBeWf6s1GsllNaVLLAeBgok8sW4OLU1tEly+5sCbKHFdw9XsxoVge4Mdu3a3p2
	 wzuI5ZiG06QzU/455POyQbxQvArPpT/9yd14+RjBoNXJxiigWO4PcGjd3xX2IQ1llHkF/
	 8TOx0n9jaTRLsuXa06+qBKlgULGxDQYKRb2KKO7lb6g6RALtrZo1qoAW/R6eqTqTM7CYQ
	 0UMHlnDDwx3OjbplPe7sx6QiZjd+c4elfE/0J/GWwvy3FUIy5ntM1QhLbAwS9oG0C8b5Z
	 mREsDgNVfoqZcIGyymhSaK/5ljUSwBbHmiIQHq+VpH/KrrRMVlq/RU/Y+j6HsOXJPxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0fx8PJ7bZkPVo0kC6SdOrtchXGK2ADqvoH5yNDQHs7w=;
	b=wgFwerciM4JbzOcEGb8dQb1+7/4UYx9JmxfN5jihhtGv7vJlM2tap7HodKuxhaeYSrNM
	 u/a3PEI/6064ikBAmskiHAswBemMjVfVgoAIsvjMfKdR0Th4ZQh9m891YVHsy4XpmTNRA
	 TIMGQKDqIY0tW895gv3Inffv7usf1x9K1HldNqEti/XO58b5DCO4X1uwBn2NWnS/V3Fjc
	 +HnQWXHjVc/T90+raOpinxw5PS2LQPY8sDuYRjTYeriJMx4BkUgpqBUXgq+zn0Vb2YoSF
	 03W+SNYQDi7Oxwe6mNB6d58IljLAoL1X7TDxAAfeGYtaGpBTuO1Zo9Aay8xABsmdcNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6STMWL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C59B606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C59B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6STMWL8
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8651abf0325so352261a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:58:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797339537; cv=none;
        d=google.com; s=arc-20260327;
        b=Xr0mSLz592EUWdetDcRqOcTQHZIxpsoKueGrNpCa6Wti204kcuyFWTF8LNpBDT1xRj
         krHVc0yIUSzY3gHtM9of8wfzAIxsJwZDH1B+FRxYCbkDNyg5udGIGhI6DxKEHjGrEA1f
         DMEExRc5ahDMTAvCpgQQ8KfIAIi2hGwfOJmE41twbpOzFmqOWUfI42QKFTwQ9WMDcYQh
         GWO2mpwNasFT+/u4uLM6Lvd6TU7JaKqUUQS2mcLIFMrOgyN2ffqA28zjQ7VHEhqiZuug
         aoMnrLqTFuGcruXOJKwwvj3vQHUPpNLIA3WVLGZVu+gQCTBQFfdcP2TcshfedNNkeixi
         d8YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0fx8PJ7bZkPVo0kC6SdOrtchXGK2ADqvoH5yNDQHs7w=;
        fh=dE7nZ3BJsq37CI2w2z/IoBfMkevmey4xWTpjnR0iUEo=;
        b=lBQfNNYi1c7kuUwRN3X86xRT9u/6Nke1dWOpCucPljPc3ZoKyzUq+akEyhkJCw+zDQ
         +huU0pkdjuGzAHQji51VZ/2DfNkYhIbOpSTTlfDETbRJS2ho4PMsDqL2eMCivlombWWJ
         Q7Alcl/iZCqq1nyaPYk70D3kP5XYaumPuynYeHm/+lu/yrsgv/rmpWFoFtzA0KZ/bMI3
         dU089qMzsdoOC46ZxMUe+pz4j9bQgTx2a//TXuhM4hGqrRwDkWnvUrYA0cYitSE5o6K4
         O2OdFjONnE1MGqaSb5eigCjxNeh35q0LiKerUcWhJhpa74msKiy39VJKMEBVaXvkRkdy
         Vm3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339537; x=1797944337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0fx8PJ7bZkPVo0kC6SdOrtchXGK2ADqvoH5yNDQHs7w=;
        b=o6STMWL8S/XubajZ9DGuNJ8HzgBARIRoIkHb2WTL0QphsQtueF2DpIR+lcWXfo65Cw
         2DEpdE4OnWPzZ0Hmrt2Ekb/ThUodXN69U2PUvPsxIegNun7MoEsgf7VZ/8bVEWmabhgL
         tJEEWL2KZbBztrSymDdqg/cmV+3HVpifnjeVC9tbwHo3JF5B9FXpapi45u/tJB+ecpF3
         j7YmCfbnRqBQR08mVKvKS86ukS8dTvdbCGtSlPdeTM2M/5rw/Ip3fXwvckR26OqjFR26
         UYM+pBnae3sjBDsUr+q1r334e3Xj2H6AuIoATnicuo88xxqZdggDOrPoJ8NENGwNDuNd
         dUow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339537; x=1797944337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fx8PJ7bZkPVo0kC6SdOrtchXGK2ADqvoH5yNDQHs7w=;
        b=p4yT0I/81ssEDgkz5x0+WlZwpR11GnYLnmQ6E9VLwZ4hsuXJxIlI81nnrxKtk3MzO5
         hajeAB2hs4/uLjF0ZLlJCNxnKxiY/Uok9Z7O77IQpZ3lEdxLfS8S9HlhK/opwTz/xrLx
         tmrWyLruhQLcL4tZxb5VZdxPJACaxgFcq2P+CvEFZn3ciFAQvX5nOgABCQAz/HHkFmkV
         GrybwvkA68g57K5Ef8J5OCFonfAwpIqearxg9l2qvYMXb9wGM3Keos8FlMqemtTATsaT
         JJv71t6ECLsx7MOeVW2+7JRFT/T9lsctdzM+bG4u25OfilpRIeY+nVD6Brs76j5Ewez7
         25Ig==
X-Forwarded-Encrypted: i=1; AL+hErHHVS9n3GdCovm8iv2E61fhIlX/XXhKGSURaCvsKDj96/uPQ0eoa/0SULWI5iUx/v3WftvZNqTX4RELbsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v8uGpB8GY9Htc2BeX3jpt4sAz/qy8TcZbBeKrXNCDJyK97yeL
	iqfgwdQpWAbYX4YUB6XBPBphp5VS0KCZPOo7cucrChmbCZT7pzcYvr7xoslYCeVHNldO8mGS8MR
	1k/5gXt0ikVx6xqWeFVItPRRj0s+9v70=
X-Gm-Gg: AZFdTZeve6f8DV4kNwHMgNl0DaAHAbcHmKpc3IEdvHZy1jp2N/OZJbJ5vy32s754jC3
	3SBYH/DBNRYZtQDYl6H3lcvLYVTTwB1DnO9v/4NW+M9gstXQzYkV/2pPqmhX3e2kc2VxNdSIomq
	H+X0ZTmildMQsPpTfmpErtC89EfGjGWiuDEFBSkoAR4thb0kV7cN/z0/7kaA/HcuDFPoyL/YAUU
	fTz0SwIoHzwHHHFqeUE/c7uKdLPqSUcsvDfVsdG/u+dye4sDgLtd9OAUaGtAvOTWXAVIiVgo1cV
	4ZWLVgSZYQVY2hl+T2ng5UBsNccficCPdmCvysDxLCvNlwiQ+nNcIp5YD9JXSjnSgXGjkgbeIvS
	YkeQGY9GlwP5oYGsHUBe1xbCJd7WJGl8Z9uFWUb6XH77DCRLbNTM4hyuU1DuIGWcp5w5SOU3ipH
	c9aycwAH5bEfoAC4Vn9hynVtzXjL5pIes2VOmNPCSqsfRKn5uNz2Q6R8UuGnDaLJnCj0zpL1yVZ
	xs828BmgIw=
X-Received: by 2002:a05:6820:1897:b0:71a:f730:330b with SMTP id
 006d021491bc7-71c6239071cmr8700239eaf.17.1797339537079; Tue, 15 Dec 2026
 04:58:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215034551.2570984-1-gality369@gmail.com> <6319ed98-afdc-4830-b598-4c669585e4e7@intel.com>
In-Reply-To: <6319ed98-afdc-4830-b598-4c669585e4e7@intel.com>
From: ZhengYuan Huang <gality369@gmail.com>
Date: Tue, 15 Dec 2026 23:58:46 +1100
X-Gm-Features: Aa3M54pAFq9q9Zz-5dzsZ92oAXdnYVsteXCTllJextUNw-9IS72ZH3cV_jrmBHQ
Message-ID: <CAOmEq9Xqq-X5tHeCR0RoFndXbTYaS-Kcu_a=4LPYj2zDLkT_LQ@mail.gmail.com>
Subject: Re: [PATCH] perf/x86/intel/pt: Fix ToPA output offset for unaligned regions
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, baijiaju1990@gmail.com, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 6:25=E2=80=AFPM Adrian Hunter <adrian.hunter@intel.=
com> wrote:
>
> Thanks for the patch!
>
> A few nitpicks about the commit message:
>
> Please do not refer to regions as "unaligned".  That would mean they
> do not meet the Intel PT hardware alignment requirement: physical
> base is a multiple of its size.  But that is not the case.
>
> The bug is that code assumes a region's position in the AUX buffer
> is a multiple of its size.  That is not the case when a smaller chunk
> comes before a larger one.
>
> Please improve the commit subject and commit message to reflect that.
>
> On 15/12/2026 05:45, ZhengYuan Huang wrote:
> > [BUG]
> > On a host with fragmented memory, a non-snapshot intel_pt event with a
> > 256MB AUX buffer, enabled and disabled a few hundred times a second,
> > now and then reports a 16ms window of 270806656 bytes of "new" trace,
> > more than the whole buffer. The reported range is zero pages that the
> > hardware never wrote; the buffer is then "full" and later starts fail
> > with PERF_AUX_FLAG_TRUNCATED until the consumer has moved aux_tail past
> > the phantom data. Kprobes on topa_insert_pages() and on the return of
> > pt_buffer_reset_offsets() over 36 buffers and 730k starts: all 14
> > buffers with a misaligned region had wrong starts, the 22 aligned ones
> > had none, and 1607 of 1639 TRUNCATED flags came within 2s of one.
> >
> > [CAUSE]
> > pt_buffer_reset_offsets() programs the hardware to write at
> >
> >       head & (pt_buffer_region_size(buf) - 1)
> >
> > within the ToPA region that contains the AUX head, which assumes every
> > region starts at a multiple of its own size. The regions are the chunks
> > rb_alloc_aux() got from the page allocator: each chunk is first tried
> > at max_order and rb_alloc_aux_page() falls back to a smaller order only
> > for that chunk, so a buffer can be 2MB + 4MB + 4MB + ..., with the 4MB
> > regions starting at 2MB mod 4MB. In such a region the hardware starts
> > d =3D (region start % size) bytes away from head. pt_update_head(), whi=
ch
> > computes the region start correctly, then reports the gap as data, or
> > takes a write pointer behind the old head for a wrap and advances
> > aux_head by almost the whole buffer.
> > Since commit 5768402fd9c6 ("perf/ring_buffer: Use high order allocation=
s
> > for AUX buffers optimistically") this can happen on any CPU; before, it
> > could on CPUs without multiple-entry ToPA (PERF_PMU_CAP_AUX_NO_SG).
> >
> > [FIX]
> > Compute the offset from the region's start in the buffer, the way
> > pt_update_head() already does, with a helper shared by both. Affected
> > kernels can work around the bug with a small aux_watermark (e.g. 64KB):
> > all chunks then have the same order and every region is aligned.
>
> Doesn't that only decrease the chance of the issue
>
> >
> > [REPRODUCE]
> > Fail the first order-10 allocation of the AUX buffer, e.g. with
> > CONFIG_FAIL_PAGE_ALLOC=3Dy:
> >
> >   cd /sys/kernel/debug/fail_page_alloc
> >   echo 10 > min-order; echo N > ignore-gfp-wait; echo Y > task-filter
> >   echo 100 > probability; echo 1 > interval; echo 1 > times
> >   sh -c 'echo 1 > /proc/self/make-it-fail; exec perf record \
> >       --per-thread -e intel_pt//u -m,16M -- ./sleeper 100'
> >
> > where ./sleeper does 100 rounds of ~200k loop iterations and
> > usleep(100), so every sched-in restarts the trace. The 16MB buffer is
> > then 2MB + 3 x 4MB + 2MB and perf record writes 63 PERF_RECORD_AUX of
> > 260MB in total (272.6MB perf.data), mostly zeroes that decode as PAD
> > packets; fixed, 104 records of 6.5MB (6.8MB perf.data).
> >
> > Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
> > Cc: stable@vger.kernel.org
> > Assisted-by: Claude:claude-opus-5-5
>
> "Assisted-by" tags are no longer used.
>
> > Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
> > ---
> >
> > Notes:
> >     Testing: builds without warnings with W=3D1 (x86_64_defconfig and
> >     i386_defconfig, gcc 13.3), checkpatch --strict clean, applies to ti=
p
> >     perf/core and perf/urgent as well. The reproducer and the kprobe
> >     scripts are available on request.
> >
> >  arch/x86/events/intel/pt.c | 38 ++++++++++++++++++++++++++++++--------
> >  1 file changed, 30 insertions(+), 8 deletions(-)
> >
> > diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> > index 3782af40f0..bf148a585d 100644
> > --- a/arch/x86/events/intel/pt.c
> > +++ b/arch/x86/events/intel/pt.c
> > @@ -868,6 +868,28 @@ static void pt_buffer_advance(struct pt_buffer *bu=
f)
> >       }
> >  }
> >
> > +/**
> > + * pt_buffer_region_start() - obtain current output region's offset in=
 buffer
> > + * @buf:     PT buffer.
> > + *
> > + * Output regions are the chunks the AUX buffer was allocated in, and =
those
> > + * can be of different sizes, so a region does not necessarily start a=
t a
> > + * multiple of its own size.
> > + */
> > +static u64 pt_buffer_region_start(struct pt_buffer *buf)
> > +{
> > +     u64 topa_idx, start;
> > +
> > +     /* offset of the first region in this table from the beginning of=
 buf */
> > +     start =3D buf->cur->offset;
> > +
> > +     /* offset of the current output region within this table */
> > +     for (topa_idx =3D 0; topa_idx < buf->cur_idx; topa_idx++)
> > +             start +=3D TOPA_ENTRY_SIZE(buf->cur, topa_idx);
> > +
> > +     return start;
> > +}
> > +
> >  /**
> >   * pt_update_head() - calculate current offsets and sizes
> >   * @pt:              Per-cpu pt context.
> > @@ -878,7 +900,7 @@ static void pt_update_head(struct pt *pt)
> >  {
> >       struct pt_buffer *buf =3D perf_get_aux(&pt->handle);
> >       bool wrapped =3D buf->wrapped;
> > -     u64 topa_idx, base, old;
> > +     u64 base, old;
> >
> >       buf->wrapped =3D false;
> >
> > @@ -887,12 +909,7 @@ static void pt_update_head(struct pt *pt)
> >               return;
> >       }
> >
> > -     /* offset of the first region in this table from the beginning of=
 buf */
> > -     base =3D buf->cur->offset + buf->output_off;
> > -
> > -     /* offset of the current output region within this table */
> > -     for (topa_idx =3D 0; topa_idx < buf->cur_idx; topa_idx++)
> > -             base +=3D TOPA_ENTRY_SIZE(buf->cur, topa_idx);
> > +     base =3D pt_buffer_region_start(buf) + buf->output_off;
> >
> >       if (buf->snapshot) {
> >               local_set(&buf->data_size, base);
> > @@ -1210,7 +1227,12 @@ static void pt_buffer_reset_offsets(struct pt_bu=
ffer *buf, unsigned long head)
> >               cur_tp =3D topa_entry_to_page(te);
> >               buf->cur =3D &cur_tp->topa;
> >               buf->cur_idx =3D te - TOPA_ENTRY(buf->cur, 0);
> > -             buf->output_off =3D head & (pt_buffer_region_size(buf) - =
1);
> > +             /*
> > +              * Not head & (region size - 1): the region need not star=
t at a
> > +              * multiple of its size, see pt_buffer_region_start().
> > +              */
> > +             buf->output_off =3D (head & ((buf->nr_pages << PAGE_SHIFT=
) - 1)) -
> > +                               pt_buffer_region_start(buf);
>
> How about just:
>
>                 buf->output_off =3D buf->data_pages[pg] - pt_buffer_regio=
n(buf) +
>                                   offset_in_page(head);
>
> >       } else {
> >               buf->output_off =3D head;
> >       }
>

Thanks for the review, I agree on all four points. v2 is sent as a new
thread: https://lore.kernel.org/all/20261215125252.3730949-1-gality369@gmai=
l.com/

Thanks,
ZhengYuan
