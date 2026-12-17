Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482643;
	b=rEpiNeTBfziKrwVJLalWWs0UdUj8tGbo280p8ACXrr9WxLznD5SzQQ10hzK4S7JVH8NV
	 DpIrPCktCvDbbeqYajKMKJo1ZvWi1thxRRJgSwxFacYzwk615Zi7SQAiMvmI/7ov/33l1
	 uMBS90t5ACYfwSJGcWMTp1d0ruUTZ8GdslPKWZEaMvmdod0O6S8oLFTi7rvwUg4g05T6u
	 prZgd2deUxrBkfWxiAtf3w17PPH6Kd7+iog2KG/WpGnfUMIus7QtELbtdQXVqOCencPD1
	 RPqKaq+asl9m4e9wv1TMo3WKa5l9IzmmPPBK9cKWFPohQ7KvQDpV2eMz3n0P1h2Za3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
	b=S82/56ak+BVb3DTclYNSRGOGA51i0Y4hrGcz8F3GqXHLLoyqBKtACktmjeJm3MswTp8W
	 unCqIbWP2gaYTPzlQ6OR/axpCK02amGxfafPnZ6130euMKiiONE8oRacDial/yLFr/7ln
	 mtDwYWT0IVQZ+9y7xg0wzhc4DkeT4P7sLvgYnFOYd8jVR1vR6nPOFMhLakuQcV5OhWxcx
	 oznMap1pUeCiSmwmhr/W1ju4YP7xiOO+p3pyk7yjkNbnXGHoiBGewXw7aCDLRkiILXa0p
	 77oCyHxJ/jH/mgWvCk6zdl04dI5NKJedqrgkbJOEYgKQilLvS9iPqA1FPW+044FBraA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Jg/2pM67";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3FA606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jg/2pM67
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-560369c1dbbso168201cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:44:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482642; cv=none;
        d=google.com; s=arc-20260327;
        b=UeHiusGvas0V0fvKe1M/uWWooZvVculi8KxZwJ+lUm2EKHWOkv3pY3b+9HQRfIsBZK
         hcy/BpYdrDZ3exsm6zUthUW0cVoBUk1aEL/I26Kh73O7zzm3qv1uIIWN4LwnFJ/wwlqI
         w7q+IL4Kc76tNIh6EUj5rlIAjNnmuLGBtfTcq90Ufs1fSnaLOt8/zmI6PsowX5SvDg5z
         s358Kj0OCzJU5Q/B2n+fF3lkDfScwWtSNhJCcvQt2qy2cMRuakufEzG7DrlnFtCqdeoM
         VTn/+HI7RaK5yvbj5ACG5+PQCPqtKw3H386WWmFdDWhWh3Tu8MzoTVHAMw1pxwaQhr4+
         Leng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
        fh=dMKNbmHpmbM811qdV4VaZl7ijM73XWIx8hlTY3CApX4=;
        b=sX7F9qquV+FJ1Wx5G0ciOl5aSqB+txiPirpyE6hepN6WNO3VwlcEoPACx5tEr/guPR
         /dPmZ5rHvHEIJj0EWE4VOcB2DpWwXON8VR20nr/pfWEP9MaMUlyz3eGXxL01K5fsUOcE
         X3XKAVhKxbprLPwNGdeT05KByRYQz+XdSknnF+yE4MxTidugRJpEMIp0CrUT7vkJ35z8
         CKHwmthCkDQcbPclQ6XxI6dtqT2tKXcSgfjT+FhyXnuAQkYg1uqtyhDg0FA+2oxbql+4
         Mb6xbZFXw9nVvm/EgtHUOjXXs0k2N3fgy2lpU8rgfU/qpYdvWALl5mXhROSxMBF52C36
         zcPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797482642; x=1798087442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
        b=Jg/2pM67J25UjlLOI6bQWPD0ig8gegGykY22qiaaSh6g4TCLO5Ygrc9943U7Nen8VV
         /Ld9qSXrdBvV0agt0Eiw4xGFx/JS/rxgdZ5kNoOr83QpFlrOZ0oeuK1yTmYyZ+BULGlg
         y9Yfazvc0sFIBBwNSG+b+VCJGVa/qkR6/dDIZlFM4LMva2I/hN5qll/A8KaGB4FBBrGc
         cqfDHKdfkyPItxxECoWTF1c9snVBNYu+nhfgDMbjB1PzISsPYmzhcGcYGILFp8bmAtV0
         qdXtCA6hzee0TQrjm2kDapMoZ6C9cw+tnznuc9We6NeI0th3hMO2JFin9BpgjcGUuhRL
         QP+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482642; x=1798087442;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YZ9J0Op/2TSECaTT3vTxY8W4YjJSQg3evvj3BMKdkY=;
        b=EwhabXFsb2SPsZNnH1x7TxJ75fMjDac89wBjNNciRcBLgp3gGiUyOedHA0R1BYbL7k
         6Nud/hPgSyABLdy8uUplVAkK3633356i9eVDrZ/YFCEFJdj3vzEED1SplacpvOQgu6mJ
         EZs/3YRdhYfgzbe0DHen3d4f+1DSOWpO1nUGMeto9ccbt4NwV4mTPQz7D+LOfAzhSJPc
         awAw7G3Jubs5eynm5XRkA3rd+KrlJA2UlOatj7gKORHndisrTZNyxZPGd8p1Srylc3oG
         GvmR94DK6Ubnyvi+Sl46C8iaF6W3uLVSIt+4srQyLNbS0IjgnBluLpBMfoghoRgcsFIx
         lqnA==
