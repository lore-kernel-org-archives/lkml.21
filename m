Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478959;
	b=YpaR4V8SAUpW/Y7ij1qNTsDnMqevYcxFzjfoUmLtCleQtlmaVql3pfW0m23YGLbLOIt/
	 PQou5TRnDFsVXv+CPwSBRNRH8rW87lWM+IYSBZ2Pog8WrNG5uKp8JYmOHPtNHasrZzUUC
	 ZEe87UALedXbv8wYdCdmwKYqLayA+y3LPargJ9u3YhqC4N+UGT3A/tc6d5Y2SBfxtAyKo
	 uJAaRwGg+qxo5dIjuxYvOoYetczkmg+wGjEdUEAia7b9t7RdrhreSUpzSReydAPv9OfgU
	 oRq4tgHUH65o1Iq57G4zrHM21t3DcSDJCa79tKzs2l+yiUL0Ntk+nam/dBHs5L4vZnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
	b=T8RFJ8MprKMspH+lYsGOxtE8SwHRUBFl1fobY23HHB2Z9eI6nxdZ7Q3fbSroIYYa+1M+
	 8iWaGRaRe9F0RA+DCpCSQqGxSFdmm57N2ip1XGZKxfS9p7VPJd+FVH5cRgJ82KFmzcZSO
	 ypRwYIbHOquXI8PWrK+VW0/faFd/xc6R3A1mF0/9IQi/tj8uhhtf1ViV46rouYrYZ7Bki
	 fsg7cA+MvIuPNlfNkOh9t1hpFGPHDIsqShQFYvzRrMflJiFq13Nehg4ScJQ8N1B2DeCHc
	 a6FvYjXjqS4aoPB6ABBsVoZ0Hyy/329dOjT7KMK1+T2UAGLDiNlfq4Zz3rczFthKbbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YuGwlR88;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8914A606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8914A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YuGwlR88
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55df91cf1e0so200271cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:42:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478957; cv=none;
        d=google.com; s=arc-20260327;
        b=LLXAhJAK2lzJilVQnEnhH/aM8q4RcJnWHugZflj0cKt8/iYBe51i7SbtmceZiXZh0h
         iiAPzA603nHetxb6qJPItfKdkO9Ps9qoyw3f7DAHnM3OQG3RNrdMsajj4M+viyhHw2LW
         25M62QevnqLDlFOehYhtYk+Wsp70ZcfBsSEWmH2YmZ7xqhc2RcCkHjqWXkNRoPtMYcnQ
         Gs9S/ub4tFvlp2z9Q7EMPe8NCW0a8kj44RHaWy/zCEL4lOIrHFJmMvltNknZlfD5RnGJ
         2n0oW//8q22Ee4Kbh7Pu1jwbp86RQH/lmHrOcC/nkNYeYVm9gBC6D2MPfXbpHNlW3PFQ
         Pfpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
        fh=R9iAxnrW8yNLEqwpT85qrmJPQuyJA+CU58H1nlHWicw=;
        b=j8uPC38Wwuz0u2VMrfX0wxpMuBTk27JZ3mhdOXqJjnp41AgViw5O9ee8ciADKPiKR8
         e+rA5bo9i7DjoAcLTdVR2ziMoXoWa9pDE815mZFY6eHjDvBlbhmIiPObq/jL8Ht7Q6Q/
         yi3vrgYprvv0em4ZhQw4FB2jtcUWzaV/33T1wcDlZvyhFtdC0sKPox2/6qE5RvT2ytNE
         KibN6VLFyUAtcyz9JEtaqeAlXclb3N7c8NV2mQu+3R5UoXu77p81ud9hcC85NDwK5STb
         O9oCrrHuR8bNrLmH+OR8iJmPWU2DJR//DqB11KNCtq7lo8TUOC+VMxyhX6e/KhLU2nj/
         XwoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478957; x=1798083757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
        b=YuGwlR88yDjVm7AakB6VRR/nzLfyJhOTYNtfMYQF+X04C7M57KzvBEwLZD+21nQU3+
         8Syz723H43lR+vYeApJk2VbbRLkm9JFhPb9JUD24dVeEWdNgebY2PAp0GemTdYah+OMR
         jkwUSplcvNO2rQoYWEG4/+T/N9Z9bY0wU0PsmjyGRE17+CKbCcrhwUOPY49ZtE7lgLT1
         Ri4PaL/+Pa8Xeiv0rOW849wm6oJM3dRNSYgx4PuneX3IqlJxZo2uHlOLl05bsGp6ChYT
         RMV5tRwGyxBF6TO/vzxvYD7+v8o+kWJfnaI6xT/wLeQB6oOT+Yg/3Qq5kJk3CeeDghaK
         RI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478957; x=1798083757;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
        b=NcqJ/fkeCAGrPtrfVTvkc1GyQFZDm1671S4XD0rS6xtlGhKFF99WQ/J6xbSjtU7Z3y
         7wCNnniS10APCeN+wfaN4mHyESPEJVnfxlVsOsSkSbK8lbEogwQ3mz5AHqnV9WgBO2vd
         lvGETvroZpRNO5HbhXtMcIb+JnSFICMxr1eaakRztBCkKio4OGndaKI1EmaCf6tMmifL
         92H/4gZehtp4dh1sJ1WX7ffQTZSeh3KY70RajuFMMXL8TIf835EImbHI4Rrtiih1aLDG
         4ObtI6OobqUzjuwN1IXq6xuzNposAkLVM+dyN/xE4EjNY7FcXe+k4LquTvZlxXWd/UUf
         g5fA==
