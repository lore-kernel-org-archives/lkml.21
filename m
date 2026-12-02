Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228776;
	b=V4gz3jwXSqS1Yzfb+0DBdHWEn3Uj3piwKrp9G974t/eRKLkqDqA5dd+MzlqVZ1OW0nt4
	 6hUdg6qK/G8q7X/zgpeY6vUVjWNeWV2hC+N9D9YpW24GSaAma0CnrJCQny1dueUIki7u4
	 tuOVkGr2RlZ4Uk5alkpRSawhn0XsYCQKMxUS4iTnw0veVRKqJl+X/ApiVnIIE2czblroA
	 SUUZxQIXKcJyC9JSu2Kuk/1tm2xpFu/lKKJh+8FHfb0LHJ+U7H3EjadDlVqmRDcrED/hm
	 jvo4m0shzUUBO11sgb9OExxVGqCfwp06iXayD5WNnKLMva2W/P8qh3/RF52s94qi0RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
	b=dck5QVip5VQpuQMCDyTzRpFl+UmvwFOVrIjulf0sqxDHhpKliUK8EiH3K/I9p8tLnOaW
	 L8Kz4PKItD2Ww3nEvLBrnF6S83WWyPG/hjpOSOtaQzonuCWtSfyi4mX4bgSUswjDm0E4L
	 GG9Qv/R28BDFfH6nmc8XziZgZJgwk3UKv4guSQ79KvYXW+n12Xmimxy23yVn3hmiVFZ4x
	 7u7b6gQVcI3M7ieXl16XM3JT/jWjzdKI9YEo/MjHGpjoIyYt7DUvfxH229m/u2hYbPp6Q
	 U6bZgUQbxWTEikeLX5GSITq4vdJJEBTA9FMV3zWp+PxXO41rfvjpngBKgLp4/8d/c7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fG9mnO6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B523606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B523606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fG9mnO6V
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c7445cf85so269821cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228775; cv=none;
        d=google.com; s=arc-20260327;
        b=gQkIWsaqTVKygsr5zBNfIb76g3XWgllpdoJR6iD+iM5EvB0g/8wfYX+8sPrfj3S5q4
         o6Lf6VJze+/+JIbEIete3cdIJMoA1O8tE03zjHKqpKMpArmBbfZasrwPDqrKAfSsjd8z
         hv/sYtanYhdnCXFVyAy4eZXrL2lESSf3LkQ8pfXry5f7EGQ9xKseE63Qj68/5asiSgSu
         V4nj7t8FrMON40d90Z7KA4j7hYu/saHTfWEjmbIJb5c/gqqwRarEz5HCloapK79CZpVH
         v23p0LJ5gwwuFmYS9vO7jqAmQiFA5lukbh1s0b14QeZcyB+Yn/r7L4nHzyJ2wgdwC6gh
         O+lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        fh=nKvgpIRATYMMtoE5ww6bYKVsFPE0cxmT1XrFJ6EGIVk=;
        b=QH2WfDTZNKP22j4PN7g1PcK4x7NU5EFJ7tI+NuSuqYbV3yk9QcQLRamzaYEHZ6YHVk
         oCLHIVAWF8udEy0iT0CLD7ABPhsAdclpDtpucrEsEiiqbzzJpMDKyO71fp7kEzDI5AVD
         X3Y4Zfmjp+IYoXIjEw2cW5+KXP/SA9o1hfn7BXEqEw/70HkUcxyJXLlpi+EnWsrf1ZYy
         ONx04fDKyWm6/i7/+SfEK7a6VBpWk1uo9Dgf+cvixcMr3q7+CGYjbxDdQ+SieqjVfcsT
         239q1Avm45/m1ZOqS0LWLC1+Nyv3NkXxvIHahcJp9/sZ7A0vwC7gjax6q4EWAMZJORO1
         Qlhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228775; x=1796833575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        b=fG9mnO6V9F3EYBOv17gZbTLff473DUlRvAeg2dFz2kwRvI0EqeR29R7rJq971KIWKW
         UUA62cmyCU8pvVG7LP6nvfgq6WbL20G9rQYw8LRnM7AQhc7CIjNatVbZbn5ADIEIj1GT
         +wHz0y6Hnj8nkNCCj7+pEB960fCJx47koNngfrRHIwFbiqIT6xiarZk3D197oKCRYEDF
         MSBSXmqbhSqbmerwDapIAjip14/m7WmjwApj28oXcfbZ6VGJAK+0V3wNU8M84T3lw1Ci
         6SZZL+Wlirlkxr+yk8FlIAJk0yURzC3SMq677bi2qKfz433rm94KIifiUC0cjPNICsAc
         Yr/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228775; x=1796833575;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        b=ITI4XyHS3PloRh9Dtji7gdbB2F/1au/Zwgpprsp7pwcaVlYMdz6oC2Cbgdgkw086id
         atFGav1IYpPYdn9CQ7eWQ8aVMyLTIWaUiC7iOCH/iLGoVGnnt82Fw2m8QTRp7smPPI15
         z28/NgRgE2IIqZapWuJKjxC+10zrEoZo2U3pf9LXsAgrQj/ahJRWk2mgNXeTxcHCFuEp
         FbHrQrA+Z2vXI8G3t80QgpFqywQy2mkgvVyHFPkQwa+xGRnA6xSqSTS3Z++JZzSYsAD0
         i9b4ROoTOfGa5HBJX6uaERYcs3B5QPxUHjGcAXQWobJTp9tfX6ReBUhEsQpRqYVhglqD
         s2tA==
