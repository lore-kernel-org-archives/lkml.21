Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405796;
	b=Go6rKuXadr+g1YwIm/1UhqDzFb0Wx7iCjrtfPCHWVoNRtfGTnfBM+8IYGsE+K+UQpa/H
	 28O5o3uQLZqeeYLnuXhYLxzGGn/fuGvZdwRNxVeOnNukayyTgEHthmI/iUz1EZ7NLdAqx
	 bpLzE1Kyrjfvk7Ngja4J/mIqXaAdXS8Ie5yw54HCF/Wt1DgE+UW00GxEzy6xrgcPPybIf
	 NJVAzYxy41FqsY8Zg0ohrs1oVRWhjNMSsAxeHQMER2B7gizsHVoMSJh1Fx+zPWOg68DfV
	 3UdDmd9gBDAFW8ScTZzhupC3UjyhfltzMY+ikWJ6yu4QIKekL8SlUGxI5s42Yy18BzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
	b=FtagOdEQAUC2sEtKcdHokdq1WnqQPcpeJYOlEmJmCD+8MMYCuSmvQANjlh2qBa2ISLRx
	 H7LzpBEHHFUo+CX+2knR2BQaFX4iSKBK7gciTaBGIhvE0o6qWxCNCNWf39dTzTCgf2Xof
	 CqYMOAhGlLsOPs2Mu+YA/mUC3GvOGhB5joPTzggeKy72Z6mOeJs64HlTiPWVHMxhSW/+9
	 JKuxUi513/XvwAeWq7iesGf0Kn0M89NN1BXZ+5h+1p6WY9IPBLYQNy3wM/o6H5WkIjspB
	 erS8tnvMosq+nc5SwjyOcGGRQWpunPiAwvdiAeCulATt/IJc1hSb9S7fvpeNbuMc/IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCLwC5OD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5331606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5331606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCLwC5OD
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55be673e029so319601cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405795; cv=none;
        d=google.com; s=arc-20260327;
        b=nC7OjFIlijpn4CKT8++V6OEc0rtGDD/ViVZU+rZ8ef/MeDpWWkRxY/LvB9t/uhshD/
         BWzo723PCHoDAPwCFVSfysF9xuGnpF5zUfg3zQeTXdFQst1sdzzOrbIqMh4oMmIHe1pH
         ElV9paCuP5Zlr7ABOgllsANcKJSNaPI7zlCHu945pNfJzX7nq61K2v1SKjx15XdISGWt
         kQ1v6iW9m3+GkFfSKJU6rbS1rmViKYyx3KBtwFkhB6jH2ogZ0oZBZVRIkGNFQWF3/7Os
         JNbIXDx2lL/sqZKDaTdVZETWD3AYrcJzEz2944OqNOgIjk1gdv+52i0oev9qtkqxKNgq
         TWXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        fh=/t7Y7wwi4uNYlREeO1Oh1npmAbq8m5ysRNhIi6ubXMs=;
        b=ieNaybMq1xNYlW4YtWKxiMCwhUe4L9QF9vuiD2Ug3hLWj19HNt8Z7hrq0dv8uerP8T
         4u94PI6Z2V+vq1UWRdS+wCFVU7jC1Mw/vVn2h5IxGr6l3XOVKyXDppSspZ/6xHjXQF96
         NE5EjnSMpZ2Ds//HxwZU8YJErR4IYr3jLMjf7UAyi36SaD9jgJH8OzEGegsXS0oyeAdB
         FuZ/SmJj395MOUvCgQ4gVh8r1CEsKGRm/IByIZ9/maPbqBANdpZNeOFobMW/QPn5QkJZ
         N3/KjjGKsvvwG47wpafif9S8SQp7p83c78XWf3TOq0v+S7WcQWbI+xUmPBC3KANoe6j/
         nehA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405795; x=1797010595; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        b=DCLwC5ODOWLowyYZJMIRZhBxy4W3ihKh1YL4bkDb4/cuXGIJZAzWyrYK2mWxDbXCVt
         s/vJT7Wsle5VoaMdlYUz38gUHlUt89QKBOavgrG19nuDJGoRM+hygH7ztfEmswla3t7M
         tco8oqQKItSpRkPym2bd7hgin/bybypnaX+nnYLES2YcbGqxVPhLlurGKh/z0LvUSse6
         K0cQS7U+WXyxNzUHKNRnrfWHavwPBEfIiGkFcivYqg3/o5YML2wr+6UmQdaY3zA2XjCN
         0p5rKnA6jVJ0yNcF29cWJ6NiMsjoYPvUGCoLt3/K+CnWH6roVo7jf4dGbQR9eAUmcxX6
         jTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405795; x=1797010595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBNrOXtOIMjlFzUn7z1Ir2hW1uOlGxL1To7DD03JPuE=;
        b=iLPTlgzp2djbfCB/al41LU84A3Rg6+U5GfF0kby5VRFFa+mPjQhQy7f3CV8Ry02Phs
         bLBBWkuAzcwMkmtZbgd3u8UkrSpAJuI/sSGn18n3jJo+AbRlmC4YHTjog0MpeWKnMKPU
         5VcngGtfBaaf81mo5rjiLy7IF7NHvijYJa3bgfI8LhS7oC1Pb5HkO7FuXdqh1NPVO9o7
         suyCsJ8dOCAhPDJFjVS2O7jzV2ZklL1EONNxP66nx45C/9o7eshaorIsRw0Pm7eATQl0
         jRBz/nEdhOdaU+4zZ3mXLOy7GXrhUko6MLif/l2fX55sBClWdNLQ6CX0rOjWzjqG7KtQ
         HrvQ==
