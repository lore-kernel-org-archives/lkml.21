Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796543915;
	b=2JhtQjEJBNzwZJv8AvS3jcmt4uMKFfs2lWwi06fQ/LxUnAOjCY+dv8uuqL5KcuHu+ST6
	 TsG6tOWlMBD9wQ7J/eLLVYthWpYg3QLWPTSv+uVSVkv2FlS8umV73HNGBGdKRXx7pnVqf
	 TVRgWrXRToon2Lkl5R5jKQz5XHdjdJHcSTu+z1FabTrhA41EIw5U/oly5qtVxC0qvNCRM
	 4riEoijPYyByIryhgVRq3/2zeHY8c6Ye2vCyDEOBhKnOYbxPtFQwanzIiL8CgqJ+ANdXs
	 +Abf4Q4fKk5FUOdTPWhiYXgSGNn8mzGjYsQ4fHHU77I0w9sSMIPIpn0WvH0yInf1Kkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=19AT0IKmzQtOQc0DDCuuoKXbJAK1fyPlSKrorBHdX1s=;
	b=FbD0Yh0qLZPUUWMGkTQHhyvOY4/XgS37kngJyLD3AiprxHQZ3CJi6c6TRWSxMw1gnOe+
	 ClXWMwu/LHmsYvCbmWua5wDEBja8xV1iJSQXq4x5VtPdUIIk27CJNc5XoKpqW1wQdhqHa
	 rJimUoatJntH1UTNiEZySBYqx2ps48wgsus1B1X/uT37bHMpsvumEWTrAgaiNaSvzmtUO
	 pA75flsIG+EY5lOSVGpXO8AqfxfaLuwkzaYptyYAIqB7o/zmWQlqKRo9zPEqmr8P2kQLL
	 0HNK2b85B+cX8eQGrW4ejYsSz32it6DENIGVETXDbSpcCVMJyOQdxEiwFBLZmYHEPdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAMXzn1w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17673606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17673606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAMXzn1w
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b7b706946so966657eaf.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796543913; cv=none;
        d=google.com; s=arc-20260327;
        b=ARzfecOuYIC57otJMIpoDS0I9hB6mNR0h+A6OxL/YLtbR0UOaitRYHD4HlpaPBZzNF
         nSuOtssK6Y3IV81zx6C6iw1T81QAuX7FhQxOokB+ZkAMAqcmnI99aH3YEKV6ssKaySPN
         Fnxgx/LRh5xJVAoo00G1VaqvK4N/L/G5E8uMJx6xLITw0T1n57g5DO2MMBbHsDMMSNo7
         WivNDSx3s+OYw81/ku5QBfdVUEvrnZXn3ZuufyzkEKrJ7inOZYJfGmbacU9vczuPovj3
         2adrwA5hNtFiAEbxbO885U54zktuFl2aQZmAUQjjFa7UFysiVHZzXB8QEzuNtiRdfyWX
         +DWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=19AT0IKmzQtOQc0DDCuuoKXbJAK1fyPlSKrorBHdX1s=;
        fh=dUtr+wVL+TnYb+thppO55cOpKVIjtpVe1gi2ZO+Biws=;
        b=TT1tdmB1MhHsYMo1hZPPYJNYhxm5y4PKuJ4Fhbiw9kFpkkqEIJmpDNGxuVAEDFmHyb
         UIynciTeQ7keYaWrnBVMalVdQiW1Izz3HRBGIGdgh8kMYgAJaFe3XL93ALynX2oMMB8E
         HkkyN8xAQLO97Gt2hcVpWMQKj907SNiwpU20D0M7JQvRmPxOl6+2gGhlDWmBChpcjyGr
         5y/11Gv0ueIaVyw0J6CAu4gVLwv28Ts0FkiHz6pN+TX4lm51mLAP3+Ak1fB1deJSy7Mo
         CjLhUpxeaXRZZTG+bwA3cVCSF2K8GUa72L2e3LYMEL1cKvAO/ypKvMEKOLacPSzeaSGM
         uIBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796543913; x=1797148713; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=19AT0IKmzQtOQc0DDCuuoKXbJAK1fyPlSKrorBHdX1s=;
        b=uAMXzn1wy1LkcLogMULChZyTGS7WM0r+dLzCQ18ZoPjb5tOxJ7eUfOq60S10Gmjxu1
         UOGuelGStKOSP3bIo9KwVO1pPJsRyWk05dm8sCa98J1RA+9VazW5yUDzfLQfOT0KvVoO
         7b7kjMm9Y8gqUdO4tuScqXtREHA77NcJsh9RgztmqXH00CJruLu0vNCFA41b5wS5IfA5
         AuHr1jPGM+ScDgOELZHH8573XGNuiQs3USDz/Q3RU7xC4uj6C5KpNLXT1OMaodTYGaHq
         Ntx+J+EHgX6RLVkJVND38Si6CTmxZuAOEf71L1ZTDRzaa1SjU+DuhBSdFiasgLkpqoLe
         fISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796543913; x=1797148713;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=19AT0IKmzQtOQc0DDCuuoKXbJAK1fyPlSKrorBHdX1s=;
        b=y06OGmMqUMDQo6/HKImmCTfSrTs9K9G1FHiAgxK0yIzh/qhN3d7p9HGY8KXs+IFaW3
         yRScM1tYhDHD5k8rzb6ZLaxfviWuUrP/O+aupDByrv/G3HnugTtYVX9CIrSemAJwhJ/Z
         /QT23WKgPWvqeouJhBEihwwgzCSHnDwHANMULW1Cnr2/LCHXHz/AKFwhk4L2H3muZVJb
         19ysJ6QEvv4WY0Pe39WwYDwjHmIi/rU/fud9iS7nj9SNAV5rrMZK/rcy01aE87DKwkdG
         M3cTE00x6YMI9IH12EjT+OAdeaN7QW4JLMEts83fc6dpnaHPac5drao8RyptYQZU6HYR
         XSww==
X-Forwarded-Encrypted: i=1; AL+hErF/eKO7+0U1ev9XkSOZFm8tlMvt/gzkPK2I0z85rPozyfGnfWcO2q7+HRMnMjlhHOI7cVL5f7VRKlDSi6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaZ9WIdNhyNyCPJUIwakA7FYYiLrJME0sUudPN5mia+WsGhhXI
	rWjgSwnHgPpxvCb7sXPkCT/bwHsd+uwTbkT4xbPxoRLncX73w0Xqr8+wgqgqwU+qrwH2a+UwzMX
	pVpfas4Bfxu7dWNc/oLL+H4G7O+wrjyIAhBCGjwjWxQ==
