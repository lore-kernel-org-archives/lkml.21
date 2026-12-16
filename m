Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406484;
	b=Qbk3CvnCoswPPm/6loHwmaot/VG8e5gAcGRJZrYX7pVofn4wknVZVPnnEe+BuZ0Jnbez
	 0bLujsIQ8fH3eWcoAl4EJsV4aYPPZO3gB0j9uRxMWGsH0hUVWpVYGb2F5rK2me6oxV2Dw
	 vIrBxPNoHE7ArZEAxEXsRAge9//KOCFowhnyepMqVhT7Ot7sQItGQX8RNZpCkvJVLBvWN
	 h7nCdt2uabFkRL+UuXLlVsVIGMrOde3a630DLdYl5nBRbRpdG+UX0B8VEGHjo4J06DfwZ
	 dNJ+Qi05xnHqlMywfy6lkC8bIgVlWDx6TJHynQkyLkEkyVFS7k2uhP74uiN51yefTjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
	b=DRf4mJrfqppMzi+7x4ItR9eSrcbqE/LpY2P5pS4hdRQEfzd63P37Lgx9qO8YNdeY8nVp
	 zohxRw0odVta45TbO9kHv0NRd7lkeKiF8iKTUGR55mVX3/NJSqbxxY2y0I6/KRdR7YskL
	 Bh1qqMU3M7gUiV/R9ofFsyvclaR4nqShABhml+JH6aDMTeB0b18QGQ353gX/arkkuE2GB
	 QDefiDsXuGDQR8pa8eWv0NziDNVlLrkQVgJ6UBC3cOV6IGEEOhznihSpNFDi24tlALeu3
	 DJfWxFSTrIYsrwi00o2ye9VLQQT0ThO5IJQgh3uuMw+jn358fjOpy1/ITryYWb2u5eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNJrn+2M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E998606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E998606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNJrn+2M
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1081662fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406483; cv=none;
        d=google.com; s=arc-20260327;
        b=KJ8y0+NGvqBuhSIWi1KG3W/1hTipohQ1i8Fhv+Jz86Pacts6KlzODNkv8f3QtOw7fc
         /7/LRHc7fEgguuZTskHJkLuRrxujSIxk+OP590p/bWWD8gPLCgku4dQWVdmuQLSkazWi
         MezpFwD13gFpu/3XRaCeMe0AGdWTJuWxydMFIgAyRAhheM8Eti7shY+t+06eJ8XMrsZF
         LTIioLrFizn9CdigA06rGsgB3LOtj6J+/S+luICXydg3q1pJAPbj5ZwF+urU2qXikA4T
         EdW9RFJ/bmiXHXlsn0SVonQHeROhXo4Dg5qrrpuKvNace6hGKw0HFLEvuphClBT9Xkwc
         SkuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
        fh=HcGhADjaCZpPDoJKl0y7wq7HwNLpoN8nKugLXNl6WE0=;
        b=IT7Ao8GgK6oA9M0dvImxe47YujNsa5ScHua4IVY79uyIsGEy6amOZBJ1i464IKdPUl
         9/ORCc09oNSOK7m+th2mgHYjjdtsEKQ22FITAa5NanjfdKUnDrqHCo4BfNlUDmLgK9U8
         UDB9uIPA7BpjePKbWvQUw/nd3DsnWJ3pp/PnDp/ONx6EvyeIdVWQnGxnxHwvudYZZkOY
         PXshF3jmy/hGrGICb3wWFULow98L7gn98JW6/uN7yhhp6d7UaaMU+s6sR7l1WhQ1/cPd
         UoNe72FAkPA9uXMBegBN4QILmxHawFTSVJ3Sh4gcwFfLLA5AS9HTTLrXVBcIMaQQ3OVK
         1kmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406483; x=1798011283; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
        b=gNJrn+2MvEigSSx1XJC0dJ5Mx993JGrLSdC28omM3FaMtWfzxVF5syfz85/5MAh1ON
         mIxbTEyfINAgNzMg40Rd31slgm4m9g8BJ9jQTGObgmJbJ/iF38rz5TYfA9LDMqqSrZ4m
         aUP37HGrwcZxs2ODPqoqPJ9LGDTOPCpyyZSIcatKKb2dJ7I3hWcwFjGjERjRzNNoA5IX
         vuX+568vVSr8jzqYPOBVmUxpfTIUaFZGDI4dIuryuY7MWRHaywWZ3AQiK5tnLyE4CX7B
         VCPesU0LqYBv95x24qzaO1aWarTy16yrIWB/k2fgMeDDwKg3aIQSgxp5xxbuvknUDmH3
         Y95A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406483; x=1798011283;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GCKiJJv/+B5uCgK8YCpbNVD9GRB0zjwmx+A6JePSvTo=;
        b=iZOWgdmbMXugnQwcAAJixHwGRrRtyDehEXaYUSW/ye3JKzfuen7+k1nnYyF9BxTYit
         Pf9CeaOyPZ9/U2HocxCO9wlom8TNrVDb3LwP9NYOPFGAuxQYTikiynzBVW2Snhxp+VTG
         PYPFmkDIhoBK3OM9qnQLTX+fZDu8yCu/59a2rtD8rGH3S5B+llcY3o5Bl6jVKlAYBZ69
         e+hdIThAUAjoqO/lruUzTww1CxbL5gJosfSaCviGQv4ZRef8MeeFeAEsayDb2mhOuLyp
         F69nBZW89lrk36bXJNjuh0chKR2ldTv6lN7ZLP0lPUMeSFbUOeO+sK5A2WvBxFSWmI2h
         1V9A==