X-Forwarded-Encrypted: i=1; AL+hErFaLLJCGBjrHRW7dOesaRbkQxbBl2G2dparhGztgZ5yjT0Qi/IPOPzSki+q44+hCNntPzDwH5fLyHHvK+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z81tTfh8SfUOO/KULD4QKA+15YbdKm2NfSDSjuNr4DO51MxSSuf
	oRF37GbUuPvw2n3DRrq5OK5omX2wIxgVQ+zIQnPlKFVotkdHtE1L2WK1t7Mhwuzokh39nglAynV
	z3kazFR0I4GYGiKx9dzKA824/naXJhpnBL8sHOcCL
X-Gm-Gg: AZFdTZfZ+C72wdOSdTrhizT1fYYGJMN3/w+InM79vSuzvK/450GRKjLQYoSLwXwWzhD
	1wBAFQU9lwGaJmOIb1vhhKDsDB3TWGb650jMVkpdnT8h0NtY4VexxlecX+t+JbzHorqD70OlMKj
	l9EvpCp92tbdFRNyiwhlgK3CvdoPW2ZcUGDhtXcMu5cOG0HOwT5i4GpN28jUMA56JqPt3Z6R51c
	1jhnc1BwvqoZM8Rvv1g4F6s5kNy+3yZfewaV7idan5l8ROZ9A9Rv/+d4uxblitNsvm/N05R7eB/
	75DZQa/+qVL7+Q35012XwEhRAK8lRThLrm9x78rfN9byakGjwUNXav4QoIe3jI9avvxPxP249RU
	h15BlcNa19dhjcyIQtDAFI5Whk+MmnP7jVxmpM3NwKcodtB6wECHVoBTE8iHSKveXioE=
X-Received: by 2002:a05:622a:2590:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55e1aed86abmr17083051cf.8.1796228773692; Wed, 02 Dec 2026
 08:26:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261013194005.96615-1-zide.chen@intel.com>
In-Reply-To: <20261013194005.96615-1-zide.chen@intel.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 2 Dec 2026 08:26:01 -0800
X-Gm-Features: Aa3M54pRUJOKKad4w267HcdmYigZyJeS8uNeHh0f6hLgmIZXlIUonu_OhkStaOw
Message-ID: <CAP-5=fX3vSBuB9K=hDcHUKQkVuJhzD=COY1sW_BaRAiQifASbQ@mail.gmail.com>
Subject: Re: [PATCH] perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
To: Zide Chen <zide.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Andi Kleen <ak@linux.intel.com>, 
	Eranian Stephane <eranian@google.com>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, stable@vger.kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Oct 13, 2026 at 12:50=E2=80=AFPM Zide Chen <zide.chen@intel.com> wr=