X-Gm-Gg: AZFdTZeIxjmsVGvA3RVh32DXgBmABt2upyNYBlJ4NBkYB0vfBP6qFm4dKbWv60yFmrr
	xr7qgQbI5V9iCPoWP589e62+tiPCY2uBSFjv9cOG549dg4TtrWIe4NsNPVsoSp5hi+1ZkkTPdFJ
	hAliZK1eg02TSLbsXn+jTW8bJwhWUnhGMX4OZaCK/2tKfXTrHUcGr8Rw+uCKL63ewCTQVVXUOoS
	BepDPtfAwqCJIFHOIE2f8Qn1UPxg/681j7Zt09XL8Yye3xCWDIA1ZYfqXEjg7PWj1g0NLp/idKY
	JSXfT4WGFkjwtNgmM43GbibXRDsYghW1bFGBv9vyWukefoSzJjM/C4/jQo86atz82kEEFDeHnym
	j9ECBaxr4pR0Kil5K2iusZfhVL3U3TFdt8NukcE2clbpoJWiQ0dpteayNu/KZXaeGlHXN7L7LwY
	bW56oI4qgiQcg4vwNy6t2H+3uGm5zP69Zjbe0cHP3nd704h2mH1OcR
X-Received: by 2002:a05:6870:7023:b0:4a7:455a:b1a7 with SMTP id
 586e51a60fabf-4e3d70ef067mr5962311fac.37.1796543912786; Sat, 05 Dec 2026
 23:58:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-3-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-3-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:57:56 +0800
X-Gm-Features: Aa3M54qddUCf4hix02XYLuBqlaCe7G5Wam0tvDU5VjjXwwxr9s6w7CccLGmuGgY
Message-ID: <CABOQOSXCj2UjN9m0niGiaYmqKp=yFHjxi12X54fMnW-yhk-6yQ@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 2/2] net: ethernet: broadcom: Add BCMBCA
 SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 15:15, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Add driver for the SYSTEMPORT Ethernet controller in BCM47622 family