X-Forwarded-Encrypted: i=1; AL+hErGWNPIC3KQkVVlNxfec3YA6/9VoffxhF4huChicds5y7hShBIgUMau/j53LNJG7JWd4wj98yB1UgXj5EQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2ogVRj/ebhAiChiUH2kHP412ZqGxHPYpw1ggwOe3dOtNl2ON2
	szhxP5F/ItYVKN5yx4XKoQqyKENhP4fSfIglDKL3WKI5yx4MP+5X5ibi8yLEy/fzhFf0ZvPTabr
	FGemf8MCWeXuhz9YhQjH+aR+NIHywOY8=
X-Gm-Gg: AZFdTZdoUnpYtyBJsYhiz6r/tj1zWTkSdazHXfHCVH05iyaa2bsMXIl1wF8jVaDzCqu
	YWSQuk3GES+lvLB/ygJfPlPvFxHp4ignjL0ibvuGVYznW7iWdGhPl0csdC8J1y5M58TPSpCfz5A
	NU6EtUmQTrv/oAQB2gN+9f7ojQoHaUvDojMXdjlRXc2ZhGRuhCkdEur/0DDfXyt4cE7zePc5pTR
	iEfoVBbYgQW9F98y2/QDZPs9vkgPdJfDV6iP5HqfW7xQAdZIbaUJFZ4qwzptETuXhli4CEyLDAU
	Jgh+TmVg15YZ87ixoQgVObnfICAbUXF0JQe0ma1SleaoqqZKq+tFJ/mF76J0muDp1JXSl1IrP6R
	K8TuinyKGJeGYuRStpxS36nK6kFdfFsP9gOm7gCCuGF9Q1FTYHVA9Rhf9M4znGZNI+D4uXkYejT
	6W0j+DzdwzBM5d2nnsNjn5+93YP9Nqa2LJjZZiizDnS4T+Z+8=
X-Received: by 2002:a05:6871:5d02:b0:4a7:2473:8688 with SMTP id
 586e51a60fabf-5091d552299mr1356256fac.5.1797406482947; Tue, 15 Dec 2026
 23:34:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-4-wafgo01@gmail.com>
