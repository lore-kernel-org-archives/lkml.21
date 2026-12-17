Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478154;
	b=xh/b15wEWwOpnNfjIQRf0dMEkI8bEgDXMwUO7Ey8SNrlyPt5sNtDTCJUSbz7vyRCe4w0
	 Kg+83spErr2xcvdYz65BCzfkZeez2NA5EFrZhPGYs0bsknHdmt3A7+yL8Z1D2ZJapVcJT
	 eehFA+H9WF2nHTfinJsii0lOn+ZD/bRyvX7NX+oJdu9AHzBt2mWtztLqKmlFaP+vdONo6
	 KKFb7cQVtpNYCExJMlRT8zZRkK2unkhREoL4Oat/14pUMWwJVF6wYt2Da9cwxZ3/IRV2I
	 tVBfGohxkEnyWOTZ8E9k2VDKakEnigY6QQpKjvAR7cV2hJLsSJxXBw8T2Jy6Sji2c2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=84+AurlJkVtiSLRtXtTJnydGKkVm+iJGipOy/aR4tfk=;
	b=o1/awusUJeL+TGXdDx5j0EjTMy6UcuRml+NMi8DsCg+qLk3d4Niynwp9JJNOFIGzroVf
	 qbZqIsz9DyZ7YopfMRm9bEZ7XKifrZi4ZfzZVZC36KSEIZG8cl9y+PPx706/0swWQbiNL
	 V9dCYuYw+gvQHvVFuPJoAsGyP6iIzgCUm0ZVOXkGGvYylS87oqbgiIjKbttQGafWCunsQ
	 CnvEiilo00q2GWJizZtu7izg4f0lh63BD+0ypDtFXkynLl2cM6cbAkAgHuQ3c3DKuo9PR
	 I9LIz3Zb2/PwvkGFq4k74v6ws0e5gB71iEajkuFnAlW4gj793QmY3wfw0xBSOZ0QxWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAos0Yzr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B00606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B00606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAos0Yzr
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560369c1dbbso153981cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:29:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478153; cv=none;
        d=google.com; s=arc-20260327;
        b=AhBP38Uig2D91Kf/E3CcuB9mESUr1KUsqOkZp5AukHqyjjwwTJo1SXlXET45PGZdFx
         fDcJIPe3MyZMEsbF4tqfOEfScNzr2OqnLzpjQ7/8r+kyI6NdtzhCUvlOW8hudoQEB1Tu
         tGO9EkZffNNM76+dBwiS2zm/O3YgvfI10vbgoDVE2ofCycfxhunH/wm6REkxqjynYLH9
         mkCgvKkEA2ArylniN+eDCYRWlI+rZlwUTBha29/3yyYQ9zpfZR8c/LZZsmMRaFM6hlO8
         1AtIoRe8EwAqThrfqz2RD3D4tC35moHh5oMom/NLOf9Lby5NSS1VDpA2zbtoZ71zdbgk
         tR1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=84+AurlJkVtiSLRtXtTJnydGKkVm+iJGipOy/aR4tfk=;
        fh=sVzEdW/gd+Czl3mn+p72A9FJpQQ9ZamDKh20IpwCNHU=;
        b=IzepKAlZVGd8F4ndBa46JeR5bC81y7F3F8NPof//ufwxsZ02dQDb4u9+otxUnPmDAy
         HhDJY96Ux793Pki43+ANhrnLY/c2kUO6XZHUJZPsnECmsso/bfYKdvHds97urLc5oJBC
         fIHVeWxWezSKGWr59hpi2IOsaUc7j8lMJDV03f1HEnelQN8WfR/k8SuCzjviIzQ+h3PI
         QuZMogha2uTB2yiwRgpU55a+1vxe+6+WzOcPaUE1taZJEtkYP3lfbdadovcPeD161XtG
         VlyO1YP8yLtvMWnH0R6snB+rl+7JFPPhE84f6pCtUDeO+KwEnfMHvYyKXh89RiPiDpjf
         +1Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478153; x=1798082953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=84+AurlJkVtiSLRtXtTJnydGKkVm+iJGipOy/aR4tfk=;
        b=EAos0Yzr8lvxB7rg+NxuajGEoh/jQa0Up2+YLddx16ok74D/xVJu2xQKLdQZcqb9v9
         +tsgWfqeapcchmdFHgimg82fSpc/m15M0jKFm9T1OHCtyVGuG5JP04pXnx8MOOaXUOCb
         +6xk5GTdwmDPLU8tXYMJv+F+Ze2OXxASVxAVNx6p2U2dHzWRgNFiX+PPv2VWbHfY5kLR
         KDOu0IqXrslJbBeDbZtlTFMWSmTXRwWBXConQ+A/x8N+5MIURqgKzsT133siGY06N/N1
         jGwN647+HHsuk6TnRD1jIWbfrQi6TD8nWjIL/pKhS+Mf+ZWS1IGRsxcLLFBjlDGNiT9h
         4mKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478153; x=1798082953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84+AurlJkVtiSLRtXtTJnydGKkVm+iJGipOy/aR4tfk=;
        b=N/iDZ4NzYNAwevK/385ec4hjVAPPdNKU8cNK5G8isY6hJLDeEmy1isBXjj6nne9mIE
         fpssFqXiQDliDbszYFoXgObYUPcu7k7zkjNCQo/iu9Q2BuwjuY3Tr+7CsBjChh7xoZIt
         9xnnw6XE8h/FXdFACaT1s29yyTS+nJq21RhUHOtGhR3tKvOHf+rTfkTKh1GeMDRuDJWD
         ZuCtroQUXeNpvFDkDSYuEdhp5CJy8wyBY72k1ofLn62SIH+y5sQ2WCir2jOnV07LJeGd
         NnnC3kieCxYvgOGDqjTsmZyZQ97wNQ+HWzQBVGUc63tt3jKnpHGHHzeQIL/lY9HAnVyv
         3fCA==
