Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576126;
	b=WGOP8ZhS+UI1LniKuDpkzL5frKDmi9A+JHs2lnLfLmOlcw0cNq1zv0bIU2zHPEAWCATF
	 qGQRNyRrTwj3h5lmiIvH1l3tNQTkwerB3/n6QALU8JNJPdL2Ma+C8Q9igWKKzg4Z9Lg+j
	 XQjNn2RE6DTtMJOMwxI4nMBWo7yBlFPIUrl1ZPFZPOM5eHb58XuCIBUys+kiH/QcyPQpY
	 XjjL+tvzq8chFH+h7YhIprEe6zvZrv+ZSX4sh6AJiWvVbRf9sAP9+GBxFKh5ax39OisBb
	 hsZnr7vExoZINcHyi9NWmr+I+cCBbiWgvbfH33a+D8ivOqfjtxpsqkm9CMo6tEWavkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J1RvZYedVrH/RFvwKLRm5bf3ZbALu7VcVSpaLMp0Yss=;
	b=hSGjpAHwwa5l1Y/BLI6jyemvMosSLsa1UYGe4s5ut3uNOKptAtTi8YQtYvvP9OCBMJOW
	 IiHgUO99om5Hbjnw0tcwqJ1LP820b67vchpYcPK+JeX5gtMIuGohkqJNGF7z2t2LkdoYA
	 iFIUxa+55kiK3penr76X4sJfTd5mEjNjMspsucsaNxQvYBzrEbvltmlpGh4PQvpidbP9I
	 BktYU/l3zytRsdL+Cn+rfqwjTn1Paff3JQKNIFkg08RF2ylEorGtZyI2ukH284xKUkHtj
	 k5Y5yXBwRobN6gXvnmvM3a/pH7C8X4QC1M+yDscujCMZuWjw0ZbU7pPo6aDrp1FnFMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Znktp5VE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DBB606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Znktp5VE
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so12441275e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:42:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576124; cv=none;
        d=google.com; s=arc-20260327;
        b=fwjH/Z/LBlw9XlW7Cp8UilWyFwC1cm7qlrxqGmi963fzITuMrxVB7qWYSSWc56hsD6
         XYI+29wkSRmTMVtgqVxm6AWLKMOvJIenxu/rOV66aoe1AZikpYYq1TZmFerDllLAHAuG
         0S3I3ZTtKHbF9UgFXQ97UWT7fBg9Ioavr1hVD+H/OX4/yQQBsMT5HtYQmWKGNf5i8bgb
         ELOdPsjj6HUGbEXzyK3xF71gXMW/P6b0rJkuNG84C4APZpKiRlsPIG7wMc2JiV0AE/qc
         q1RPQe/8vFIkTDqm3rGyhhh0OF2MMCkTo9xzYgcfxD44fJu3cd2EdLMA7hVCuzTpxP+q
         TWRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J1RvZYedVrH/RFvwKLRm5bf3ZbALu7VcVSpaLMp0Yss=;
        fh=OeTjNdo+PN3GCT2rJYF29WlcJjVNIpssyo2AXe0cBo4=;
        b=Nt5Vc3oHJHD0Fww/zMfCQu21LdrV9sFsinCbW/wS9npzkb5Ra7sqrZUjhCpjEs0Sd1
         tFasDJ1Gp/azgw372se/zpeqUVLnQ7GX8+Zy0Vz1hOgQ75FYZmaSel9EcCBFGzLa2h1m
         vNwWHEzmMuDvnFufiNFyLmJZ1WERAyYPqgUsKpYy4W/3OcB0TZ6QfAl1zN7M45TmoSEI
         ICaSw8nxMWwHo8HDKPB8/WBdP9EpEKI+Hh5WLQBwbQUVNxLuDH1cHtHPb20W/pfKrNhh
         E3phFWp4OZjo3nQuT7SDw+2vTh3/s9M68etXoZ8oyleAM4yjVU/9SLX1TI/Pb02dg0+Q
         afLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797576124; x=1798180924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J1RvZYedVrH/RFvwKLRm5bf3ZbALu7VcVSpaLMp0Yss=;
        b=Znktp5VEHzNtlOuggtfj5MYeau4gFgJviDg1WCrtevot5dG6j9K/clK0Ezpdcvi40z
         bTAQFolHvlO6xjEhtH1sh2mK88c8IsppYzkp1osWBmLmdLpKiHrShbgMwGxKaKHneKnY
         0/0qGJZMqhZHgER1hY6n0i3zyhpORdG+dX2mE2SWt3mcg49WZNFB0LMrbxKkgMxWpjKQ
         bRqWyTCLcLBcsIK9OqXy53mTEahlIaJiICFS4u200Ma1e4EZE0RCd4hF7ijDvzONgr3t
         lWQur5ZTmTO8Jb4BONDGn0eZ2LmQ/dT7Mji1EqQW/7H/DyLP1BiDgvi6/ocK/T3fIsUG
         s9rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576124; x=1798180924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1RvZYedVrH/RFvwKLRm5bf3ZbALu7VcVSpaLMp0Yss=;
        b=fohIKzA1QqrOA6BMJYO7CtAFD0z3AHER5wAPlZLSLGf9Fo4Wx8ugu4g6F2iWLyulBt
         wRaWXZzuALuqGRByD49JGm6R3XbsDRP6TZMjIapGdc1NkMsW4swGyo/8nkIwMJySiyWK
         0kmXtAfjy6JpDGuMbhfrSNGD/PWzMSbwkXLW4LJcCYRtM0tlmQdgfE7M1N+XkmJs/azM
         zk8exVZkPVJmBehQ7NrWwmMRwzN8OUmcVnlRHvDOzboMyR2kK+VUsrdeHci2FRweFLkW
         QQdiZwIsXN3vW3WLHGbOxBUORiN5uJdJgcWUC6wABU0ZWr6CnywGyC/CKKECtM2wkJIe
         9mnQ==
