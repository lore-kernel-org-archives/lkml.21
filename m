Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476401;
	b=5k4WpY8gW0aQJIOMQKUvLlAnSmGkRjyVXtiyZXVj7VEVDcmftnyGb9E807E+9Swwfuhs
	 A86BJT/vQ2+B+APK9oVyuPbIjjiaqRjstwShcKL1E19CuEAEUytIn0/lq6a5ueXcprq+Z
	 9APa12UwSB7Bjk2SkG/2fw1NrlgWpAPg4+6J7xifnQ8FKcdLoff9vU4sc/k9mSfQoHejh
	 eKfhFEVzx/vb6TTZ6wMrQGKJfpulV8Cxho8mHhNvcmRZO3ltFkVPykcuTzpfqIi8Xus8t
	 0gknT+74sob3k7u2NRMSCrUi2EdD2dDbZ3WFacFAKyKOuf809lzlncvLkRDh3iIGyCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
	b=fFDyYAVGDO3niYvW2NuCpPGNtRQeI0QG0VkMoXmjvPhv4wONN07DjHmOGv0/lVx4nrlO
	 D/cYqqYqwAoQTEkB7cjaz/T0tKaRgAqx+wsh5Pbtr/AWF2C0NWs8p2BxNljQCAvMVbJNu
	 AR+q8OAE0c0pnbDRElScXGx2QHVKC4MFUZRjEdAkyNakYnIWSzBL7sThJfUZ6GmwXos+G
	 kjtRSijv3uvjUoovjK7NA+aArxEylY+ESeH925SGiZ6eP1Nq8yPx+cxqIBtcuCouD0uLc
	 DGxkuj17BwDIqzOjB1efaKMXB0si2BDrEYe9RruprIo8mhfYjJj7oGCLab5/AWW/Mkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KWySf34/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F438606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F438606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KWySf34/
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55df91cf1e0so191781cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:59:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476399; cv=none;
        d=google.com; s=arc-20260327;
        b=tCMhoFAfnqjbXDPTibCAjRH37HY87XBxwHqe92QR/2J0sJyhO45dVyE4RqNfhur0SZ
         Yoq7DzhgpQDXfqxdvoCXt9bow3GxTZvyXkskmLhuqqGTo393rSEdl7XSdb1STJOqZtRy
         FaEe/hXsdqiwDiwStvWPKjkwMyWTJWkDY5BqLtn1k+j87AAvJNOqAjxAxQ+zZp6EhSLP
         MNrM6FE3u+LzdRDKVOawutwRDvSWM/oHIE3arQZSXv2bIO+xPvGg+3IJ7O54KhOFBPIG
         oo482XSe3bBPZyEA8mCCADvFRMX0NokdOMgWuFcA51HqPa1ufoUQoLn/v3RrRr73s10W
         F5KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
        fh=xa8aXTlQeW5deFLZQq+gj0ITBqYRSJd1/3ZKYOr3ncM=;
        b=VlRwpSVouk5NEyM73BoniSNUogOBjdrIai7Eybt9q5MnLdNnlpIyEmel//Zxy7/dts
         KbWdn06WfHLPjgNDFwEAHWiWyKGZF6nYkYv5qm4vHJRj6BoJlC9Zp1Z5s/I7047++fNf
         1KQTq3CfMgVaLR0qacSrY7mFsQ1mFAu2IFpLI6YYWI4mIKNRz6cTN3GDjC2x6NORC/mi
         0HTTppsPFw2r81kUrRY0ra9PmvsNKIvkFtA5uWh+196cPgxHCY54F4pNiSfMqZHZ6Uu2
         h8ep8UTDrISEG9OGnRCwEgxxOz0pu4cuNOFRGvnA3RShh1BqdHALd9/4qu6gOTBEelSZ
         o3xQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476399; x=1798081199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
        b=KWySf34/GAWuT9wbry4g4ivC4rZ5xMDamfkq+fFYdbdAADOy1ZHYdPb/dRJ3UoTacH
         paPXDKmcVqgcpPz4Z5sghM7e02lMMv1Z9OALGn2nMjVBS75sGG7zxdiWRmziiXi0YbUj
         hRm0NAZpSJ4bpQLb2RiS88Kvx5GkIXuOFD4c6e0HTbLkBFLGjU9jpsJ4QbfMeSILjY98
         X/1MshUf1jOsozTQrdZRsJcsxX6qlP+8GIuTKI05HkQ7oOlIbRNM3W42qfsRZT43BRVr
         lBbk3jq1BIUtu50cWAquEdJrTf8vi6GwHSYTqC5UdSxiCQSXiGwRN7h2MluWmPG5G5qm
         BvRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476399; x=1798081199;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVyTcL9dQn3tEUTygaBPr/HTflqcioCxIZUE22rKSPE=;
        b=n2QyR3gKCxd797tYHgc+/0ErAtT62TkTg4SDMc/GyA9QldIPa9saFPAMlLNaukVi3F
         /TTqvZhxwCMBpiZznh802CDGW4HiIhtCbBtXSKt+YYGzEBIdtc+H/YpenOCJ1luMo2uD
         cXrkJleNMVTfEnE4lxM4PlGwlQIpi6lRiJpa1sy2KcJuY6Y9Fy4DXzPEtTc9NLNOT+Xk
         84OA0GgyATdzFBi9N2CR4wtY4k5dzcolo236ieGgWnLVtX7UHzhxQGsgs7OsP/Alk5Sp
         UhSJRjQpi7qBavH1VuCRNNOmUln8A+cgaoVwi8JUQJyKUcN6JxMUEpAiHJMIjwLufq2d
         vQ1Q==