X-Forwarded-Encrypted: i=1; AL+hErFMFcx808UBtw7pAW+zc5JYqlJNkyZtOtvTkEyZ9fknkinQwpcXr+eyG0SlElWeGUbWJPzbF7HcX6p2Uk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaabYcMECTh2y0KGI0vviow4Zll1RbXtkZfxKuaPCHpx/51q+j
	zE8wAEnQXZ0r6XItxse44MI7Uau8jthXI0R9YvOpBfWWY2gOsLHeRRQsg22VkSR8z/hPavlB2V+
	sm1IDWn23lV2LNyRJJGpoJQ3ueh98hb5eG1pljSBh
X-Gm-Gg: AZFdTZchutOJjxBmazJUCot0CZ1yRQ9HHJIhYiYvYU0JLK0jhBjS0FGbPlwEunb7sVL
	1p1uUbcsk+yAscoFyGtHRy0zRfAMNQQUGeKhXeouQVG23YdhpIhcESKtT0art+eh7FDwl5VFMOG
	FHIQ7vJmEwug3fFXpxTfs5L1RS/lggajwz3I7OJHrVHUf+GKe8Uqci3F4Ab0sHtC5O6XNjyFOC+
	zxrS+sgyoPc1l2QFv5OZ+M+ALxyntcmB4MWSSB/T5pPpyuz3z38EJNBFGBMmPrtU1+yxvb8tfmk
	XaUrEVRNW9+918LWOEP6359VWszyhsiA8WhW2IipveGXZh/5Abi4uot4uq14+slWOQ1khpIJYFx
	vEUXrlvCv+e1IM6rnYq4+gX7lafrIOKCDXlt0RHL4PqJDcZaCrpCrRIdq7YfWLQGOzUDMNI2F/O
	lx/L4=
X-Received: by 2002:a05:622a:244a:b0:55e:ac38:d3c with SMTP id
 d75a77b69052e-5604af06fb6mr5713111cf.29.1797478956693; Wed, 16 Dec 2026
 19:42:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-2-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-2-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:42:25 -0800
X-Gm-Features: Aa3M54oNXX4t-zlY1cM2HXyZlrOFsvEU2cHkjmL2sdgX9qm6UU-BeSIOT8W8cfg
Message-ID: <CAP-5=fUeEKw2mHQ8zw6sW29HVsfw0qYy5YVUjVPO6kmcbevC1A@mail.gmail.com>
Subject: Re: [PATCH v7 01/29] perf dso: Add lockless fast path in dso__find_binary_type()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> dso__find_binary_type() unconditionally acquires dso__data_open_lock and
> dso__lock(dso) before checking whether dso__bintype_searched(dso) is
> already set.  It also marks bintype_searched before the search loop and
> updates dso->binary_type in place during each candidate check, which
> along with sharing the non-atomic bitfield word prevents a lockless
> check from being race-free.

