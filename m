Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112529;
	b=3ZAu4C9LHdzlbcIogb/IM1ShLBXnIzzDSNSTq/eW7jHK6eJ0RvtMTdTMy9POsA79deVw
	 ojWolz/wEGJUW8CPnUT9HsGy2RrJms0pncPc5TM4mxIfoGAeeExA5QegRZj/azy6t4phk
	 hOzfedQ01ZPUL39uud4Fv619CVXWbjwWdJYSo8z7L0RhW3vQG9vscNVkrmBTLftaJWz/i
	 qrOLnZ0UDhpIft4ITL4BmOXwG3E++J7blUZRoBx7JHZCYV2iC9u7XDYdGk951lGuhiTx4
	 Q7LZwi58wQJPkZZrDqUXNIyAPBFsT87vDft3g2gmyK1kwlrZIB66d6bKdpLWLMTOw9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ax0OAIDmxtQqfBNfYoOlPzcnROOrFTr9D5V1YlsS5V8=;
	b=yq2FbP8Sxi+Cck1PqYMSObfQR/QWNvqkXKq4hSvdq9Rvbt3vusu0qNnM8MtUEXGGd1NH
	 YwB8/wv7mzqABmjtZWgX1foeOb4T/EfxSYslElH0q+kAD+EyIYOxmCKumzv11mA+qgAoR
	 M8FK7CHEJm3mkkv4o101yvCNfblQUg0686dEfa1fWmJ519BzsgeyS+wgSeKXN70RHDOUV
	 f7aKJofONa6c3EZJIo9FmPE2XBhHt2DZjNaVwcs09AFSmBUogKIGhm6Idd5cXMK1aqv5/
	 U1Vfz4Z8+JQkQjNkqWu/q0oUKRCQDrouHh0a+6Hnj2EKKdpmPFFd7Wi9rLrK8VgIX6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=d5t2boKT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D33606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=d5t2boKT
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7215fde316dso1498344eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798112527; cv=none;
        d=google.com; s=arc-20260327;
        b=YA+NYmAeDlmB3AlMuGRqfMEo5F+ojYWv5Lo//8aR9NzecsEpsC6tkkg5nwDGFHgWUz
         I06RaPisvw0yOBVOSo0CcCkkM4PeXHqTjbm4K5Yo8gM66bwGCRtdeBuNE14cmQVQBpU+
         XM1Q7GZX3Z/Aq0YRCqsjB3GcMNX7tYcBBw8xdCx0SWsYadcr4EWabTOkiDs3BgfSl4uu
         pClNpr5AS0M/L/y2z//SX9vPBD7j6vpwkrSO97ihBMVmW0d+CoTmGZ0MqxReiuzlZlAv
         AlSi50dIznkc5UfkCUkRSgjuTVCjFQHsxloO2HLl47cCP8FIqlc+JaxsyzPI9EEL6xvj
         qHag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ax0OAIDmxtQqfBNfYoOlPzcnROOrFTr9D5V1YlsS5V8=;
        fh=GKNAfIE8sZ+MBv6Cu3a35Bk1gUD12wJaBOa+WhDkDGg=;
        b=EWY7xB7Kqw5DsvNGPO+g8TdEfMj/32YYZgTbgt69mMasHAVCR6nofzNtL20uOw7PEE
         fD1WyEIPn/uW9prSOG5dKzMSy9SlGQyosepsAUx5hKy5/wHHr8lt0aEFRMkjd3yIYvN3
         GjU3CtRyubwFOHgM+ixxHp6lrpYv/KyMxebe5G9ZY0Sf27e4RCYW6P4KmeGnQ/jKPt4Y
         bdQoPETD9QjCIqDYdd6apkXZy2sOCwi3yIdGFRKcLG5ZJkvlkY+tftbmgHoqOBGOU+3V
         e+0Dd10WfhCVbyPn2tDTKzqmnepVFfPPNHzozHdpNso0w7DJy2KXj4R8i4P9fPtRA4Ee
         x48A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798112527; x=1798717327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ax0OAIDmxtQqfBNfYoOlPzcnROOrFTr9D5V1YlsS5V8=;
        b=d5t2boKTEmeYT5kzQVULlA88tegGTwVVoX6RMA/SAlOJSmsTPlMBQ9dwXeKtT2QUrz
         rOdEZw/OAypS+KO+XOdNAE1Hk7WKe7cP6AJEYhvMVVtaAD/JUubsZo1P/S86vnuX20kL
         7RO3rrGIm/3KuCISQlB3ZdMfWJSpWyFP7jGvZBlihFeIT/hiOIY1QFq2JBSFuA4jGdOi
         7KJm1vQpvbOsHqodovttWBvlaAKxj1aVqAICYKyscRDDu3wHRMMReOcjNfOX0x5OSSPh
         XV42uuSrjq83rxQOZgjjZ92y5jF3jXA7fpfpJp5V49UoDpsIViAxcbhE44clllp2t4Zd
         7vgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112527; x=1798717327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ax0OAIDmxtQqfBNfYoOlPzcnROOrFTr9D5V1YlsS5V8=;
        b=GXgV/qoQMyZNkOzL9K8RX6KKyBkdTYvbF2K4J3oBz14htoVcGuRYBDXgK/kqugAhBO
         SXwZwMR+/XGtt4D/EJsx43GrdoHLZyX4TfRSOpwoMnei1UQFDDAoUgf5f9faAjYxjd9l
         53pO8wH7sDlWikrrpEPy3F95rFxUQyxWfplThgYxV4slfiqb6p3ZgMmbC3aERJ/iCPlI
         JT7oLk+QuET6g0B4fmPEVSgcCRcu1vC0HFGL0Ajbi/KvvqKNR/iu42ypa2ciQwsVaxEw
         E0uiDAojTNvO8W9/3NPOXbXQp2BD+IyeNOkJ63irtyXXvwetLbElX+hqofuu6sWdzxlR
         UP6w==
