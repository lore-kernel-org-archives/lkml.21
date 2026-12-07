Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651597;
	b=aOnQAXBl7hSEKFiPaWlkmphlOE/H7bztYWNBHTjT9nRPAwsU3YKk/rLgoamw863k9EAF
	 f9NyR74E6ZatD6abmrBY3assyfaydG/b35jKQdiXRBJgXa66DxyCt9dZ9Tbfn1LLgQHus
	 afQQm61Qo30VnaSeQMW57Eq4j2fnUgvPshw8HOdXYzgyYRsnqck53n3mcuDoMHUvCupkr
	 GgyhaJIGp1/fuAp6DjUKjDkoX7jZ/nw0HQ3nSi+UuAWlHsGHssyxbyWwDZK2JbESzPn7K
	 uT4fdqWI0hTSpLC7k8UE7DqQHt8Om2NQPWlsV8ViiLx0uhOrBmO2Kvj7B8bha5HNENQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N0xZSRbH2fJ/2agM08vQCF8H9z1otVTTdll1ekEasVQ=;
	b=eB3OWeHbJ0ZyFl1/petrdxwuFa/K9VpDNpIxb6tpXZDUZCtpbUxcVN5wO7sA01vvLscI
	 WHppcLmi+mkmq8hleQaZrKe1UcvAuUmlnPxe8tOxxRhSzlbBLPGfAivxBRI3EzYyiqHEO
	 t7F+6G6BR3M7wufthxktID+SFVBYD4hVKfwHCixuRrB08QOCxz3ERrj8rkHFCNk1ED/wi
	 FRNn2fetJiRb9LMvqZc8Xif9sNd2XUmgq5YF2lmeMQ1A/e0aIZ0ude/lDcA9AkSRAecoL
	 Yit45eW073wzkiJURVDhfbsu5v8geC+PBgwK/LPhB79ucgooF/PpfrZbuXw9AzquQ7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dyENX3MN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB017606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB017606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dyENX3MN
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70bf1671c21so1713373eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:53:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796651596; cv=none;
        d=google.com; s=arc-20260327;
        b=fH1QtU7xO7K4hYFHv726bo1pitB++Vr20LreLQISdWqVHmUmN0hfAUSs/aoUTsMeZz
         QGHl3l8i1GIIXlolFW0mmX/iU4F+RXpFSyy1K674qwx619y4XvXWglPddSOIcncEWxbh
         rt0wPYPZEYRz1u/Nky+srY6IT1X0pesU7J5oX/UfB1bHGOF32ljy59/OFwzjKn2p4mxd
         d5yAunfWG5s/s08XPA7rAmymllly0WQWIS0In6kEW33rRlFuEdRoQT5zWmkYxkksqgM7
         W+ru0TlzleWa+Pjt8U8+53x5IAqTB5XhjxTl/IR7KgFGp779dkMQXgRSH03Ss/GmSXfv
         MhqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N0xZSRbH2fJ/2agM08vQCF8H9z1otVTTdll1ekEasVQ=;
        fh=A/zRxYfoZzUE5RxmvKW2hoHDzRoIOhqS/PUS4dB4z5A=;
        b=G3HWeiaRSmm9qP36tCpbIL/vDkNX3G12pHciKCI7/U65RdOihySmO50nMEINPrYNtt
         6HVyAoAZONYAhPT8rmCkZDnnez7XAdgznq1VE/k54nJB3Qh9aCsI1smk4Iju4QitkJOE
         pui8Ybq9B1bS8g/hK2uEyH7DoXkfrVyBNd/iI2FKq9H0Qt/gwUUek+0L8CbB6RStpJv0
         DUwl7c1DtY+o2gPRn92AZt5QHPgNqOJj4E3EV9hkaSKD6dAN0ALIi10UHtGhPwjpH2Bw
         9+lgiCeqQ2Vxp5rC9peFODjeS1xTjk/yEq7GkExNFVSHfQ2QeNjoB4e/21DsaL5N/Ep7
         DMHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796651596; x=1797256396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0xZSRbH2fJ/2agM08vQCF8H9z1otVTTdll1ekEasVQ=;
        b=dyENX3MN6iRI8RvSfbp95sjCr4u9Ub7nbWDEwYcCSikS3TPxrS8XDgR50YsxIu+ItG
         Vf/Tfr7mEsvOj4dP51qB5e3jquspy0urSfr7JvamHQT1v3YRrkEkdvNLDwtdY5tDm6uu
         akIAbKn3wZ0gNjrOztvnxD1VCUVi7Iux0rlmLaSdBBN+SQ2spGxNaPHDf03U7Ul0MbGB
         OjC/4IYgHOwlayJJIeCc1zp9DCDgLc5dLCAGJ2MqnPVcAO7Ljrx2A4d2p7oQ2qqowupV
         zY66Uu4NutYuRvNzlbBjpHxxgDETpx3DuLr0YNr4pS54tPwuC8GPUPzg6Lep04puPGjO
         Jitg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651596; x=1797256396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0xZSRbH2fJ/2agM08vQCF8H9z1otVTTdll1ekEasVQ=;
        b=I8dfXWKhy0amIdtTnfuicL4MZwl/HqjcyohjxWFR91ZMDXYyxmuJtcwIEMLVSZCQSq
         hELk9b24pw/IVQ5d0F/IlxqezMLCA+dj+nId5f6nAGFrfMjaWxjGwMoAUYMXAPUlzZ4p
         afwS3KEJXLXkrAYOKQq16qg+afzACAjEE3kYCjmb4n4Rc4t8wBrzYysw9ZN5x9w7P/HA
         9QMIuUJS1BCeLGoOU3CUdriVynSX+m46PERbJtHQ1o++HZaxo9XRqFITWNUonW2HTBg+
         ouAdhyhSbd44wk+ZVXrrIvTKETZ7MIBy3juzGz9G2tED8nAp5AOp2scTDbBGJjGVfMGZ
         FR4A==
