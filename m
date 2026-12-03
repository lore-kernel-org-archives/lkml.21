Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269886;
	b=NeKVGOoNhN+3NOGheW26sCbyI8yiLZ298rqHaFwLtzM+wJO1PnZxvuE8twoqPztSigtq
	 6NwUoYcnn6loCp9tgic1cCqeEbycVWGl8W0+qH+mC0Y23/ETYyzYtkDOb8uGdaPmicM5h
	 1qfqWhArthoZ782YIMeL9AkcJ9XKn2F9Kjvj2KrHEy0TYcxiZtdGupiYjlGczJKmABMB0
	 8prAP+plYXNTlpOKLTmVbV9RbltJ1RbJDk314CA9ezBCy4WLuEvanVGsmUAC+5lcjwC28
	 xIuFvshk/FxzSXD5u5ojznOl0Q/ISeALt7UGaHokJFJvGn3hWi3pJMYYOZZGK40fKnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MYKIU2yIIHGZwJSjFxJsM+DvdcQEmoUDAneCiDWxPM8=;
	b=4LbgVKMjomuxxZIOJWOuU2uMS/fIZCJPonOq6pEOYy71GZ9keMR5Z/Bro1Ow++bQtK6K
	 uEw+gHzG23MEm6YO7YP4Gf1HDuWxk6EEeBCE5UHed1NLv26bjGWRBJF8S3cikgkKqOAxb
	 Ox03MOHHaphMu4prt6XWb46XGyCyO9k4NLHW+Y7bh6anQRbTAR7ceVX9Lcy6X3vyyRZ38
	 12eK2Yi5JLQqMhx1YdEScGH2purvjcFrsrWm0EqCPnPW9VBjeN3OlMeE9/axuhruDRI0l
	 d5lt1w750ChVmuvxZpur5s0W5f2lLoQHRhgiDOtyLnnaEAzw3kwP05Zn9P75ajYCNPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkgGWe3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D66606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D66606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkgGWe3s
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b0d330acfso382554eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269884; cv=none;
        d=google.com; s=arc-20260327;
        b=gWLUOrR1eo6fszuP8mRqAUJQkAz7WTK0swtI8m/O8J92HrW/6mfwCaG4GfBE5/T77q
         +e8ZL8HyUNRX0z3atHmfl3tAB+sls2WYWCXnw2wcdxEX/3EVOgKPbzY8tY7S/ajSRMH7
         /jmbrqd0vQHMa6hJ5/LM/Z/KMJFJz61763FSqooP72ocVMUu6DzrQlNQuQMHDfsIdDnL
         b6yxzrgYUDn9MwzX2uh34k897La1liJZwAeer1HiZwfDWykmiHIlUKjIHMEt2ldkcTqQ
         knNa3Qkhz1PHLdlxmMXH2XTFLrhbvl5n63L7wJFTeOhGNxGOj/AK2iPzIdubla/oepcr
         KtsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MYKIU2yIIHGZwJSjFxJsM+DvdcQEmoUDAneCiDWxPM8=;
        fh=38zwnGYWISS/0s8P0d0hXeyuWjzkX+bWopJYcEwLjog=;
        b=WW9N1UpJxxZPU/G9HUGUFMwSIU30TV0ym/fRjSoT1XeP1H0ONsgWu2sC+7gRNHDqtq
         NHXEpKoY87fNwE3eyHL+9RTD6AAiYxWlhCcN3zxplHGFmcxag0xWitaQtCvIj/YTSlYn
         DsclBqMC0dmTAyybSuQo7wrBcugYfV7qLMMAE9IC0jt9JaOnLypF2NuvWyIgkjOoX8Gu
         2bHri4ornQJ0XYOySTpRhJuwuzHcsYNSrd2I8kA+MzAUXMbFEPnAVCmnVd6XZMiMMRy+
         GUgRP9A7Urum4kRmeEq7TVSwOzdtJuuygjYdB2RybXkJyNS0YyKVcZ6sZIdsa931D0jI
         5IrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796269884; x=1796874684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYKIU2yIIHGZwJSjFxJsM+DvdcQEmoUDAneCiDWxPM8=;
        b=KkgGWe3sNPtOWHsVcXtkBJMYW4Ro87iLQvZo3mrv7PTuOfrgJuCdJ+dqZQUexEl8Xj
         ykqY69a+/Q5rc+Hs9pa2Kc1CIsF9heoSSRdmkrQeLN6u+BssnibiExRqfcF+M2mD2uZv
         Yjoiw1OYOW4HRBz6TlIxvCSvq2iByiItflS6hz7crmexsYIdpHXDjLikvhAty3UOqBt/
         NU1DZ40AiQl/tDolU7Zn7UknjkWYyHhvaNJu2qbOMEAw2dyYqxpk5OTXxCyUag4EkWEX
         EawpmGoNRYxKybMmv0CBBjfxIGla1il3Gu7LQc9hgI+2zQvKQkWJw1mRQ9YzIxEbPhge
         1gZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269884; x=1796874684;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYKIU2yIIHGZwJSjFxJsM+DvdcQEmoUDAneCiDWxPM8=;
        b=pB1pvXVVQ8xBILPxl6KkoUNGM7hkflxYBewl9C3ngtfD5mZ1sLXuxda85KCN42vK1q
         nlXXwA00w7U0DWYBrRuT1xtQDujbHGqiaNSRpoMBbLOwwwfXJ6h7HJ1HeabTmemiiBHB
         supZTNbbvMTsKi3kAcNQU2BSo1Ry0xxHdKCoOpv/GIyXRY3shsaWjn0Kl5H5sWeLGxIb
         eeHVBAMh9yJQXZTOb4Z2iN6JxdRG+C+TjAUIQfmE6pP6GJuZ1WURfyjP8q8BzlTO/N9u
         6LBE6o/lorrEdq9lmYXiapvc/bd++6tvAw+Jn9M4w2hTr7Qv3u1YXJMAvFOVfs2Unpd9
         QrgQ==
