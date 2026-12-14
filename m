Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797215667;
	b=D/e7zvUj4bUWAg7B34gbIjCu5tVWSNqARIXnuiHXGySd6s8yRq49Zje/v+HTCnI6BcBA
	 Djg8Mud+2Wrry7HyV35v05CBG1ocNS1k57ZGibnC/M6Zx5wM3cyhWsHrRok3VPG4Xmx94
	 /7K7dghxdJvyUoXzX2VdrhTYZJyYJNNL0+oMGKfD0SXBjpVHgt88tRG+I7g1vKJOVX9VB
	 eaDNfPsYEROQgO8/o7rCrEXu3u3oRnBazOp9eqO3X5OA2E1/sL9Ib2FzUT67gby2rQdEy
	 RxExDMctIzU2hbXjnyawaye+ddZlbFSTlIQBJ4CfEzIA66/dwWRk1CQukL7+/Jyil7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
	b=WGxfRrhgya7h/ASBbBmZkNbO/OBkwHQ/CJzfpwXUYS7itg9cUGq3DB5PYa7ZiGu2LuJj
	 IkJQcHCTBJrZNYmA3IQG5ZjQxZtjzjyqrQkIGHxmDXz3kwQLXYhzDLu43y8MDc2qkdaRe
	 y2vKd5GJBxSL8Pt2lhbk7vDNUEY385Sui/Vr7JUT7SjThDVoglllfQz3WbiSLkHN8+6xI
	 ZFiMOuZF1iwUYZ044s/Y9JJgBbSMzy8SmrfNYXxhi49srR3ELpdEb9Z/kedWylKVW/Kdv
	 2a7sCpJVSfQWf3EwateC78e2wDNFZLDUjdSytrBRCJdbLa9di+5F0euI+oxiUtYWWAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnvNXORK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F24606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F24606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnvNXORK
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57297329b3eso1392982b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:34:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215665; cv=none;
        d=google.com; s=arc-20260327;
        b=L2cIWp785Q3DIfoBjkmsE/9xksT0NgCCCvgN42qHpdOOgnBoYwnkmOBiyJ/B5Dgmfn
         3HefiV+JFpvjnN2baOx/Uy3dykyjY7ZFDIUFClKPVDbtKZi6c/wZIJTacycfPKa1GC9U
         fMBy+VCEooNDzu44oDbY0pJLIp+kHcd3PJaNpaq2FyvKI2dT0YNYLzrpVlA2czHSIxdz
         eK11TVsUt2yJZ1S7sjIQ4WEadlnsoYNKKm/Gp9G8NgbDsthM0rOr9eSR1rzlZeyO84pu
         bCrxa+h9PGVpJFkqWeZiUc/CHGVhtRGzZumOLYPunaDbpgmgI/tu4B61MlCtq532oz4q
         odCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        fh=p0D0FaUzBl7I4h4nvjLxLmT8mIp2d5PhHU1kCSwKZkQ=;
        b=lUZswPSYbnBJdKlFyRCWSYEmv801ltCAtfTwxNmBAOcwHb/PtCKSVuLlyRTX0IbqKs
         gvWsj0Gz4wBL2U9LwEj+LAGBXhuP7J6RO6n9SXT1APuOfxizYv1pZhUy75BZ0RtaxV+E
         I9cn5hnSSayu2A+mekmsS7kxWXlZEqdJBeAtGhqQer+/go2w6sNYN5eXQF4aiRonxhDZ
         1Cqj9XRd4W3JrMzSWR51wVPwJZcm8yyg8sY++fmoiHfUFP5C5P7KSgtnqY4CyE8zF0Lf
         O+nmJpe4V9rIr7fcsVgCbAOnKpOIc/D5OGKM7t7kxlE53yc6/b/ZUQh5mDjdR60HtDho
         hXNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215665; x=1797820465; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        b=YnvNXORKxoTdGd0aYRkApF+umeYmqBckGZPFijnodem5sK0Q047yb3PWp9EHsFDRDC
         K5iSJZumiX5g0J4Fix3pgM3Y77D24GSj/LqFRS83Yf2tLo2R69iiCmaoH7/uiEmAPNIz
         QDPTBrf4GTAa/VXQI7NVTPqeKU9EoPj9tKI1/Xw8iw9iwA36lOEoFAeGw5PWAVdJzuzy
         BjuMRD+jj7KXgoJxf1nBAv9lKRePFyQoVIVfnzhE9zgduwxg1mUh/UpIpThPCr3wnujB
         ph6BP37G+DTZKaOHzeJIjQMqy/e39LSg7/EjgHBUa+r1X6LnTubYNOZK6t9A8yApItQi
         3cIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215665; x=1797820465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        b=XFWoGh8K4eq4r9M8/0cEgvMzgcg+ourB4k8wsKQBzrjMcRXSGUs/aPXgR7/yw5FBCw
         yCyTpqgOtGmvtnbWhr1vwUwToRWrNlOhQWwZjPZDUmBwkm+9Uk0AqwLYZJJS+jkW6PFq
         6nggJzwA2LFsDoiRKq3ZnG4kAeeEtWuNFEd+mAgU1pBEspgqm/Q5JZ8B/yUYNcBR27or
         Whky4VCFFfUioxs/JoOoaZEyavtfgsgETUXBdxVy0G8CiovxNiCxPXpPB/iTrlSWA1JN
         v2QgEhgwV39yLtIEi5RTI5z7Unlmo0UdMIsU7SJnQkDGSI4QGo2LuGqVgzqThgs5NaP2
         PIfA==