X-Forwarded-Encrypted: i=1; AL+hErFMRgFyfqb5LKTZl7s4nX4AnBiba6UZLLSulsafbJp6loG2/feNrDM90eic7W8FuxJwpyJg/piQNk5baNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWJ6scW0SR1MHqFN69278Qrnp/SAaB5GXhbtjCJ1Dk+xdXWao/
	QYvtOoK6H2zOCJyA1SA6EuHq69Fu9c3S3xJgz6rFxlbLrWd1XNnKAUijaoe3fxb+inQh81gji+m
	9Ut7xt+RcwRysfyq5OiBIrPp575FR1XihWHM1NU4p
X-Gm-Gg: AZFdTZfoSVMSlVGNodiZn38wLOt9fcV2VEw00deTNGD2gselYYlIWVuJEkLOhrIPLjU
	M/rDG65HLx7D3bFPsQuoiI0QtzgwaiT+2Cmwu6/iWdTIQ+yYi+SOCWaR0K5IIMDKAziTcvIRMNu
	De8hHHirvObji3VIF8aPlK/3iwyHNpjC/0WEEuttTufUyRcZCguoVzX31Z91WneDKflXYcXBiho
	/2GKqsVoBxglMwbLY7qVFnGjwoGyvJLOyR82cJT1TmKPFbXm7MbAasbE4+pMB5jmsWvMWepGDKz
	s2quPYv2v0PjybpzvTW/xSmg/bIWQK95+ISOaXDK1pgApLha7CpLgBXmK+HltB+uUGOgIsufKPN
	m0idV9gwyu00NlTHxlCnysriIO3Rop8/i6FYIQlUCzs+GLo/jgmLp6yCH3amq4TiDGhISKgLnWX
	xgy7E=
X-Received: by 2002:a05:622a:5e0e:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-56049fef42dmr7191531cf.4.1797478152206; Wed, 16 Dec 2026
 19:29:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-15-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-15-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:28:59 -0800