X-Forwarded-Encrypted: i=1; AL+hErF2CEs6bzhoRFrWAsANoq0hogKLBczogNJeUF1GMlfr4a9O99pwWwxB/TNk2jvmrZPiMzYPvZms+mBFJG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmr16BthawuQJtpprYxfhB0JzsZIefbxYpt43cCHy5Cqut6gOQ
	JpQT+lZF6HqoS8O6IjmHwOHZ7DtBawgQ8pLA07f2OIIBaySAnQvuXH9Ud5F1b0fQI/5SGulap5F
	G+3trYonx05rIf2i5HtXesbHa0V4h/05Z19nQUH0t
X-Gm-Gg: AZFdTZcLvKyuEOZ5Hx0HYHw9qkiN6DsJ5RtKL56Thk8wWxIJfSn94wNeOcw9zIbGfuF
	W0unlDub9f/61TLMJcxoxxnaKGM+cRXMZdbiJgzhQXvbJdpdF1bXko2pmjSBN4safdp+Qq8inEx
	IfJPAVAca8fwcrZmc0KVYNXmjawW3HzgAkDDql9MRW+zc3eMqjyyTJ7mNAGXIRwC5sBu7IZmtlj
	qOfvn+X3Bpm2A5c0nmHcT19tFxcqRGRToR8a6SYjruQSsclzALC9BIdxad+4bmANuoE9izC3R7G
	95j3tGXxFKCj5RgwR/oZSqbjUkLOI9QLs0yUVyAZr2fCcdEglV7r1YSGje3+A5EgBgR/TgcA8S9
	nZg2tNEQV6t7BWf68Y085Fyrnck1aSczbDgyLgKzICdNdhkv8kp+Cw4Jqgg==
X-Received: by 2002:a05:622a:8709:b0:560:44de:3f5c with SMTP id
 d75a77b69052e-5604af313a0mr6231741cf.22.1797482641523; Wed, 16 Dec 2026
 20:44:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-24-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-24-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 20:43:49 -0800