X-Forwarded-Encrypted: i=1; AL+hErGFJ3t42MTcdkWoY72gitfL2ZYNht+r/i3BP7CX6uLl19a8Kl/sd+Iuvhvo4Mp/D/QbJ2o19hkrJUJzvY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N2Cp9CB8PoCmdPLxmbl5IVWDQhuirGo6XG1wpUMDYxV8jHqoY
	JFDEnM+q2bG8UEtt/ZqD/bZb0qQqPwh+70RymlNb3M2iPfMiz6xZabS/Muwh1zoSYYXxbPRADnD
	mXW9aADJPWTYpeC4lFJB3Hx9EyZZ0WZw=
X-Gm-Gg: AZFdTZeT+a+/Uk2RYe6igTtoEoccYZEB6M6ACJ0TESCBgUGsWGXG5Acu6bTCichJhLL
	azo5+Dw5jNCJcC9U9/PeLnispy127GwTk+n9wX/3gYQB039vNOFHfDBzZmBoS/Az9S546FRtkAp
	VIUPyph2QN9612xkpQ4L+tSUduAX4LYUORWXWnimEKQB5joXBPgWRzDrGYqyYK3XykC/hLRto7+
	kkU6ddcUod8+YUDSUP4Udq1uDCTZajNxGLEwTETNRZfZ5kH8KpsyCVL+svD7MlakfxcvUWYxqtT
	NVBNOSpJxW26pdluBRaWh3ht3Kyep5/yzuERMX7R539dM2sgPEJWrTb9gC6cO2NhY5vF21d6NLl
	H1Ah9tzsObuyNQ0pS8o5GE42yJ29uxz+YJfUgO07rfPifx2t74lqvp5taqz+Z7baAaZsHlsG4rn
	Ifk3Aw6PgqHiCocHYfnFT2ZCmKlWDwJhF9wa/NFVKnTA3hYOpn0Kk=
X-Received: by 2002:a05:6808:c23b:b0:56a:cf0b:a5fb with SMTP id
 5614622812f47-57fedc256e0mr6130355b6e.36.1797215664847; Sun, 13 Dec 2026
 18:34:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it> <20261109-bcma-ac-rev1-v4-2-de1262c18b54@mythread.it>