X-Forwarded-Encrypted: i=1; AL+hErFcQucQg1k9DLSr0TCpFWwZDDbTatZdIAKAhFjpjNLLXOZ0DMkAtsT9JW0KTY4W0eEB5LZmh8X7Z5+zdlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb+IOwjKSAS7S4UVS3k6lLIfkPgCFp6TELpd2a/BOtI5XtrUyI
	WKU3zoEpIVbpLJguA0bAYSBeSVthcNUGO6/A/tpZSYpMi53sdWz3k0j0foX8E5wQeakFyjCDLXy
	8BJ8RIZKjmp01j4fBx41WoYxsrVmxijgh489xQXnOQg==
X-Gm-Gg: AZFdTZcYgw8Tsmtx0wV5PWuVic/dnAX7kb4wB+R7j9QB3nNWQCIou5gG3mV7H8BcZrt
	iK9dxFaHdCf7icIE2b+bxPsI8deEAmXBLzNHFJwXB+Tq1hUwcjwIhWN7XYu3j2flQFShfONdelb
	wKfzZo8rPVkJ4GNC9xhp7n1C26v5ntZsxP2nS5w8dLRbC2tyyntlCU59DBmKtNUdfELYhYk//Tz
	c2brb9o312bm4hcU/pIcRRSRdxOyQccsR16YgnNBfkKvWX14RqJ+zXM373hFZO+FiCKkTuf3nPs
	5Tfd8PCqqxFQPj0N5CnSmVKm/xxOcNTyI4TC/jfw/DEE9VES1z+0+3fdde+xUhn/UVnBJmU9Qza
	sPmWLRNUSnvBELMdpyjFaw5PE+whiN/zqTb4vCn5f/HuBCK1tqiwlqK9FwOkG0AQmZmk1kA0YcO
	tYAJDlsg==
X-Received: by 2002:a05:6820:c746:b0:71b:817f:63aa with SMTP id
 006d021491bc7-73ac49a2a2dmr5769812eaf.30.1798112527165; Thu, 24 Dec 2026
 03:42:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207150604.44872-1-yang.yicong@picoheart.com> <20261207150604.44872-4-yang.yicong@picoheart.com>
In-Reply-To: <20261207150604.44872-4-yang.yicong@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 24 Dec 2026 19:41:56 +0800
X-Gm-Features: Aa3M54qFwigSyi37oCQ65V3qR5mJ_RxHQ4O2aLb8fZosrpkWtsHd9z2aAvEqLXU
Message-ID: <CAEEQ3wk8Y=eg+ms257G8Rvqfnej=PoNcVdXt00-_j08k07GZTA@mail.gmail.com>
Subject: Re: [External] [PATCH v8 3/4] riscv: errata: Add init framework for
 picoheart errata
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	linux-riscv@lists.infradead.org, conor@kernel.org, wangruikang@iscas.ac.cn, 
	ganboing@gmail.com, alex@ghiti.fr, cleger@meta.com, geshijian@picoheart.com, 
	niehaitao@picoheart.com, gaohan@iscas.ac.cn, jszhang@kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yicong,