ote:
>
> Add support for the CMS (Common Mesh Stop) uncore PMON unit, shared by
> GNR, SRF, GRR, and CWF. One CMS box exists per CHA box, at a fixed MSR
> address: 0x3400 + 0x10 * unit_no + <reg offset>.
>
> CMS is not enumerated in the discovery table, so it is added as an
> extra MSR uncore type instead of going through the normal gnr_uncores[]
> array. Since the CMS unit numbering matches the CHA unit numbering,
> build the CMS box rb-tree by mirroring the discovered CHA (die, id)
> pairs, ensuring CMS boxes only appear where a corresponding CHA exists.
>
> Make generic_uncore_msr_ops global so the CMS type can reuse it.
> Opportunistically add the intel_ prefix to match the naming convention.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Zide Chen <zide.chen@intel.com>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>  arch/x86/events/intel/uncore_discovery.c |  4 +-
>  arch/x86/events/intel/uncore_discovery.h |  1 +
>  arch/x86/events/intel/uncore_snbep.c     | 81 +++++++++++++++++++++++-
>  3 files changed, 82 insertions(+), 4 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/i=
ntel/uncore_discovery.c
> index 0a22edf4d509..170f299385a0 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -532,7 +532,7 @@ static void intel_generic_uncore_msr_disable_event(st=
ruct intel_uncore_box *box,
>         wrmsrq(hwc->config_base, 0);
>  }
>
> -static struct intel_uncore_ops generic_uncore_msr_ops =3D {
> +struct intel_uncore_ops intel_generic_uncore_msr_ops =3D {
>         .init_box               =3D intel_generic_uncore_msr_init_box,
>         .disable_box            =3D intel_generic_uncore_msr_disable_box,
>         .enable_box             =3D intel_generic_uncore_msr_enable_box,
> @@ -743,7 +743,7 @@ static bool uncore_update_uncore_type(enum uncore_acc=
ess_type type_id,
>
>         switch (type_id) {
>         case UNCORE_ACCESS_MSR:
> -               uncore->ops =3D &generic_uncore_msr_ops;
> +               uncore->ops =3D &intel_generic_uncore_msr_ops;
>                 break;
>         case UNCORE_ACCESS_PCI:
>                 uncore->ops =3D &generic_uncore_pci_ops;
> diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/i=
ntel/uncore_discovery.h
> index 142e1b56cfc2..cececf6ecdc5 100644
> --- a/arch/x86/events/intel/uncore_discovery.h
> +++ b/arch/x86/events/intel/uncore_discovery.h
> @@ -151,6 +151,7 @@ void intel_uncore_generic_uncore_mmio_init(void);
>  int intel_generic_uncore_msr_init_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_disable_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_enable_box(struct intel_uncore_box *box);
> +extern struct intel_uncore_ops intel_generic_uncore_msr_ops;
>
>  int intel_generic_uncore_mmio_init_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_mmio_disable_box(struct intel_uncore_box *box)=
;
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel=
/uncore_snbep.c
> index a97cd029db36..3abbc1bbf577 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -6492,6 +6492,32 @@ int gnr_uncore_units_ignore[] =3D {
>         UNCORE_IGNORE_END
>  };
>
> +/*
> + * One CMS box exists per CHA box, at a fixed MSR address:
> + * 0x3400 + 0x10 * unit_no + <reg offset>.
> + */
> +#define GNR_CMS_MSR_PMON_BOX_CTL       0x3400
> +#define GNR_CMS_MSR_PMON_CTL0          0x02
> +#define GNR_CMS_MSR_PMON_CTR0          0x08
> +#define GNR_CMS_MSR_OFFSET             0x10
> +/* Type ID for CMS */
> +#define UNCORE_GNR_CMS                 50
> +
> +static struct intel_uncore_type gnr_uncore_cms =3D {
> +       /* Keep the PMU name aligned with the published CHACMS event list=
. */
> +       .name                   =3D "chacms",
> +       .type_id                =3D UNCORE_GNR_CMS,
> +       .event_mask             =3D SNBEP_PMON_RAW_EVENT_MASK,
> +       .num_counters           =3D 4,
> +       .perf_ctr_bits          =3D 48,
> +       .event_ctl              =3D GNR_CMS_MSR_PMON_CTL0,
> +       .perf_ctr               =3D GNR_CMS_MSR_PMON_CTR0,
> +       .ops                    =3D &intel_generic_uncore_msr_ops,
> +       .format_group           =3D &snbep_uncore_format_group,
> +       .attr_update            =3D uncore_alias_groups,
> +       .cleanup_extra_boxes    =3D spr_extra_boxes_cleanup,
> +};
> +
>  static struct intel_uncore_type gnr_uncore_ubox =3D {
>         .name                   =3D "ubox",
>         .attr_update            =3D uncore_alias_groups,
> @@ -6595,15 +6621,66 @@ static struct freerunning_counters gnr_iio_freeru=
nning[] =3D {
>         [SPR_IIO_MSR_BW_OUT]    =3D { 0x2e0e, 0x10, 0x80, 8, 48 },
>  };
>
> +/*
> + * Neither the free-running IIO counters nor CMS are covered by the
> + * discovery table, so both are added as "extra" MSR uncore types, in
> + * addition to the ones enumerated in gnr_uncores[].
> + */
> +#define UNCORE_GNR_MSR_EXTRA_UNCORES   2
> +
> +static struct intel_uncore_type *gnr_msr_uncores[UNCORE_GNR_MSR_EXTRA_UN=
CORES] =3D {
> +       &spr_uncore_iio_free_running,
> +       &gnr_uncore_cms,
> +};
> +
> +/* Build the CMS boxes rb-tree by mirroring CHA's discovered boxes. */
> +static void gnr_uncore_cms_init_boxes(struct intel_uncore_type **uncores=
)
> +{
> +       struct intel_uncore_discovery_unit *cha_unit, *cms_unit;
> +       struct intel_uncore_type *cha;
> +       struct rb_root *root;
> +       struct rb_node *node;
> +       u16 num_units =3D 0;
> +
> +       cha =3D uncore_find_type_by_id(uncores, UNCORE_SPR_CHA);
> +       if (!cha || !cha->boxes)
> +               return;
> +
> +       root =3D kzalloc_obj(*root);
> +       if (!root)
> +               return;
> +       *root =3D RB_ROOT;
> +
> +       for (node =3D rb_first(cha->boxes); node; node =3D rb_next(node))=
 {
> +               cha_unit =3D rb_entry(node, struct intel_uncore_discovery=
_unit, node);
> +
> +               cms_unit =3D kzalloc_obj(*cms_unit);
> +               if (!cms_unit)
> +                       break;
> +
> +               cms_unit->id   =3D cha_unit->id;
> +               cms_unit->die  =3D cha_unit->die;
> +               cms_unit->addr =3D GNR_CMS_MSR_PMON_BOX_CTL +
> +                                cha_unit->id * GNR_CMS_MSR_OFFSET;
> +
> +               uncore_find_add_unit(cms_unit, root, &num_units);
> +       }
> +
> +       gnr_uncore_cms.boxes =3D root;
> +       gnr_uncore_cms.num_boxes =3D num_units;
> +}
> +
>  void gnr_uncore_cpu_init(void)
>  {
>         uncore_msr_uncores =3D uncore_get_uncores(UNCORE_ACCESS_MSR,
> -                                               UNCORE_SPR_MSR_EXTRA_UNCO=
RES,
> -                                               spr_msr_uncores,
> +                                               UNCORE_GNR_MSR_EXTRA_UNCO=
RES,
> +                                               gnr_msr_uncores,
>                                                 UNCORE_GNR_NUM_UNCORE_TYP=
ES,
>                                                 gnr_uncores);
>         spr_uncore_iio_free_running.num_boxes =3D uncore_type_max_boxes(u=
ncore_msr_uncores, UNCORE_SPR_IIO);
>         spr_uncore_iio_free_running.freerunning =3D gnr_iio_freerunning;
> +
> +       gnr_uncore_cms_init_boxes(uncore_msr_uncores);
>  }
>
>  int gnr_uncore_pci_init(void)
> --
> 2.55.0
>