In-Reply-To: <20261109-bcma-ac-rev1-v4-2-de1262c18b54@mythread.it>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 18:33:48 -0800
X-Gm-Features: Aa3M54qk7Zxl4Ic-06Eh-RUW3XdgsGVazefCgFdlbRLCfYcofIZieGlITecHhvM
Message-ID: <CABOQOSXH9+x5ut_9JEfAeKPukxDefC_vCH1kSyex8KNW-Q3coA@mail.gmail.com>
Subject: Re: [PATCH wireless-next v4 02/10] bcma: pmu: init PLL and resources
 on BCM4352/BCM4360
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Michael Buesch <m@bues.ch>, vit9696 <vit9696@protonmail.com>, ville+git@takio.fi, egc112@msn.com, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mips@vger.kernel.org, b43-dev@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 13 Dec 2026 at 16:09, Alessio Ferri <alessio.ferri@mythread.it> wrote:
>
> Program the PMU as Broadcom's driver does (hndpmu.c):
>
> - on chip rev 3 and later, set the BBPLL to a 960.0098 MHz fractional
>   VCO from the 40 MHz crystal, unless the backplane runs on HT already;
> - set the resource up/down times and, on rev 4 and later, a min
>   resource mask of 0x103;
> - with chipstatus RSRC_INIT_MODE0 clear, program PLL controls 6 and 14,
>   and on rev 4 and later 7 and 15 with REFCLK enabled in chipcontrol 1;
>   on rev 3 and later, set max_res_mask to 0x1ff.
>
> Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
> ---
>  drivers/bcma/driver_chipcommon_pmu.c        | 81 +++++++++++++++++++++++++++++
>  include/linux/bcma/bcma_driver_chipcommon.h | 14 +++++
>  2 files changed, 95 insertions(+)
>
> diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
> index 263ef6fa1..7a226fcd2 100644
> --- a/drivers/bcma/driver_chipcommon_pmu.c
> +++ b/drivers/bcma/driver_chipcommon_pmu.c
> @@ -11,6 +11,7 @@
>
>  #include "bcma_private.h"
>  #include <linux/export.h>
> +#include <linux/math64.h>
>  #include <linux/bcma/bcma.h>
>
>  u32 bcma_chipco_pll_read(struct bcma_drv_cc *cc, u32 offset)
> @@ -145,6 +146,78 @@ static void bcma_pmu2_pll_init0(struct bcma_drv_cc *cc, u32 xtalfreq)
>         /* TODO: Do we need to update OTP? */
>  }
>
> +static void bcma_pmu_4360_pll_init(struct bcma_drv_cc *cc)
> +{
> +       struct bcma_bus *bus = cc->core->bus;
> +       const u32 xtal_hz = 40000000, vco_hz = 960009800;
> +       u32 ctl2;
> +
> +       if (bus->chipinfo.rev < 3)
> +               return;
Add a comment here to indicate if it is either unknown what to do for
rev < 3, or not required before rev < 3. Similarly for other rev
checks.
> +       /* The backplane may be running from the BBPLL. */
> +       if (bcma_cc_read32(cc, BCMA_CLKCTLST) & BCMA_CLKCTLST_HAVEHT)
> +               return;
> +       if (bcma_pmu_get_alp_clock(cc) != xtal_hz) {
Why not do xtal_hz = bcma_pmu_get_alp_clock? Will non 40 MHz crystal
require other register changes?
> +               bcma_warn(bus, "No 40 MHz crystal, BBPLL left as is\n");
> +               return;
> +       }
> +
> +       ctl2 = (vco_hz / xtal_hz) << BCMA_CC_PMU4360_NDIV_INT_SHIFT |
> +              BCMA_CC_PMU4360_NDIV_MODE_FRAC << BCMA_CC_PMU4360_NDIV_MODE_SHIFT |
> +              1 << BCMA_CC_PMU4360_P1DIV_SHIFT;
> +       bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL2, ctl2);
> +       bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL3,
> +                             div_u64((u64)(vco_hz % xtal_hz) << 24, xtal_hz));
> +       bcma_pmu_set32(cc, BCMA_CC_PMU_CTL, BCMA_CC_PMU_CTL_PLL_UPD);
> +}
> +
> +/* Up/down times of resources 0-8 on chip rev 4 and later */
> +static const u32 bcma_pmu_4360b1_res_updown[] = {
> +       0x00000001, 0x00000001, 0x00000001, 0x00000001, 0x00860002,
> +       0x00000000, 0x00020001, 0x00080001, 0x00000000,
> +};
> +
> +static void bcma_pmu_4360_resources_init(struct bcma_drv_cc *cc,
> +                                        u32 *min_msk, u32 *max_msk)
> +{
> +       u8 rev = cc->core->bus->chipinfo.rev;
> +       bool init_mode0 = cc->status & BCMA_CC_CHIPST_4360_RSRC_INIT_MODE0;
> +       unsigned int i;
> +
> +       if (rev < 4) {
> +               bcma_pmu_write32(cc, BCMA_CC_PMU_RES_TABSEL, 6);
> +               bcma_pmu_write32(cc, BCMA_CC_PMU_RES_UPDNTM, 0x00200001);
bcma_pmu_4360b1_res_updown[6] will be clearer showing that it does not
diverge from the table.
> +       } else {
> +               for (i = 0; i < ARRAY_SIZE(bcma_pmu_4360b1_res_updown); i++) {
> +                       bcma_pmu_write32(cc, BCMA_CC_PMU_RES_TABSEL, i);
> +                       bcma_pmu_write32(cc, BCMA_CC_PMU_RES_UPDNTM,
> +                                        bcma_pmu_4360b1_res_updown[i]);
> +               }
> +               *min_msk = 0x103;
> +               /* The max mask must cover the min mask before it is written. */
If you can test if swapping the write order of max/min mask in
bcma_pmu_resources_init still works. Could be cleaner that way.
> +               bcma_pmu_set32(cc, BCMA_CC_PMU_MAXRES_MSK, *min_msk);
> +       }
> +
> +       if (init_mode0)
> +               return;
> +
> +       if (rev < 4) {
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL6, 0x09048562);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL14, 0x09048562);
> +       } else {
> +               bcma_chipco_chipctl_maskset(cc, 1, ~0,
> +                                           BCMA_CHIPCTL1_4360_REFCLK_EN);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL6, 0x080004e2);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL7, 0xe);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL14, 0x080004e2);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL15, 0xe);
> +       }
> +       bcma_pmu_set32(cc, BCMA_CC_PMU_CTL, BCMA_CC_PMU_CTL_PLL_UPD);
> +
> +       if (rev >= 3)
> +               *max_msk = 0x1ff;
> +}
> +
>  static void bcma_pmu_pll_init(struct bcma_drv_cc *cc)
>  {
>         struct bcma_bus *bus = cc->core->bus;
> @@ -156,6 +229,10 @@ static void bcma_pmu_pll_init(struct bcma_drv_cc *cc)
>                         xtalfreq = 20000;
>                 bcma_pmu2_pll_init0(cc, xtalfreq);
>                 break;
> +       case BCMA_CHIP_ID_BCM4352:
> +       case BCMA_CHIP_ID_BCM4360:
> +               bcma_pmu_4360_pll_init(cc);
> +               break;
>         }
>  }
>
> @@ -188,6 +265,10 @@ static void bcma_pmu_resources_init(struct bcma_drv_cc *cc)
>                           BCMA_RES_4314_WL_CORE_READY;
>                 max_msk = 0x3FFFFFFF;
>                 break;
> +       case BCMA_CHIP_ID_BCM4352:
> +       case BCMA_CHIP_ID_BCM4360:
> +               bcma_pmu_4360_resources_init(cc, &min_msk, &max_msk);
> +               break;
>         default:
>                 bcma_debug(bus, "PMU resource config unknown or not needed for device 0x%04X\n",
>                            bus->chipinfo.id);
> diff --git a/include/linux/bcma/bcma_driver_chipcommon.h b/include/linux/bcma/bcma_driver_chipcommon.h
> index 0cb6638b5..525155658 100644
> --- a/include/linux/bcma/bcma_driver_chipcommon.h
> +++ b/include/linux/bcma/bcma_driver_chipcommon.h
> @@ -107,6 +107,7 @@
>  #define  BCMA_CC_CHIPST_4706_PCIE1_DISABLE     BIT(5) /* PCIE1 enable strap pin */
>  #define  BCMA_CC_CHIPST_5357_NAND_BOOT         BIT(4) /* NAND boot, valid for CC rev 38 and/or BCM5357 */
>  #define  BCMA_CC_CHIPST_4360_XTAL_40MZ         0x00000001
> +#define  BCMA_CC_CHIPST_4360_RSRC_INIT_MODE0   0x00000020
>  #define BCMA_CC_JCMD                   0x0030          /* Rev >= 10 only */
>  #define  BCMA_CC_JCMD_START            0x80000000
>  #define  BCMA_CC_JCMD_BUSY             0x80000000
> @@ -500,6 +501,16 @@
>  #define BCMA_CC_PMU_PLL_CTL3           3
>  #define BCMA_CC_PMU_PLL_CTL4           4
>  #define BCMA_CC_PMU_PLL_CTL5           5
> +#define BCMA_CC_PMU_PLL_CTL6           6
> +#define BCMA_CC_PMU_PLL_CTL7           7
> +#define BCMA_CC_PMU_PLL_CTL14          14
> +#define BCMA_CC_PMU_PLL_CTL15          15
> +
> +/* BCM4360 PLL control 2 */
> +#define BCMA_CC_PMU4360_P1DIV_SHIFT            0
> +#define BCMA_CC_PMU4360_NDIV_MODE_SHIFT                4
> +#define  BCMA_CC_PMU4360_NDIV_MODE_FRAC                3
> +#define BCMA_CC_PMU4360_NDIV_INT_SHIFT         7
Consider using GENMASK/FIELD_PREP
>
>  #define BCMA_CC_PMU1_PLL0_PC0_P1DIV_MASK       0x00f00000
>  #define BCMA_CC_PMU1_PLL0_PC0_P1DIV_SHIFT      20
> @@ -527,6 +538,9 @@
>  #define BCMA_CHIPCTL_4331_BT_SHD0_ON_GPIO4     BIT(16) /* enable bt_shd0 at gpio4 */
>  #define BCMA_CHIPCTL_4331_BT_SHD1_ON_GPIO5     BIT(17) /* enable bt_shd1 at gpio5 */
>
> +/* BCM4360 ChipControl 1 */
> +#define BCMA_CHIPCTL1_4360_REFCLK_EN           BIT(11)
> +
>  /* 43224 chip-specific ChipControl register bits */
>  #define BCMA_CCTRL_43224_GPIO_TOGGLE           0x8000          /* gpio[3:0] pins as btcoex or s/w gpio */
>  #define BCMA_CCTRL_43224A0_12MA_LED_DRIVE      0x00F000F0      /* 12 mA drive strength */
>
> --
> 2.34.1
>
>

Best regards,
Jie Feng
