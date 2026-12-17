Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483550;
	b=wG7lOLGBb8gK6gQfsTQ9mOlDmd/FX9FFezLEN7RM1lC4dnAHADWR/9GUu2uvz7T4rOkg
	 flkSygcPcTrvK018GlNvyngBhZsTndcrONQpL8Fka0dM2cvq2uKCrsqZT+p+CMlM4IxRj
	 bp8wxaixu0J+Kgl1JajGswXnbnWgQN/U/7H1lRC3UIenZ0bl9ykfzIy2wcb8XuQygGDEv
	 px1QKidPyjUnoJ0S0V50ZzsoZk1ae9yV6k9Gd8pYLoUeNOzV2oSEuFq+Qa34jPL849u39
	 MtcjtAy+FStIfRg+bCvBZ+OiomUH7jHFlsq2scQWVneFP+NAUmZmpiywsy3uiMuPpjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
	b=YgmXFSjLOf2JlbVJ0Sw/X+IpY+0kjgV47lS+j2Z8q4WbF1M4TdjclUmvtvfO9bqnB8IK
	 M7T/YGXk0gzJyFhguigZwXNYxgU1alDhb++0M7y6xpWWZC5oXJEaitWIMFKD9CJ80WKRw
	 4th5+FaIUdV3/CCgc049ueOKaH7KrRVV4UOZzdhHDAKWwXLlTjmIw7SaICky8Z3VS/rKr
	 iYm5nr7KQJyVpdKLoYJqY5p9jSvYCj2rAwH7Xr+dn9bBl4uMb/zK4dq8xtcWAVMfDieLo
	 QjMEZL5Ae2WJMmSPpUYOdrIpVA//Dp7ntPSoMvxtl1aatMWo0sGpM/42X6EQ2OcwsaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtrGiN+3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD775606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD775606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mtrGiN+3
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-54492d8a988so193771cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483549; cv=none;
        d=google.com; s=arc-20260327;
        b=f1Kkj0t5wsa+VYhqOo3wB+FLcKj6s3LQ1WCqd0qTuRx+agYGKAccP40gylhIiG46RS
         Ma6icw2aANQR7aPAItht9z0jAARqEXluizfEqB3YSuzzieEraL4lvPvZgdzbA4T6DAtU
         xHGauvV+uhg9Gc6Qsgedo1FfphYaRfE3j18+Z542HoPtj+/pypagQsmK/NX4j20zswUf
         ho+NDL0aAhxR/Ruth9gn6AbPaoX3U3dqdFyUKVMqqUlCTvycwvaIVUvomdF6oWb5x9jk
         WAly7ijIj+MUz9NbjhQPpQANT9aqsgytGp6ZYmMBuqmeK5WmLFuLRkugsI+7RQm/0hA+
         ESGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
        fh=za30hzMHlNtILHs/kpWSHUob2Dp0Nd8wVK3uDfTp/nc=;
        b=ZyISR4pp9yHWrgnxjAgt2zi6wTKA04SV3VHHRE0v9daVQrpEH2ogUzN9mNDw9o9ASs
         k25c/wAmSIz+p06NgTY9h+rl9az7oysw6MCLlaZZw33SQ6KD9YVOjNXr1mFP96JmNNDo
         dKY8QUxl2K5VdcbU5R4jaHXF/RrNE7xlCONtGEGP83fmpPLZPP+qYC367+3Ol9d/wTTf
         4lE1pORNqqr58HxO5m/RfYSdrJFYCvJ3H6U8metfLSP6/PHVkBAEobkpfTSuYE1I2hGr
         r1fxrdpghIHpErhU62aDeTTFiXSgixkosmY4pxUVr5w3Tn44UU0eu03yK9r1u3TJub87
         FXlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797483549; x=1798088349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
        b=mtrGiN+3GbCOE1GFNXwYyqJVhXyGM7bdCkSjxrASd21k/C3SKwc/tUzXJcHvtS6eXD
         qdMiMmZe9DWbVH/JIUp23NTDokNrxn/GKZHKS+YKl/XHpPPvjPEUAOOv2+qfeSxNHyV/
         oNOpGMNirJJH6K0hSjHKi+BcwOQ7T5uJKKAkbIXt5EoHc0hnpka7Ty7EsVlvamF9Xo4a
         FHaEjGcv8tFpWZsI+pxMV5LHEGkScjTGf7q+uSopJrM5E0ZEQYizcUOmBjsVoevRy6XH
         ZM6crNEHSA5DwOxoAWuP9Q9szNN3AjpDLiwG7JquP5Z8mFVDrknkShnTOt1PBwQyRluE
         1zWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483549; x=1798088349;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYy3tBdXgn9ogpVMvMwh31xbNVeES6wC1rrLogkV328=;
        b=W0eGQKCJpgm+FXmZcz9IE3vbh3m8OAJkYSKpQo3I15f5JN+W2mNe6wxWWcfUBQPgpj
         xCQksPkdaMhM5UpdUFv8P/IE//lAqj0z864Yp/P5zrdLF60rhgB0mW12OsfwLeYm8weW
         uXgbGgMfyGGwEUW19oriGgH1Zxe01oKgCcr6mT7CkOXRBBZZSRoDQpC5Nh7dhnCZkV/S
         PUTbPU+ACeaC0blnaJ7e8laTt7kGgJuLXDfeB7JV7ZIe/O98bWdDXUuB4DJ5hGx58NWN
         tkSXvoBz8+xk9UDgBIGNN0nRNFBfO3ONgtqdbBpV599MiBVQM/31ujrLZLMTzDcI7F72
         miGQ==
