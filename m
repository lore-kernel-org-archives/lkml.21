Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479224;
	b=Qk/txsZCIVZ7j533B4Xu1pUajNdAGu8BLHKHB+TYnJ2FPVn3zLbpSMTkHwX5+RYB8uLK
	 1GgOF3Pg6yZjt9BsFd6x23Bi0TPA1jkiC+ZPIz7o0XfZ16RcUAqxPHUVa23ksHOAtRJm4
	 LJ6S1t9DSoi3v/3/yWNeDHn2/Kx3kZcBKdiDU7tc33hAagIQKAxUZEc1/YypHekHm9Yzm
	 /G/QlTFacpfA9OHJz/0vT7SnkQN8MovQfRaqKejY4gBxVJuHRV4x5Jh+37teAY0Y7R/EA
	 Fdn9Fglh5NTQpaD6tTBw56rPzndYp+y60L0yxN0bxM9IN6W2q2h4DfAnxxA7AZbUXlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yd2LwNuuQsrDJQXtPZkDYIcUCIquOqpEGstSpZByhEE=;
	b=M18haz2NHu5fcMxjGXv+GLh50+6Fq1juL2R38pD80s6DsAJ5jennEB+U6ir7LvbHXPF9
	 ufSPTxuxzJGOpLdHZayAIZwJINR3TMMhuydpCTmcXW9ZU6pScKKmZ8AZgxUHCH/CThr05
	 AFaJbfJarSQJlSbl+gRXPflEbzvqqv0hnz1jWrG1LrPsumXrdvJgQ4yBnLvoCW5g7qpPs
	 eMlnKn9JXXPPGMxx1p9AZz6tXPr73LQeUpQZZxoiHtnPJLETnVGk6FyWgAoIbRTUBkifV
	 XHOHHaSSrXRGOzbk3NStOKdqEwM3OxDbi9UcuT05JvTBy3CCnawVp8Rptpw+9KXmmuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TF7xpHao;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809C9606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TF7xpHao
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55df91cf1e0so201011cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:47:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797479223; cv=none;
        d=google.com; s=arc-20260327;
        b=bP/m25b16N0AyetWrSUxXqW+vNJvWLZBuZYIy0bcRvhxr+WJdu6coxm9cJTvLUIGpr
         c8iAviMhn9hTW2lwqJD0pG4xzHEXWPOq018N4dv/I/PbmDIA34V7TysQud/DGXdqVXnr
         tdGnLSrgYdx/w5+cllumcpCvkfuqw4RPQn7f+jMm193JI3uBoN3sOiciW0nVcnTc1ygy
         0fLuR17NssTPUXFSsYFz+ROvFQ4kiuuoeceY4weTm3DQDwvOjsqtY/hgL0nRjaiJ+XDf
         eI1agG+e+4CGJDS0MVEEmWPuPC/X2bbcPN7bXX5r+YKRQkhk3oYm9lq5BB+Hz4C7BgBL
         NJgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yd2LwNuuQsrDJQXtPZkDYIcUCIquOqpEGstSpZByhEE=;
        fh=Z7o7X69odaD9X4MbGbDl9H+TvUMXmdHuy/zy+GMtpFU=;
        b=gwCpI9jTM8/rqHNX1zAyJrwSPNlHQDpTA2rNN5vmwzXJSxzgBIZUIgv/a7MZbjmcXG
         ISIAYUTuCmc2SVxT0in6NR9/EZNqOuPTYzA2itY1ZkhBI15WscHcI1csU7eR3JMHwIO/
         ZgjMsTRDwKyqgq8hoAo05c5RJKiCNOYfH5VJuthMfwEgQIoS+nMRjyjUtM3v95LUbIw8
         RXp5uz2AckjXxtwb4MeuuOE1g1xVU/Y2bm/mPSx+q4AKeQpEnfIYy4NV/kc8dFalk7Y2
         nBifFN4CUPgFeR+n7d4MOQw4cnPCFEyclboyHaQ7V3+Aj85deRC4Q4Dahx/V0OklVGM4
         aR1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797479223; x=1798084023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yd2LwNuuQsrDJQXtPZkDYIcUCIquOqpEGstSpZByhEE=;
        b=TF7xpHaozsxR6006IqF2asYRPoOz/eIXEL2Me2LJHLlkz1WSD4MR90ToSaUK0YLsLa
         S386B1Yl+BTO93Zwscg6W0xGorzIJMFoRKLDjMMdTeFifxgFweIezGvBQiU8xfrdTGHa
         GNn1ZxEbdizFmFFMTIXfR451zlagrZ/MH09RtzKKVETzbUPh2D/F8uQ4zVpOL3z9UJfk
         t+2SCwvtZafoM5P81zAW3xPpR0GUZAJMM+0lHp5potUbYgvMsT6VoDJA+njCQSC3PkhZ
         SPTDyFC0zEpNyQSAWX7cyWuaFh13bPn1zoiGBksFT7pojlRZIGASX8taZEoMEbXTZqL+
         DErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479223; x=1798084023;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yd2LwNuuQsrDJQXtPZkDYIcUCIquOqpEGstSpZByhEE=;
        b=my4lmNZ0PcNbSGnPfO012wC/+ns7a3i2dYRty+d4pwBkozRXVgnuYNUurTv4yb16aH
         Zs0hxjrNCGd1wnzk1yTJ9nwZNpOq51C9fBHtkcjT4O/T7HKZCVesabn2uPqerlNwEqpN
         S0toVFjeTAD0GhuSd+6tIYZIGcTH0F0AbfTy1tQgzFhgjsItIAgN1awCeh8UH5wqCvtM
         Taxkp3Vy4tTv/NYFj7rFJus4CnBS4doyVUsMgWZnwQ9W8PnAoD3AXhejl3fbgX0lS+GD
         j0Ud+2JU6tLYoxiC5j0MskwZmDX5R/qzaMDneLbE5S0ruk6XY1COmTcPawpq0hb3zE4U
         ujbg==