X-Gm-Features: Aa3M54rvBl_FpKvzXx82Gic9EQTnwn09S8cKlq818ztBtboU5n53izH3udK9ZpE
Message-ID: <CAP-5=fVK2G+w18gNPcuHkfpmzRA2b+HLcQjEEMoae8P8p=frXg@mail.gmail.com>
Subject: Re: [PATCH v7 23/29] perf dso: Order dso__lock() before dso__data_open_lock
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
> Previously, dso__data_open_lock was held while acquiring dso__lock(dso)
> in __open_dso(), open_dso(), and __dso__find_binary_type(), which
> prevented callers holding dso__lock(dso) from using the DSO data cache
> without risking a lock-order inversion.
>
> Extract try_to_open_dso_locked() (keeping mount namespace enter/exit,
> filename resolution including DEBUGLINK EMFILE retry, and open inside a
> single cycle while holding both locks).  In try_to_open_dso(), drop
> dso__data_open_lock, re-acquire dso__lock(dso) and dso__data_open_lock
> in canonical order, re-check dso__data_status(), call
> try_to_open_dso_locked(), and unlock dso__lock(dso) while keeping
> dso__data_open_lock held so waiting threads avoid duplicate opens and
> the returned fd cannot be evicted before use.
>
> Check try_to_open_dso()'s return value in dso__data_get_fd().  Narrow
> dso__data_open_lock in __dso__find_binary_type() to only guard
> close_first_dso() on EMFILE retries, and do not set bintype_searched on
> transient EMFILE failures so a retry race cannot permanently cache
> DSO_BINARY_TYPE__NOT_FOUND.

It's strange that compiler-context-analysis hasn't got the
acquired_after/before attribute that let's the lock order to be
statically specified and checked by clang with -Wthread-safety.

I'm confused what a "try to open" should mean with two statically
known locks as shouldn't the "try" part of that be known ahead of
trying? And the commit message doesn't make clear if a try fails what
the caller is supposed to do.

Thanks,
Ian


> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 205 +++++++++++++++++++++---------------------
>  1 file changed, 102 insertions(+), 103 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 661dc2aa0fd4bbd0..3de636379aab61c5 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -603,24 +603,16 @@ dso_data__get_entry(struct dso *dso, enum dso_binar=
y_type type)
>
>  static void close_first_dso(void);
>
> -static int do_open(char *name) __must_hold(&dso__data_open_lock)
> +static int do_open_once(char *name)
>  {
> -       int err =3D 0;
> +       int fd =3D open(name, O_RDONLY|O_CLOEXEC);
> +       int err;
>
> -       do {
> -               int fd =3D open(name, O_RDONLY|O_CLOEXEC);
> -
> -               if (fd >=3D 0)
> -                       return fd;
> -
> -               err =3D errno;
> -               pr_debug("dso open failed: %m\n");
> -               if (!dso__data_open_cnt || err !=3D EMFILE)
> -                       break;
> -
> -               close_first_dso();
> -       } while (1);
> +       if (fd >=3D 0)
> +               return fd;
>
> +       err =3D errno;
> +       pr_debug("dso open failed: %m\n");
>         return err ? -err : -EINVAL;
>  }
>
> @@ -699,8 +691,9 @@ static char *__dso__get_filename(struct dso *dso, con=
st char *root_dir,
>                         /*
>                          * Use a standard errno value, not the negative c=
ustom
>                          * DSO_LOAD_ERRNO stored in dso__load_errno(dso):
> -                        * __open_dso() computes fd =3D -errno, so a nega=
tive
> -                        * errno produces a positive fd that looks valid.
> +                        * try_to_open_dso_locked() computes fd =3D -errn=
o, so a
> +                        * negative errno produces a positive fd that loo=
ks
> +                        * valid.
>                          */
>                         errno =3D EIO;
>                         goto out;
> @@ -747,74 +740,7 @@ void dso__put_filename(struct dso *dso __maybe_unuse=
d, char *filename, bool deco
>         free(filename);
>  }
>
> -static int __open_dso(struct dso *dso, struct machine *machine,
> -                     enum dso_binary_type type)
> -       __must_hold(&dso__data_open_lock)
> -{
> -       int fd =3D -EINVAL;
> -       char *name;
> -       bool decomp =3D false;
> -
> -       mutex_lock(dso__lock(dso));
> -
> -       errno =3D 0;
> -       name =3D dso__get_filename(dso, machine ? machine->root_dir : "",=
 &decomp,
> -                                type);
> -       if (name) {
> -               fd =3D do_open(name);
> -       } else {
> -               if (errno =3D=3D 0)
> -                       errno =3D ENOENT;
> -               fd =3D -errno;
> -       }
> -
> -       dso__put_filename(dso, name, decomp);
> -       mutex_unlock(dso__lock(dso));
> -       return fd;
> -}
> -
>  static void check_data_close(void);
> -
> -/**
> - * open_dso - Open DSO data file
> - * @dso: dso object
> - * @machine: machine object
> - * @entry: DSO data entry for the target binary type
> - *
> - * Open @dso's data file descriptor and updates
> - * list/count of open DSO objects.
> - */
> -static int open_dso(struct dso *dso, struct machine *machine,
> -                   struct dso_data_entry *entry)
> -       __must_hold(&dso__data_open_lock)
> -{
> -       int fd;
> -       struct nscookie nsc;
> -       bool nsenter =3D dso_binary_type__needs_ns(entry->type);
> -
> -       if (nsenter) {
> -               mutex_lock(dso__lock(dso));
> -               nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
> -               mutex_unlock(dso__lock(dso));
> -       }
> -       fd =3D __open_dso(dso, machine, entry->type);
> -       if (nsenter)
> -               nsinfo__mountns_exit(&nsc);
> -
> -       if (fd >=3D 0) {
> -               /*
> -                * Check if adding the new descriptor crosses the allowed=
 open
> -                * DSO limit before updating entry->fd or dso__data_open.
> -                */
> -               check_data_close();
> -               entry->fd =3D fd;
> -               dso__list_add(dso);
> -               return entry->fd;
> -       }
> -
> -       return fd;
> -}
> -
>  static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&ds=
o__data_open_lock)
>  {
>         if (entry->fd >=3D 0) {
> @@ -1031,7 +957,6 @@ static int dso__find_binary_type_locked(struct dso *=
dso)
>
>  #define FIND_MAX_RETRY  3
>  static int __dso__find_binary_type(struct dso *dso)
> -       __must_hold(&dso__data_open_lock)
>  {
>         int ret;
>         int retry =3D 0;
> @@ -1042,17 +967,17 @@ static int __dso__find_binary_type(struct dso *dso=
)
>         mutex_unlock(dso__lock(dso));
>
>         if (ret =3D=3D -1 && retry++ < FIND_MAX_RETRY) {
> +               mutex_lock(&dso__data_open_lock);
>                 if (dso__data_open_cnt) {
>                         close_first_dso();
> +                       mutex_unlock(&dso__data_open_lock);
>                         goto again;
>                 }
> +               mutex_unlock(&dso__data_open_lock);
>         }
>
>         if (ret =3D=3D -1) {
>                 mutex_lock(dso__lock(dso));
> -               if (!dso__bintype_searched(dso) &&
> -                   dso__binary_type(dso) =3D=3D DSO_BINARY_TYPE__NOT_FOU=
ND)
> -                       dso__set_bintype_searched(dso);
>                 ret =3D dso__binary_type(dso);
>                 mutex_unlock(dso__lock(dso));
>         }
> @@ -1063,16 +988,10 @@ static int __dso__find_binary_type(struct dso *dso=
)
>
>  enum dso_binary_type dso__find_binary_type(struct dso *dso)
>  {
> -       int ret;
> -
>         if (dso__bintype_searched(dso))
>                 return dso__binary_type(dso);
>
> -       mutex_lock(&dso__data_open_lock);
> -       ret =3D __dso__find_binary_type(dso);
> -       mutex_unlock(&dso__data_open_lock);
> -
> -       return ret;
> +       return __dso__find_binary_type(dso);
>  }
>
>  static void dso_data__set_status(struct dso *dso, enum dso_binary_type t=
ype,
> @@ -1105,17 +1024,11 @@ static void dso_data__set_status(struct dso *dso,=
 enum dso_binary_type type,
>         }
>  }
>
> -static int try_to_open_dso(struct dso *dso, struct machine *machine,
> -                          struct dso_data_entry *entry)
> +static int set_open_status(struct dso *dso, struct dso_data_entry *entry=
, int fd)
>         __must_hold(&dso__data_open_lock)
>  {
> -       int fd;
>         enum dso_data_status status;
>
> -       if (entry->fd >=3D 0)
> -               return 0;
> -
> -       fd =3D open_dso(dso, machine, entry);
>         if (fd >=3D 0) {
>                 entry->emfile_retries =3D 0;
>                 status =3D DSO_DATA_STATUS_OK;
> @@ -1132,6 +1045,91 @@ static int try_to_open_dso(struct dso *dso, struct=
 machine *machine,
>         return fd >=3D 0 ? 0 : fd;
>  }
>
> +static int register_open_fd(struct dso *dso, struct dso_data_entry *entr=
y, int fd)
> +       __must_hold(&dso__data_open_lock)
> +{
> +       /*
> +        * Check if adding the new descriptor crosses the allowed open DS=
O
> +        * limit before updating entry->fd or dso__data_open.
> +        */
> +       check_data_close();
> +       entry->fd =3D fd;
> +       dso__list_add(dso);
> +       return set_open_status(dso, entry, fd);
> +}
> +
> +static int try_to_open_dso_locked(struct dso *dso, struct machine *machi=
ne,
> +                                 struct dso_data_entry *entry)
> +       __must_hold(dso__lock(dso))
> +       __must_hold(&dso__data_open_lock)
> +{
> +       struct nscookie nsc;
> +       bool nsenter =3D dso_binary_type__needs_ns(entry->type);
> +       bool decomp =3D false;
> +       char *name;
> +       int fd;
> +
> +       if (entry->fd >=3D 0)
> +               return 0;
> +
> +       if (nsenter)
> +               nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
> +       do {
> +               errno =3D 0;
> +               name =3D dso__get_filename(dso, machine ? machine->root_d=
ir : "",
> +                                        &decomp, entry->type);
> +               if (!name) {
> +                       fd =3D errno ? -errno : -ENOENT;
> +                       if (fd !=3D -EMFILE || !dso__data_open_cnt)
> +                               break;
> +                       close_first_dso();
> +                       continue;
> +               }
> +               do {
> +                       fd =3D do_open_once(name);
> +                       if (fd !=3D -EMFILE || !dso__data_open_cnt)
> +                               break;
> +                       close_first_dso();
> +               } while (1);
> +               dso__put_filename(dso, name, decomp);
> +               break;
> +       } while (1);
> +       if (nsenter)
> +               nsinfo__mountns_exit(&nsc);
> +
> +       if (fd >=3D 0)
> +               return register_open_fd(dso, entry, fd);
> +       return set_open_status(dso, entry, fd);
> +}
> +
> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +                          struct dso_data_entry *entry)
> +       __must_hold(&dso__data_open_lock)
> +{
> +       int ret;
> +
> +       if (entry->fd >=3D 0)
> +               return 0;
> +
> +       /*
> +        * Keep lock ordering as dso__lock() -> dso__data_open_lock.  Re-=
acquire
> +        * both in canonical order so waiting threads re-check entry->fd =
instead
> +        * of opening duplicates, and unlock dso__lock() while keeping
> +        * dso__data_open_lock held so entry->fd cannot be evicted on ret=
urn.
> +        */
> +       mutex_unlock(&dso__data_open_lock);
> +       mutex_lock(dso__lock(dso));
> +       mutex_lock(&dso__data_open_lock);
> +
> +       if (dso__data_status(dso, entry->type) =3D=3D DSO_DATA_STATUS_ERR=
OR)
> +               ret =3D -1;
> +       else
> +               ret =3D try_to_open_dso_locked(dso, machine, entry);
> +
> +       mutex_unlock(dso__lock(dso));
> +       return ret;
> +}
> +
>  bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
>  {
>         struct dso_data_entry *entry;
> @@ -1177,7 +1175,8 @@ bool dso__data_get_fd(struct dso *dso, struct machi=
ne *machine,
>         if (!entry)
>                 goto out_unlock;
>
> -       try_to_open_dso(dso, machine, entry);
> +       if (try_to_open_dso(dso, machine, entry) < 0)
> +               goto out_unlock;
>
>         *fd =3D entry->fd;
>         if (*fd >=3D 0)
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