X-Forwarded-Encrypted: i=1; AL+hErEBnGfLB7JnUJHieZvKu+ljc7ad8fjlh7ijZFUn03UY0vKDHbc2vK9pNIGel+sb9ydqv6lFO2H6N+frFvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7u477fXY/XGrsMn/DlcqR8tbgwCZJQBNNOqXVOezOEknDKNN3
	B443oXTNpEGviFg0O8Z3OCFcY/3+nT5bUf4bLe9J7aZ+dQdN2iDTJLJfHWd2DM8lMo5vXlMJT6b
	1va29ex/dtCCVYTj4BKn7m3ysCUXk4jcNnqRj0k6YsA==
X-Gm-Gg: AZFdTZdtDQY23zYELpKaNj2/tAMIN0/niMZWVCggne1yMuPAb+VMKXjMDQAKBFGSRZl
	HUmt1PzYGJrAr3oc/xOzf8mWW1Tc/m5btWAHlApnT7SwNiBOmvOJVO7qq8tadz019u2+WmvprAK
	KNsJIooJA/fDBeLl0VH1ljfoeFHg4QmQxBWZ1z9ixtM0scSV6SsZHLLruWzJYY/ijMK47mSnyB9
	k9j0x6oXCb0rVr21Qcp1Vi/eOXQFwl7Ic0nlQ9zoMl41SsDVPxlfXuFNDDtOJdMnSI6YnDmqeVn
	d5saAm/FdAGDG9aiEkK7lJUVxiq1MKRiuKtwX2XhN5ZLdIOKPyeemet79OTxH3da3TPYb4g1Ve7
	B6Ph/qmkpEvfblnbralmptxuX
X-Received: by 2002:a05:6820:c7c3:b0:71a:fbb7:da20 with SMTP id
 006d021491bc7-71bf20b5812mr6143345eaf.58.1796651595392; Mon, 07 Dec 2026
 05:53:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-dfustini-atl-sc-cbqri-dt-v13-0-eaa688b1624c@kernel.org> <20261203-dfustini-atl-sc-cbqri-dt-v13-1-eaa688b1624c@kernel.org>
In-Reply-To: <20261203-dfustini-atl-sc-cbqri-dt-v13-1-eaa688b1624c@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 7 Dec 2026 21:53:03 +0800
X-Gm-Features: Aa3M54qhJUo010BNgBPRH2an1iRoja-fWRl6vyc324N6WGZbRyp2-VLCUBY9lII
Message-ID: <CAEEQ3wmOP9VbEscZO3VK1GdGJsxfUQoWRbtjpjsxQrTz9wPq1A@mail.gmail.com>
Subject: Re: [External] [PATCH v13 1/5] riscv_cbqri: Add capacity controller core
To: Drew Fustini <fustini@kernel.org>
Cc: Adrien Ricciardi <aricciardi@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Albert Ou <aou@eecs.berkeley.edu>, Atish Patra <atish.patra@linux.dev>, 
	Babu Moger <babu.moger@amd.com>, Ben Horgan <ben.horgan@arm.com>, Borislav Petkov <bp@alien8.de>, 
	Chen Pei <cp0613@linux.alibaba.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Conor Dooley <conor+dt@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, guo.wenjia23@zte.com.cn, 
	James Morse <james.morse@arm.com>, =?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn, 
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Peter Newman <peternewman@google.com>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>, 
	Reinette Chatre <reinette.chatre@intel.com>, Rob Herring <robh@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Sunil V L <sunilvl@oss.qualcomm.com>, 
	Tony Luck <tony.luck@intel.com>, Weiwei Li <liwei1518@gmail.com>, 
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, Zeng Heng <zengheng@picoheart.com>, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, x86@kernel.org, 
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Drew,