X-Forwarded-Encrypted: i=1; AL+hErF5ualvnzjAomg4hbwC9vJL7MgFKQWvOqb8IWnrzCZ2mbLdydJ4szvhsP4XrD5np8sOkyv+IwMXFJg9PzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGugUWiImCskQ4tCaiNrowtIeT92hHKDydt+JKnNO4doweQ2UXc
	OpFTQNZmnZsP7PlpHa0xeT5tI+p1BinlnddWn46loIyVrSKGhtLHv+t74PXpJOM9qftfAxtP8YT
	CskhjE8YJBDyboCF/mvVuYWEULZibTrzgMX+khxZB
X-Gm-Gg: AZFdTZcuYKtGo7sPK0XcEq8BDQSb99hyMNi8oXFJzraurQAa7XtPPH3XmzlTPG8JEDe
	gIvve76CgGi5JV4YFPjfPR+zDR8l0lw98upJ5CVYE0vs645dDoZVMrZhl4Uo1vKjpErm2QN6/L5
	7VuU8eS32YMiSK5taFtPoFlhAv5yis7zRTGbw/af57IpufB9EuKMJSu1mWMihsfL7lqZZXy5mFs
	yv3HHNKNtNp0BKH00GSFCv55Uc7DkMg+IoX09sHH1atBv8ypso1fktEJMB97XL2IG84CpY9ZtVu
	W0jiPy7LEKfzPgmo1gmZjVmrNirsrX7GhCpN99Ynz/1M59mkcLTsaoZpZbofYPIgGdIj6rD7ZX7
	3M5ZBtqQm62kLjdzh6p2ycsL+ayee9Z/ceh5U0f205F7Y1UUO4X1uLZv1dA==
X-Received: by 2002:a05:622a:480c:b0:531:282:6560 with SMTP id
 d75a77b69052e-5604af1229cmr6682921cf.15.1797483548128; Wed, 16 Dec 2026
 20:59:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-21-namhyung@kernel.org>
 <CAP-5=fVFrrdh_Kas2wUmmVimdFqT9Y1fVfPvjYtDwcuaCFUBsA@mail.gmail.com> <ayNp4g674DqYt6G0@google.com>
In-Reply-To: <ayNp4g674DqYt6G0@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 20:58:56 -0800
X-Gm-Features: Aa3M54qj63kbm4mrfbTsmVdyOkoB6duHXzDGmHFS09EHF7dF79XIVghMAQ7s9zw
Message-ID: <CAP-5=fVv+vVe4Y58Hw-dQ4rMSbpaxc0W-Gdq+VJeLgvBsr7jCA@mail.gmail.com>
Subject: Re: [PATCH v7 20/29] perf dso: Reuse resolved binary_type in unwind
 and intel-pt
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:49=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> On Wed, Dec 16, 2026 at 07:46:50PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.o=
rg> wrote:
> > >
> > > In __libunwind__find_proc_info(), resolve binary_type once via
> > > dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
> > > unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
> > > calling dso__find_binary_type() repeatedly.
> > >
> > > In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
> > > and dso__find_binary_type() have resolved binary_type, so read
> > > dso__binary_type() directly instead of re-checking
> > > dso__bintype_searched() via dso__find_binary_type().
> > >
> > > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > > ---
> > >  tools/perf/util/intel-pt.c         |  3 ++-
> > >  tools/perf/util/unwind-libunwind.c | 27 +++++++++++++++++----------
> > >  2 files changed, 19 insertions(+), 11 deletions(-)
> > >
> > > diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> > > index a7da72f79563786f..44ab9eb7e489b960 100644
> > > --- a/tools/perf/util/intel-pt.c
> > > +++ b/tools/perf/util/intel-pt.c
> > > @@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct ds=
o *dso,
> > >  {
> > >         off_t size;
> > >
> > > -       size =3D dso__data_size(dso, machine, dso__find_binary_type(d=
so));
> > > +       /* intel_pt_cache_add() runs after map__load() and dso__find_=
binary_type(). */
> > > +       size =3D dso__data_size(dso, machine, dso__binary_type(dso));
> >
> > So we're changing dso__find_binary_type to dso__binary_type, why not
> > just lazily compute the binary type? What happens when there is >1
> > binary type?
>
> dso__binary_type() is cheaper than dso__find_binary_type() and we know
> it's already computed at this point.
>
> Again, this is specific to *binary* type... sorry for the confusion.

Don't all files contain binary data? :-) Is binary a synonym for text,
or code, .. is debug information not binary? I guess the naming is a
legacy thing, perhaps some kernel-doc could clarify this.

Thanks,
Ian

> Thanks,
> Namhyung
>