X-Forwarded-Encrypted: i=1; AL+hErHiM8AEglkzG0vlqe9sfo8slK/mqAkE9azfTEUH+2hW2x6vHr1Vbabruerf+/gSX5GUffiiNZLR1dQR7BE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMXbirIqBJsaZ6eM5/UE+WFH0gNSeJ3pTjd+8BkE9hrXQo5bNt
	JFRKIwBHIlJhhTW7451Kjkb5lgyeBS7uacJ9WyxnuRpxFPdhdPnWtbaGSm2RUu+oA/QjjGfZMpD
	qMuH2J0CfJTHCQh/F+lOci0OyY5Q87a4B8OqMrwf/mA==
X-Gm-Gg: AZFdTZdEgrZbuDeib+WGB3cQakjbUQGVQ8eHhTwfZCcQZsfhnUjjxOjNpFtVLi8HR/U
	UJ22ZBlgzlpGUG+jG5251YOOed00Wx3RX/ToxeZvrByLcQtNGCHB/EnYnhtrT7RfInSjmBd7uht
	IAC5iKt04ZiOV8IiJiMH98GOnGS/YAskhaXKO7XQ0y0cwyPUY8Tm8w+CxG9OzK/j5RJrGF82mT3
	SYRhU6HuIEy85nI/Xq3in/D6gDYhtkBa9dqeTXv66Ya4IZfY2gc6k3cipdKTCQfGmpnuJEZw471
	a5SMoMfamsucVWISpe5J9D5pHlphBV1cfh60k36oxAyjRAZEzkr+Q3ZwFUfiXtWp9YY844jYiZd
	EQD7eSW2uq2iiTFr3ardAFXpFSukoFJD0PQ2m3munab5S3D4oqsjoztoYfzUuRCsupbKE8/Myza
	tj0L+3+LL2g77LGRB3aWGgdD/0cp6NdBseS+1S+J+kHuN3gtObvC5P2U6noiPo2UsuQ1U1Goae6
	OTifw==
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id
 5b1f17b1804b1-4bd9e0baff6mr71046265e9.16.1797576123803; Thu, 17 Dec 2026
 22:42:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218012242.105521-1-inochiama@gmail.com>
In-Reply-To: <20261218012242.105521-1-inochiama@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 12:11:52 +0530
X-Gm-Features: Aa3M54riCmIexnT4eyEhA6cyxAM4eIIIb3VhAJCSSXGH8E4E_Cc0fmYw9479BUc
Message-ID: <CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com>
Subject: Re: [RFC PATCH] RISC-V: Add priority check to IPI device
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Thomas Gleixner <tglx@kernel.org>, 
	Radu Rendec <radu@rendec.net>, Peter Zijlstra <peterz@infradead.org>, 
	"GUO Ren (XuanTie)" <guoren@kernel.org>, Hui Wang <hui.wang@canonical.com>, 
	Deepak Gupta <debug@rivosinc.com>, Drew Fustini <fustini@kernel.org>, 
	Jisheng Zhang <jszhang@kernel.org>, Charles Mirabile <cmirabil@redhat.com>, 
	Martin Kaiser <martin@kaiser.cx>, Rui Qi <qirui.001@bytedance.com>, 
	Osama Abdelkader <osama.abdelkader@gmail.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Yixun Lan <dlan@gentoo.org>, 
	Longbin Li <looong.bin@gmail.com>, Guodong Xu <guodong.xu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Inochi Amaoto <inochiama@gmail.com>=
 wrote:
>
> When a SoC both uses IMSIC and ACLINT SSWI device, the used IPI device
> depends on which device appears first in the devicetree. It will cause
> undesired behavior like the closed link mentioned.

We already have IPI Mux as generic abstraction so I don't see the
point of throwing a arch specific IPI abstraction to solve the problem
of picking the right IPI device.

If you want IMSIC based IPIs then simple disable / remove the
ACLINT SSWI DT node.

If you want ACLINT SSWI based IPI then pass "irqchip.riscv_imsic_noipi"
kernel parameter.

Regards,
Anup

>
> Add a priority to each IPI device, so every interrupt controller can
> register its own IPI device, and the architecture can decide which
> one to used.
>
> Reported-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/20261204-k3-dts-sswi-disable-v1-1-a85=
2d915128f@oss.qualcomm.com/
> Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> ---
>  arch/riscv/include/asm/smp.h            |  33 ++++++-
>  arch/riscv/kernel/Makefile              |   1 +
>  arch/riscv/kernel/ipi.c                 | 103 ++++++++++++++++++++++
>  arch/riscv/kernel/irq.c                 |   1 +
>  arch/riscv/kernel/sbi-ipi.c             |  75 +++++++---------
>  drivers/irqchip/irq-aclint-sswi.c       |  71 +++++----------
>  drivers/irqchip/irq-riscv-imsic-early.c | 109 ++++++++++++++----------
>  include/linux/cpuhotplug.h              |   3 +-
>  8 files changed, 257 insertions(+), 139 deletions(-)
>  create mode 100644 arch/riscv/kernel/ipi.c
>
> diff --git a/arch/riscv/include/asm/smp.h b/arch/riscv/include/asm/smp.h
> index bed39fff1f8a..7b92989a7051 100644
> --- a/arch/riscv/include/asm/smp.h
> +++ b/arch/riscv/include/asm/smp.h
> @@ -12,6 +12,7 @@
>
>  #define INVALID_HARTID ULONG_MAX
>
> +struct irq_desc;
>  struct seq_file;
>  extern unsigned long boot_cpu_hartid;
>
> @@ -27,6 +28,25 @@ enum ipi_message_type {
>         IPI_MAX
>  };
>
> +struct riscv_ipi_device {
> +       struct hlist_node node;
> +       const char *name;
> +
> +       int priority;
> +
> +       unsigned int nr_ipi;
> +       unsigned int irq;
> +
> +       void (*mux_send)(unsigned int cpu);
> +
> +       void (*handle)(struct irq_desc *desc);
> +
> +       int (*startup)(unsigned int cpu, int irq);
> +       int (*teardown)(unsigned int cpu, int irq);
> +
> +       void (*post_setup)(bool selected);
> +};
> +
>  #ifdef CONFIG_SMP
>
>  #include <linux/jump_label.h>
> @@ -60,7 +80,10 @@ void riscv_ipi_disable(void);
>  /* Check if IPI interrupt numbers are available */
>  bool riscv_ipi_have_virq_range(void);
>
> -/* Set the IPI interrupt numbers for arch (called by irqchip drivers) */
> +void riscv_ipi_register(struct riscv_ipi_device *dev);
> +void ipi_init(void);
> +
> +/* Set the IPI interrupt numbers for arch */
>  void riscv_ipi_set_virq_range(int virq, int nr);
>
>  /* Check other CPUs stop or not */
> @@ -111,6 +134,14 @@ static inline bool riscv_ipi_have_virq_range(void)
>         return false;
>  }
>
> +static inline void riscv_ipi_register(struct riscv_ipi_device *dev)
> +{
> +}
> +
> +static inline void ipi_init(void)
> +{
> +}
> +
>  static inline void riscv_ipi_set_virq_range(int virq, int nr)
>  {
>  }
> diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
> index f54c336bf547..7f92ef39d5b3 100644
> --- a/arch/riscv/kernel/Makefile
> +++ b/arch/riscv/kernel/Makefile
> @@ -86,6 +86,7 @@ obj-$(CONFIG_RISCV_ISA_V)     +=3D vector.o
>  obj-$(CONFIG_RISCV_ISA_V)      +=3D kernel_mode_vector.o
>  obj-$(CONFIG_SMP)              +=3D smpboot.o
>  obj-$(CONFIG_SMP)              +=3D smp.o
> +obj-$(CONFIG_SMP)              +=3D ipi.o
>  obj-$(CONFIG_SMP)              +=3D cpu_ops.o
>
>  obj-$(CONFIG_RISCV_BOOT_SPINWAIT) +=3D cpu_ops_spinwait.o
> diff --git a/arch/riscv/kernel/ipi.c b/arch/riscv/kernel/ipi.c
> new file mode 100644
> index 000000000000..7d491d81eca4
> --- /dev/null
> +++ b/arch/riscv/kernel/ipi.c
> @@ -0,0 +1,103 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Multiplex several IPIs over a single HW IPI.
> + *
> + * Copyright (c) 2022 Ventana Micro Systems Inc.
> + */
> +
> +#define pr_fmt(fmt) "riscv: ipi: " fmt
> +#include <linux/cpu.h>
> +#include <linux/init.h>
> +#include <linux/irq.h>
> +#include <linux/irqdomain.h>
> +#include <linux/list.h>
> +#include <asm/smp.h>
> +
> +static __ro_after_init HLIST_HEAD(ipi_devices);
> +static struct riscv_ipi_device *ipi_candidate __initdata;
> +static const struct riscv_ipi_device *device __ro_after_init;
> +static int ipi_virq __ro_after_init;
> +
> +void __init riscv_ipi_register(struct riscv_ipi_device *ipi_device)
> +{
> +       if (!hlist_unhashed(&ipi_device->node))
> +               return;
> +
> +       hlist_add_head(&ipi_device->node, &ipi_devices);
> +       if (!ipi_candidate || ipi_device->priority > ipi_candidate->prior=
ity)
> +               ipi_candidate =3D ipi_device;
> +}
> +
> +static int ipi_starting_cpu(unsigned int cpu)
> +{
> +       return device->startup(cpu, ipi_virq);
> +}
> +
> +static int ipi_dying_cpu(unsigned int cpu)
> +{
> +       return device->teardown(cpu, ipi_virq);
> +}
> +
> +void __init ipi_init(void)
> +{
> +       struct riscv_ipi_device *ipi_device =3D ipi_candidate;
> +       struct irq_domain *domain;
> +       int virq =3D 0, ret;
> +
> +       if (!ipi_device) {
> +               /* At least CLINT is always registered in M mode */
> +               if (!IS_ENABLED(CONFIG_RISCV_M_MODE))
> +                       pr_err("unable to find available IPI devices\n");
> +               return;
> +       }
> +
> +       /* Find parent domain and register chained handler */
> +       domain =3D irq_find_matching_fwnode(riscv_get_intc_hwnode(), DOMA=
IN_BUS_ANY);
> +       if (!domain) {
> +               pr_err("unable to find INTC IRQ domain\n");
> +               goto notify;
> +       }
> +
> +       ipi_virq =3D irq_create_mapping(domain, ipi_device->irq);
> +       if (!ipi_virq) {
> +               pr_err("unable to create INTC IRQ mapping\n");
> +               goto notify;
> +       }
> +
> +       virq =3D ipi_mux_create(ipi_device->nr_ipi, ipi_device->mux_send)=
;
> +       if (virq <=3D 0) {
> +               pr_err("unable to create muxed IPIs\n");
> +               goto notify;
> +       }
> +
> +       device =3D ipi_device;
> +
> +       /* Setup chained handler to the parent domain interrupt */
> +       irq_set_chained_handler(ipi_virq, ipi_device->handle);
> +
> +notify:
> +       hlist_for_each_entry(ipi_device, &ipi_devices, node) {
> +               if (ipi_device->post_setup)
> +                       ipi_device->post_setup(ipi_device =3D=3D device);
> +       }
> +
> +       if (!device)
> +               return;
> +
> +       ret =3D cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IPI_MUX_STARTING,
> +                               "irqchip/riscv-ipi-mux:starting", ipi_sta=
rting_cpu,
> +                               device->teardown ? ipi_dying_cpu : NULL);
> +       if (ret) {
> +               pr_err("failed to register IPI hotplug callbacks: %d\n", =
ret);
> +               irq_set_chained_handler(ipi_virq, NULL);
> +               device =3D NULL;
> +               return;
> +       }
> +
> +       /* Set vIRQ range */
> +       riscv_ipi_set_virq_range(virq, device->nr_ipi);
> +
> +       /* Announce which device is providing IPIs */
> +       pr_info("providing IPIs using interrupt %d with device %s (priori=
ty %d)\n",
> +               device->irq, device->name, device->priority);
> +}
> diff --git a/arch/riscv/kernel/irq.c b/arch/riscv/kernel/irq.c
> index 017d42e778be..b843f9f3957f 100644
> --- a/arch/riscv/kernel/irq.c
> +++ b/arch/riscv/kernel/irq.c
> @@ -153,4 +153,5 @@ void __init init_IRQ(void)
>         if (!handle_arch_irq)
>                 panic("No interrupt controller found.");
>         sbi_ipi_init();
> +       ipi_init();
>  }
> diff --git a/arch/riscv/kernel/sbi-ipi.c b/arch/riscv/kernel/sbi-ipi.c
> index eeec178a9b95..76343fafce3b 100644
> --- a/arch/riscv/kernel/sbi-ipi.c
> +++ b/arch/riscv/kernel/sbi-ipi.c
> @@ -10,14 +10,12 @@
>  #include <linux/init.h>
>  #include <linux/irq.h>
>  #include <linux/irqchip/chained_irq.h>
> -#include <linux/irqdomain.h>
>  #include <asm/sbi.h>
> +#include <asm/smp.h>
>
>  DEFINE_STATIC_KEY_FALSE(riscv_sbi_for_rfence);
>  EXPORT_SYMBOL_GPL(riscv_sbi_for_rfence);
>
> -static int sbi_ipi_virq;
> -
>  static void sbi_ipi_handle(struct irq_desc *desc)
>  {
>         struct irq_chip *chip =3D irq_desc_get_chip(desc);
> @@ -30,57 +28,46 @@ static void sbi_ipi_handle(struct irq_desc *desc)
>         chained_irq_exit(chip, desc);
>  }
>
> -static int sbi_ipi_starting_cpu(unsigned int cpu)
> +static int sbi_ipi_starting_cpu(unsigned int cpu, int irq)
>  {
> -       enable_percpu_irq(sbi_ipi_virq, irq_get_trigger_type(sbi_ipi_virq=
));
> +       enable_percpu_irq(irq, irq_get_trigger_type(irq));
>         return 0;
>  }
>
> -void __init sbi_ipi_init(void)
> +static void __init sbi_ipi_post_setup(bool selected)
>  {
> -       int virq;
> -       struct irq_domain *domain;
> -
> -       if (riscv_ipi_have_virq_range())
> +       if (!selected)
>                 return;
>
> -       domain =3D irq_find_matching_fwnode(riscv_get_intc_hwnode(),
> -                                         DOMAIN_BUS_ANY);
> -       if (!domain) {
> -               pr_err("unable to find INTC IRQ domain\n");
> -               return;
> -       }
> -
> -       sbi_ipi_virq =3D irq_create_mapping(domain, RV_IRQ_SOFT);
> -       if (!sbi_ipi_virq) {
> -               pr_err("unable to create INTC IRQ mapping\n");
> -               return;
> -       }
> -
> -       virq =3D ipi_mux_create(IPI_MAX, sbi_send_ipi);
> -       if (virq <=3D 0) {
> -               pr_err("unable to create muxed IPIs\n");
> -               irq_dispose_mapping(sbi_ipi_virq);
> -               return;
> -       }
> -
> -       irq_set_chained_handler(sbi_ipi_virq, sbi_ipi_handle);
> -
> -       /*
> -        * Don't disable IPI when CPU goes offline because
> -        * the masking/unmasking of virtual IPIs is done
> -        * via generic IPI-Mux
> -        */
> -       cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_SBI_IPI_STARTING,
> -                         "irqchip/sbi-ipi:starting",
> -                         sbi_ipi_starting_cpu, NULL);
> -
> -       riscv_ipi_set_virq_range(virq, IPI_MAX);
> -       pr_info("providing IPIs using SBI IPI extension\n");
> -
>         /*
>          * Use the SBI remote fence extension to avoid
>          * the extra context switch needed to handle IPIs.
>          */
>         static_branch_enable(&riscv_sbi_for_rfence);
>  }
> +
> +static struct riscv_ipi_device sbi_ipi_device __ro_after_init =3D {
> +       .name           =3D "SBI IPI",
> +       .priority       =3D 0,
> +       .nr_ipi         =3D IPI_MAX,
> +       .irq            =3D RV_IRQ_SOFT,
> +       .startup        =3D sbi_ipi_starting_cpu,
> +       .mux_send       =3D sbi_send_ipi,
> +       /*
> +        * Don't disable IPI when CPU goes offline because
> +        * the masking/unmasking of virtual IPIs is done
> +        * via generic IPI-Mux
> +        */
> +       .teardown       =3D NULL,
> +       .handle         =3D sbi_ipi_handle,
> +       .post_setup     =3D sbi_ipi_post_setup,
> +};
> +
> +void __init sbi_ipi_init(void)
> +{
> +       if (IS_ENABLED(CONFIG_RISCV_SBI_V01) ||
> +           (!sbi_spec_is_0_1() && sbi_probe_extension(SBI_EXT_IPI))) {
> +               riscv_ipi_register(&sbi_ipi_device);
> +               pr_info("Register SBI IPI device\n");
> +       }
> +}
> diff --git a/drivers/irqchip/irq-aclint-sswi.c b/drivers/irqchip/irq-acli=
nt-sswi.c
> index 34572db94f3d..11206bfff158 100644
> --- a/drivers/irqchip/irq-aclint-sswi.c
> +++ b/drivers/irqchip/irq-aclint-sswi.c
> @@ -16,7 +16,6 @@
>  #include <asm/sbi.h>
>  #include <asm/vendorid_list.h>
>
> -static int sswi_ipi_virq __ro_after_init;
>  static DEFINE_PER_CPU(void __iomem *, sswi_cpu_regs);
>
>  static void aclint_sswi_ipi_send(unsigned int cpu)
> @@ -43,22 +42,33 @@ static void aclint_sswi_ipi_handle(struct irq_desc *d=
esc)
>         chained_irq_exit(chip, desc);
>  }
>
> -static int aclint_sswi_starting_cpu(unsigned int cpu)
> +static int aclint_sswi_starting_cpu(unsigned int cpu, int irq)
>  {
> -       enable_percpu_irq(sswi_ipi_virq, irq_get_trigger_type(sswi_ipi_vi=
rq));
> +       enable_percpu_irq(irq, irq_get_trigger_type(irq));
>
>         return 0;
>  }
>
> -static int aclint_sswi_dying_cpu(unsigned int cpu)
> +static int aclint_sswi_dying_cpu(unsigned int cpu, int irq)
>  {
>         aclint_sswi_ipi_clear();
>
> -       disable_percpu_irq(sswi_ipi_virq);
> +       disable_percpu_irq(irq);
>
>         return 0;
>  }
>
> +static struct riscv_ipi_device sswi_ipi_device __ro_after_init =3D {
> +       .name           =3D "ACLINT SSWI",
> +       .priority       =3D 10,
> +       .nr_ipi         =3D IPI_MAX,
> +       .irq            =3D RV_IRQ_SOFT,
> +       .mux_send       =3D aclint_sswi_ipi_send,
> +       .startup        =3D aclint_sswi_starting_cpu,
> +       .teardown       =3D aclint_sswi_dying_cpu,
> +       .handle         =3D aclint_sswi_ipi_handle,
> +};
> +
>  static int __init aclint_sswi_parse_irq(struct fwnode_handle *fwnode, vo=
id __iomem *reg)
>  {
>         u32 contexts =3D of_irq_count(to_of_node(fwnode));
> @@ -102,9 +112,7 @@ static int __init aclint_sswi_parse_irq(struct fwnode=
_handle *fwnode, void __iom
>
>  static int __init aclint_sswi_probe(struct fwnode_handle *fwnode)
>  {
> -       struct irq_domain *domain;
>         void __iomem *reg;
> -       int virq, rc;
>
>         if (!is_of_node(fwnode))
>                 return -EINVAL;
> @@ -116,45 +124,7 @@ static int __init aclint_sswi_probe(struct fwnode_ha=
ndle *fwnode)
>         }
>
>         /* Parse SSWI setting */
> -       rc =3D aclint_sswi_parse_irq(fwnode, reg);
> -       if (rc < 0)
> -               return rc;
> -
> -       /* If mulitple SSWI devices are present, do not register irq agai=
n */
> -       if (sswi_ipi_virq)
> -               return 0;
> -
> -       /* Find riscv intc domain and create IPI irq mapping */
> -       domain =3D irq_find_matching_fwnode(riscv_get_intc_hwnode(), DOMA=
IN_BUS_ANY);
> -       if (!domain) {
> -               pr_err("%pfwP: Failed to find INTC domain\n", fwnode);
> -               return -ENOENT;
> -       }
> -
> -       sswi_ipi_virq =3D irq_create_mapping(domain, RV_IRQ_SOFT);
> -       if (!sswi_ipi_virq) {
> -               pr_err("unable to create ACLINT SSWI IRQ mapping\n");
> -               return -ENOMEM;
> -       }
> -
> -       /* Register SSWI irq and handler */
> -       virq =3D ipi_mux_create(IPI_MAX, aclint_sswi_ipi_send);
> -       if (virq <=3D 0) {
> -               pr_err("unable to create muxed IPIs\n");
> -               irq_dispose_mapping(sswi_ipi_virq);
> -               return virq < 0 ? virq : -ENOMEM;
> -       }
> -
> -       irq_set_chained_handler(sswi_ipi_virq, aclint_sswi_ipi_handle);
> -
> -       cpuhp_setup_state(CPUHP_AP_IRQ_ACLINT_SSWI_STARTING,
> -                         "irqchip/aclint-sswi:starting",
> -                         aclint_sswi_starting_cpu,
> -                         aclint_sswi_dying_cpu);
> -
> -       riscv_ipi_set_virq_range(virq, IPI_MAX);
> -
> -       return 0;
> +       return aclint_sswi_parse_irq(fwnode, reg);
>  }
>
>  /* generic/MIPS variant */
> @@ -166,8 +136,9 @@ static int __init generic_aclint_sswi_probe(struct fw=
node_handle *fwnode)
>         if (rc)
>                 return rc;
>
> -       /* Announce that SSWI is providing IPIs */
> -       pr_info("providing IPIs using ACLINT SSWI\n");
> +       pr_info("%pfwP: Register ACLINT SSWI IPI device\n", fwnode);
> +
> +       riscv_ipi_register(&sswi_ipi_device);
>
>         return 0;
>  }
> @@ -198,8 +169,10 @@ static int __init thead_aclint_sswi_probe(struct fwn=
ode_handle *fwnode)
>         if (rc)
>                 return rc;
>
> +       riscv_ipi_register(&sswi_ipi_device);
> +
>         /* Announce that SSWI is providing IPIs */
> -       pr_info("providing IPIs using THEAD ACLINT SSWI\n");
> +       pr_info("%pfwP: Register THEAD ACLINT SSWI IPI device\n", fwnode)=
;
>
>         return 0;
>  }
> diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/ir=
q-riscv-imsic-early.c
> index 06726a062b75..b668ee64ddbf 100644
> --- a/drivers/irqchip/irq-riscv-imsic-early.c
> +++ b/drivers/irqchip/irq-riscv-imsic-early.c
> @@ -58,31 +58,10 @@ static void imsic_ipi_dying_cpu(void)
>         /* Disable IPIs for current CPU. */
>         __imsic_id_clear_enable(IMSIC_IPI_ID);
>  }
> -
> -static int __init imsic_ipi_domain_init(void)
> -{
> -       int virq;
> -
> -       if (imsic_noipi)
> -               return 0;
> -
> -       /* Create IMSIC IPI multiplexing */
> -       virq =3D ipi_mux_create(IPI_MAX, imsic_ipi_send);
> -       if (virq <=3D 0)
> -               return virq < 0 ? virq : -ENOMEM;
> -
> -       /* Set vIRQ range */
> -       riscv_ipi_set_virq_range(virq, IPI_MAX);
> -
> -       /* Announce that IMSIC is providing IPIs */
> -       pr_info("%pfwP: providing IPIs using interrupt %d\n", imsic->glob=
al.fwnode, IMSIC_IPI_ID);
> -
> -       return 0;
> -}
>  #else
> +static void imsic_ipi_send(unsigned int cpu) { }
>  static void imsic_ipi_starting_cpu(void) { }
>  static void imsic_ipi_dying_cpu(void) { }
> -static int __init imsic_ipi_domain_init(void) { return 0; }
>  #endif
>
>  /*
> @@ -139,13 +118,13 @@ static void imsic_hw_states_init(void)
>         imsic_local_delivery(true);
>  }
>
> -static int imsic_starting_cpu(unsigned int cpu)
> +static int imsic_starting_cpu(unsigned int cpu, int irq)
>  {
>         /* Mark per-CPU IMSIC state as online */
>         imsic_state_online();
>
>         /* Enable per-CPU parent interrupt */
> -       enable_percpu_irq(imsic_parent_irq, irq_get_trigger_type(imsic_pa=
rent_irq));
> +       enable_percpu_irq(irq, irq_get_trigger_type(irq));
>
>         /* Initialize the IMSIC registers to enable the interrupt deliver=
y */
>         imsic_hw_states_init();
> @@ -153,7 +132,7 @@ static int imsic_starting_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int imsic_dying_cpu(unsigned int cpu)
> +static int imsic_dying_cpu(unsigned int cpu, int irq)
>  {
>         /* Cleanup IPIs */
>         imsic_ipi_dying_cpu();
> @@ -166,6 +145,59 @@ static int imsic_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> +static int imsic_parent_starting_cpu(unsigned int cpu)
> +{
> +       return imsic_starting_cpu(cpu, imsic_parent_irq);
> +}
> +
> +static int imsic_parent_dying_cpu(unsigned int cpu)
> +{
> +       return imsic_dying_cpu(cpu, imsic_parent_irq);
> +}
> +
> +static void __init imsic_setup_parent_irq(void)
> +{
> +       int rc;
> +
> +       imsic_noipi =3D true;
> +
> +       /* Setup chained handler to the parent domain interrupt */
> +       irq_set_chained_handler(imsic_parent_irq, imsic_handle_irq);
> +
> +       /*
> +        * Setup cpuhp state (must be done after setting imsic_parent_irq=
)
> +        *
> +        * Don't disable per-CPU IMSIC file when CPU goes offline
> +        * because this affects IPI and the masking/unmasking of
> +        * virtual IPIs is done via generic IPI-Mux
> +        */
> +       rc =3D cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IMSIC_STARTING,
> +                              "irqchip/riscv/imsic:starting",
> +                              imsic_parent_starting_cpu, imsic_parent_dy=
ing_cpu);
> +       if (rc) {
> +               irq_set_chained_handler(imsic_parent_irq, NULL);
> +               pr_err("%pfwP: failed to set up parent IRQ: %d\n", imsic-=
>global.fwnode, rc);
> +       }
> +}
> +
> +static void __init imsic_ipi_post_setup(bool selected)
> +{
> +       if (!selected)
> +               imsic_setup_parent_irq();
> +}
> +
> +static struct riscv_ipi_device imsic_ipi_device __ro_after_init =3D {
> +       .name           =3D "IMSIC",
> +       .priority       =3D 100,
> +       .nr_ipi         =3D IPI_MAX,
> +       .irq            =3D RV_IRQ_EXT,
> +       .mux_send       =3D imsic_ipi_send,
> +       .startup        =3D imsic_starting_cpu,
> +       .teardown       =3D imsic_dying_cpu,
> +       .handle         =3D imsic_handle_irq,
> +       .post_setup     =3D imsic_ipi_post_setup,
> +};
> +
>  static int imsic_pm_notifier(struct notifier_block *self, unsigned long =
cmd, void *v)
>  {
>         switch (cmd) {
> @@ -199,27 +231,18 @@ static int __init imsic_early_probe(struct fwnode_h=
andle *fwnode)
>                 return -ENOENT;
>         }
>
> -       /* Initialize IPI domain */
> -       rc =3D imsic_ipi_domain_init();
> -       if (rc) {
> -               pr_err("%pfwP: Failed to initialize IPI domain\n", fwnode=
);
> +       rc =3D cpu_pm_register_notifier(&imsic_pm_notifier_block);
> +       if (rc)
>                 return rc;
> +
> +       if (IS_ENABLED(CONFIG_SMP) && !imsic_noipi) {
> +               riscv_ipi_register(&imsic_ipi_device);
> +               pr_info("%pfwP: Register IMSIC IPI device\n", fwnode);
> +       } else {
> +               imsic_setup_parent_irq();
>         }
>
> -       /* Setup chained handler to the parent domain interrupt */
> -       irq_set_chained_handler(imsic_parent_irq, imsic_handle_irq);
> -
> -       /*
> -        * Setup cpuhp state (must be done after setting imsic_parent_irq=
)
> -        *
> -        * Don't disable per-CPU IMSIC file when CPU goes offline
> -        * because this affects IPI and the masking/unmasking of
> -        * virtual IPIs is done via generic IPI-Mux
> -        */
> -       cpuhp_setup_state(CPUHP_AP_IRQ_RISCV_IMSIC_STARTING, "irqchip/ris=
cv/imsic:starting",
> -                         imsic_starting_cpu, imsic_dying_cpu);
> -
> -       return cpu_pm_register_notifier(&imsic_pm_notifier_block);
> +       return 0;
>  }
>
>  static int __init imsic_early_dt_init(struct device_node *node, struct d=
evice_node *parent)
> diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
> index 1b6dba159bb2..a9167e40b7b8 100644
> --- a/include/linux/cpuhotplug.h
> +++ b/include/linux/cpuhotplug.h
> @@ -143,9 +143,8 @@ enum cpuhp_state {
>         CPUHP_AP_IRQ_EIOINTC_STARTING,
>         CPUHP_AP_IRQ_AVECINTC_STARTING,
>         CPUHP_AP_IRQ_SIFIVE_PLIC_STARTING,
> -       CPUHP_AP_IRQ_ACLINT_SSWI_STARTING,
>         CPUHP_AP_IRQ_RISCV_IMSIC_STARTING,
> -       CPUHP_AP_IRQ_RISCV_SBI_IPI_STARTING,
> +       CPUHP_AP_IRQ_RISCV_IPI_MUX_STARTING,
>         CPUHP_AP_ARM_MVEBU_COHERENCY,
>         CPUHP_AP_PERF_X86_AMD_UNCORE_STARTING,
>         CPUHP_AP_PERF_X86_STARTING,
> --
> 2.56.1
>