Since a dso can later have many binary types it seems strange to have
an interface that returns a single binary type. Perhaps the API should
be more like this:
```
for_each_binary_type(dso) {
 ...
}
```

> Move binary_type (as u8) and bintype_searched out of the bitfield block
> in struct dso, defer setting them until the binary type search
> completes, and use acquire/release ordering on bintype_searched with
> relaxed atomic accesses on binary_type so dso__find_binary_type() can
> return locklessly without racing with post-search dso__load() writes.
> Also pass is_kallsyms=3Dfalse to __dso__build_id_filename() for build-id
> cache lookups so deferring binary_type does not fall back to kallsyms
> for unloaded kernel DSOs, and guard the EMFILE fallback so it does not
> clobber a concurrently set binary_type.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 36 ++++++++++++++++++++++--------------
>  tools/perf/util/dso.h | 12 ++++++------
>  2 files changed, 28 insertions(+), 20 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 56fac827e0d4753d..9ac93fe3ab4e1c34 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -165,12 +165,14 @@ int dso__read_binary_type_filename(const struct dso=
 *dso,
>                 break;
>         }
>         case DSO_BINARY_TYPE__BUILD_ID_CACHE:
> -               if (dso__build_id_filename(dso, filename, size, false) =
=3D=3D NULL)
> +               if (__dso__build_id_filename(dso, filename, size, false,
> +                                            /*is_kallsyms=3D*/false) =3D=
=3D NULL)
>                         ret =3D -1;
>                 break;
>
>         case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
> -               if (dso__build_id_filename(dso, filename, size, true) =3D=
=3D NULL)
> +               if (__dso__build_id_filename(dso, filename, size, true,
> +                                            /*is_kallsyms=3D*/false) =3D=
=3D NULL)
>                         ret =3D -1;
>                 break;
>
> @@ -857,6 +859,7 @@ static int dso__find_binary_type_locked(struct dso *d=
so)
>                 dso__symtab_type(dso),
>                 DSO_BINARY_TYPE__NOT_FOUND,
>         };
> +       enum dso_binary_type type;
>         int i =3D 0;
>         char *path;
>         bool found =3D false;
> @@ -865,9 +868,9 @@ static int dso__find_binary_type_locked(struct dso *d=
so)
>
>         if (dso__bintype_searched(dso))
>                 return dso__binary_type(dso);
> -       dso__set_bintype_searched(dso);
>
> -       switch (dso__binary_type(dso)) {
> +       type =3D dso__binary_type(dso);
> +       switch (type) {
>         case DSO_BINARY_TYPE__KALLSYMS:
>         case DSO_BINARY_TYPE__GUEST_KALLSYMS:
>         case DSO_BINARY_TYPE__VMLINUX:
> @@ -876,13 +879,13 @@ static int dso__find_binary_type_locked(struct dso =
*dso)
>         case DSO_BINARY_TYPE__GUEST_KCORE:
>                 /* Nothing to do with kernel images */
>                 WARN_ON(!dso__kernel(dso));
> -               return dso__binary_type(dso);
> +               goto out;
>         case DSO_BINARY_TYPE__BPF_PROG_INFO:
>         case DSO_BINARY_TYPE__BPF_IMAGE:
>         case DSO_BINARY_TYPE__OOL:
>         case DSO_BINARY_TYPE__JAVA_JIT:
>                 /* Same for the special DSOs */
> -               return dso__binary_type(dso);
> +               goto out;
>         case DSO_BINARY_TYPE__GUEST_KMODULE:
>         case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
>         case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
> @@ -908,10 +911,9 @@ static int dso__find_binary_type_locked(struct dso *=
dso)
>
>         do {
>                 struct nscookie nsc;
> -               enum dso_binary_type type =3D binary_type_data[i++];
>                 bool nsenter =3D false;
>
> -               dso__set_binary_type(dso, type);
> +               type =3D binary_type_data[i++];
>
>                 errno =3D 0;
>                 path =3D __dso__get_filename(dso, "", &decomp, type, &nsc=
, &nsenter);
> @@ -930,18 +932,19 @@ static int dso__find_binary_type_locked(struct dso =
*dso)
>                         nsinfo__mountns_exit(&nsc);
>
>                 if (found)
> -                       return type;
> +                       break;
>                 else if (saved_errno =3D=3D EMFILE)
>                         goto open_err;
>
> -       } while (dso__binary_type(dso) !=3D DSO_BINARY_TYPE__NOT_FOUND);
> +       } while (type !=3D DSO_BINARY_TYPE__NOT_FOUND);
>
> -       return dso__binary_type(dso);
> +       dso__set_binary_type(dso, type);
> +out:
> +       dso__set_bintype_searched(dso);
> +       return type;
>
>  open_err:
>         /* Too many open files.  Allow retry after closing one. */
> -       RC_CHK_ACCESS(dso)->bintype_searched =3D 0;
> -       dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
>         return -1;
>  }
>
> @@ -966,8 +969,10 @@ static int __dso__find_binary_type(struct dso *dso)
>
>         if (ret =3D=3D -1) {
>                 mutex_lock(dso__lock(dso));
> +               if (!dso__bintype_searched(dso) &&
> +                   dso__binary_type(dso) =3D=3D DSO_BINARY_TYPE__NOT_FOU=
ND)
> +                       dso__set_bintype_searched(dso);
>                 ret =3D dso__binary_type(dso);
> -               dso__set_bintype_searched(dso);
>                 mutex_unlock(dso__lock(dso));
>         }
>
> @@ -979,6 +984,9 @@ enum dso_binary_type dso__find_binary_type(struct dso=
 *dso)