> SoCs, e.g. BCM6755.
> UniMAC, RBUF and TBUF are the same as in bcmsysport, but the DMA is not:
> descriptors are in DDR rings, every RX frame has a 32 byte status block
> in front and TX completion is written by HW to memory. So it is a
> separate driver, it shares only unimac.h.
>
> Register setup is taken from the vendor driver. Two things I found on
> HW: the ring indexes survive a soft reset and are cleared only by the
> TOPCTRL flush, and the TX doorbell is not cleared by it. The TX ring is
> enabled only after the doorbell is reset, otherwise TX hangs after
> ifdown/ifup.
>
> Only one RX queue and one TX ring for now, no Broadcom tag.
>
> Tested on ASUS RT-AX56U WAN port.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  MAINTAINERS                                   |   7 +
>  drivers/net/ethernet/broadcom/Kconfig         |  13 +
>  drivers/net/ethernet/broadcom/Makefile        |   1 +
>  .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
>  4 files changed, 912 insertions(+)
>  create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 84cb98ef4..b04b4ca21 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -5444,6 +5444,13 @@ N:       bcm[9]?6856
>  N:     bcm[9]?6858
>  N:     bcm[9]?6878
>
> +BROADCOM BCMBCA SYSTEMPORT ETHERNET DRIVER
> +M:     Wadim Mueller <wafgo01@gmail.com>
> +L:     netdev@vger.kernel.org
> +S:     Maintained
> +F:     Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> +F:     drivers/net/ethernet/broadcom/bcmbca_sysport.c
> +
>  BROADCOM BDC DRIVER
>  M:     Justin Chen <justin.chen@broadcom.com>
>  M:     Al Cooper <alcooperx@gmail.com>
> diff --git a/drivers/net/ethernet/broadcom/Kconfig b/drivers/net/ethernet/broadcom/Kconfig
> index f0bac0dd1..c5bbfdc49 100644
> --- a/drivers/net/ethernet/broadcom/Kconfig
> +++ b/drivers/net/ethernet/broadcom/Kconfig
> @@ -52,6 +52,19 @@ config B44_PCI
>         depends on B44_PCI_AUTOSELECT && B44_PCICORE_AUTOSELECT
>         default y
>
> +config BCMBCA_SYSPORT
> +       tristate "Broadcom BCMBCA SYSTEMPORT Ethernet support"
> +       depends on ARCH_BCMBCA || COMPILE_TEST
> +       depends on HAS_DMA
> +       select PHYLINK
> +       help
> +         Driver for the SYSTEMPORT Ethernet controller in Broadcom BCA SoCs
> +         of the BCM47622 family, e.g. BCM6755. This is not the same
> +         hardware as the one supported by BCMSYSPORT.
> +
> +         To compile this driver as a module, choose M here: the module
> +         will be called bcmbca_sysport.
> +
>  config BCM4908_ENET
>         tristate "Broadcom BCM4908 internal mac support"
>         depends on ARCH_BCMBCA || COMPILE_TEST
> diff --git a/drivers/net/ethernet/broadcom/Makefile b/drivers/net/ethernet/broadcom/Makefile
> index 10cc1c92e..849250748 100644
> --- a/drivers/net/ethernet/broadcom/Makefile
> +++ b/drivers/net/ethernet/broadcom/Makefile
> @@ -5,6 +5,7 @@
>
>  obj-$(CONFIG_B44) += b44.o
>  obj-$(CONFIG_BCM4908_ENET) += bcm4908_enet.o
> +obj-$(CONFIG_BCMBCA_SYSPORT) += bcmbca_sysport.o
>  obj-$(CONFIG_BCM63XX_ENET) += bcm63xx_enet.o
>  obj-$(CONFIG_BCMGENET) += genet/
>  obj-$(CONFIG_BNX2) += bnx2.o
> diff --git a/drivers/net/ethernet/broadcom/bcmbca_sysport.c b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> new file mode 100644
> index 000000000..27816de88
> --- /dev/null
> +++ b/drivers/net/ethernet/broadcom/bcmbca_sysport.c
> @@ -0,0 +1,891 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Broadcom BCMBCA SYSTEMPORT Ethernet driver (BCM47622 family)
> + *
> + * Only RX queue 0 and TX ring 0 are used, no Broadcom tag offload.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/delay.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/etherdevice.h>
> +#include <linux/interrupt.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/netdevice.h>
> +#include <linux/of.h>
> +#include <linux/of_net.h>
> +#include <linux/phylink.h>
> +#include <linux/platform_device.h>
> +
> +#include "unimac.h"
> +
> +/* Top level control */
> +#define TOPCTRL_RX_FLUSH_CNTL          0x0004
> +#define TOPCTRL_TX_FLUSH_CNTL          0x0008
> +#define  TOPCTRL_FLUSH                 BIT(0)
> +#define TOPCTRL_MISC_CNTL              0x000c
> +#define TOPCTRL_PM_CNTL                        0x0010
> +#define TOPCTRL_TIMER_TICK_CNTL                0x0018
> +#define TOPCTRL_MISC_SWAP_CFG          0x0020
> +#define  SWAP_CFG_SPE_SWAP             GENMASK(13, 12)
> +
> +/* RX checker */
> +#define RXCHK_CONTROL                  0x0300
> +#define  RXCHK_EN                      BIT(0)
> +#define  RXCHK_SKIP_FCS                        BIT(1)
> +#define  RXCHK_BIT19                   BIT(19)
The vendor driver defines this as LLCSNAP_HDR_ERR_ACT, bit 20 as
PPPOE_HDR_ERR_ACT. Better to give the bits a name instead of an opaque
"BIT19"
> +#define  RXCHK_MLT_EN                  BIT(27)
> +#define RXCHK_RSB32BX_CFG1             0x0368
> +#define RXCHK_RSB32BX_CFG2             0x036c
> +
> +/* RX buffer */
> +#define RBUF_CONTROL                   0x0400
> +#define  RBUF_RSB_MODE_MASK            GENMASK(2, 0)
> +#define  RBUF_RSB_MODE_RSB32           0x2
> +#define  RBUF_BAD_PKT_DISCARD          BIT(4)
> +
> +#define SYS_PORT_UMAC_OFFSET           0x0800
> +
> +/* RX DMA */
> +#define RDMA_CONTROL                   0x3080
> +#define  RDMA_EN                       BIT(0)
> +#define  RDMA_RING_CFG                 BIT(1)
> +#define  RDMA_BIT2                     BIT(2)
RING_CFG is a two-bit field (bits 2:1), so GENMASK(2, 1) with
FIELD_PREP() might be better for this.
> +#define RDMA_STATUS                    0x3084
> +#define  RDMA_DISABLED                 BIT(0)
> +#define RDMA_LOCRAM_DESCRING_SIZE(q)   (0x30b0 + (q) * 4)
> +#define  LOCRAM_RING_EN                        BIT(17)
> +#define RDMA_PINDEX(q)                 (0x30f0 + (q) * 4)
> +#define RDMA_CINDEX(q)                 (0x3110 + (q) * 4)
> +#define RDMA_BUFDONE_INTR_CFG(q)       (0x3130 + (q) * 4)
> +#define RDMA_DDR_DESC_RING_START_LO(q) (0x3170 + (q) * 8)
> +#define RDMA_DDR_DESC_RING_START_HI(q) (0x3174 + (q) * 8)
> +#define RDMA_DDR_DESC_RING_SIZE(q)     (0x31b0 + (q) * 4)
> +
> +/* TX DMA */
> +#define TDMA_DESC_RING_CONTROL(r)      (0x4200 + (r) * 4)
> +#define  TDMA_RING_EN                  BIT(1)
> +#define TDMA_DESC_RING_MAX_THRESHOLD(r)        (0x4380 + (r) * 4)
> +#define TDMA_DESC_RING_INTR_CONTROL(r) (0x4400 + (r) * 4)
> +#define TDMA_DESC_RING_PROD_CONS(r)    (0x4480 + (r) * 4)
> +#define TDMA_DESC_RING_MAPPING(r)      (0x4500 + (r) * 4)
> +#define  TDMA_MAPPING_IGNORE_STATUS    BIT(6)
> +#define TDMA_DDR_DESC_RING_START_LO(r) (0x4600 + (r) * 8)
> +#define TDMA_DDR_DESC_RING_START_HI(r) (0x4604 + (r) * 8)
> +#define TDMA_DDR_DESC_RING_SIZE(r)     (0x4700 + (r) * 4)
> +#define TDMA_DDR_DESC_RING_CTRL(r)     (0x4780 + (r) * 4)
> +#define TDMA_DDR_DESC_RING_PUSH_TIMER(r) (0x4800 + (r) * 4)
> +#define TDMA_CONTROL                   0x4884
> +#define  TDMA_EN                       BIT(0)
> +#define  TDMA_SW_BRCM_TAG              BIT(16)
> +#define  TDMA_RING_CFG                 BIT(19)
> +#define  TDMA_CSB_WR_EN                        BIT(28)
> +#define  TDMA_TPD_16B_EN               BIT(29)
> +#define TDMA_STATUS                    0x4888
> +#define  TDMA_DISABLED                 BIT(0)
> +#define TDMA_TIER1_ARB_CTRL(n)         (0x4890 + (n) * 4)
> +#define TDMA_TIER1_ARB_QUEUE_EN(n)     (0x48b0 + (n) * 4)
> +#define TDMA_CSB_INTR_CFG              0x48e8
> +#define TDMA_CSB_ADDR_LO               0x48ec
> +#define TDMA_CSB_ADDR_HI               0x48f0
> +
> +/* INTRL2[0]: RX, INTRL2[1]: TX completion */
> +#define INTRL2(n)                      (0x8200 + (n) * 0x20)
> +#define  INTRL2_CPU_STATUS             0x00
> +#define  INTRL2_CPU_CLEAR              0x08
> +#define  INTRL2_CPU_MASK_SET           0x10
> +#define  INTRL2_CPU_MASK_CLEAR         0x14
> +#define INTC(n)                                (0x8300 + (n) * 0x20)
> +#define  INTC_MAPPING_1                        0x00
> +#define  INTC_MAPPING_0                        0x04
> +#define  INTC_CSB_EN                   0x0c
> +#define  INTC_SEL_RDMA_BUF_DONE                1
> +#define  INTC_SEL_CSB_DONE             2
> +
> +/* TX descriptor, word 1 */
> +#define TX_DESC_LEN                    GENMASK(31, 18)
> +#define TX_DESC_EOP                    BIT(17)
> +#define TX_DESC_SOP                    BIT(16)
> +#define TX_DESC_APP_CRC                        BIT(11)
> +
> +/* RX status block in front of each frame */
> +#define RSB_LEN                                32
> +#define RSB_LEN_OFFSET                 2       /* u16, bits 15:2: RSB + frame, no FCS */
> +#define RSB_FLAGS_OFFSET               0x0e
> +#define  RSB_FLAG_ERROR                        BIT(0)
On my side the first word RSB is a copy of the descriptor status word.
Can you check if this is correct?
> +
> +#define RX_RING_ORDER                  9
> +#define RX_RING_SIZE                   BIT(RX_RING_ORDER)
> +#define TX_RING_ORDER                  9
> +#define TX_RING_SIZE                   BIT(TX_RING_ORDER)
> +#define RX_BUF_SIZE                    2048    /* RDMA_PKTBUF_SIZE reset value */
> +#define RX_BUF_ALLOC                   (RX_BUF_SIZE + \
> +                                        SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
> +#define CSB_SIZE                       128
> +#define NAPI_WEIGHT                    64
> +
> +struct sysport_rx_desc {
> +       __le32 addr;
> +       __le32 status;
> +};
> +
> +struct sysport_tx_desc {
> +       __le32 addr;
> +       __le32 len_status;
> +       __le32 tag;
> +       __le32 vid;
> +};
> +
> +struct sysport_rx_slot {
> +       void *buf;
> +       dma_addr_t dma;
> +};
> +
> +struct sysport_tx_slot {
> +       struct sk_buff *skb;
> +       dma_addr_t dma;
> +       unsigned int len;
> +};
> +
> +struct bcmbca_sysport {
> +       struct net_device *ndev;
> +       struct device *dev;
> +       void __iomem *base;
> +       int irq_rx;
> +       int irq_tx;
> +
> +       struct napi_struct rx_napi;
> +       struct napi_struct tx_napi;
> +
> +       struct sysport_rx_desc *rx_ring;
> +       dma_addr_t rx_ring_dma;
> +       struct sysport_rx_slot rx_slots[RX_RING_SIZE];
> +       u16 rx_cons;
> +
> +       struct sysport_tx_desc *tx_ring;
> +       dma_addr_t tx_ring_dma;
> +       struct sysport_tx_slot tx_slots[TX_RING_SIZE];
> +       u16 tx_prod;
> +       u16 tx_cons;
> +       spinlock_t tx_lock;             /* tx_prod, TX ring */
> +
> +       __le16 *csb;
> +       dma_addr_t csb_dma;
> +
> +       struct phylink *phylink;
> +       struct phylink_config phylink_config;
> +};
> +
> +static u32 sysport_readl(struct bcmbca_sysport *priv, u32 off)
> +{
> +       return readl_relaxed(priv->base + off);
> +}
> +
> +static void sysport_writel(struct bcmbca_sysport *priv, u32 val, u32 off)
> +{
> +       writel_relaxed(val, priv->base + off);
> +}
> +
> +static void sysport_rmw(struct bcmbca_sysport *priv, u32 off, u32 clr, u32 set)
> +{
> +       sysport_writel(priv, (sysport_readl(priv, off) & ~clr) | set, off);
> +}
> +
> +static u32 umac_readl(struct bcmbca_sysport *priv, u32 off)
> +{
> +       return sysport_readl(priv, SYS_PORT_UMAC_OFFSET + off);
> +}
> +
> +static void umac_writel(struct bcmbca_sysport *priv, u32 val, u32 off)
> +{
> +       sysport_writel(priv, val, SYS_PORT_UMAC_OFFSET + off);
> +}
> +
> +static void intrl2_mask(struct bcmbca_sysport *priv, int n)
> +{
> +       sysport_writel(priv, BIT(0), INTRL2(n) + INTRL2_CPU_MASK_SET);
> +}
> +
> +static void intrl2_unmask(struct bcmbca_sysport *priv, int n)
> +{
> +       sysport_writel(priv, BIT(0), INTRL2(n) + INTRL2_CPU_MASK_CLEAR);
> +}
> +
> +static void intrl2_ack(struct bcmbca_sysport *priv, int n)
> +{
> +       sysport_writel(priv, BIT(0), INTRL2(n) + INTRL2_CPU_CLEAR);
> +}
> +
> +static void *sysport_rx_alloc(struct bcmbca_sysport *priv, dma_addr_t *dma,
> +                             bool in_napi)
> +{
> +       void *buf;
> +
> +       buf = in_napi ? napi_alloc_frag(RX_BUF_ALLOC) :
> +                       netdev_alloc_frag(RX_BUF_ALLOC);
> +       if (!buf)
> +               return NULL;
> +
> +       *dma = dma_map_single(priv->dev, buf, RX_BUF_SIZE, DMA_FROM_DEVICE);
> +       if (dma_mapping_error(priv->dev, *dma)) {
> +               skb_free_frag(buf);
> +               return NULL;
> +       }
> +
> +       return buf;
> +}
> +
> +static void sysport_rx_post(struct bcmbca_sysport *priv, unsigned int idx,
> +                           void *buf, dma_addr_t dma)
> +{
> +       priv->rx_slots[idx].buf = buf;
> +       priv->rx_slots[idx].dma = dma;
> +       priv->rx_ring[idx].addr = cpu_to_le32(lower_32_bits(dma));
> +       priv->rx_ring[idx].status = 0;
> +}
> +
> +static int sysport_rx_poll(struct napi_struct *napi, int budget)
> +{
> +       struct bcmbca_sysport *priv = container_of(napi, struct bcmbca_sysport, rx_napi);
> +       struct net_device *ndev = priv->ndev;
> +       int done = 0;
> +       u16 pindex;
> +
> +       pindex = sysport_readl(priv, RDMA_PINDEX(0));
The upper half of RDMA_PINDEX counts frames that found no free buffer.
It report its delta as rx_missed_errors.
> +
> +       while (done < budget && priv->rx_cons != pindex) {
> +               unsigned int idx = priv->rx_cons & (RX_RING_SIZE - 1);
> +               struct sysport_rx_slot *slot = &priv->rx_slots[idx];
> +               void *buf = slot->buf, *new_buf;
> +               struct sk_buff *skb;
> +               dma_addr_t new_dma;
> +               unsigned int len;
> +               u8 flags;
> +
> +               new_buf = sysport_rx_alloc(priv, &new_dma, true);
> +               if (!new_buf) {
> +                       /* keep old buffer in the ring */
> +                       ndev->stats.rx_dropped++;
> +                       dma_sync_single_for_device(priv->dev, slot->dma,
> +                                                  RX_BUF_SIZE, DMA_FROM_DEVICE);
> +                       goto next;
> +               }
> +               dma_unmap_single(priv->dev, slot->dma, RX_BUF_SIZE, DMA_FROM_DEVICE);
> +               sysport_rx_post(priv, idx, new_buf, new_dma);
> +
> +               len = get_unaligned_le16(buf + RSB_LEN_OFFSET) >> 2;
> +               flags = *(u8 *)(buf + RSB_FLAGS_OFFSET);
> +
> +               if ((flags & RSB_FLAG_ERROR) || len < RSB_LEN + ETH_ZLEN ||
> +                   len > RX_BUF_SIZE) {
A frame longer than UMAC_MAX_FRAME_LEN is truncated length and
delivered with a good status, so this check does not catch it. A
possible fix would be to program UMAC_MAX_FRAME_LEN from the MTU and
check SOP or EOP for a frame longer than the buffer.
> +                       ndev->stats.rx_errors++;
> +                       skb_free_frag(buf);
> +                       goto next;
> +               }
> +               len -= RSB_LEN; /* no FCS */
> +
> +               skb = napi_build_skb(buf, RX_BUF_ALLOC);
> +               if (!skb) {
> +                       ndev->stats.rx_dropped++;
> +                       skb_free_frag(buf);
> +                       goto next;
> +               }
> +               skb_reserve(skb, RSB_LEN);
RSB_LEN < NET_SKB_PAD, would more headroom be needed so the networking
stack does not need to reallocate along the way, such as during
forwarding?
> +               skb_put(skb, len);
> +               skb->protocol = eth_type_trans(skb, ndev);
> +
> +               ndev->stats.rx_packets++;
> +               ndev->stats.rx_bytes += len;
> +               napi_gro_receive(napi, skb);
> +next:
> +               priv->rx_cons++;
> +               done++;
> +       }
> +
> +       dma_wmb();
> +       sysport_writel(priv, priv->rx_cons, RDMA_CINDEX(0));
sysport_writel() is writel_relaxed(), which is not ordered against
normal memory accesses, so the refilled descriptors may not be visible
before the doorbell. writel() here might be better here, then you
won't need dma_wmb()
> +
> +       if (done < budget && napi_complete_done(napi, done)) {
> +               intrl2_ack(priv, 0);
> +               intrl2_unmask(priv, 0);
> +       }
> +
> +       return done;
> +}
> +
> +static irqreturn_t sysport_rx_isr(int irq, void *data)
> +{
> +       struct bcmbca_sysport *priv = data;
> +
> +       intrl2_mask(priv, 0);
> +       intrl2_ack(priv, 0);
> +       napi_schedule(&priv->rx_napi);
> +       return IRQ_HANDLED;
> +}
> +
> +static int sysport_tx_poll(struct napi_struct *napi, int budget)
> +{
> +       struct bcmbca_sysport *priv = container_of(napi, struct bcmbca_sysport, tx_napi);
> +       struct net_device *ndev = priv->ndev;
> +       unsigned int pkts = 0, bytes = 0;
> +       u16 hw_cons;
> +
> +       dma_rmb();
> +       hw_cons = le16_to_cpu(READ_ONCE(priv->csb[0]));
> +
> +       while (priv->tx_cons != hw_cons) {
> +               struct sysport_tx_slot *slot;
> +
> +               slot = &priv->tx_slots[priv->tx_cons & (TX_RING_SIZE - 1)];
> +               dma_unmap_single(priv->dev, slot->dma, slot->len, DMA_TO_DEVICE);
> +               bytes += slot->len;
> +               pkts++;
> +               napi_consume_skb(slot->skb, budget);
> +               slot->skb = NULL;
> +               priv->tx_cons++;
> +       }
> +
> +       ndev->stats.tx_packets += pkts;
> +       ndev->stats.tx_bytes += bytes;
> +       netdev_completed_queue(ndev, pkts, bytes);
> +
> +       if (netif_queue_stopped(ndev) && pkts)
> +               netif_wake_queue(ndev);
This can race with sysport_xmit(), which reads tx_cons and stops the
queue under tx_lock, which isn't taken here. The
netif_txq_maybe_stop() and netif_txq_completed_wake() helpers might be
better for this
> +
> +       if (napi_complete_done(napi, 0)) {
napi_complete_done() must not be called with a budget of 0. See napi.rst
Try `if (budget && napi_complete_done(...))`

> +               intrl2_ack(priv, 1);
> +               intrl2_unmask(priv, 1);
> +       }
> +
> +       return 0;
> +}
> +
> +static irqreturn_t sysport_tx_isr(int irq, void *data)
> +{
> +       struct bcmbca_sysport *priv = data;
> +
> +       intrl2_mask(priv, 1);
> +       intrl2_ack(priv, 1);
> +       napi_schedule(&priv->tx_napi);
> +       return IRQ_HANDLED;
> +}
> +
> +static netdev_tx_t sysport_xmit(struct sk_buff *skb, struct net_device *ndev)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +       struct sysport_tx_desc *desc;
> +       struct sysport_tx_slot *slot;
> +       unsigned int idx;
> +       dma_addr_t dma;
> +
> +       if (skb_put_padto(skb, ETH_ZLEN))
> +               return NETDEV_TX_OK;
> +
> +       dma = dma_map_single(priv->dev, skb->data, skb->len, DMA_TO_DEVICE);
> +       if (dma_mapping_error(priv->dev, dma)) {
> +               ndev->stats.tx_dropped++;
> +               dev_kfree_skb_any(skb);
> +               return NETDEV_TX_OK;
> +       }
> +
> +       spin_lock_bh(&priv->tx_lock);
> +
> +       idx = priv->tx_prod & (TX_RING_SIZE - 1);
> +       slot = &priv->tx_slots[idx];
> +       slot->skb = skb;
> +       slot->dma = dma;
> +       slot->len = skb->len;
> +
> +       desc = &priv->tx_ring[idx];
> +       desc->addr = cpu_to_le32(lower_32_bits(dma));
> +       desc->len_status = cpu_to_le32(FIELD_PREP(TX_DESC_LEN, skb->len) |
> +                                      TX_DESC_SOP | TX_DESC_EOP |
> +                                      TX_DESC_APP_CRC |
> +                                      (upper_32_bits(dma) & 0xff));
> +       desc->tag = 0;
> +       desc->vid = 0;
> +
> +       netdev_sent_queue(ndev, skb->len);
> +       priv->tx_prod++;
> +
> +       dma_wmb();
> +       writel(priv->tx_prod, priv->base + TDMA_DESC_RING_PROD_CONS(0));
> +
> +       if ((u16)(priv->tx_prod - READ_ONCE(priv->tx_cons)) >= TX_RING_SIZE - 1)
> +               netif_stop_queue(ndev);
> +
> +       spin_unlock_bh(&priv->tx_lock);
> +       return NETDEV_TX_OK;
> +}
> +
> +static int sysport_dma_stop(struct bcmbca_sysport *priv)
> +{
> +       u32 val;
> +       int ret;
> +
> +       sysport_rmw(priv, RDMA_CONTROL, RDMA_EN, 0);
> +       sysport_rmw(priv, TDMA_CONTROL, TDMA_EN, 0);
> +
> +       ret = readl_poll_timeout(priv->base + RDMA_STATUS, val,
> +                                val & RDMA_DISABLED, 10, 10000);
> +       if (ret)
> +               dev_warn(priv->dev, "RDMA did not stop: %08x\n", val);
> +
> +       ret = readl_poll_timeout(priv->base + TDMA_STATUS, val,
> +                                val & TDMA_DISABLED, 10, 10000);
> +       if (ret)
> +               dev_warn(priv->dev, "TDMA did not stop: %08x\n", val);
The TDMA stalls while a received pause frame is in effect. The wait
then can be exceeded, and the teardown done before all the TX frames
in flight are drained.

A UniMAC reset pulse with TX/RX disabled ends the pause, and the queue
then drains.
> +
> +       return 0;
> +}
> +
> +static void sysport_free_rings(struct bcmbca_sysport *priv)
> +{
> +       unsigned int i;
> +
> +       for (i = 0; i < RX_RING_SIZE; i++) {
> +               struct sysport_rx_slot *slot = &priv->rx_slots[i];
> +
> +               if (!slot->buf)
> +                       continue;
> +               dma_unmap_single(priv->dev, slot->dma, RX_BUF_SIZE, DMA_FROM_DEVICE);
> +               skb_free_frag(slot->buf);
> +               slot->buf = NULL;
> +       }
> +
> +       for (i = 0; i < TX_RING_SIZE; i++) {
> +               struct sysport_tx_slot *slot = &priv->tx_slots[i];
> +
> +               if (!slot->skb)
> +                       continue;
> +               dma_unmap_single(priv->dev, slot->dma, slot->len, DMA_TO_DEVICE);
> +               dev_kfree_skb_any(slot->skb);
> +               slot->skb = NULL;
> +       }
> +       netdev_reset_queue(priv->ndev);
> +
> +       if (priv->rx_ring)
> +               dma_free_coherent(priv->dev, RX_RING_SIZE * sizeof(*priv->rx_ring),
> +                                 priv->rx_ring, priv->rx_ring_dma);
> +       if (priv->tx_ring)
> +               dma_free_coherent(priv->dev, TX_RING_SIZE * sizeof(*priv->tx_ring),
> +                                 priv->tx_ring, priv->tx_ring_dma);
> +       if (priv->csb)
> +               dma_free_coherent(priv->dev, CSB_SIZE, priv->csb, priv->csb_dma);
> +       priv->rx_ring = NULL;
> +       priv->tx_ring = NULL;
> +       priv->csb = NULL;
> +}
> +
> +static int sysport_alloc_rings(struct bcmbca_sysport *priv)
> +{
> +       unsigned int i;
> +
> +       priv->rx_ring = dma_alloc_coherent(priv->dev,
> +                                          RX_RING_SIZE * sizeof(*priv->rx_ring),
> +                                          &priv->rx_ring_dma, GFP_KERNEL);
> +       priv->tx_ring = dma_alloc_coherent(priv->dev,
> +                                          TX_RING_SIZE * sizeof(*priv->tx_ring),
> +                                          &priv->tx_ring_dma, GFP_KERNEL);
> +       priv->csb = dma_alloc_coherent(priv->dev, CSB_SIZE, &priv->csb_dma,
> +                                      GFP_KERNEL);
> +       if (!priv->rx_ring || !priv->tx_ring || !priv->csb)
> +               goto err;
> +
> +       for (i = 0; i < RX_RING_SIZE; i++) {
> +               dma_addr_t dma;
> +               void *buf;
> +
> +               buf = sysport_rx_alloc(priv, &dma, false);
> +               if (!buf)
> +                       goto err;
> +               sysport_rx_post(priv, i, buf, dma);
> +       }
> +
> +       return 0;
> +
> +err:
> +       sysport_free_rings(priv);
> +       return -ENOMEM;
> +}
> +
> +static void sysport_set_mac(struct bcmbca_sysport *priv, const u8 *addr)
> +{
> +       umac_writel(priv, get_unaligned_be32(addr), UMAC_MAC0);
> +       umac_writel(priv, get_unaligned_be16(addr + 4), UMAC_MAC1);
> +}
> +
> +static int sysport_hw_init(struct bcmbca_sysport *priv)
> +{
> +       u32 val;
> +       int ret;
> +
> +       sysport_dma_stop(priv);
> +       /* ring stays off until doorbell is reset, see below */
> +       sysport_writel(priv, 0, TDMA_DESC_RING_CONTROL(0));
> +
> +       /* ring indexes survive a soft reset, only the flush clears them */
> +       sysport_writel(priv, TOPCTRL_FLUSH, TOPCTRL_RX_FLUSH_CNTL);
> +       sysport_writel(priv, TOPCTRL_FLUSH, TOPCTRL_TX_FLUSH_CNTL);
> +       usleep_range(1000, 2000);
> +       sysport_writel(priv, 0, TOPCTRL_RX_FLUSH_CNTL);
> +       sysport_writel(priv, 0, TOPCTRL_TX_FLUSH_CNTL);
> +
> +       /* RX/TX are enabled in mac_link_up */
> +       umac_writel(priv, CMD_SW_RESET, UMAC_CMD);
> +       usleep_range(10, 20);
> +       umac_writel(priv, 0, UMAC_CMD);
> +       sysport_set_mac(priv, priv->ndev->dev_addr);
> +
> +       sysport_rmw(priv, TOPCTRL_MISC_SWAP_CFG, SWAP_CFG_SPE_SWAP, 0);
> +       sysport_writel(priv, 0xfa, TOPCTRL_TIMER_TICK_CNTL);
> +
> +       sysport_rmw(priv, RXCHK_CONTROL, RXCHK_BIT19, RXCHK_EN | RXCHK_SKIP_FCS);
Do you need to clear bit 20 (PPPOE_HDR_ERR_ACT) here also?


> +       sysport_rmw(priv, RXCHK_RSB32BX_CFG1, 0, 0xf);
> +       sysport_writel(priv, 0x3ffff, RXCHK_RSB32BX_CFG2);
> +       sysport_rmw(priv, RBUF_CONTROL, RBUF_RSB_MODE_MASK,
> +                   RBUF_RSB_MODE_RSB32 | RBUF_BAD_PKT_DISCARD);
> +
> +       priv->rx_cons = 0;
> +       priv->tx_prod = 0;
> +       priv->tx_cons = 0;
> +       priv->csb[0] = 0;
> +
> +       sysport_rmw(priv, RDMA_CONTROL, RDMA_EN | RDMA_BIT2, RDMA_RING_CFG);
> +       sysport_writel(priv, 0, RDMA_CINDEX(0));
> +       sysport_writel(priv, lower_32_bits(priv->rx_ring_dma),
> +                      RDMA_DDR_DESC_RING_START_LO(0));
> +       sysport_writel(priv, upper_32_bits(priv->rx_ring_dma),
> +                      RDMA_DDR_DESC_RING_START_HI(0));
> +       sysport_writel(priv, RX_RING_ORDER, RDMA_DDR_DESC_RING_SIZE(0));
0));
> +       sysport_writel(priv, 0x00a00020, RDMA_BUFDONE_INTR_CFG(0));
Magic number 0x00a00020 here, if you can find out the meaning of ths
bits, please use the names. Same with the other magic numbers in the
code.
This seems to be related to coalescing, so you might consider adding
support for ethtool -C get/set_coalesce in a future patch or in v2.