X-Forwarded-Encrypted: i=1; AL+hErGCp6bemTzTGB8BEFAzEgJyfSqFBrl4bwtpeZ9uJnKpSpL28hEKtkD+kA7Rt7rE4cnSf8BkPZTIwyhL9uQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8/5hB8wzIxLpHpE7/STZVKCbEyCzD6SCpUACIMJuHLmTeWD1v
	wSyeMDG+yudqbcdTSZXVnB1G0eyxCQEhj/QUk5WyLzs2Izw5jAg0XWr8HCDHTTzqkfCDeUCqLyB
	nvL+uzjKXWgQbfjv0sISN1CwNWjj4A8q+ZxW2GfZ3
X-Gm-Gg: AZFdTZcRY8IpxFee0psS/ALz12yQjUHJftDH+z4wt0ZDoQR/onGEQDpPj904H7ZYiZ2
	49OTe58/7YWjDQ160c3yyuY6lYmX/YNo51MMGeH7SrGNov5AstLTm49MLmY5GYmoYtJCYy5g6xp
	DZ9szj0ddoMcWa11rlZzPJRWJsdlTEJUhcc41Ga43OZ3GT7dVTI5e/Et2DJ0zq1Gr2sTRdYEczt
	ImOs3RhoPnlyPBUKLiBN+WxlCB+23vNuRoORrmSZrtP0hZZlY9BhZH2FwmDkWqcRyVi68vQlg7e
	ooxrQPyki27y/MKKY9mttg2ZeqAoIfhprRBJLu5ul1kf/Yon6JJehLfValVCSxdsSy5P8A1LziR
	8tYKXi9h50hEE39jmd8Yv3PopdGLu/C7nSCV1bIUdXtD6R4ChJZE0ZaSuEi0=
X-Received: by 2002:a05:622a:4d0e:b0:560:2a9c:6055 with SMTP id
 d75a77b69052e-5604a19fe13mr6527881cf.5.1797476398325; Wed, 16 Dec 2026
 18:59:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-12-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-12-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 18:59:46 -0800