X-Forwarded-Encrypted: i=1; AL+hErFEbdDL8JMT5v++j9WmEsHnRzYlT5rvXsNNvF3oCJdZoVr12VULyFRd3s1pSB+N0l0MPc7tjr5Q1UNKVTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsvza1X1VRjQ7PyDlAi88NmSdTG2qbRBUwuO10FW2rNvtleLR2
	ES+4gewrH79Ouo/31ATzZj/drqdW5kP69ov/3DUTTCKki3i9uRMzlsHZC8gEPNWlPziR9aDgk9M
	+Z6Cd3hxIcZkx+ryE4le64K+/a4Ysq/vOmvEnlgeZ077iRwjAt5YwemwF
X-Gm-Gg: AZFdTZf/ZFD4qWodyl76I42VX9tMFVXFfeVvAYd69WS39a9GtzgLUq5iTsqPv1tZNBo
	ovFwAebsgXAG15suigVeMyrePowjhYp/tm9KpyHLccUGyihW0QM8oMGJAlTv+z60ftwEuKWgkM8
	eNV+ncfWijw6A+sSaRUzP/+YrWplkyJ1CkvgKPEzB5Gu98O0QbVY+AmfJ0+wbgamIcnXuFjYHPb
	yT9E2+yX0ugFY76Qe0UoxaFx0d1tGQHS9fW9PRHr+dnS23lcUYXFDWYxrzGLRDOdjodiARj+d1t
	RaNboBgPxuhRbtT/eCg1w+slRfoYREjxHK0fgU/q5f5KoyD0rPbnWlCw/B2N0pM6HP9yUdYA5H/
	pIx8/HeJl8Tbyb7DkVPngvQk3sEHE5r61Z85zMr4yx7lab7IkAZsDGg2h1Q==