>  {
>         int ret;
>
> +       if (dso__bintype_searched(dso))
> +               return dso__binary_type(dso);
> +
>         mutex_lock(&dso__data_open_lock);
>         ret =3D __dso__find_binary_type(dso);
>         mutex_unlock(&dso__data_open_lock);
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index 75483598e093fb1b..1423a7348ae79993 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -369,7 +369,6 @@ DECLARE_RC_STRUCT(dso) {
>          * the binary or the debug file.  Let's separate them.
>          */
>         enum dso_binary_type    symtab_type:8;
> -       enum dso_binary_type    binary_type:8;
>         enum dso_binary_type    dbginfo_type:8;
>         enum dso_space_type     kernel:2;
>         enum dso_swap_type      needs_swap:2;
> @@ -384,8 +383,9 @@ DECLARE_RC_STRUCT(dso) {
>         u8               short_name_allocated:1;
>         u8               long_name_allocated:1;
>         u8               is_64_bit:1;
> -       u8               bintype_searched:1;
>         u8               debuginfo_searched:1;
> +       u8               binary_type;
> +       bool             bintype_searched;
>         bool             loaded;
>         /* Under the DSO lock. */
>         enum dso_lazy_names lazy_names;
> @@ -979,22 +979,22 @@ enum dso_binary_type dso__find_binary_type(struct d=
so *dso);
>
>  static inline enum dso_binary_type dso__binary_type(const struct dso *ds=
o)
>  {
> -       return RC_CHK_ACCESS(dso)->binary_type;
> +       return __atomic_load_n(&RC_CHK_ACCESS(dso)->binary_type, __ATOMIC=
_RELAXED);

nit: Try to avoid compiler atomics and use stdatomic.h.

Thanks,
Ian

>  }
>
>  static inline void dso__set_binary_type(struct dso *dso, enum dso_binary=
_type bt)
>  {
> -       RC_CHK_ACCESS(dso)->binary_type =3D bt;
> +       __atomic_store_n(&RC_CHK_ACCESS(dso)->binary_type, (u8)bt, __ATOM=
IC_RELAXED);
>  }
>
>  static inline bool dso__bintype_searched(const struct dso *dso)
>  {
> -       return RC_CHK_ACCESS(dso)->bintype_searched;
> +       return __atomic_load_n(&RC_CHK_ACCESS(dso)->bintype_searched, __A=
TOMIC_ACQUIRE);
>  }
>
>  static inline void dso__set_bintype_searched(struct dso *dso)
>  {
> -       RC_CHK_ACCESS(dso)->bintype_searched =3D 1;
> +       __atomic_store_n(&RC_CHK_ACCESS(dso)->bintype_searched, true, __A=
TOMIC_RELEASE);
>  }
>
>  static inline bool dso__is_vmlinux(const struct dso *dso)
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