X-Gm-Features: Aa3M54rhR39XDY_jKhMuriQDvvCDTeV2IRz-Pj7VJLYKegXCVpZAdWs6jwXQNUA
Message-ID: <CAP-5=fWCyJ8biyKr9ss3z28mTfZrNMc_AKz4=ECb-M9XQ0-yJA@mail.gmail.com>
Subject: Re: [PATCH v7 11/29] perf dso: Track DSO data status per binary type
 using bitmasks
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
> Currently struct dso_data stores a single int status field across the
> DSO.  When tracking open/error status independently per enum
> dso_binary_type, a single field can conflate failures on one binary type
> (e.g., runtime binary) with another (e.g., debuginfo or symtab).
>
> Replace dso_data->status with u32 status_ok and status_error bitmasks
> indexed by enum dso_binary_type, updated with __ATOMIC_RELAXED atomic
> bit operations in dso_data__set_status() and read locklessly in
> dso__data_status().  Remove the redundant upfront status checks in
> dso__data_read_offset() and dso__data_write_cache_offs(), checking
> per-type status inside data_read_write_offset() and dso__data_get_fd()
> after resolving the binary type instead.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 90 +++++++++++++++++++++++++++++--------------
>  tools/perf/util/dso.h |  3 +-
>  2 files changed, 64 insertions(+), 29 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 47a8182ce26268fa..749eebfb09943d69 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1000,6 +1000,36 @@ enum dso_binary_type dso__find_binary_type(struct =
dso *dso)
>         return ret;
>  }
>
> +static void dso_data__set_status(struct dso *dso, enum dso_binary_type t=
ype,
> +                                enum dso_data_status status)
> +{
> +       u32 bit;
> +
> +       _Static_assert(DSO_BINARY_TYPE__NOT_FOUND < 32,
> +                      "DSO binary types must fit in 32-bit status masks"=
);
> +
> +       if ((unsigned int)type >=3D 32)
> +               return;
> +
> +       bit =3D 1U << type;
> +       if (status =3D=3D DSO_DATA_STATUS_ERROR) {
> +               __atomic_fetch_or(&dso__data(dso)->status_error, bit,
> +                                 __ATOMIC_RELAXED);

Rather than the compiler reserved versions of atomics can we use stdatomic.=
h?

Thanks,
Ian

> +               __atomic_fetch_and(&dso__data(dso)->status_ok, ~bit,
> +                                  __ATOMIC_RELAXED);
> +       } else if (status =3D=3D DSO_DATA_STATUS_OK) {
> +               __atomic_fetch_or(&dso__data(dso)->status_ok, bit,
> +                                 __ATOMIC_RELAXED);
> +               __atomic_fetch_and(&dso__data(dso)->status_error, ~bit,
> +                                  __ATOMIC_RELAXED);
> +       } else {
> +               __atomic_fetch_and(&dso__data(dso)->status_ok, ~bit,
> +                                  __ATOMIC_RELAXED);
> +               __atomic_fetch_and(&dso__data(dso)->status_error, ~bit,
> +                                  __ATOMIC_RELAXED);
> +       }
> +}
> +
>  static void try_to_open_dso(struct dso *dso, struct machine *machine,
>                             enum dso_binary_type type)
>         __must_hold(&dso__data_open_lock)
> @@ -1010,11 +1040,9 @@ static void try_to_open_dso(struct dso *dso, struc=
t machine *machine,
>                 return;
>
>         dso_data->fd =3D open_dso(dso, machine, type);
> -
> -       if (dso_data->fd >=3D 0)
> -               dso_data->status =3D DSO_DATA_STATUS_OK;
> -       else
> -               dso_data->status =3D DSO_DATA_STATUS_ERROR;
> +       dso_data__set_status(dso, type,
> +                            dso_data->fd >=3D 0 ? DSO_DATA_STATUS_OK :
> +                                                DSO_DATA_STATUS_ERROR);
>  }
>
>  bool dso__data_is_open(struct dso *dso, enum dso_binary_type type __mayb=
e_unused)
> @@ -1042,10 +1070,9 @@ bool dso__data_get_fd(struct dso *dso, struct mach=
ine *machine, int *fd)
>         enum dso_binary_type type;
>
>         *fd =3D -1;
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> -               return false;
> -
>         type =3D dso__find_binary_type(dso);
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
> +               return false;
>
>         mutex_lock(&dso__data_open_lock);
>
> @@ -1077,13 +1104,24 @@ bool dso__data_status_seen(struct dso *dso, enum =
dso_data_status_seen by)
>  }
>
>  enum dso_data_status dso__data_status(struct dso *dso,
> -                                     enum dso_binary_type type __maybe_u=
nused)
> +                                     enum dso_binary_type type)
>  {
> -       return dso__data(dso)->status;
> +       u32 bit;
> +
> +       if ((unsigned int)type >=3D 32)
> +               return DSO_DATA_STATUS_UNKNOWN;
> +
> +       bit =3D 1U << type;
> +       if (__atomic_load_n(&dso__data(dso)->status_error, __ATOMIC_RELAX=
ED) & bit)
> +               return DSO_DATA_STATUS_ERROR;
> +       if (__atomic_load_n(&dso__data(dso)->status_ok, __ATOMIC_RELAXED)=
 & bit)
> +               return DSO_DATA_STATUS_OK;
> +       return DSO_DATA_STATUS_UNKNOWN;
>  }
>
>  #ifdef HAVE_LIBBPF_SUPPORT
> -static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
> +static ssize_t bpf_read(struct dso *dso, enum dso_binary_type type,
> +                       u64 offset, char *data)
>  {
>         struct bpf_prog_info_node *node;
>         ssize_t size =3D DSO__DATA_CACHE_SIZE;
> @@ -1093,13 +1131,13 @@ static ssize_t bpf_read(struct dso *dso, u64 offs=
et, char *data)
>
>         node =3D perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_=
prog->id);
>         if (!node || !node->info_linear) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 return -1;
>         }
>
>         /* jited_prog_insns is only valid if bpil_offs_to_addr() converte=
d it */
>         if (!(node->info_linear->arrays & (1UL << PERF_BPIL_JITED_INSNS))=
) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 return -1;
>         }
>
> @@ -1114,14 +1152,14 @@ static ssize_t bpf_read(struct dso *dso, u64 offs=
et, char *data)
>         return size;
>  }
>
> -static int bpf_size(struct dso *dso)
> +static int bpf_size(struct dso *dso, enum dso_binary_type type)
>  {
>         struct bpf_prog_info_node *node;
>         struct dso_bpf_prog *dso_bpf_prog =3D dso__bpf_prog(dso);
>
>         node =3D perf_env__find_bpf_prog_info(dso_bpf_prog->env, dso_bpf_=
prog->id);
>         if (!node || !node->info_linear) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 return -1;
>         }
>
> @@ -1251,7 +1289,7 @@ static ssize_t file_read(struct dso *dso, struct ma=
chine *machine,
>         try_to_open_dso(dso, machine, type);
>
>         if (dso__data(dso)->fd < 0) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 ret =3D dso__data(dso)->fd;
>                 goto out;
>         }
> @@ -1278,7 +1316,7 @@ static struct dso_cache *dso_cache__populate(struct=
 dso *dso,
>         }
>  #ifdef HAVE_LIBBPF_SUPPORT
>         if (type =3D=3D DSO_BINARY_TYPE__BPF_PROG_INFO)
> -               *ret =3D bpf_read(dso, cache_offset, cache->data);
> +               *ret =3D bpf_read(dso, type, cache_offset, cache->data);
>         else
>  #endif
>         if (type =3D=3D DSO_BINARY_TYPE__OOL)
> @@ -1379,7 +1417,7 @@ static int file_size(struct dso *dso, struct machin=
e *machine,
>         try_to_open_dso(dso, machine, type);
>
>         if (dso__data(dso)->fd < 0) {
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 ret =3D dso__data(dso)->fd;
>                 goto out;
>         }
> @@ -1387,7 +1425,7 @@ static int file_size(struct dso *dso, struct machin=
e *machine,
>         if (fstat(dso__data(dso)->fd, &st) < 0) {
>                 ret =3D -errno;
>                 pr_err("dso cache fstat failed: %m\n");
> -               dso__data(dso)->status =3D DSO_DATA_STATUS_ERROR;
> +               dso_data__set_status(dso, type, DSO_DATA_STATUS_ERROR);
>                 goto out;
>         }
>         dso__data(dso)->file_size =3D st.st_size;
> @@ -1403,11 +1441,11 @@ static int __dso__data_file_size(struct dso *dso,=
 struct machine *machine,
>         if (dso__data(dso)->file_size)
>                 return 0;
>
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>                 return -1;
>  #ifdef HAVE_LIBBPF_SUPPORT
>         if (type =3D=3D DSO_BINARY_TYPE__BPF_PROG_INFO)
> -               return bpf_size(dso);
> +               return bpf_size(dso, type);
>  #endif
>         return file_size(dso, machine, type);
>  }
> @@ -1438,6 +1476,9 @@ static ssize_t data_read_write_offset(struct dso *d=
so, struct machine *machine,
>                                       enum dso_binary_type type, u64 offs=
et,
>                                       u8 *data, ssize_t size, bool out)
>  {
> +       if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
> +               return -1;
> +
>         if (__dso__data_file_size(dso, machine, type))
>                 return -1;
>
> @@ -1465,9 +1506,6 @@ static ssize_t data_read_write_offset(struct dso *d=
so, struct machine *machine,
>  ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
>                               u64 offset, u8 *data, ssize_t size)
>  {
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> -               return -1;
> -
>         return data_read_write_offset(dso, machine, dso__find_binary_type=
(dso),
>                                       offset, data, size, true);
>  }
> @@ -1657,9 +1695,6 @@ ssize_t dso__data_write_cache_offs(struct dso *dso,=
 struct machine *machine,
>  {
>         u8 *data =3D (u8 *)data_in; /* cast away const to use same fns fo=
r r/w */
>
> -       if (dso__data(dso)->status =3D=3D DSO_DATA_STATUS_ERROR)
> -               return -1;
> -
>         return data_read_write_offset(dso, machine, dso__find_binary_type=
(dso),
>                                       offset, data, size, false);
>  }
> @@ -1948,7 +1983,6 @@ struct dso *dso__new_id(const char *name, const str=
uct dso_id *id)
>                 init_rwsem(&data->lock);
>                 data->cache =3D RB_ROOT;
>                 data->fd =3D -1;
> -               data->status =3D DSO_DATA_STATUS_UNKNOWN;
>                 INIT_LIST_HEAD(&data->open_entry);
>         }
>         return res;
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index a46e7ae4cc204df4..d0b86793a9fb795e 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -308,8 +308,9 @@ struct dso_data {
>         struct rb_root   cache;
>         struct list_head open_entry;
>         int              fd;
> -       int              status;
>         u32              status_seen;
> +       u32              status_ok;
> +       u32              status_error;
>         u64              file_size;
>  #ifdef HAVE_LIBUNWIND_SUPPORT
>         u64              elf_base_addr;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