On Thu, Dec 3, 2026 at 5:58=E2=80=AFPM Drew Fustini <fustini@kernel.org> wr=
ote:
>
> Add the core for RISC-V CBQRI capacity controllers: the register
> layout, the capability probe, and the allocation operations that
> program a capacity block mask for an RCID and read it back.
>
> A discovery layer maps the register block and describes the controller
> in a cbqri_controller_info descriptor. riscv_cbqri_register_cc() probes
> the controller from that descriptor and adds it to the controller list,
> which stays private to the core. The core owns the controller state
> after registration, so nothing in it depends on how the controller was
> discovered. The caller keeps the register mapping alive.
>
> Tested-by: Zeng Heng <zengheng@picoheart.com>
> Reviewed-by: Zeng Heng <zengheng@picoheart.com>
> Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Drew Fustini <fustini@kernel.org>
> ---
>  MAINTAINERS                      |   3 +
>  drivers/resctrl/Kconfig          |   9 +
>  drivers/resctrl/Makefile         |   3 +
>  drivers/resctrl/cbqri_devices.c  | 538 +++++++++++++++++++++++++++++++++=
++++++
>  drivers/resctrl/cbqri_internal.h | 115 +++++++++
>  include/linux/riscv_cbqri.h      |  55 ++++
>  6 files changed, 723 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..6b3060bdfa89 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24139,6 +24139,9 @@ L:      linux-riscv@lists.infradead.org
>  S:     Supported
>  F:     arch/riscv/include/asm/qos.h
>  F:     arch/riscv/kernel/qos.c
> +F:     drivers/resctrl/cbqri_devices.c
> +F:     drivers/resctrl/cbqri_internal.h
> +F:     include/linux/riscv_cbqri.h
>
>  RISC-V RPMI AND MPXY DRIVERS
>  M:     Rahul Pathak <rahul@summations.net>
> diff --git a/drivers/resctrl/Kconfig b/drivers/resctrl/Kconfig
> index f5ff9b1f6c48..c0c252e6f5e7 100644
> --- a/drivers/resctrl/Kconfig
> +++ b/drivers/resctrl/Kconfig
> @@ -31,3 +31,12 @@ config ARM64_MPAM_RESCTRL_FS
>         default y if ARM64_MPAM_DRIVER && RESCTRL_FS
>         select RESCTRL_RMID_DEPENDS_ON_CLOSID
>         select RESCTRL_ASSIGN_FIXED
> +
> +menuconfig RISCV_CBQRI
> +       bool "RISC-V CBQRI support"
> +       depends on RISCV && RISCV_ISA_SSQOSID
> +       help
> +         Capacity and Bandwidth QoS Register Interface (CBQRI) support f=
or
> +         RISC-V cache QoS resources. CBQRI exposes cache capacity
> +         allocation through the resctrl filesystem at /sys/fs/resctrl wh=
en
> +         RESCTRL_FS is also enabled.
> diff --git a/drivers/resctrl/Makefile b/drivers/resctrl/Makefile
> index 097c036724e9..e86a873208ad 100644
> --- a/drivers/resctrl/Makefile
> +++ b/drivers/resctrl/Makefile
> @@ -3,3 +3,6 @@ mpam-y                                          +=3D mpam=
_devices.o mpam_fb.o
>  mpam-$(CONFIG_ARM64_MPAM_RESCTRL_FS)           +=3D mpam_resctrl.o
>
>  ccflags-$(CONFIG_ARM64_MPAM_DRIVER_DEBUG)      +=3D -DDEBUG
> +
> +obj-$(CONFIG_RISCV_CBQRI)                      +=3D cbqri.o
> +cbqri-y                                                +=3D cbqri_device=
s.o
> diff --git a/drivers/resctrl/cbqri_devices.c b/drivers/resctrl/cbqri_devi=
ces.c
> new file mode 100644
> index 000000000000..d6c2e08a5546
> --- /dev/null
> +++ b/drivers/resctrl/cbqri_devices.c
> @@ -0,0 +1,538 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#define pr_fmt(fmt) "%s:%s: " fmt, KBUILD_MODNAME, __func__
> +
> +#include <linux/bitfield.h>
> +#include <linux/cleanup.h>
> +#include <linux/err.h>
> +#include <linux/io-64-nonatomic-lo-hi.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +#include <linux/list.h>
> +#include <linux/mutex.h>
> +#include <linux/printk.h>
> +#include <linux/riscv_cbqri.h>
> +#include <linux/slab.h>
> +#include <linux/types.h>
> +
> +#include <asm/csr.h>
> +
> +#include "cbqri_internal.h"
> +
> +static LIST_HEAD(cbqri_controllers);
> +
> +/*
> + * Serializes cbqri_controllers mutations against a concurrent insert un=
der
> + * asynchronous driver probing, and against the boot-time copy that
> + * cbqri_get_controllers() hands to cbqri_resctrl.c. That code keeps its
> + * own array of the controllers it picked, so its cpuhp paths never walk
> + * this list.
> + */
> +static DEFINE_MUTEX(cbqri_controllers_lock);
> +
> +/**
> + * cbqri_get_controllers() - return the registered controllers
> + * @nr: receives the number of controllers
> + *
> + * Controllers are never unregistered, so the pointers stay valid after =
the
> + * lock drops.
> + *
> + * Return: a kcalloc'd array that the caller frees, or NULL on allocatio=
n
> + * failure.
> + */
> +struct cbqri_controller **cbqri_get_controllers(int *nr)
> +{
> +       struct cbqri_controller **arr, *ctrl;
> +       unsigned int n =3D 0;
> +
> +       guard(mutex)(&cbqri_controllers_lock);
> +
> +       list_for_each_entry(ctrl, &cbqri_controllers, list)
> +               n++;
> +
> +       arr =3D kcalloc(n, sizeof(*arr), GFP_KERNEL);
> +       if (!arr)
> +               return NULL;
> +
> +       n =3D 0;
> +       list_for_each_entry(ctrl, &cbqri_controllers, list)
> +               arr[n++] =3D ctrl;
> +
> +       *nr =3D n;
> +       return arr;
> +}
> +
> +/*
> + * CBQRI registers are 64-bit, but the spec only guarantees single-copy
> + * atomicity for naturally aligned 4-byte accesses. Read the two halves =
and
> + * reconstruct, so the driver does not rely on native 64-bit MMIO.
> + *
> + * The halves are not sampled atomically, but a tear is harmless. The fi=
elds
> + * that change while an operation runs, BUSY (bit 39) and STATUS (bits
> + * 38:32), are in the high half and read by the single high readl(). The=
 low
> + * half (OP/AT/RCID) is software-written and constant for the operation.
> + */
> +static u64 cbqri_readq(void __iomem *addr)
> +{
> +       return lo_hi_readq(addr);
> +}
> +
> +/* Set capacity block mask (cc_block_mask) */
> +static void cbqri_set_cbm(struct cbqri_controller *ctrl, u64 cbm)
> +{
> +       /*
> +        * cbqri_probe_cc() rejects ncblks > 32, so the mask fits the low=
 word.
> +        * The cc_block_mask bits above NCBLKS are read-only zero, so the=
 upper
> +        * word needs no write.
> +        */
> +       writel(lower_32_bits(cbm), ctrl->base + CBQRI_CC_BLOCK_MASK_OFF);
> +}
> +
> +/*
> + * Clear cc_cunits so a CONFIG_LIMIT on a CUNITS-capable controller impo=
ses no
> + * capacity-unit limit. resctrl models only the block mask. On controlle=
rs
> + * with cc_capabilities.CUNITS =3D=3D 0 the register is read-only zero, =
so there is
> + * nothing to do.
> + */
> +static void cbqri_clear_cunits(struct cbqri_controller *ctrl)
> +{
> +       if (ctrl->cc.cunits)
> +               lo_hi_writeq(0, ctrl->base + CBQRI_CC_CUNITS_OFF);
> +}
> +
> +static int cbqri_wait_busy_flag(struct cbqri_controller *ctrl, int reg_o=
ffset,
> +                               u64 *regp)
> +{
> +       u64 reg;
> +       int ret;
> +
> +       ret =3D read_poll_timeout(cbqri_readq, reg,
> +                               !FIELD_GET(CBQRI_CONTROL_REGISTERS_BUSY_M=
ASK, reg),
> +                               10, 1000, false, ctrl->base + reg_offset)=
;
> +       if (ret)
> +               return ret;
> +       if (regp)
> +               *regp =3D reg;
> +       return 0;
> +}
> +
> +/*
> + * Perform a capacity allocation control operation on a capacity control=
ler.
> + * cbm is staged in cc_block_mask and cc_cunits is cleared only after BU=
SY
> + * reads 0, since writes to those registers are UNSPECIFIED while an
> + * operation is in flight. READ_LIMIT overwrites both on success, so
> + * staging 0 before a read makes a silent firmware no-op visible.
> + * Caller must hold ctrl->lock.
> + */
> +static int cbqri_cc_alloc_op(struct cbqri_controller *ctrl, int operatio=
n,
> +                            int rcid, u32 at, u64 cbm)
> +{
> +       int reg_offset =3D CBQRI_CC_ALLOC_CTL_OFF;
> +       int status;
> +       u64 reg;
> +
> +       lockdep_assert_held(&ctrl->lock);
> +
> +       if (cbqri_wait_busy_flag(ctrl, reg_offset, &reg) < 0) {
> +               pr_err_ratelimited("BUSY timeout before starting operatio=
n\n");
> +               return -EIO;
> +       }
> +
> +       cbqri_set_cbm(ctrl, cbm);
> +       cbqri_clear_cunits(ctrl);
> +
> +       FIELD_MODIFY(CBQRI_CONTROL_REGISTERS_OP_MASK, &reg, operation);
> +       FIELD_MODIFY(CBQRI_CONTROL_REGISTERS_RCID_MASK, &reg, rcid);
> +
> +       /*
> +        * CBQRI Access Type (AT): 0=3DData, 1=3DCode. Program AT on cont=
rollers
> +        * that report supports_alloc_at_code. On controllers that don't,
> +        * AT is reserved-zero and the op acts on both halves.
> +        */
> +       reg &=3D ~CBQRI_CONTROL_REGISTERS_AT_MASK;
> +       if (ctrl->cc.supports_alloc_at_code)
> +               reg |=3D FIELD_PREP(CBQRI_CONTROL_REGISTERS_AT_MASK, at);
> +
> +       writel(lower_32_bits(reg), ctrl->base + reg_offset);
> +
> +       if (cbqri_wait_busy_flag(ctrl, reg_offset, &reg) < 0) {
> +               pr_err_ratelimited("BUSY timeout during operation\n");
> +               return -EIO;
> +       }
> +
> +       status =3D FIELD_GET(CBQRI_CONTROL_REGISTERS_STATUS_MASK, reg);
> +       if (status !=3D CBQRI_CC_ALLOC_CTL_STATUS_SUCCESS) {
> +               pr_err_ratelimited("operation %d failed: status=3D%d\n", =
operation, status);
> +               return -EIO;
> +       }
> +
> +       return 0;
> +}
> +
> +/*
> + * Apply a capacity block mask and verify via CONFIG_LIMIT + READ_LIMIT.
> + *
> + * AT-capable controllers with CDP off need a second CONFIG_LIMIT on the
> + * other AT half (AT is 0=3DData or 1=3DCode, there is no "both halves"
> + * value). With CDP on, resctrl writes each half separately, so a single
> + * CONFIG_LIMIT per call is correct.
> + */
> +int cbqri_apply_cache_config(struct cbqri_controller *ctrl, u32 closid,
> +                            const struct cbqri_cc_config *cfg)
> +{
> +       bool need_at_mirror;
> +       u64 saved_cbm =3D 0;
> +       int err =3D 0;
> +       u64 reg;
> +
> +       guard(mutex)(&ctrl->lock);
> +
> +       need_at_mirror =3D ctrl->cc.supports_alloc_at_code && !cfg->cdp_e=
nabled;
> +
> +       /*
> +        * Capture the cfg->at half CBM before any write so a partial
> +        * AT-mirror failure can revert and keep the two halves consisten=
t.
> +        */
> +       if (need_at_mirror) {
> +               err =3D cbqri_cc_alloc_op(ctrl, CBQRI_CC_ALLOC_CTL_OP_REA=
D_LIMIT,
> +                                       closid, cfg->at, 0);
> +               if (err < 0)
> +                       return err;
> +               saved_cbm =3D cbqri_readq(ctrl->base + CBQRI_CC_BLOCK_MAS=
K_OFF);
> +       }
> +
> +       /* Capacity config limit operation for the AT half implied by cfg=
->at */
> +       err =3D cbqri_cc_alloc_op(ctrl, CBQRI_CC_ALLOC_CTL_OP_CONFIG_LIMI=
T,
> +                               closid, cfg->at, cfg->cbm);
> +       if (err < 0)
> +               return err;
> +
> +       /*
> +        * CDP-off mirror: on AT-capable controllers, also program the
> +        * other AT half with the same mask so the two halves stay in syn=
c.
> +        */
> +       if (need_at_mirror) {
> +               u32 other =3D (cfg->at =3D=3D CBQRI_CONTROL_REGISTERS_AT_=
CODE) ?
> +                           CBQRI_CONTROL_REGISTERS_AT_DATA :
> +                           CBQRI_CONTROL_REGISTERS_AT_CODE;
> +
> +               err =3D cbqri_cc_alloc_op(ctrl,
> +                                       CBQRI_CC_ALLOC_CTL_OP_CONFIG_LIMI=
T,
> +                                       closid, other, cfg->cbm);
> +               if (err < 0) {
> +                       int rerr;
> +
> +                       /*
> +                        * Best-effort revert of the cfg->at half so the =
two
> +                        * halves stay in sync. A schemata read sees only=
 one
> +                        * half, so silent divergence would otherwise rep=
ort
> +                        * the new value as if the write had succeeded.
> +                        */
> +                       rerr =3D cbqri_cc_alloc_op(ctrl,
> +                                                CBQRI_CC_ALLOC_CTL_OP_CO=
NFIG_LIMIT,
> +                                                closid, cfg->at, saved_c=
bm);
> +                       if (rerr < 0)
> +                               pr_err_ratelimited("AT-mirror revert fail=
ed (err=3D%d), AT halves diverged\n",
> +                                                  rerr);
> +                       return err;
> +               }
> +       }
> +
> +       /* Read the limit back to verify the block mask landed */
> +       err =3D cbqri_cc_alloc_op(ctrl, CBQRI_CC_ALLOC_CTL_OP_READ_LIMIT,
> +                               closid, cfg->at, 0);
> +       if (err < 0)
> +               return err;
> +
> +       /*
> +        * Read the capacity block mask and narrow to u32 to match resctr=
l's CBM
> +        * width. cbqri_probe_cc() rejects ncblks > 32 so the upper bits =
are
> +        * reserved zero.
> +        */
> +       reg =3D cbqri_readq(ctrl->base + CBQRI_CC_BLOCK_MASK_OFF);
> +       if (lower_32_bits(reg) !=3D cfg->cbm) {
> +               pr_err_ratelimited("CBM verify mismatch (reg=3D%llx !=3D =
cbm=3D%llx)\n",
> +                                  reg, cfg->cbm);
> +               err =3D -EIO;
> +       }
> +
> +       return err;
> +}
> +
> +/* Read the configured CBM for closid on the AT half via READ_LIMIT. */
> +int cbqri_read_cache_config(struct cbqri_controller *ctrl, u32 closid,
> +                           u32 at, u32 *cbm_out)
> +{
> +       int err;
> +
> +       guard(mutex)(&ctrl->lock);
> +
> +       err =3D cbqri_cc_alloc_op(ctrl, CBQRI_CC_ALLOC_CTL_OP_READ_LIMIT,=
 closid, at, 0);
> +       if (err)
> +               return err;
> +
> +       /*
> +        * resctrl exposes the CBM as a u32 and cbqri_probe_cc() rejects
> +        * ncblks > 32, so the mask fits the low 32-bit word of the
> +        * cc_block_mask register.
> +        */
> +       *cbm_out =3D readl(ctrl->base + CBQRI_CC_BLOCK_MASK_OFF);
> +
> +       return 0;
> +}
> +
> +static int cbqri_probe_feature(struct cbqri_controller *ctrl, int reg_of=
fset,
> +                              int operation, int *status, bool *access_t=
ype_supported)
> +{
> +       const u64 active_mask =3D CBQRI_CONTROL_REGISTERS_OP_MASK |
> +                               CBQRI_CONTROL_REGISTERS_AT_MASK |
> +                               CBQRI_CONTROL_REGISTERS_RCID_MASK;
> +       u64 reg, saved_reg;
> +       int at, at_status;
> +
> +       /*
> +        * Default the output to false so the status=3D=3D0 (feature not
> +        * implemented) path returns a deterministic value to the caller
> +        * rather than leaving an uninitialized bool.
> +        */
> +       *access_type_supported =3D false;
> +
> +       /*
> +        * Wait for any operation still in progress to finish. Keep the
> +        * register value read after that to preserve the WPRI fields.
> +        */
> +       if (cbqri_wait_busy_flag(ctrl, reg_offset, &saved_reg) < 0) {
> +               pr_err("BUSY timeout before probe operation\n");
> +               return -EIO;
> +       }
> +
> +       /*
> +        * Execute the requested operation with all active fields
> +        * (OP/AT/RCID) zeroed except OP itself. The other bits of the
> +        * low half are WPRI and get carried over from saved_reg.
> +        */
> +       reg =3D (saved_reg & ~active_mask) |
> +             FIELD_PREP(CBQRI_CONTROL_REGISTERS_OP_MASK, operation);
> +       writel(lower_32_bits(reg), ctrl->base + reg_offset);
> +       if (cbqri_wait_busy_flag(ctrl, reg_offset, &reg) < 0) {
> +               pr_err_ratelimited("BUSY timeout during operation\n");
> +               return -EIO;
> +       }
> +
> +       /* Get the operation status */
> +       *status =3D FIELD_GET(CBQRI_CONTROL_REGISTERS_STATUS_MASK, reg);
> +
> +       /*
> +        * Check for AT support if the register is implemented
> +        * (if not, the status value will remain 0)
> +        */
> +       if (*status !=3D 0) {
> +               /*
> +                * Re-issue the operation with AT=3DCODE. A controller th=
at
> +                * supports AT=3DCODE completes the operation and keeps t=
he
> +                * value in the AT field.
> +                */
> +               reg =3D (saved_reg & ~active_mask) |
> +                     FIELD_PREP(CBQRI_CONTROL_REGISTERS_OP_MASK, operati=
on) |
> +                     FIELD_PREP(CBQRI_CONTROL_REGISTERS_AT_MASK,
> +                                CBQRI_CONTROL_REGISTERS_AT_CODE);
> +               writel(lower_32_bits(reg), ctrl->base + reg_offset);
> +               if (cbqri_wait_busy_flag(ctrl, reg_offset, &reg) < 0) {
> +                       pr_err("BUSY timeout setting AT field\n");
> +                       return -EIO;
> +               }
> +
> +               /*
> +                * A controller without AT=3DCODE support either reads th=
e
> +                * AT field back as zero or fails the operation.
> +                */
> +               at =3D FIELD_GET(CBQRI_CONTROL_REGISTERS_AT_MASK, reg);
> +               at_status =3D FIELD_GET(CBQRI_CONTROL_REGISTERS_STATUS_MA=
SK, reg);
> +               if (at =3D=3D CBQRI_CONTROL_REGISTERS_AT_CODE &&
> +                   at_status =3D=3D CBQRI_CC_ALLOC_CTL_STATUS_SUCCESS)
> +                       *access_type_supported =3D true;
> +       }
> +
> +       return 0;
> +}
> +
> +static int cbqri_probe_cc(struct cbqri_controller *ctrl)
> +{
> +       int err, status;
> +       int ver_major, ver_minor;
> +       u64 reg;
> +
> +       reg =3D cbqri_readq(ctrl->base + CBQRI_CC_CAPABILITIES_OFF);
> +       if (reg =3D=3D 0) {
> +               pr_warn("CC at %pa: cc_capabilities reads 0, skipping\n",
> +                       &ctrl->addr);
> +               return -ENODEV;
> +       }
> +
> +       ver_minor =3D FIELD_GET(CBQRI_CC_CAPABILITIES_VER_MINOR_MASK, reg=
);
> +       ver_major =3D FIELD_GET(CBQRI_CC_CAPABILITIES_VER_MAJOR_MASK, reg=
);
> +       ctrl->cc.ncblks =3D FIELD_GET(CBQRI_CC_CAPABILITIES_NCBLKS_MASK, =
reg);
> +
> +       pr_debug("version=3D%d.%d ncblks=3D%d cache_level=3D%u\n",
> +                ver_major, ver_minor,
> +                ctrl->cc.ncblks, ctrl->cache.cache_level);
> +
> +       /*
> +        * The driver programs the v1.0 register layout. A 1.x revision i=
s
> +        * expected to stay compatible with v1.0. A later major version m=
ay
> +        * not be. 0.x is accepted only for a controller that is known to
> +        * implement the v1.0 register layout.
> +        */
> +       if (ver_major > 1 ||
> +           (ver_major =3D=3D 0 && !(ctrl->quirks & CBQRI_QUIRK_VER_0_X))=
) {
> +               pr_warn("CC at %pa reports CBQRI version %d.%d, skipping\=
n",
> +                       &ctrl->addr, ver_major, ver_minor);
> +               return -ENODEV;
> +       }
> +
> +       /*
> +        * NCBLKS =3D=3D 0 would divide-by-zero in rdtgroup_cbm_to_size()=
, which
> +        * divides the cache size by cbm_len.
> +        */
> +       if (!ctrl->cc.ncblks) {
> +               pr_warn("CC at %pa has 0 capacity blocks, skipping\n",
> +                       &ctrl->addr);
> +               return -ENODEV;
> +       }
> +
> +       /*
> +        * resctrl represents the capacity bitmask (CBM) as a u32, so a
> +        * controller with more than 32 capacity blocks cannot be express=
ed
> +        * through the schemata interface. Skip it rather than truncate.
> +        */
> +       if (ctrl->cc.ncblks > 32) {
> +               pr_warn("CC at %pa has ncblks=3D%u > 32 (resctrl CBM is u=
32), skipping\n",
> +                       &ctrl->addr, ctrl->cc.ncblks);
> +               return -ENODEV;
> +       }
> +
> +       /*
> +        * On a CUNITS-capable controller, CONFIG_LIMIT also consumes cc_=
cunits,
> +        * whose reset value is unspecified. The driver clears it to 0 (n=
o limit)
> +        * on every CONFIG_LIMIT, so cc_cunits at 0x28 must be within the=
 mapping.
> +        */
> +       ctrl->cc.cunits =3D FIELD_GET(CBQRI_CC_CAPABILITIES_CUNITS_MASK, =
reg);
> +       if (ctrl->cc.cunits && ctrl->size < CBQRI_CC_CUNITS_OFF + 8) {
> +               pr_warn("CC at %pa supports CUNITS but maps only %pa, ski=
pping\n",
> +                       &ctrl->addr, &ctrl->size);
> +               return -ENODEV;
> +       }
> +
> +       /* Probe allocation features */
> +       err =3D cbqri_probe_feature(ctrl, CBQRI_CC_ALLOC_CTL_OFF,
> +                                 CBQRI_CC_ALLOC_CTL_OP_READ_LIMIT,
> +                                 &status, &ctrl->cc.supports_alloc_at_co=
de);
> +       if (err)
> +               return err;
> +
> +       if (status =3D=3D CBQRI_CC_ALLOC_CTL_STATUS_SUCCESS)
> +               ctrl->alloc_capable =3D true;
> +
> +       return 0;
> +}
> +
> +static int cbqri_probe_controller(struct cbqri_controller *ctrl)
> +{
> +       pr_debug("controller info: type=3D%d addr=3D%pa size=3D%pa max-rc=
id=3D%u\n",
> +                ctrl->type, &ctrl->addr, &ctrl->size, ctrl->rcid_count);
> +
> +       if (!ctrl->addr) {
> +               pr_warn("controller has invalid addr=3D0x0, skipping\n");
> +               return -EINVAL;
> +       }
> +
> +       if (ctrl->size < CBQRI_CTRL_MIN_REG_SPAN) {
> +               pr_warn("controller at %pa: size %pa < minimum 0x%x, skip=
ping\n",
> +                       &ctrl->addr, &ctrl->size, CBQRI_CTRL_MIN_REG_SPAN=
);
> +               return -EINVAL;
> +       }
> +
> +       switch (ctrl->type) {
> +       case CBQRI_CONTROLLER_TYPE_CAPACITY:
> +               return cbqri_probe_cc(ctrl);
> +       default:
> +               pr_err("unknown controller type %d\n", ctrl->type);
> +               return -ENODEV;
> +       }
> +}
> +
> +/**
> + * riscv_cbqri_register_cc() - register a capacity controller
> + * @info: registration descriptor. info->type must be CAPACITY. The resc=
trl
> + *        glue maps info->cache_level to the L2/L3 resource and uses
> + *        info->cache_id as the domain id.
> + *
> + * The caller resolves the cache level and id from its firmware descript=
ion.
> + * Domain membership is resolved per CPU at hotplug, so no cpu mask is s=
tored.
> + *
> + * Return: 0 on success or a negative errno on failure.
> + */
> +int riscv_cbqri_register_cc(const struct cbqri_controller_info *info)
> +{
> +       int err;
> +
> +       if (!info->addr) {
> +               pr_warn("skipping controller with invalid addr=3D0x0\n");
> +               return -EINVAL;
> +       }
> +
> +       if (info->type !=3D CBQRI_CONTROLLER_TYPE_CAPACITY) {
> +               pr_warn("register_cc called with non-capacity type %u\n",
> +                       info->type);
> +               return -EINVAL;
> +       }
> +
> +       /*
> +        * SRMCFG encodes RCID in 12 bits. Reject an out-of-range count r=
ather
> +        * than let FIELD_PREP(SRMCFG_RCID_MASK, closid) truncate it sile=
ntly.
> +        */
> +       if (info->rcid_count > FIELD_MAX(SRMCFG_RCID_MASK) + 1) {
> +               pr_warn("CC at %pa has RCID count %u beyond the 12-bit SR=
MCFG field, skipping\n",
> +                       &info->addr, info->rcid_count);
> +               return -EINVAL;
> +       }
> +
> +       struct cbqri_controller *ctrl __free(kfree) =3D
> +               kzalloc(sizeof(*ctrl), GFP_KERNEL);
> +       if (!ctrl)
> +               return -ENOMEM;
> +
> +       mutex_init(&ctrl->lock);
> +
> +       ctrl->base =3D info->base;
> +       ctrl->addr =3D info->addr;
> +       ctrl->size =3D info->size;
> +       ctrl->type =3D info->type;
> +       ctrl->rcid_count =3D info->rcid_count;
> +       ctrl->quirks =3D info->quirks;
> +       ctrl->cache.cache_id =3D info->cache_id;
> +       ctrl->cache.cache_level =3D info->cache_level;
> +
> +       err =3D cbqri_probe_controller(ctrl);
> +       if (err)
> +               return err;
> +
> +       /*
> +        * alloc_capable comes from the probe above and rcid_count from t=
he
> +        * discovery layer. Two RCIDs are the minimum for a useful system=
.
> +        * resctrl reserves RCID 0 for the default group, so one RCID has
> +        * nothing to allocate between, and CDP would halve it to zero.
> +        * Reject fewer than two.
> +        */
> +       if (ctrl->alloc_capable && ctrl->rcid_count < 2) {
> +               pr_warn("CC at %pa is alloc-capable but has fewer than 2 =
RCIDs, skipping\n",
> +                       &ctrl->addr);
> +               return -EINVAL;
> +       }
> +
> +       guard(mutex)(&cbqri_controllers_lock);
> +
> +       list_add_tail(&no_free_ptr(ctrl)->list, &cbqri_controllers);
> +
> +       return 0;
> +}
> diff --git a/drivers/resctrl/cbqri_internal.h b/drivers/resctrl/cbqri_int=
ernal.h
> new file mode 100644
> index 000000000000..67a0098b055c
> --- /dev/null
> +++ b/drivers/resctrl/cbqri_internal.h
> @@ -0,0 +1,115 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#ifndef _DRIVERS_RESCTRL_CBQRI_INTERNAL_H
> +#define _DRIVERS_RESCTRL_CBQRI_INTERNAL_H
> +
> +#include <linux/bitfield.h>
> +#include <linux/list.h>
> +#include <linux/mutex.h>
> +#include <linux/riscv_cbqri.h>
> +#include <linux/types.h>
> +
> +/* Capacity Controller (CC) MMIO register offsets. */
> +#define CBQRI_CC_CAPABILITIES_OFF 0
> +#define CBQRI_CC_ALLOC_CTL_OFF   24
> +#define CBQRI_CC_BLOCK_MASK_OFF  32
> +
> +/*
> + * The block-mask width BMW is the smallest multiple of 64 bits that hol=
ds
> + * NCBLKS, so cc_cunits sits at 32 + BMW/8 bytes. This constant is valid
> + * only while NCBLKS <=3D 64. cbqri_probe_cc() rejects ncblks > 32 befor=
e it
> + * reads cc_capabilities.CUNITS, forcing BMW to 64 bits, one 8-byte bloc=
k
> + * mask, and cc_cunits at 0x28. Raising that cap above 64 would require
> + * computing 32 + roundup(ncblks, 64) / 8 instead of a constant.
> + */
> +#define CBQRI_CC_CUNITS_OFF      40
> +
> +/*
> + * Highest base register offset (cc_block_mask at 0x20) plus its 8-byte =
width.
> + * cbqri_probe_controller() rejects smaller mappings. cc_cunits at 0x28 =
is
> + * optional and only required when cc_capabilities.CUNITS is set, which
> + * cbqri_probe_cc() checks against the mapping size separately.
> + */
> +#define CBQRI_CTRL_MIN_REG_SPAN  0x28u
> +
> +#define CBQRI_CC_CAPABILITIES_VER_MINOR_MASK  GENMASK_ULL(3, 0)
> +#define CBQRI_CC_CAPABILITIES_VER_MAJOR_MASK  GENMASK_ULL(7, 4)
> +#define CBQRI_CC_CAPABILITIES_NCBLKS_MASK     GENMASK_ULL(23, 8)
> +#define CBQRI_CC_CAPABILITIES_CUNITS_MASK     BIT_ULL(25)
> +
> +/*
> + * CC control registers are 64-bit, but the CBQRI spec only guarantees
> + * single-copy atomicity for naturally aligned 4-byte accesses. They are=
 read
> + * as two 32-bit halves (cbqri_readq) reconstructed into a u64 for field
> + * extraction, and written via the low 32-bit half, so the driver does n=
ot
> + * depend on native 64-bit MMIO. Keep every field mask GENMASK_ULL so
> + * FIELD_MODIFY() or ~mask on the reconstructed u64 never zero-extends a
> + * 32-bit mask and clobbers STATUS/BUSY/WPRI in bits 63:32.
> + */
> +#define CBQRI_CONTROL_REGISTERS_OP_MASK      GENMASK_ULL(4, 0)
> +#define CBQRI_CONTROL_REGISTERS_AT_MASK      GENMASK_ULL(7, 5)
> +/* CBQRI Access Type (AT) selects the data or code half, used for CDP */
> +#define CBQRI_CONTROL_REGISTERS_AT_DATA      0
> +#define CBQRI_CONTROL_REGISTERS_AT_CODE      1
> +#define CBQRI_CONTROL_REGISTERS_RCID_MASK    GENMASK_ULL(19, 8)
> +#define CBQRI_CONTROL_REGISTERS_STATUS_MASK  GENMASK_ULL(38, 32)
> +#define CBQRI_CONTROL_REGISTERS_BUSY_MASK    GENMASK_ULL(39, 39)
> +
> +#define CBQRI_CC_ALLOC_CTL_OP_CONFIG_LIMIT 1
> +#define CBQRI_CC_ALLOC_CTL_OP_READ_LIMIT   2
> +#define CBQRI_CC_ALLOC_CTL_STATUS_SUCCESS  1
> +
> +/* Capacity Controller hardware capabilities */
> +struct riscv_cbqri_capacity_caps {
> +       u16 ncblks;
> +       bool supports_alloc_at_code;
> +       /* cc_capabilities.CUNITS: controller enforces a capacity-unit li=
mit */
> +       bool cunits;
> +};
> +
> +/**
> + * struct cbqri_cc_config - desired capacity allocation state for one rc=
id
> + * @cbm:         capacity block mask
> + * @at:          AT half the @cbm applies to (CBQRI_CONTROL_REGISTERS_AT=
_DATA
> + *               or CBQRI_CONTROL_REGISTERS_AT_CODE)
> + * @cdp_enabled: when false and the controller supports AT, mirror @cbm
> + *               into the other AT half so both stay in sync
> + */
> +struct cbqri_cc_config {
> +       u64  cbm;
> +       u32  at;
> +       bool cdp_enabled;
> +};
> +
> +struct cbqri_controller {
> +       void __iomem *base;
> +       /* Serializes the multi-register operations on this controller. *=
/
> +       struct mutex lock;
> +
> +       struct riscv_cbqri_capacity_caps cc;
> +
> +       bool alloc_capable;
> +
> +       phys_addr_t addr;
> +       phys_addr_t size;
> +       enum cbqri_controller_type type;
> +       u32 rcid_count;
> +       u32 quirks;
> +
> +       struct list_head list;
> +
> +       struct cache_controller {
> +               u32 cache_level;
> +               /* Cache id used as the resctrl domain id */
> +               u32 cache_id;
> +       } cache;
> +};
> +
> +struct cbqri_controller **cbqri_get_controllers(int *nr);
> +
> +int cbqri_apply_cache_config(struct cbqri_controller *ctrl, u32 closid,
> +                            const struct cbqri_cc_config *cfg);
> +
> +int cbqri_read_cache_config(struct cbqri_controller *ctrl, u32 closid,
> +                           u32 at, u32 *cbm_out);
> +
> +#endif /* _DRIVERS_RESCTRL_CBQRI_INTERNAL_H */
> diff --git a/include/linux/riscv_cbqri.h b/include/linux/riscv_cbqri.h
> new file mode 100644
> index 000000000000..750de66e9f52
> --- /dev/null
> +++ b/include/linux/riscv_cbqri.h
> @@ -0,0 +1,55 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Public registration API for the RISC-V Capacity and Bandwidth QoS
> + * Register Interface (CBQRI) core. Discovery layers call
> + * riscv_cbqri_register_cc() to hand a capacity controller descriptor to
> + * the core, which owns all subsequent state.
> + */
> +#ifndef _LINUX_RISCV_CBQRI_H
> +#define _LINUX_RISCV_CBQRI_H
> +
> +#include <linux/bits.h>
> +#include <linux/errno.h>
> +#include <linux/types.h>
> +
> +enum cbqri_controller_type {
> +       CBQRI_CONTROLLER_TYPE_CAPACITY,
> +};
> +
> +/* The controller reports version 0.x and implements the v1.0 register l=
ayout */
> +#define CBQRI_QUIRK_VER_0_X    BIT(0)
> +
> +/**
> + * struct cbqri_controller_info - registration descriptor
> + * @addr:        MMIO base address of the controller's register interfac=
e
> + * @size:        size of the MMIO region
> + * @base:        mapped register block, which the caller keeps mapped fo=
r
> + *               the life of the system
> + * @type:        controller type (capacity)
> + * @rcid_count:  number of supported RCIDs
> + * @cache_id:    cache id used as the resctrl domain id
> + * @cache_level: cache level (2 or 3) the controller backs
> + * @quirks:      CBQRI_QUIRK_* flags
> + */
> +struct cbqri_controller_info {
> +       phys_addr_t                     addr;
> +       phys_addr_t                     size;
> +       void __iomem                    *base;
> +       enum cbqri_controller_type      type;
> +       u32                             rcid_count;
> +       u32                             cache_id;
> +       u32                             cache_level;
> +       u32                             quirks;
> +};
> +
> +#if IS_ENABLED(CONFIG_RISCV_CBQRI)
> +int riscv_cbqri_register_cc(const struct cbqri_controller_info *info);
> +#else
> +static inline int
> +riscv_cbqri_register_cc(const struct cbqri_controller_info *info)
> +{
> +       return -ENODEV;
> +}
> +#endif
> +
> +#endif /* _LINUX_RISCV_CBQRI_H */
>
> --
> 2.43.0
>
>

Reviewed-by: Yunhui Cui <cuiyunhui@bytedance.com>

Thanks,
Yunhui