> +
> +       sysport_writel(priv, 1, TDMA_CSB_INTR_CFG);
> +       sysport_writel(priv, lower_32_bits(priv->csb_dma), TDMA_CSB_ADDR_LO);
> +       sysport_writel(priv, upper_32_bits(priv->csb_dma), TDMA_CSB_ADDR_HI);
> +       sysport_rmw(priv, TDMA_CONTROL, 0, TDMA_CSB_WR_EN);
> +
> +       sysport_writel(priv, 0x20, TDMA_DESC_RING_MAX_THRESHOLD(0));
> +       sysport_writel(priv, lower_32_bits(priv->tx_ring_dma),
> +                      TDMA_DDR_DESC_RING_START_LO(0));
> +       sysport_writel(priv, upper_32_bits(priv->tx_ring_dma),
> +                      TDMA_DDR_DESC_RING_START_HI(0));
> +       sysport_writel(priv, TX_RING_ORDER, TDMA_DDR_DESC_RING_SIZE(0));
> +       sysport_writel(priv, 0x808, TDMA_DDR_DESC_RING_CTRL(0));
> +       sysport_writel(priv, 0x10, TDMA_DDR_DESC_RING_PUSH_TIMER(0));
> +       sysport_writel(priv, 0x033a0080, TDMA_DESC_RING_INTR_CONTROL(0));
> +       sysport_writel(priv, TDMA_MAPPING_IGNORE_STATUS, TDMA_DESC_RING_MAPPING(0));
> +       sysport_writel(priv, 0, TDMA_TIER1_ARB_CTRL(0));
> +       sysport_writel(priv, BIT(0), TDMA_TIER1_ARB_QUEUE_EN(0));
> +
> +       sysport_writel(priv, INTC_SEL_RDMA_BUF_DONE, INTC(0) + INTC_MAPPING_0);
> +       sysport_writel(priv, 0, INTC(1) + INTC_MAPPING_1);
> +       sysport_writel(priv, INTC_SEL_CSB_DONE, INTC(1) + INTC_MAPPING_0);
> +       sysport_writel(priv, 0xff, INTC(1) + INTC_CSB_EN);
> +
> +       sysport_rmw(priv, TDMA_CONTROL, TDMA_SW_BRCM_TAG,
> +                   TDMA_TPD_16B_EN | TDMA_RING_CFG);
> +       sysport_rmw(priv, RXCHK_CONTROL, 0, RXCHK_MLT_EN);
> +
> +       wmb();  /* rings before DMA enable */
> +
> +       sysport_rmw(priv, RDMA_CONTROL, 0, RDMA_EN);
> +       ret = readl_poll_timeout(priv->base + RDMA_STATUS, val,
> +                                !(val & RDMA_DISABLED), 10, 10000);
> +       if (ret) {
> +               dev_err(priv->dev, "RDMA did not start: %08x\n", val);
> +               return ret;
> +       }
> +
> +       sysport_rmw(priv, TDMA_CONTROL, 0, TDMA_EN);
> +       ret = readl_poll_timeout(priv->base + TDMA_STATUS, val,
> +                                !(val & TDMA_DISABLED), 10, 10000);
> +       if (ret) {
> +               dev_err(priv->dev, "TDMA did not start: %08x\n", val);
> +               return ret;
> +       }
> +
> +       /*
> +        * The doorbell is not cleared by the flush. If the ring is enabled
> +        * before, HW fetches old descriptors and TX hangs.
> +        */
> +       sysport_writel(priv, 0, TDMA_DESC_RING_PROD_CONS(0));
> +       sysport_writel(priv, TDMA_RING_EN, TDMA_DESC_RING_CONTROL(0));
> +
> +       sysport_rmw(priv, TOPCTRL_MISC_CNTL, ~0xff00U, 0x800);
> +       sysport_rmw(priv, TOPCTRL_PM_CNTL, 0, 0x7);
> +
> +       return 0;
> +}
> +
> +static void sysport_mac_config(struct phylink_config *config, unsigned int mode,
> +                              const struct phylink_link_state *state)
> +{
> +}
> +
> +static void sysport_mac_link_down(struct phylink_config *config,
> +                                 unsigned int mode, phy_interface_t interface)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(to_net_dev(config->dev));
> +       u32 cmd = umac_readl(priv, UMAC_CMD);
> +
> +       umac_writel(priv, cmd & ~(CMD_TX_EN | CMD_RX_EN), UMAC_CMD);
> +}
> +
> +static void sysport_mac_link_up(struct phylink_config *config,
> +                               struct phy_device *phy, unsigned int mode,
> +                               phy_interface_t interface, int speed, int duplex,
> +                               bool tx_pause, bool rx_pause)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(to_net_dev(config->dev));
> +       u32 cmd = umac_readl(priv, UMAC_CMD);
> +
> +       cmd &= ~((CMD_SPEED_MASK << CMD_SPEED_SHIFT) | CMD_HD_EN |
> +                CMD_RX_PAUSE_IGNORE | CMD_TX_PAUSE_IGNORE);
> +
> +       switch (speed) {
> +       case SPEED_1000:
> +               cmd |= CMD_SPEED_1000 << CMD_SPEED_SHIFT;
> +               break;
> +       case SPEED_100:
> +               cmd |= CMD_SPEED_100 << CMD_SPEED_SHIFT;
> +               break;
> +       default:
> +               cmd |= CMD_SPEED_10 << CMD_SPEED_SHIFT;
> +               break;
> +       }
> +       if (duplex == DUPLEX_HALF)
> +               cmd |= CMD_HD_EN;
> +       if (!rx_pause)
> +               cmd |= CMD_RX_PAUSE_IGNORE;
> +       if (!tx_pause)
> +               cmd |= CMD_TX_PAUSE_IGNORE;
> +
> +       umac_writel(priv, cmd | CMD_TX_EN | CMD_RX_EN, UMAC_CMD);
> +}
> +
> +static const struct phylink_mac_ops sysport_phylink_ops = {
> +       .mac_config     = sysport_mac_config,
> +       .mac_link_down  = sysport_mac_link_down,
> +       .mac_link_up    = sysport_mac_link_up,
> +};
> +
> +static int sysport_open(struct net_device *ndev)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +       int ret;
> +
> +       ret = sysport_alloc_rings(priv);
> +       if (ret)
> +               return ret;
> +
> +       ret = sysport_hw_init(priv);
> +       if (ret)
> +               goto err_rings;
> +
> +       ret = phylink_of_phy_connect(priv->phylink, priv->dev->of_node, 0);
> +       if (ret)
> +               goto err_dma;
> +
> +       ret = request_irq(priv->irq_rx, sysport_rx_isr, 0, "sysport-rx", priv);
> +       if (ret)
> +               goto err_phy;
> +       ret = request_irq(priv->irq_tx, sysport_tx_isr, 0, "sysport-tx", priv);
> +       if (ret)
> +               goto err_irq_rx;
> +
> +       napi_enable(&priv->rx_napi);
> +       napi_enable(&priv->tx_napi);
> +       intrl2_ack(priv, 0);
> +       intrl2_ack(priv, 1);
> +       intrl2_unmask(priv, 0);
> +       intrl2_unmask(priv, 1);
> +
> +       phylink_start(priv->phylink);
> +       netif_start_queue(ndev);
> +       return 0;
> +
> +err_irq_rx:
> +       free_irq(priv->irq_rx, priv);
> +err_phy:
> +       phylink_disconnect_phy(priv->phylink);
> +err_dma:
> +       sysport_dma_stop(priv);
> +err_rings:
> +       sysport_free_rings(priv);
> +       return ret;
> +}
> +
> +static int sysport_stop(struct net_device *ndev)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +       netif_stop_queue(ndev);
> +       phylink_stop(priv->phylink);
> +       phylink_disconnect_phy(priv->phylink);
> +
> +       intrl2_mask(priv, 0);
> +       intrl2_mask(priv, 1);
> +       napi_disable(&priv->rx_napi);
> +       napi_disable(&priv->tx_napi);
> +       free_irq(priv->irq_rx, priv);
> +       free_irq(priv->irq_tx, priv);
> +
> +       sysport_dma_stop(priv);
> +       sysport_free_rings(priv);
> +       return 0;
> +}
> +
> +static int sysport_set_mac_address(struct net_device *ndev, void *p)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +       int ret;
> +
> +       ret = eth_mac_addr(ndev, p);
> +       if (ret)
> +               return ret;
> +       sysport_set_mac(priv, ndev->dev_addr);
> +       return 0;
> +}
> +
> +static int sysport_ioctl(struct net_device *ndev, struct ifreq *ifr, int cmd)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +       return phylink_mii_ioctl(priv->phylink, ifr, cmd);
> +}
> +
> +static const struct net_device_ops sysport_netdev_ops = {
> +       .ndo_open               = sysport_open,
> +       .ndo_stop               = sysport_stop,
> +       .ndo_start_xmit         = sysport_xmit,
> +       .ndo_set_mac_address    = sysport_set_mac_address,
> +       .ndo_validate_addr      = eth_validate_addr,
> +       .ndo_eth_ioctl          = sysport_ioctl,
> +};
Does this need .ndo_set_rx_mode?
> +
> +static int sysport_get_link_ksettings(struct net_device *ndev,
> +                                     struct ethtool_link_ksettings *cmd)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +       return phylink_ethtool_ksettings_get(priv->phylink, cmd);
> +}
> +
> +static int sysport_set_link_ksettings(struct net_device *ndev,
> +                                     const struct ethtool_link_ksettings *cmd)
> +{
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +       return phylink_ethtool_ksettings_set(priv->phylink, cmd);
> +}
> +
> +static const struct ethtool_ops sysport_ethtool_ops = {
> +       .get_link               = ethtool_op_get_link,
> +       .get_link_ksettings     = sysport_get_link_ksettings,
> +       .set_link_ksettings     = sysport_set_link_ksettings,
> +};
> +
> +static int bcmbca_sysport_probe(struct platform_device *pdev)
> +{
> +       struct device *dev = &pdev->dev;
> +       struct bcmbca_sysport *priv;
> +       struct net_device *ndev;
> +       phy_interface_t mode;
> +       int ret;
> +
> +       ndev = devm_alloc_etherdev(dev, sizeof(*priv));
> +       if (!ndev)
> +               return -ENOMEM;
> +       SET_NETDEV_DEV(ndev, dev);
> +       platform_set_drvdata(pdev, ndev);
> +
> +       priv = netdev_priv(ndev);
> +       priv->ndev = ndev;
> +       priv->dev = dev;
> +       spin_lock_init(&priv->tx_lock);
> +
> +       priv->base = devm_platform_ioremap_resource(pdev, 0);
> +       if (IS_ERR(priv->base))
> +               return PTR_ERR(priv->base);
> +
> +       priv->irq_rx = platform_get_irq_byname(pdev, "rx");
> +       if (priv->irq_rx < 0)
> +               return priv->irq_rx;
> +       priv->irq_tx = platform_get_irq_byname(pdev, "tx");
> +       if (priv->irq_tx < 0)
> +               return priv->irq_tx;
> +
> +       ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
> +       if (ret)
> +               return ret;
> +
> +       ret = of_get_ethdev_address(dev->of_node, ndev);
> +       if (ret == -EPROBE_DEFER)
> +               return ret;
> +       if (ret)
> +               eth_hw_addr_random(ndev);
> +
> +       ret = of_get_phy_mode(dev->of_node, &mode);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "missing phy-mode\n");
> +
> +       priv->phylink_config.dev = &ndev->dev;
> +       priv->phylink_config.type = PHYLINK_NETDEV;
> +       priv->phylink_config.mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
> +                                               MAC_10 | MAC_100 | MAC_1000FD;
> +       __set_bit(mode, priv->phylink_config.supported_interfaces);
> +
> +       priv->phylink = phylink_create(&priv->phylink_config,
> +                                      of_fwnode_handle(dev->of_node), mode,
> +                                      &sysport_phylink_ops);
> +       if (IS_ERR(priv->phylink))
> +               return PTR_ERR(priv->phylink);
> +
> +       ndev->netdev_ops = &sysport_netdev_ops;
> +       ndev->ethtool_ops = &sysport_ethtool_ops;
> +       ndev->min_mtu = ETH_ZLEN;
> +       ndev->max_mtu = ETH_DATA_LEN;
ether_setup() already fills in these.
> +       netif_napi_add_weight(ndev, &priv->rx_napi, sysport_rx_poll, NAPI_WEIGHT);
> +       netif_napi_add_tx(ndev, &priv->tx_napi, sysport_tx_poll);
> +
> +       ret = register_netdev(ndev);
> +       if (ret) {
> +               phylink_destroy(priv->phylink);
> +               return ret;
> +       }
> +
> +       netdev_info(ndev, "BCMBCA SYSTEMPORT at %pa, irq %d/%d\n",
> +                   &pdev->resource[0].start, priv->irq_rx, priv->irq_tx);
Printing out the rev using TOPCTRL_REV_CNTL might also be useful.
> +       return 0;
> +}
> +
> +static void bcmbca_sysport_remove(struct platform_device *pdev)
> +{
> +       struct net_device *ndev = platform_get_drvdata(pdev);
> +       struct bcmbca_sysport *priv = netdev_priv(ndev);
> +
> +       unregister_netdev(ndev);
> +       phylink_destroy(priv->phylink);
> +}
> +
> +static const struct of_device_id bcmbca_sysport_of_match[] = {
> +       { .compatible = "brcm,bcm47622-systemport" },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(of, bcmbca_sysport_of_match);
> +
> +static struct platform_driver bcmbca_sysport_driver = {
> +       .probe  = bcmbca_sysport_probe,
> +       .remove = bcmbca_sysport_remove,
> +       .driver = {
> +               .name           = "bcmbca-sysport",
> +               .of_match_table = bcmbca_sysport_of_match,
> +       },
> +};
> +module_platform_driver(bcmbca_sysport_driver);
> +
> +MODULE_DESCRIPTION("Broadcom BCMBCA SYSTEMPORT Ethernet driver");
> +MODULE_LICENSE("GPL");
> --
> 2.56.1
>
>