X-Received: by 2002:ac8:5a4c:0:b0:560:3cdd:d10c with SMTP id
 d75a77b69052e-5604aecf5camr4862481cf.13.1797479222754; Wed, 16 Dec 2026
 19:47:02 -0800 (PST)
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
In-Reply-To: <20261216210357.1287996-21-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:46:50 -0800
X-Gm-Features: Aa3M54prF6YFIx2cjGYB4oQ5KX1nXVsAPVzIFGvbKQXB1z3GDI6Jx610upA15es
Message-ID: <CAP-5=fVFrrdh_Kas2wUmmVimdFqT9Y1fVfPvjYtDwcuaCFUBsA@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> In __libunwind__find_proc_info(), resolve binary_type once via
> dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
> unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
> calling dso__find_binary_type() repeatedly.
>
> In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
> and dso__find_binary_type() have resolved binary_type, so read
> dso__binary_type() directly instead of re-checking
> dso__bintype_searched() via dso__find_binary_type().
>
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/intel-pt.c         |  3 ++-
>  tools/perf/util/unwind-libunwind.c | 27 +++++++++++++++++----------
>  2 files changed, 19 insertions(+), 11 deletions(-)
>
> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index a7da72f79563786f..44ab9eb7e489b960 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct dso *d=
so,
>  {
>         off_t size;
>
> -       size =3D dso__data_size(dso, machine, dso__find_binary_type(dso))=
;
> +       /* intel_pt_cache_add() runs after map__load() and dso__find_bina=
ry_type(). */
> +       size =3D dso__data_size(dso, machine, dso__binary_type(dso));

So we're changing dso__find_binary_type to dso__binary_type, why not
just lazily compute the binary type? What happens when there is >1
binary type?

Thanks,
Ian

>         size /=3D intel_pt_cache_divisor();
>         if (size < 1000)
>                 return 10;
> diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-=
libunwind.c
> index e936414d69053b6d..0ae53efab1d80f45 100644
> --- a/tools/perf/util/unwind-libunwind.c
> +++ b/tools/perf/util/unwind-libunwind.c
> @@ -150,7 +150,8 @@ static u64 elf_base_address(int fd)
>  }
>
>  static int unwind_spec_ehframe(struct dso *dso, struct machine *machine,
> -                              u64 offset, u64 *table_data_offset, u64 *f=
de_count)
> +                              enum dso_binary_type type, u64 offset,
> +                              u64 *table_data_offset, u64 *fde_count)
>  {
>         struct eh_frame_hdr {
>                 unsigned char version;
> @@ -181,7 +182,7 @@ static int unwind_spec_ehframe(struct dso *dso, struc=
t machine *machine,
>         u8 *end =3D (u8 *) &hdr.data;
>         ssize_t r;
>
> -       r =3D dso__data_read_offset(dso, machine, dso__find_binary_type(d=
so),
> +       r =3D dso__data_read_offset(dso, machine, type,
>                                   offset, (u8 *) &hdr, sizeof(hdr));
>         if (r !=3D sizeof(hdr))
>                 return -EINVAL;
> @@ -236,6 +237,7 @@ static int elf_section_address_and_offset(int fd, con=
st char *name, u64 *address
>  }
>
>  static int read_unwind_spec_eh_frame(struct dso *dso, struct unwind_info=
 *ui,
> +                                    enum dso_binary_type type,
>                                      u64 *table_data, u64 *segbase,
>                                      u64 *fde_count)
>  {
> @@ -246,7 +248,7 @@ static int read_unwind_spec_eh_frame(struct dso *dso,=
 struct unwind_info *ui,
>         int ret, fd;
>
>         if (dso__data(dso)->eh_frame_hdr_offset =3D=3D 0) {
> -               if (!dso__data_get_fd(dso, ui->machine, dso__find_binary_=
type(dso), &fd))
> +               if (!dso__data_get_fd(dso, ui->machine, type, &fd))
>                         return -EINVAL;
>
>                 /* Check the .eh_frame section for unwinding info */
> @@ -264,8 +266,9 @@ static int read_unwind_spec_eh_frame(struct dso *dso,=
 struct unwind_info *ui,
>         args.base_addr -=3D dso__data(dso)->elf_base_addr;
>         /* Address of .eh_frame_hdr */
>         *segbase =3D args.base_addr + dso__data(dso)->eh_frame_hdr_addr;
> -       ret =3D unwind_spec_ehframe(dso, ui->machine, dso__data(dso)->eh_=
frame_hdr_offset,
> -                                  table_data, fde_count);
> +       ret =3D unwind_spec_ehframe(dso, ui->machine, type,
> +                                 dso__data(dso)->eh_frame_hdr_offset,
> +                                 table_data, fde_count);
>         if (ret)
>                 return ret;
>         /* binary_search_table offset plus .eh_frame_hdr address */
> @@ -284,7 +287,8 @@ static u64 elf_section_offset(int fd, const char *nam=
e)
>  }
>
>  static int read_unwind_spec_debug_frame(struct dso *dso,
> -                                       struct machine *machine, u64 *off=
set)
> +                                       struct machine *machine,
> +                                       enum dso_binary_type type, u64 *o=
ffset)
>  {
>         int fd;
>         u64 ofs =3D dso__data(dso)->debug_frame_offset;
> @@ -296,7 +300,7 @@ static int read_unwind_spec_debug_frame(struct dso *d=
so,
>          *    has to be pointed by symsrc_filename
>          */
>         if (ofs =3D=3D 0) {
> -               if (dso__data_get_fd(dso, machine, dso__find_binary_type(=
dso), &fd)) {
> +               if (dso__data_get_fd(dso, machine, type, &fd)) {
>                         ofs =3D elf_section_offset(fd, ".debug_frame");
>                         dso__data_put_fd(dso);
>                 }
> @@ -402,6 +406,7 @@ int __libunwind__find_proc_info(void *as, uint64_t ip=
, void *pi, int need_unwind
>         struct unwind_info *ui =3D arg;
>         struct map *map;
>         struct dso *dso;
> +       enum dso_binary_type type;
>         u64 table_data, segbase, fde_count;
>         int ret =3D -EINVAL;
>
> @@ -417,8 +422,10 @@ int __libunwind__find_proc_info(void *as, uint64_t i=
p, void *pi, int need_unwind
>
>         pr_debug3("unwind: find_proc_info dso %s\n", dso__name(dso));
>
> +       type =3D dso__find_binary_type(dso);
> +
>         /* Check the .eh_frame section for unwinding info */
> -       if (!read_unwind_spec_eh_frame(dso, ui, &table_data, &segbase, &f=
de_count)) {
> +       if (!read_unwind_spec_eh_frame(dso, ui, type, &table_data, &segba=
se, &fde_count)) {
>                 struct table_entry {
>                         u32 start_ip_offset;
>                         u32 fde_offset;
> @@ -436,14 +443,14 @@ int __libunwind__find_proc_info(void *as, uint64_t =
ip, void *pi, int need_unwind
>         }
>
>         /* Check the .debug_frame section for unwinding info */
> -       if (ret < 0 && !read_unwind_spec_debug_frame(dso, ui->machine, &s=
egbase)) {
> +       if (ret < 0 && !read_unwind_spec_debug_frame(dso, ui->machine, ty=
pe, &segbase)) {
>                 int fd;
>                 u64 start =3D map__start(map);
>                 u64 base =3D start;
>                 const char *symfile;
>                 struct libarch_unwind__dyn_info di =3D {};
>
> -               if (dso__data_get_fd(dso, ui->machine, dso__find_binary_t=
ype(dso), &fd)) {
> +               if (dso__data_get_fd(dso, ui->machine, type, &fd)) {
>                         if (elf_is_exec(fd, dso__name(dso)))
>                                 base =3D 0;
>                         dso__data_put_fd(dso);
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