X-Forwarded-Encrypted: i=1; AL+hErEwwWmkdsVzNQJSelmGxnPqht+OkAvxu/HwJ7NMeEhhbvenQ8nvK0TYHQ9zvfgDzLj1fssnWNpalZivskE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gD25ktobXSf7BtdVvCR2peh/LvKcytWImpHNJTin3f48vZOze
	izxSXSC7evsXMU/I5jNOAM9hhrtThq8cr5zJ10RFqsUYM5ib9Yw6n7O7ybmtuoY5SYrZ9+8A/RP
	Cd4SsRzbNAgigNhvfArRsgJHeZoupft3xYazbmD0+
X-Gm-Gg: AZFdTZfuuqp5AE1LspA/S2uTvEmP/vUpDdVm0NqciVrEbUkwUxFF5PYtdvo3uw5Kygm
	X2I5XU31hSjuaNMiqRF81PhtJWFcjERkKvcKuZn2Xb36rarMaunupjJMijgySWAZNk5YwrePnfH
	r0ionMx8IgPg+/BZZSlVdGTmAnCF3wXlrgdgftLe5wWhSrAj6UgmxjDMPgGJdmairyvQSH9hSor
	V/l3WOtMk0CdJ24ZMQNv9ocx0HC69UpbYRpALtdCK+6OEeT70UCtPXGbpastqqIMvB4D2egLMAN
	WhbXGh3aQ64oT522d8oZg4Vfzu+khVeVDw5p5zQTC5IPb5u0VubgOBYPEXagmGVelUJXUB3LS8g
	ASSnse+laMQzq1GMLvLVteRZPY4HVX3xESCVXTEsPRXV1LnMkS4g7TUiWgkWe9NPYxSA=
X-Received: by 2002:a05:622a:2443:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e46e6a1e7mr491891cf.4.1796405794105; Fri, 04 Dec 2026
 09:36:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204164752.853673-1-sashal@kernel.org>
In-Reply-To: <20261204164752.853673-1-sashal@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 09:36:22 -0800
X-Gm-Features: Aa3M54rrQVKTVMTayYwAIDEfvh9FDD0w6f6aqGSQC6M43fmlcB3rXdnmtKPe03g
Message-ID: <CAP-5=fWPzxJmROvtadG-hGkHy3pc6gSBGit6nzQRwgfi5HQGjQ@mail.gmail.com>
Subject: Re: [PATCH] perf build: Do not use the mypy cache
To: Sasha Levin <sashal@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> The build runs one mypy process per Python file, in parallel, and since
> commit b3e9c396d0ac ("perf build: Make mypy build test opt-out
> (NO_MYPY=3D1)") it does so whenever mypy is installed. All of them use
> the default cache, .mypy_cache in tools/perf of the source tree.
>
> Since mypy 1.20 that cache is an SQLite database by default. mypy 2.4.1
> sets the journal mode of the database every time it opens it, and that
> fails if another process has the database locked at that moment:
>
>   sqlite3.OperationalError: database is locked
>
> mypy reports this as an internal error and the build fails:
>
>   error: INTERNAL ERROR -- Please try using mypy master on GitHub:
>   [...]
>   make[3]: *** [util/Build:426:
>     /tmp/kci/kernel_build/util/setup.py.mypy_log] Error 1
>
> Which files fail changes from build to build. KernelCI's arm64 perf
> build of mainline, with mypy 2.4.1, has failed this way in 17 of 22
> builds since November 26.
>
> Pass --cache-dir=3D/dev/null so that mypy uses no cache. The build also n=
o
> longer writes .mypy_cache into the source tree.
>
> mypy does not start worker processes without a cache and exits with
> "Cache must be enabled in parallel mode" when MYPY_NUM_WORKERS or
> num_workers in a mypy configuration file asks for them, so set
> MYPY_NUM_WORKERS=3D0 for these runs. Each run checks a single file, so
> workers would not help.
>
> Fixes: b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=
=3D1)")
> Reported-by: kernelci.org bot <bot@kernelci.org>
> Closes: https://lore.kernel.org/all/179589234320.273234.15340882774679334=
017@kernelci.org/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>
>  tools/perf/Makefile.perf | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
> index 4cc5bb3011da4..142237fc626f4 100644
> --- a/tools/perf/Makefile.perf
> +++ b/tools/perf/Makefile.perf
> @@ -269,6 +269,11 @@ endif
>  # (substituting escaped spaces so multi-word overrides like MYPY=3D"mypy=
 --strict"
>  # are removed as a single token) so child Makefile.build sub-makes inher=
it the
>  # MYPYPATH-wrapped export MYPY environment variable.
> +# One mypy process runs per file and they run in parallel. mypy's cache =
cannot
> +# be shared by concurrent runs (opening its SQLite database fails with
> +# "database is locked"), so turn it off. mypy does not start worker proc=
esses
> +# without a cache, so set MYPY_NUM_WORKERS=3D0, which also overrides num=
_workers
> +# in a mypy configuration file.
>  ifneq ($(force_fixdep),1)
>    MAKEOVERRIDES :=3D $(subst __SPACE__,\ ,$(filter-out MYPY=3D%,$(subst =
\ ,__SPACE__,$(MAKEOVERRIDES))))
>    ifeq ($(NO_MYPY),1)
> @@ -278,7 +283,8 @@ ifneq ($(force_fixdep),1)
>    endif
>
>    ifneq ($(MYPY),)
> -    override MYPY :=3D MYPYPATH=3D$(srctree)/tools/perf/python $(MYPY) -=
-ignore-missing-imports
> +    override MYPY :=3D MYPYPATH=3D$(srctree)/tools/perf/python MYPY_NUM_=
WORKERS=3D0 $(MYPY) \
> +      --ignore-missing-imports --cache-dir=3D/dev/null
>    endif
>  endif
>
>
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> --
> 2.53.0
>
