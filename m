Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479562;
	b=2OiI3v1o29DbkYTDKYcvOT/uMXmfvFY2dxGRs+uhihKatXD1QPXKlMW5klZHmeXY8KeX
	 WMzKLx3qPUP9TgTgBPceFZf1JvZj0Lha5ZTNhdJZ2mtfa5Uv6Dso9tWp8lrlAu9HwVJ8R
	 ZXn2VARnjbiWgfUn4ybM93ypKthuwWWAHa4SlvaLqdJ3kWtQBYu9SQhz0JTQkQltIblFr
	 FQ5Xr9RHBxUmJTXzYSOJ2z1qkURW/Ccz3O90hIWRp2YpkM4P/bkZig6yo03mAswukYE8o
	 Eue/y4htPJVFGV6mXaagd8u8ExviPGi+BJKuaV05bG3forHZxU/JvLWVjMzq8l1zZSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
	b=J0lcLAG0MjseiHtELTGde/AYgAlhXilpOD3KZodZCEXYbK7/fftmIoBeiTYj3VN0KTGr
	 LxPBJpfnFOyn6SLDpnraxtoSMtVr10Hd3UeEkzN3popTnPimP6tyvgVf57B/2EcsZbxm7
	 EDP7ObFJifX7JN7KOAzLkeMsMexV4C+Ait1KFhY819xtZQxtHNOq6wJmPxA5a80JyvWMi
	 5Ph25OWnGawmD/LryndXegjbNbPO/frHPBIKd0Yu+t9F6euLqBH2oKUBZoboKmm3pH3OE
	 PrXMfnq2GlIpJHOphGsovXK05r7UaO/thQ3T18I7b4BKAVKuRakPLD3tqS2/eyBpDBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X763XU7a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF29606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF29606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X763XU7a
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-54492d8a988so185001cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:52:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797479560; cv=none;
        d=google.com; s=arc-20260327;
        b=FmodDyLxpUXs+z5FPybETumeaVqhmgbxuUY0w4FfVcjuxgV3LGy6X35mbf5U7vb6sH
         1f3N6+dbW3j8qvWEasM94jDQwrduu7Ivzw1szIKxUNagljUUZoM6SC2ReiO+pK37Mipg
         WVr3ahhiabwElTKJEgaK2OrWCiHvE20s5wHEilbRja1S+f/sWvr9jXEovyK05PDdp3AQ
         CafZz39xxSZYNzunXQD5mnmtREBjWMldP/7fBiNcNKwTm9MoXfONXHoxyTzj+W0b5jxA
         UDEwUH7Snl1muUzb6tUwBzbEdE9BjILcA22IVvxYbFmS1fszYKPhjuo/soyPI1giUE1J
         UqhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
        fh=TTV0OWdCS51EBtFQI00Ha8X+kJTEun9/UJrEI/mWqB4=;
        b=Yr3H/Dsbfm9KcpUPcfvIze2HZEn6stmIpjVO/Gren2cwnTuV9P42bkCo3GhGpESBXx
         YOWbdbNr0Ez1V/1ip6xTTQ3M94OLTNBGB0kF2xwoY+E1pz3XHQlRgs/eNx/Ol7b1bxcb
         NmwthIvnlyx0hUHtoVrgBCLoYNb9VIs5XGQewj8nEm7Ru5CQkFWhVry57tG+pM95RppY
         kse8SnR8+eOEROC5Q1zo5SPg1z0qp6U6XvPJ217VoMCzZu+CG9K658zhqwk9H1mrhxbJ
         fwwYtqMIgak6JuZheR+rF1LXepRR+bIAnCW3zEOntiEGl7/29gJeMSopiBiu0qGachcH
         ahlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797479560; x=1798084360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
        b=X763XU7aymYY3ww/kZcJ8nlwLi1eGQS6iIc+Ir/X9bK669wz7zUyUQqj8J12YaZ2JD
         Wf92qtLN25gkPTaC+bYfJJhZzoabOMf2l/ltrFswZBL8Bd2gdSrhtP745s0N0Pv+LjNQ
         X4SxchUUVOErzXFia6DSr3PQhiqiRN+nurduJkW5j7hwTCAAX0KINXqd+MUsqNyiW574
         JFlRhh9hs+nd3oMQvnLUbI04QRR9iy7L+LwGhlkZtL3O5hooG5NTHSq+OX/8reZt/1GC
         vwp4ciVMQ83u8b549DbjeoSrUmA0Xmp5gTOGKkQ7OdKL46652KdnWMJSjEe3J9MiQFfv
         Q6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479560; x=1798084360;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uVyPFPcBB/OftZbbbIt3dodH6FWTet98OQFowGmMo9w=;
        b=Fd8MkFU04pKGho42S6ELTOyFmJZlc7tNRiy34MOuVY2bnckX/SewsBWK4O5FgOEA5T
         rNq47ifkM13skWBy55o3921BGiuGD8UsZoaEwq0ETRYumGEEtO0iMMWIjTiJITl7zmxB
         oBHsOulXV/O9evpds3m62W/4XGvU1t0xTnSNlat0z1JP5VxfggkrbJ81vAusVYXdNy7E
         4WcNUUCPy6KdBo6Pa3Hj1nkJLY4JlerDzr1CbU0ffm2DDzU3T/4ts2ZIL0b43+1T7iPD
         H5uQX/iC5qW6g+DuqiyXc4Hw0duP+E4z460hJ+5jQ9b7AvSqVQk7+WD3qRyaveIoKI2z
         HSGw==