X-Forwarded-Encrypted: i=1; AL+hErG40ffH6e822WuRNM5i1l8c2vSY9Sqh8Ce46dxbv3cAsXU4tYCLDfpdaRa/TZHTv3MssRuwL4b3+upyVD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CYfwwdxF6MJwYWrAYi0T4PvKi6TQi/v6tf+hMxFdtR0F1m6v1
	XMXgHR7mDMir0pDaF6C5i+nZBSO7QZl6jbiU70kj6pdCceQjIsuKWt1AchopeRZDiKTF4RNsKxU
	HVJR9Qdsq7zq9dTDownk6Pyr8wspRNHi6hW/PK/m9Qw==
X-Gm-Gg: AZFdTZewQ5C7OpigvVOMlB3XKsD5gNS7v3FXdGc4C3nDr8NPLqK6eiKH6h/CBLi7rky
	Qr+Cotdj7CElEqrbiDurQWoUdFJ17iAjgxf2s8gannizFp6ZEqxwwWeA+NutWPMM1F6d7aXe/Lb
	4FQb0r56IiTmebYPMqsjOcDUMbPr5rqIMayKKPqkV/bPuszcsTzuYXDHOZ+e+7wi6CvJzKycvqE
	tJU2V89RwWyAl5VEzPrn5Yia55XpMz8UJ46XSVSbbNhbdbZ5E1p59NJf+fbaPTpf03PFaE+/phB
	G2iEXRdmQhatBHqj6bCtqWbYcCTzxvbsqj5jD0Ol7bUo4dWNIbIaLimseCBG8H7Ofq/FCPOGDls
	MPU4eIoTxAChAniHZihrrW3xpjSEEVnls+1NiD5FD4QM=
X-Received: by 2002:a05:6820:c614:20b0:712:b60d:2ed1 with SMTP id
 006d021491bc7-71bdf5149efmr427209eaf.10.1796269884239; Wed, 02 Dec 2026
 19:51:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-acpi-rqsc-v1-0-381ce645751e@kernel.org> <20261117-acpi-rqsc-v1-2-381ce645751e@kernel.org>
In-Reply-To: <20261117-acpi-rqsc-v1-2-381ce645751e@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 11:51:12 +0800
X-Gm-Features: Aa3M54rdrIu6q_gH4iCneHh1S6V_eHuVuXimqYjoGlLaM-CoSTTjregplqTpGmo
Message-ID: <CAEEQ3w=C=kY4k+m5GTGDYFw6u6H5cLM7t_-E4R9aYhbytD2SJg@mail.gmail.com>
Subject: Re: [External] [PATCH 2/3] ACPI: RISC-V: Enumerate CBQRI controllers
 from the RQSC table
To: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
Cc: Sunil V L <sunilvl@oss.qualcomm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Atish Patra <atish.patra@linux.dev>, Anup Patel <anup.patel@oss.qualcomm.com>, 
	Chen Pei <cp0613@linux.alibaba.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>, 
	Zeng Heng <zengheng@picoheart.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, 
	Tony Luck <tony.luck@intel.com>, Adrien Ricciardi <aricciardi@baylibre.com>, 
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
	Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
	Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
	=?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
	Samuel Holland <samuel.holland@sifive.com>, guo.wenjia23@zte.com.cn, 
	liu.qingtao2@zte.com.cn, Dave Martin <Dave.Martin@arm.com>, 
	Babu Moger <babu.moger@amd.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Peter Newman <peternewman@google.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	Jonathan Cameron <jic23@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, linux-acpi@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Drew,