X-Gm-Features: Aa3M54p0Sc5s_t3HHhNNxmiZWu-awQdCrJbdXtGg33xPzYDQ1K3bD7H6snrhBj8
Message-ID: <CAP-5=fXJg6gGQdu5DW5jP-nU-H9M5t+OKnYAk7u90Ms-8AU0Yw@mail.gmail.com>
Subject: Re: [PATCH v7 14/29] perf dso: Pass binary type to dso__data_get_fd()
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
> Add an enum dso_binary_type parameter to dso__data_get_fd() instead of
> assuming dso__find_binary_type(dso), and update existing callers.
>
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/tests/dso-data.c        |  2 +-
>  tools/perf/util/dso.c              | 33 ++++++++++++++----------------
>  tools/perf/util/dso.h              |  3 ++-
>  tools/perf/util/unwind-libunwind.c |  6 +++---
>  4 files changed, 21 insertions(+), 23 deletions(-)
>
> diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
> index edcecc73235e615c..ad0fb5a904c36fa5 100644
> --- a/tools/perf/tests/dso-data.c
> +++ b/tools/perf/tests/dso-data.c
> @@ -108,7 +108,7 @@ static int dso__data_fd(struct dso *dso, struct machi=
ne *machine)
>  {
>         int fd =3D -1;
>
> -       if (dso__data_get_fd(dso, machine, &fd))
> +       if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &f=
d))
>                 dso__data_put_fd(dso);
>
>         return fd;
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 4b2153a02e42177e..beba06b1ed4a3983 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1129,8 +1129,19 @@ bool dso__data_is_open(struct dso *dso, enum dso_b=
inary_type type)
>         return open;
>  }
>
> -static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
> -                              enum dso_binary_type type, int *fd)
> +/**
> + * dso__data_get_fd - Get dso's data file descriptor
> + * @dso: dso object
> + * @machine: machine object
> + * @type: binary type of DSO data file
> + * @fd: pointer to store file descriptor
> + *
> + * External interface to find dso's file for @type, open it and
> + * returns file descriptor.  It should be paired with
> + * dso__data_put_fd() if it returns true.

nit: It may be clearer to say that true is returned on success with
the fd being set to the new file descriptor value. Perhaps the API
would be simpler if the file descriptor were returned, with -1
indicating an error. It makes the 'get' and then 'put' scoping a bit
unusual since the put is conditional on the return value of this
function. Could we just skip inside the put if the fd is -1?

Thanks,
Ian

> + */
> +bool dso__data_get_fd(struct dso *dso, struct machine *machine,
> +                     enum dso_binary_type type, int *fd)
>         __cond_acquires(true, &dso__data_open_lock)
>  {
>         struct dso_data_entry *entry;
> @@ -1159,20 +1170,6 @@ static bool __dso__data_get_fd(struct dso *dso, st=
ruct machine *machine,
>         return false;
>  }
>
> -/**
> - * dso__data_get_fd - Get dso's data file descriptor
> - * @dso: dso object
> - * @machine: machine object
> - *
> - * External interface to find dso's file, open it and
> - * returns file descriptor.  It should be paired with
> - * dso__data_put_fd() if it returns non-negative value.
> - */
> -bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
> -{
> -       return __dso__data_get_fd(dso, machine, dso__find_binary_type(dso=
), fd);
> -}
> -
>  void dso__data_put_fd(struct dso *dso __maybe_unused)
>  {
>         mutex_unlock(&dso__data_open_lock);
> @@ -1866,7 +1863,7 @@ uint16_t dso__e_machine_endian(struct dso *dso, str=
uct machine *machine, uint32_
>                 return EM_NONE;
>         }
>
> -       if (__dso__data_get_fd(dso, machine, dbt, &fd)) {
> +       if (dso__data_get_fd(dso, machine, dbt, &fd)) {
>                 e_machine =3D dso__read_e_machine_endian(dso, fd, e_flags=
, is_big_endian);
>                 dso__data_put_fd(dso);
>         } else if (e_flags) {
> @@ -2378,7 +2375,7 @@ enum dso_type dso__type(struct dso *dso, struct mac=
hine *machine)
>         int fd =3D -1;
>         enum dso_type type =3D DSO__TYPE_UNKNOWN;
>
> -       if (dso__data_get_fd(dso, machine, &fd)) {
> +       if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &f=
d)) {
>                 type =3D dso__type_fd(fd);
>                 dso__data_put_fd(dso);
>         }
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index 9824649796617b65..dce71154b9ef01d9 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -940,7 +940,8 @@ void dso__set_module_info(struct dso *dso, struct kmo=
d_path *m,
>  */
>  bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
>         __must_not_hold(&dso__data_open_lock);
> -bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
> +bool dso__data_get_fd(struct dso *dso, struct machine *machine,
> +                     enum dso_binary_type type, int *fd)
>         __cond_acquires(true, &dso__data_open_lock);
>  void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
>  void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lo=
ck);
> diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-=
libunwind.c
> index 6052383e862b7c9d..35de6b5780f6f8af 100644
> --- a/tools/perf/util/unwind-libunwind.c
> +++ b/tools/perf/util/unwind-libunwind.c
> @@ -245,7 +245,7 @@ static int read_unwind_spec_eh_frame(struct dso *dso,=
 struct unwind_info *ui,
>         int ret, fd;
>
>         if (dso__data(dso)->eh_frame_hdr_offset =3D=3D 0) {
> -               if (!dso__data_get_fd(dso, ui->machine, &fd))
> +               if (!dso__data_get_fd(dso, ui->machine, dso__find_binary_=
type(dso), &fd))
>                         return -EINVAL;
>
>                 /* Check the .eh_frame section for unwinding info */
> @@ -295,7 +295,7 @@ static int read_unwind_spec_debug_frame(struct dso *d=
so,
>          *    has to be pointed by symsrc_filename
>          */
>         if (ofs =3D=3D 0) {
> -               if (dso__data_get_fd(dso, machine, &fd)) {
> +               if (dso__data_get_fd(dso, machine, dso__find_binary_type(=
dso), &fd)) {
>                         ofs =3D elf_section_offset(fd, ".debug_frame");
>                         dso__data_put_fd(dso);
>                 }
> @@ -442,7 +442,7 @@ int __libunwind__find_proc_info(void *as, uint64_t ip=
, void *pi, int need_unwind
>                 const char *symfile;
>                 struct libarch_unwind__dyn_info di =3D {};
>
> -               if (dso__data_get_fd(dso, ui->machine, &fd)) {
> +               if (dso__data_get_fd(dso, ui->machine, dso__find_binary_t=
ype(dso), &fd)) {
>                         if (elf_is_exec(fd, dso__name(dso)))
>                                 base =3D 0;
>                         dso__data_put_fd(dso);
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