In-Reply-To: <20261215223908.177979-4-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:34:06 -0800
X-Gm-Features: Aa3M54pVS9bFDjlthOPU19wFMExY2MV3dnSAxscg4twlRohqB5rCPEAq1W6o1IY
Message-ID: <CABOQOSVEtSNQQ-F_yh+XT-2P9oEr5cGtoYo_xmqhgxhFLZVkoA@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 03/10] bcma: host_soc: Add support for an
 embedded WLAN bus
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel <arend.vanspriel@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 14:39, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> The BCM47622 has two WLAN slices, each one a bcma bus with its own
> ChipCommon. These ChipCommon cores have no flash, GPIO, watchdog or
> SPROM that we can use. Add an embedded_wlan flag to the bus and skip
> these parts when it is set. The flag comes from the match data of the
> platform driver. The compatible itself is added later, when the bus
> can be scanned.
>
> Also update the help text of BCMA_HOST_SOC, it is not only for BCM47XX.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  drivers/bcma/Kconfig             |  4 ++--
>  drivers/bcma/driver_chipcommon.c |  7 ++++---
>  drivers/bcma/host_soc.c          | 10 ++++++++++
>  drivers/bcma/main.c              | 28 ++++++++++++++++++----------
>  include/linux/bcma/bcma.h        |  5 +++++
>  5 files changed, 39 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/bcma/Kconfig b/drivers/bcma/Kconfig
> index b9558ff20830..3c0334b463f5 100644
> --- a/drivers/bcma/Kconfig
> +++ b/drivers/bcma/Kconfig
> @@ -33,8 +33,8 @@ config BCMA_HOST_SOC
>         depends on HAS_IOMEM
>         help
>           Host interface for a Broadcom AIX bus directly mapped into
> -         the memory. This only works with the Broadcom SoCs from the
> -         BCM47XX line.
> +         the memory. This works with the Broadcom BCM47XX and BCM5301X
> +         SoCs and with the WLAN subsystem of the BCM47622.
This should probably be more generic, since the AX core exists in more
than just bcm47622. Try to figure out what would be the best way to
name it. Maybe BCMBCA or BCM67XX?
>
>           If unsure, say N
>
> diff --git a/drivers/bcma/driver_chipcommon.c b/drivers/bcma/driver_chipcommon.c
> index ca268dfcb1e4..781334982c78 100644
> --- a/drivers/bcma/driver_chipcommon.c
> +++ b/drivers/bcma/driver_chipcommon.c
> @@ -184,7 +184,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
>         if (cc->capabilities & BCMA_CC_CAP_PMU)
>                 bcma_pmu_early_init(cc);
>
> -       if (bus->hosttype == BCMA_HOSTTYPE_SOC)
> +       if (bus->hosttype == BCMA_HOSTTYPE_SOC && !bus->embedded_wlan)
>                 bcma_core_chipcommon_flash_detect(cc);
>
>         cc->early_setup_done = true;
> @@ -192,6 +192,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
>
>  void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
>  {
> +       struct bcma_bus *bus = cc->core->bus;
>         u32 leddc_on = 10;
>         u32 leddc_off = 90;
>
> @@ -200,7 +201,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
>
>         bcma_core_chipcommon_early_init(cc);
>
> -       if (cc->core->id.rev >= 20) {
> +       if (cc->core->id.rev >= 20 && !bus->embedded_wlan) {
>                 u32 pullup = 0, pulldown = 0;
>
>                 if (cc->core->bus->chipinfo.id == BCMA_CHIP_ID_BCM43142) {
> @@ -217,7 +218,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
>         if (cc->capabilities & BCMA_CC_CAP_PCTL)
>                 bcma_err(cc->core->bus, "Power control not implemented!\n");
>
> -       if (cc->core->id.rev >= 16) {
> +       if (cc->core->id.rev >= 16 && !bus->embedded_wlan) {
>                 if (cc->core->bus->sprom.leddc_on_time &&
>                     cc->core->bus->sprom.leddc_off_time) {
>                         leddc_on = cc->core->bus->sprom.leddc_on_time;
> diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
> index 50816d7bda2a..c2562f177331 100644
> --- a/drivers/bcma/host_soc.c
> +++ b/drivers/bcma/host_soc.c
> @@ -9,6 +9,7 @@
>  #include "scan.h"
>  #include <linux/slab.h>
>  #include <linux/module.h>
> +#include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/bcma/bcma.h>
>  #include <linux/bcma/bcma_soc.h>
> @@ -165,6 +166,10 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
>         .awrite32       = bcma_host_soc_awrite32,
>  };
>
> +struct bcma_host_soc_data {
> +       bool embedded_wlan;
> +};
> +
>  int __init bcma_host_soc_register(struct bcma_soc *soc)
>  {
>         struct bcma_bus *bus = &soc->bus;
> @@ -205,6 +210,7 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
>         struct device *dev = &pdev->dev;
>         struct device_node *np = dev->of_node;
>         struct bcma_bus *bus;
> +       const struct bcma_host_soc_data *data;
>         int err;
>
>         /* Alloc */
> @@ -223,6 +229,10 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
>         bus->hosttype = BCMA_HOSTTYPE_SOC;
>         bus->ops = &bcma_host_soc_ops;
>
> +       data = of_device_get_match_data(dev);
> +       if (data)
> +               bus->embedded_wlan = data->embedded_wlan;
> +
>         /* Initialize struct, detect chip */
>         bcma_init_bus(bus);
>
> diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
> index 72f045e6ed51..4b35604260b7 100644
> --- a/drivers/bcma/main.c
> +++ b/drivers/bcma/main.c
> @@ -348,6 +348,10 @@ static int bcma_register_devices(struct bcma_bus *bus)
>                         bcma_err(bus, "Error registering NAND flash\n");
>         }
>  #endif
> +
> +       if (bus->embedded_wlan)
> +               return 0;
> +
>         err = bcma_gpio_init(&bus->drv_cc);
>         if (err == -ENOTSUPP)
>                 bcma_debug(bus, "GPIO driver not activated\n");
> @@ -421,11 +425,13 @@ int bcma_bus_register(struct bcma_bus *bus)
>         }
>
>         /* Try to get SPROM */
> -       err = bcma_sprom_get(bus);
> -       if (err == -ENOENT) {
> -               bcma_err(bus, "No SPROM available\n");
> -       } else if (err)
> -               bcma_err(bus, "Failed to get SPROM: %d\n", err);
> +       if (!bus->embedded_wlan) {
> +               err = bcma_sprom_get(bus);
> +               if (err == -ENOENT)
> +                       bcma_err(bus, "No SPROM available\n");
> +               else if (err)
> +                       bcma_err(bus, "Failed to get SPROM: %d\n", err);
> +       }
>
>         /* Init CC core */
>         core = bcma_find_core(bus, bcma_cc_core_id(bus));
> @@ -488,11 +494,13 @@ void bcma_bus_unregister(struct bcma_bus *bus)
>  {
>         int err;
>
> -       err = bcma_gpio_unregister(&bus->drv_cc);
> -       if (err == -EBUSY)
> -               bcma_err(bus, "Some GPIOs are still in use.\n");
> -       else if (err)
> -               bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
> +       if (!bus->embedded_wlan) {
> +               err = bcma_gpio_unregister(&bus->drv_cc);
> +               if (err == -EBUSY)
> +                       bcma_err(bus, "Some GPIOs are still in use.\n");
> +               else if (err)
> +                       bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
> +       }
>
>         bcma_core_chipcommon_b_free(&bus->drv_cc_b);
>
> diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
> index 17fc50190014..f71e96b53121 100644
> --- a/include/linux/bcma/bcma.h
> +++ b/include/linux/bcma/bcma.h
> @@ -343,6 +343,11 @@ struct bcma_bus {
>         bool host_is_pcie2; /* Used for BCMA_HOSTTYPE_PCI only */
>         struct pci_dev *host_pci; /* PCI bus pointer (BCMA_HOSTTYPE_PCI only) */
>
> +       /* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
> +        * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
> +        */
> +       bool embedded_wlan;
Can you explain the comment? Other SoCs bcma could support might also
have embedded wlan.
> +
>         struct bcma_chipinfo chipinfo;
>
>         struct bcma_boardinfo boardinfo;
> --
> 2.56.1
>