On Wed, Nov 18, 2026 at 6:11=E2=80=AFAM Drew Fustini (Tenstorrent)
<fustini@kernel.org> wrote:
>
> Walk the RQSC table at ACPI init and create a platform device for each
> CBQRI controller, so one platform driver can serve device tree and ACPI
> systems. Nothing selects ACPI_RQSC until the CBQRI driver can bind to
> these devices.
>
> Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> ---
>  drivers/acpi/riscv/Kconfig  |   3 +
>  drivers/acpi/riscv/Makefile |   1 +
>  drivers/acpi/riscv/init.c   |   2 +
>  drivers/acpi/riscv/init.h   |   1 +
>  drivers/acpi/riscv/rqsc.c   | 210 ++++++++++++++++++++++++++++++++++++++=
++++++
>  5 files changed, 217 insertions(+)
>
> diff --git a/drivers/acpi/riscv/Kconfig b/drivers/acpi/riscv/Kconfig
> index 046296a18d00..2f2304bf0681 100644
> --- a/drivers/acpi/riscv/Kconfig
> +++ b/drivers/acpi/riscv/Kconfig
> @@ -5,3 +5,6 @@
>
>  config ACPI_RIMT
>         bool
> +
> +config ACPI_RQSC
> +       bool
> diff --git a/drivers/acpi/riscv/Makefile b/drivers/acpi/riscv/Makefile
> index 1284a076fa88..b4bcfa4826d8 100644
> --- a/drivers/acpi/riscv/Makefile
> +++ b/drivers/acpi/riscv/Makefile
> @@ -3,3 +3,4 @@ obj-y                                   +=3D rhct.o init.=
o irq.o
>  obj-$(CONFIG_ACPI_PROCESSOR_IDLE)      +=3D cpuidle.o
>  obj-$(CONFIG_ACPI_CPPC_LIB)            +=3D cppc.o
>  obj-$(CONFIG_ACPI_RIMT)                        +=3D rimt.o
> +obj-$(CONFIG_ACPI_RQSC)                        +=3D rqsc.o
> diff --git a/drivers/acpi/riscv/init.c b/drivers/acpi/riscv/init.c
> index 7c00f7995e86..9fdd5f1bcc5f 100644
> --- a/drivers/acpi/riscv/init.c
> +++ b/drivers/acpi/riscv/init.c
> @@ -12,4 +12,6 @@ void __init acpi_arch_init(void)
>         riscv_acpi_init_gsi_mapping();
>         if (IS_ENABLED(CONFIG_ACPI_RIMT))
>                 riscv_acpi_rimt_init();
> +       if (IS_ENABLED(CONFIG_ACPI_RQSC))
> +               riscv_acpi_rqsc_init();
>  }
> diff --git a/drivers/acpi/riscv/init.h b/drivers/acpi/riscv/init.h
> index 1680aa2aaf23..176459e356b7 100644
> --- a/drivers/acpi/riscv/init.h
> +++ b/drivers/acpi/riscv/init.h
> @@ -3,3 +3,4 @@
>
>  void __init riscv_acpi_init_gsi_mapping(void);
>  void __init riscv_acpi_rimt_init(void);
> +void __init riscv_acpi_rqsc_init(void);
> diff --git a/drivers/acpi/riscv/rqsc.c b/drivers/acpi/riscv/rqsc.c
> new file mode 100644
> index 000000000000..262fd5755d29
> --- /dev/null
> +++ b/drivers/acpi/riscv/rqsc.c
> @@ -0,0 +1,210 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Create a platform device for each CBQRI controller described by the A=
CPI
> + * RISC-V Quality of Service Controllers (RQSC) table.
> + */
> +
> +#define pr_fmt(fmt) "ACPI: RQSC: " fmt
> +
> +#include <linux/acpi.h>
> +#include <linux/bug.h>
> +#include <linux/cleanup.h>
> +#include <linux/err.h>
> +#include <linux/ioport.h>
> +#include <linux/mm.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/wordpart.h>
> +
> +#include "init.h"
> +#include "rqsc.h"
> +
> +static struct platform_device * __init
> +rqsc_add_device(unsigned int idx, const struct acpi_rqsc_controller *ctr=
l,
> +               const struct acpi_rqsc_resource *res)
> +{
> +       bool is_cc =3D ctrl->type =3D=3D ACPI_RQSC_CONTROLLER_TYPE_CAPACI=
TY;
> +       struct platform_device *pdev __free(platform_device_put) =3D
> +               platform_device_alloc(is_cc ? "cbqri-capacity" : "cbqri-b=
andwidth",
> +                                     idx);
> +       phys_addr_t addr =3D ctrl->address.address;
> +       /* The GAS carries no length, so claim up to the end of the page.=
 */
> +       struct resource mem =3D DEFINE_RES_MEM(addr, PAGE_SIZE - offset_i=
n_page(addr));

In the QEMU test shown in the cover letter, the controller base
addresses are page-aligned and lie in separate pages, so the resources
do not overlap. However, if two non-overlapping 48-byte register blocks
are located at 0x4820000 and 0x4820040, their resources would both extend
to 0x4820fff, causing one controller's probe to fail with -EBUSY when
requesting the MMIO region.

Since RQSC provides the base address but does not define the MMIO size,
could we first request and map the fixed 8-byte cc_capabilities register
to read NCBLKS, then release the temporary mapping and reservation,
update the platform resource, and request/map the calculated register
span?

For a capacity controller, cc_block_mask starts at offset 0x20 and its
size is roundup(NCBLKS, 64) / 8 bytes. With cc_cunits following it, the
span can be calculated as:

span =3D 0x20 + roundup(NCBLKS, 64) / 8 + 8;

This would make the MMIO resource follow the CBQRI register layout
without depending on the kernel page boundary.

Thanks,
Yunhui

> +       /* rcid, mcid, cache id and a sentinel */
> +       struct property_entry props[4] =3D {};
> +       unsigned int n =3D 0;
> +       int ret;
> +
> +       if (!pdev)
> +               return ERR_PTR(-ENOMEM);
> +
> +       ret =3D platform_device_add_resources(pdev, &mem, 1);
> +       if (ret)
> +               return ERR_PTR(ret);
> +
> +       props[n++] =3D PROPERTY_ENTRY_U32("riscv,cbqri-rcid", ctrl->rcid_=
count);
> +       props[n++] =3D PROPERTY_ENTRY_U32("riscv,cbqri-mcid", ctrl->mcid_=
count);
> +       if (is_cc)
> +               props[n++] =3D PROPERTY_ENTRY_U32("riscv,cbqri-cache-id",
> +                                               lower_32_bits(res->id1));
> +       else
> +               set_dev_node(&pdev->dev, pxm_to_node(lower_32_bits(res->i=
d1)));
> +
> +       ret =3D device_create_managed_software_node(&pdev->dev, props, NU=
LL);
> +       if (ret)
> +               return ERR_PTR(ret);
> +
> +       ret =3D platform_device_add(pdev);
> +       if (ret)
> +               return ERR_PTR(ret);
> +
> +       return_ptr(pdev);
> +}
> +
> +/*
> + * Check the one resource the controller is described with. A capacity
> + * controller names a processor cache by PPTT Cache ID, a bandwidth
> + * controller a memory range by SRAT proximity domain. Both IDs are
> + * the low 32 bits of Resource ID 1, the upper half is reserved.
> + */
> +static bool __init rqsc_resource_ok(const struct acpi_rqsc_controller *c=
trl,
> +                                   const struct acpi_rqsc_resource *res,
> +                                   phys_addr_t addr)
> +{
> +       u8 want_type, want_id_type;
> +
> +       if (ctrl->type =3D=3D ACPI_RQSC_CONTROLLER_TYPE_CAPACITY) {
> +               want_type =3D ACPI_RQSC_RESOURCE_TYPE_CACHE;
> +               want_id_type =3D ACPI_RQSC_RESOURCE_ID_TYPE_PROCESSOR_CAC=
HE;
> +       } else {
> +               want_type =3D ACPI_RQSC_RESOURCE_TYPE_MEMORY;
> +               want_id_type =3D ACPI_RQSC_RESOURCE_ID_TYPE_MEMORY_RANGE;
> +       }
> +
> +       if (res->type !=3D want_type || res->id_type !=3D want_id_type) {
> +               pr_warn("controller at %pa: resource type %u id type %u d=
oes not match controller type %u, skipping\n",
> +                       &addr, res->type, res->id_type, ctrl->type);
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
> +static void __init rqsc_parse(const struct acpi_table_rqsc *rqsc)
> +{
> +       const void *end =3D (const void *)rqsc + rqsc->header.length;
> +       const struct acpi_rqsc_controller *ctrl =3D (const void *)(rqsc +=
 1);
> +       unsigned int idx =3D 0, added =3D 0;
> +
> +       while ((const void *)ctrl < end) {
> +               const struct acpi_rqsc_resource *res =3D (const void *)(c=
trl + 1);
> +               struct platform_device *pdev;
> +               phys_addr_t addr;
> +
> +               /*
> +                * The controller structure must fit and stay inside the
> +                * table. Anything else is corruption and the remaining
> +                * entries cannot be trusted.
> +                */
> +               if ((const void *)ctrl + sizeof(*ctrl) > end ||
> +                   ctrl->length < sizeof(*ctrl) ||
> +                   (const void *)ctrl + ctrl->length > end) {
> +                       pr_err("entry %u is malformed, stopping\n", idx);
> +                       break;
> +               }
> +
> +               addr =3D ctrl->address.address;
> +
> +               if (ctrl->type !=3D ACPI_RQSC_CONTROLLER_TYPE_CAPACITY &&
> +                   ctrl->type !=3D ACPI_RQSC_CONTROLLER_TYPE_BANDWIDTH) =
{
> +                       pr_warn("controller at %pa: unknown type %u, skip=
ping\n",
> +                               &addr, ctrl->type);
> +                       goto next;
> +               }
> +
> +               if (ctrl->address.space_id !=3D ACPI_ADR_SPACE_SYSTEM_MEM=
ORY || !addr) {
> +                       pr_warn("entry %u: no usable register interface a=
ddress, skipping\n",
> +                               idx);
> +                       goto next;
> +               }
> +
> +               if (!ctrl->rcid_count && !ctrl->mcid_count) {
> +                       pr_warn("controller at %pa: no RCIDs and no MCIDs=
, skipping\n",
> +                               &addr);
> +                       goto next;
> +               }
> +
> +               if (!ctrl->num_resources ||
> +                   ctrl->length < sizeof(*ctrl) + sizeof(*res) ||
> +                   res->length < sizeof(*res)) {
> +                       pr_warn("controller at %pa: no usable resource, s=
kipping\n",
> +                               &addr);
> +                       goto next;
> +               }
> +
> +               if (ctrl->num_resources > 1)
> +                       pr_warn("controller at %pa: %u resources, using t=
he first\n",
> +                               &addr, ctrl->num_resources);
> +
> +               if (!rqsc_resource_ok(ctrl, res, addr))
> +                       goto next;
> +
> +               pdev =3D rqsc_add_device(idx, ctrl, res);
> +               if (IS_ERR(pdev)) {
> +                       pr_warn("controller at %pa: failed to add device:=
 %pe\n",
> +                               &addr, pdev);
> +                       goto next;
> +               }
> +
> +               added++;
> +next:
> +               ctrl =3D (const void *)ctrl + ctrl->length;
> +               idx++;
> +       }
> +
> +       if (idx !=3D rqsc->num_controllers)
> +               pr_warn("table announces %u controllers, found %u\n",
> +                       rqsc->num_controllers, idx);
> +
> +       if (added)
> +               pr_info("%u CBQRI controllers\n", added);
> +       else
> +               pr_warn("no usable CBQRI controller\n");
> +}
> +
> +void __init riscv_acpi_rqsc_init(void)
> +{
> +       struct acpi_table_header *table __free(acpi_put_table) =3D NULL;
> +       acpi_status status;
> +
> +       BUILD_BUG_ON(sizeof(struct acpi_rqsc_resource) !=3D 20);
> +       BUILD_BUG_ON(sizeof(struct acpi_rqsc_controller) !=3D 24);
> +       BUILD_BUG_ON(sizeof(struct acpi_table_rqsc) !=3D 40);
> +
> +       status =3D acpi_get_table(ACPI_SIG_RQSC, 0, &table);
> +       if (status =3D=3D AE_NOT_FOUND)
> +               return;
> +
> +       if (ACPI_FAILURE(status)) {
> +               pr_err("failed to get table: %s\n",
> +                      acpi_format_exception(status));
> +               return;
> +       }
> +
> +       /*
> +        * A later revision could extend the fixed header, which would
> +        * shift the first controller structure. Stop rather than guess.
> +        */
> +       if (table->revision !=3D ACPI_RQSC_REVISION) {
> +               pr_err("table revision %u, expected %u\n",
> +                      table->revision, ACPI_RQSC_REVISION);
> +               return;
> +       }
> +
> +       if (table->length < sizeof(struct acpi_table_rqsc)) {
> +               pr_err("table truncated: length %u\n", table->length);
> +               return;
> +       }
> +
> +       rqsc_parse((const struct acpi_table_rqsc *)table);
> +}
>
> --
> 2.43.0
>