On Mon, Dec 7, 2026 at 11:06=E2=80=AFPM Yicong Yang <yang.yicong@picoheart.=
com> wrote:
>
> Add init framework for handling upcoming picoheart erratas.
>
> Tested-by: Han Gao <gaohan@iscas.ac.cn>
> Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
> ---
>  arch/riscv/Kconfig.errata                    | 10 ++++
>  arch/riscv/errata/Makefile                   |  1 +
>  arch/riscv/errata/picoheart/Makefile         | 15 ++++++
>  arch/riscv/errata/picoheart/errata.c         | 54 ++++++++++++++++++++
>  arch/riscv/include/asm/alternative.h         |  3 ++
>  arch/riscv/include/asm/errata_list_vendors.h |  4 ++
>  arch/riscv/include/asm/vendorid_list.h       |  1 +
>  arch/riscv/kernel/alternative.c              |  5 ++
>  8 files changed, 93 insertions(+)
>  create mode 100644 arch/riscv/errata/picoheart/Makefile
>  create mode 100644 arch/riscv/errata/picoheart/errata.c
>
> diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
> index 4f77b3c6d7fd..3713e88bb446 100644
> --- a/arch/riscv/Kconfig.errata
> +++ b/arch/riscv/Kconfig.errata
> @@ -179,4 +179,14 @@ config ERRATA_THEAD_GHOSTWRITE
>
>           If you don't know what to do here, say "Y".
>
> +config ERRATA_PICOHEART
> +       bool "Picoheart errata"
> +       depends on 64BIT
> +       help
> +         All Picoheart errata Kconfig depend on this Kconfig. Disabling
> +         this Kconfig will disable all Picoheart errata. Please say "Y"
> +         here if your platform uses Picoheart CPU cores.
> +
> +         Otherwise, please say "N" here to avoid unnecessary overhead.
> +
>  endmenu # "CPU errata selection"
> diff --git a/arch/riscv/errata/Makefile b/arch/riscv/errata/Makefile
> index 02a7a3335b1d..a36c5ce1ce7b 100644
> --- a/arch/riscv/errata/Makefile
> +++ b/arch/riscv/errata/Makefile
> @@ -16,3 +16,4 @@ obj-$(CONFIG_ERRATA_ANDES) +=3D andes/
>  obj-$(CONFIG_ERRATA_MIPS) +=3D mips/
>  obj-$(CONFIG_ERRATA_SIFIVE) +=3D sifive/
>  obj-$(CONFIG_ERRATA_THEAD) +=3D thead/
> +obj-$(CONFIG_ERRATA_PICOHEART) +=3D picoheart/
> diff --git a/arch/riscv/errata/picoheart/Makefile b/arch/riscv/errata/pic=
oheart/Makefile
> new file mode 100644
> index 000000000000..1a780c47f7a9
> --- /dev/null
> +++ b/arch/riscv/errata/picoheart/Makefile
> @@ -0,0 +1,15 @@
> +# SPDX-License-Identifier: GPL-2.0
> +
> +ifdef CONFIG_RISCV_ALTERNATIVE_EARLY
> +CFLAGS_errata.o :=3D -mcmodel=3Dmedany
> +
> +ifdef CONFIG_FTRACE
> +CFLAGS_REMOVE_errata.o =3D $(CC_FLAGS_FTRACE)
> +endif
> +ifdef CONFIG_KASAN
> +KASAN_SANITIZE_errata.o :=3D n
> +endif
> +
> +endif
> +
> +obj-y +=3D errata.o
> diff --git a/arch/riscv/errata/picoheart/errata.c b/arch/riscv/errata/pic=
oheart/errata.c
> new file mode 100644
> index 000000000000..29084bb186f3
> --- /dev/null
> +++ b/arch/riscv/errata/picoheart/errata.c
> @@ -0,0 +1,54 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 Picoheart (SG) Pte. Ltd.
> + *
> + * Author: Yicong Yang <yang.yicong@picoheart.com>
> + */
> +
> +#include <linux/cacheflush.h>
> +#include <linux/cleanup.h>
> +#include <linux/kernel.h>
> +#include <linux/memory.h>
> +#include <linux/string.h>
> +#include <asm/alternative.h>
> +#include <asm/errata_list.h>
> +#include <asm/text-patching.h>
> +#include <asm/vendor_extensions.h>
> +#include <asm/vendorid_list.h>
> +
> +static u32 picoheart_errata_probe(unsigned int stage, unsigned long arch=
id,
> +                                 unsigned long impid)
> +{
> +       return 0;
> +}
> +
> +void picoheart_errata_patch_func(struct alt_entry *begin, struct alt_ent=
ry *end,
> +                                unsigned long archid, unsigned long impi=
d,
> +                                unsigned int stage)
> +{
> +       struct alt_entry *alt;
> +       void *oldptr, *altptr;
> +       u32 cpu_req_errata;
> +       u32 tmp;
> +
> +       BUILD_BUG_ON(ERRATA_PICOHEART_NUMBER >=3D RISCV_VENDOR_EXT_ALTERN=
ATIVES_BASE);
> +
> +       if (stage =3D=3D RISCV_ALTERNATIVES_EARLY_BOOT)
> +               return;
> +
> +       cpu_req_errata =3D picoheart_errata_probe(stage, archid, impid);
> +       for (alt =3D begin; alt < end; alt++) {
> +               if (alt->vendor_id !=3D PICOHEART_VENDOR_ID ||
> +                   alt->patch_id >=3D ERRATA_PICOHEART_NUMBER)
> +                       continue;
> +
> +               tmp =3D (1U << alt->patch_id);
> +               if (cpu_req_errata & tmp) {
> +                       oldptr =3D ALT_OLD_PTR(alt);
> +                       altptr =3D ALT_ALT_PTR(alt);
> +
> +                       guard(mutex)(&text_mutex);
> +                       patch_text_nosync(oldptr, altptr, alt->alt_len);
> +               }
> +       }
> +}
> diff --git a/arch/riscv/include/asm/alternative.h b/arch/riscv/include/as=
m/alternative.h
> index 6be7b2b6ade9..b727e74606bf 100644
> --- a/arch/riscv/include/asm/alternative.h
> +++ b/arch/riscv/include/asm/alternative.h
> @@ -55,6 +55,9 @@ void sifive_errata_patch_func(struct alt_entry *begin, =
struct alt_entry *end,
>  void thead_errata_patch_func(struct alt_entry *begin, struct alt_entry *=
end,
>                              unsigned long archid, unsigned long impid,
>                              unsigned int stage);
> +void picoheart_errata_patch_func(struct alt_entry *begin, struct alt_ent=
ry *end,
> +                                unsigned long archid, unsigned long impi=
d,
> +                                unsigned int stage);
>
>  void riscv_cpufeature_patch_func(struct alt_entry *begin, struct alt_ent=
ry *end,
>                                  unsigned int stage);
> diff --git a/arch/riscv/include/asm/errata_list_vendors.h b/arch/riscv/in=
clude/asm/errata_list_vendors.h
> index 02b5ab0d23a8..8160afed8d21 100644
> --- a/arch/riscv/include/asm/errata_list_vendors.h
> +++ b/arch/riscv/include/asm/errata_list_vendors.h
> @@ -28,4 +28,8 @@
>  #define ERRATA_MIPS_NUMBER 2
>  #endif
>
> +#ifdef CONFIG_ERRATA_PICOHEART
> +#define ERRATA_PICOHEART_NUMBER        0
> +#endif
> +
>  #endif /* ASM_ERRATA_LIST_VENDORS_H */
> diff --git a/arch/riscv/include/asm/vendorid_list.h b/arch/riscv/include/=
asm/vendorid_list.h
> index 7f5030ee1fcf..1ea6d00eb61a 100644
> --- a/arch/riscv/include/asm/vendorid_list.h
> +++ b/arch/riscv/include/asm/vendorid_list.h
> @@ -10,5 +10,6 @@
>  #define MIPS_VENDOR_ID         0x127
>  #define SIFIVE_VENDOR_ID       0x489
>  #define THEAD_VENDOR_ID                0x5b7
> +#define PICOHEART_VENDOR_ID     0x77d
>
>  #endif
> diff --git a/arch/riscv/kernel/alternative.c b/arch/riscv/kernel/alternat=
ive.c
> index bbb215349452..d9e0e963237c 100644
> --- a/arch/riscv/kernel/alternative.c
> +++ b/arch/riscv/kernel/alternative.c
> @@ -61,6 +61,11 @@ static void riscv_fill_cpu_mfr_info(struct cpu_manufac=
turer_info_t *cpu_mfr_info
>         case THEAD_VENDOR_ID:
>                 cpu_mfr_info->patch_func =3D thead_errata_patch_func;
>                 break;
> +#endif
> +#ifdef CONFIG_ERRATA_PICOHEART
> +       case PICOHEART_VENDOR_ID:
> +               cpu_mfr_info->patch_func =3D picoheart_errata_patch_func;
> +               break;
>  #endif
>         default:
>                 cpu_mfr_info->patch_func =3D NULL;
> --
> 2.54.0 (Apple Git-157)

Reviewed-by: Yunhui Cui <cuiyunhui@bytedance.com>