X-Forwarded-Encrypted: i=1; AL+hErFaqhq1quelsicjJ18SeeU3UvEItHSJ1rL1j27HSo9fTbITywA2aWXh4VbWtYrU6scjam0Fq9Q91Tthgf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBRdWd76qcKE029FVC65XJ36BNOO/R4GtLypX6TwCzmqnLQ2hY
	kD+YdvEoiD/uF/DjguVt14f8bUTuriBXT6nYKTQONMX/CA/LeCm8703yhR+3sENwzHsjQMe5F1p
	StRV8CuM1k8ODncXOOdEPGkGec2+6DIrviN4/bM/+
X-Gm-Gg: AZFdTZeBXCfV2ex38LCS2LAacAjT3Vln9c+wxNYNsuFCE7s0A1A9Cpvb7A64qTG+U6k
	FpES2vYKDdS0VSXwZ54SZfsuJqZli6qkQEOoDrqEyyfvH3kuUi7ASHoyDjBk7l2uNTYfjE3UDY+
	95CD3CcDVwFBmAqCN7VV8sMTWQ8iFgAMMs1bADL/Mt9gi/0XpUCdNUPQechkvmoqA6dpTavQ21T
	jIGkRgQLJJYdemTzCj+fQdhCZLC1m2Cn/jKVwV788mN7KksehTotrVjCt+nkhaZEkkxGgilAlm5
	pTxODs74R4CqfcnC7iM7OR0BPCczoUl/LYYL9Egu7Zhekur54R911Dh/NyNwnAPs+C8GeEENY/c
	jCRjIoqwzjz+bxgGVjaTPvK9f+D2xxxvG48sswQUIkah1IdD1LS+1qabTOA==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr7362941cf.7.1797479560014; Wed, 16 Dec 2026
 19:52:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-23-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-23-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:52:26 -0800
X-Gm-Features: Aa3M54pXRXOVHZ_8g_n-OEF9lQMBu2CYl_pJG98BbBKMMGKQgRALud8J5ovPUhc
Message-ID: <CAP-5=fUBDLnYO8-oJ5oGhaAHPmsqo6eVWy1QekX=k=JtLz565g@mail.gmail.com>
Subject: Re: [PATCH v7 22/29] perf dso: Do not mark permanent error on EMFILE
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
> Clear errno before dso__get_filename() in __open_dso(), return -err from
> do_open(), and avoid immediately setting DSO_DATA_STATUS_ERROR when
> open_dso() fails with -EMFILE, so transient file descriptor exhaustion
> does not permanently prevent reopening the DSO data file later.
>
> Bound consecutive -EMFILE retries per entry via emfile_retries
> (DSO_DATA_EMFILE_MAX_RETRIES) before falling back to
> DSO_DATA_STATUS_ERROR, preventing unbounded retries in hot paths if
> file descriptor exhaustion persists outside DSO data caching.

Scenarios like EMFILE are where the shrinking changes would be nice.
We catch EMFILE, call shrink as a result, and retry after hopefully
DSOs, ELF code, etc., were unloaded. I think it is okay to take this
series first, but we should remember to add the shrinking calls for
EMFILE.

Thanks,
Ian

> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 49 +++++++++++++++++++++++++------------------
>  1 file changed, 29 insertions(+), 20 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 19bfd39da927ed26..661dc2aa0fd4bbd0 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -523,11 +523,14 @@ void dso__set_module_info(struct dso *dso, struct k=
mod_path *m,
>         dso__set_short_name(dso, strdup(m->name), true);
>  }
>
> +#define DSO_DATA_EMFILE_MAX_RETRIES    3
> +
>  struct dso_data_entry {
>         struct list_head        node;
>         struct rb_root          cache;
>         enum dso_binary_type    type;
>         int                     fd;
> +       u8                      emfile_retries;
>         u64                     file_size;
>  };
>
> @@ -602,9 +605,10 @@ static void close_first_dso(void);
>
>  static int do_open(char *name) __must_hold(&dso__data_open_lock)
>  {
> +       int err =3D 0;
> +
>         do {
>                 int fd =3D open(name, O_RDONLY|O_CLOEXEC);
> -               int err;
>
>                 if (fd >=3D 0)
>                         return fd;
> @@ -617,7 +621,7 @@ static int do_open(char *name) __must_hold(&dso__data=
_open_lock)
>                 close_first_dso();
>         } while (1);
>
> -       return -1;
> +       return err ? -err : -EINVAL;
>  }
>
>  char *dso__filename_with_chroot(const struct dso *dso, const char *filen=
ame)
> @@ -753,6 +757,7 @@ static int __open_dso(struct dso *dso, struct machine=
 *machine,
>
>         mutex_lock(dso__lock(dso));
>
> +       errno =3D 0;
>         name =3D dso__get_filename(dso, machine ? machine->root_dir : "",=
 &decomp,
>                                  type);
>         if (name) {
> @@ -1100,19 +1105,31 @@ static void dso_data__set_status(struct dso *dso,=
 enum dso_binary_type type,
>         }
>  }
>
> -static void try_to_open_dso(struct dso *dso, struct machine *machine,
> -                           struct dso_data_entry *entry)
> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +                          struct dso_data_entry *entry)
>         __must_hold(&dso__data_open_lock)
>  {
>         int fd;
> +       enum dso_data_status status;
>
>         if (entry->fd >=3D 0)
> -               return;
> +               return 0;
>
>         fd =3D open_dso(dso, machine, entry);
> -       dso_data__set_status(dso, entry->type,
> -                            fd >=3D 0 ? DSO_DATA_STATUS_OK :
> -                                      DSO_DATA_STATUS_ERROR);
> +       if (fd >=3D 0) {
> +               entry->emfile_retries =3D 0;
> +               status =3D DSO_DATA_STATUS_OK;
> +       } else if (fd =3D=3D -EMFILE &&
> +                  entry->emfile_retries < DSO_DATA_EMFILE_MAX_RETRIES) {
> +               entry->emfile_retries++;
> +               status =3D DSO_DATA_STATUS_UNKNOWN;
> +       } else {
> +               status =3D DSO_DATA_STATUS_ERROR;
> +       }
> +
> +       dso_data__set_status(dso, entry->type, status);
> +
> +       return fd >=3D 0 ? 0 : fd;
>  }
>
>  bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
> @@ -1400,13 +1417,9 @@ static ssize_t file_read(struct dso *dso, struct m=
achine *machine,
>          * entry->fd might be closed if other thread opened another
>          * file (dso) due to open file limit (RLIMIT_NOFILE).
>          */
> -       try_to_open_dso(dso, machine, entry);
> -
> -       if (entry->fd < 0) {
> -               dso_data__set_status(dso, entry->type, DSO_DATA_STATUS_ER=
ROR);
> -               ret =3D entry->fd;
> +       ret =3D try_to_open_dso(dso, machine, entry);
> +       if (ret < 0)
>                 goto out;
> -       }
>
>         ret =3D pread(entry->fd, data, DSO__DATA_CACHE_SIZE, offset);
>  out:
> @@ -1552,13 +1565,9 @@ static int file_size(struct dso *dso, struct machi=
ne *machine,
>          * entry->fd might be closed if other thread opened another
>          * file (dso) due to open file limit (RLIMIT_NOFILE).
>          */
> -       try_to_open_dso(dso, machine, entry);
> -
> -       if (entry->fd < 0) {
> -               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
> -               ret =3D entry->fd;
> +       ret =3D try_to_open_dso(dso, machine, entry);
> +       if (ret < 0)
>                 goto out;
> -       }
>
>         if (fstat(entry->fd, &st) < 0) {
>                 ret =3D -errno;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
