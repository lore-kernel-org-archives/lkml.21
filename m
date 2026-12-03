Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314524;
	b=Cw8phHduZW8xnqhLxv/rBVCUY//nNdjs2qjU6dTYPbysX123YV/3+6wt/9a40pSqVPTw
	 NCwja7v0v+TRvvWRLqsfapE2Ngsc57stashysptKP9ajIzeOO61Z5pEW/jv7N49Y648yZ
	 lzexY0Y8q3mixfVt4DaTplfAdANYOkWN+Af7Z2Tqin8ayrrudiXmG3jpFHMqVYpGHG92K
	 w18ejQVqGyBo3VP4fDJfvth5IeZQIOBZUNSekHCddRJGKglwJnBNurUY9Q2h2DcNEO+cq
	 w3mOR2icBv3cxzCQ03w8Rk+qEaVsK6Q1E8Tt3hbKbbv3VYhWuA63v4ra04vWbQ6SICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PNuHDuhQIVftTVesjmLPM+9ek5ibTgkcsUYAD2tI7vQ=;
	b=UxCOpiRo2U36VDSYGP/KT1goSyQHYVATISwVXJN7pMZsLtjDGDnuTX+C/huKIIClQ+44
	 8PvmWVIOxCD7qo1KIxeIpuBdke2b4aR3jqRcIeuU4HKj1puyl+DDr55MNPj8lkUHxW27d
	 zds2FqhVFOlhngmjUAJXidiaMT037chUjCEm80u7WB4rDY8ZsZz7BX6r8yHU/VudORk7o
	 QQSjWx7jKueEvxJQdq1v0sBM/83gmA4UNoJZ7LjQZ5gSDu6Sh5qA7vCYQLGbgOzqf1fXB
	 F6ILzMk7bUgXfthXfFFGr6P+iG/6jjzPqjE3iLIO88tpZdd+laaSJ7njGJmF9DBe1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="n9/BXUis";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6374D606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6374D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n9/BXUis
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so22250060a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796314522; x=1796919322; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PNuHDuhQIVftTVesjmLPM+9ek5ibTgkcsUYAD2tI7vQ=;
        b=n9/BXUisUWgw+0zKslWpTSYE4p72BKn+1uksBiCcnZaXlDeNX4naVCCJzXf74/1Khp
         6y7BXhS/VPhEeFoPPcoj9b3zm3wniy+GYnj7fwssxTqGWgUdaUrvanXWnN5G/2EvnUaY
         AJj4cI3P+4DXSVhhBzE8SjRmZ9hkevO7scJT4rh+01awYKYHNaPzcfNUu5m6CpAUjapX
         zpFgaZ7JhnYea9ZcTcD1KJu13zNJyAdazppTaWQAwx8weL6eBYH8IcUzVZuNyD5saTMV
         sSg3h27Oj/dx6r3i6txOlmpCgqU3KLy43BfATUz3vFRiwC7cC43Bh34LqVtgg7mtOWI/
         1/aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314522; x=1796919322;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNuHDuhQIVftTVesjmLPM+9ek5ibTgkcsUYAD2tI7vQ=;
        b=mgB1cV6ydT4uRMU7/kAeSeIA6CGP6i8VOvN3MO/bnm4/YaaV3OG6bcDwXKOAE4FoQo
         lF8+gdiYWcNAEzGDu41pPX5yH5kEHvsEOpqA19vmTR4wDwk6bpX0/thrC7RuzBAf4buf
         4beRje5mWeVLbb/E+021piNmY6HW2kD4ebn0pjSlWexAWOdYmbrDO8tMUy4TVtgxDgaq
         ozpfROHrLQ+aU7hAPrVm3M74nXJ+WSdC+t/arToreIv2BgEh5h8kRV4YYlmzKUYVx9u+
         /X+MKlFGdv7btFofYfiYbaEz9yhCVGytBymOlX0sSWa7ijS2TP1y2pda8bVHVpXMuwh8
         Nk6w==
X-Forwarded-Encrypted: i=1; AL+hErFa2SvXmtVuZhOtVDz7S3n00RvDk+uewNn1fHYxm28OA+v4EcI9lYnfOmRSQetNDLkDk73GhhG4PWXvj5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/m2cwxbbTYXgvhGL/6WEPvL797Y8kPlq2gR0ZI3o/HPDT6MKdA
	PlA+YAVXefE4CdR6G1NkdzwVvCqPuDCaTJGZL4iydntFSlpYG8s1rzg/7Fxr5EX+Ehg=
X-Gm-Gg: AZFdTZfyB/RGNAyztFrcmc0YxvsPo6/F74JgrsKpwH3ayQnZJ/KUfOrROpRa9qPh9UO
	GhLogxt+Kp0pMIhJypUACSFrfc30b0FnV65+XoLquKGZjgJgbs8UcKfdTdQzW678sX5E1KXy/Ow
	sS0WBY/3v8xk8YwKY2RZBpIwAhouIhcMtOgrZvYuKHbtgk5rJ8Tcn6pp1hM16zoZr+bJ5qHfE9o
	o91KjqKF7HXy3VdioEOMDJMUt0bAn3SVZEJZA5ErhZzGXvvcApSt0jKwM4iZcAlDVd6NWmUizmB
	Ajr0sIJ9YCPaEDOfzu7/VXn5Bii9FoG12sywtAe6LgYPU0dOlDKHyRMiOYeidyj/Ie2i66xpPpV
	vSMMmR7ji5+Fss/bTFwSA8ptN/wX5SlD6iAwmhLkCYxmUKJWAaguF9mIjVIU+d8b1HqmLckIcsB
	n3Gg8OD/oJXD9tUo3tw9IPCvDMNgfylGwSWDcZoV2MBsDnfb7/0RlXFWtHe4RFRx3oC7CjRg/VX
	Lv6lPO5nC4o3k6PPhWWKwfuB2gNqu8e0idp70epfgf8FolKnexkh9H2yUz4rjfiAMVlalqV5z7E
	FyGdXX0D+hxMjLImC4zpwelHnJVY/Cv+I0gOtC/fbaT8L/5n
X-Received: by 2002:a05:6402:c285:b0:6b4:21f6:ff48 with SMTP id 4fb4d7f45d1cf-6ba37c75f71mr21048264a12.3.1796314521723;
        Thu, 03 Dec 2026 08:15:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc604de8a7sm2065971a12.17.2026.12.03.08.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:15:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de, 
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <179630594987.3767986.13646328260055227206.b4-review@b4>
 <9f9281b0-c3a0-4496-8a0c-2f2ab433e736@riscstar.com>
Date: Thu, 03 Dec 2026 17:15:18 +0100
Message-Id: <179631451873.3767986.6611381674974548207.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9984; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tRHdAU5HMJZ3T3nLCx1pByIlC/x88VVn+Uzb7I2SDuE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCU6d1/Y6azj1RRE8+JrrbalqUR8qpX52r6yyuP1fuE
 H51Y75JRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACaSoMTwP08uuy7WLfbalG9y
 V9xTs98XLromKyo62/D4/uNJepKvzjIydK/99yVw049yvxmzVLW3Or+xMldsu8EVMOkO5wJl5ub
 /7AA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 09:59 -0600, Alex Elder wrote:
> On 12/3/26 7:52 AM, Jerome Brunet wrote:
> >> Define the binding for the clock and reset controller present in the
> >> Toshiba TC9564 SoC.
> >>
> >> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> >> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> >> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> >> Signed-off-by: Alex Elder <elder@riscstar.com>
> 
> Thanks for your message.  I respond to your question (and have
> a question of my own) at the end.
> 
> >> ---
> >> v4: - Reset IDs are now defined in a separate header file
> >>      - Clock and reset ID symbols now have a "TC9564_" prefix.
> >>      - A missing space in a guard #endif has been added
> >>
> >>   .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
> >>   MAINTAINERS                                   | 15 ++++
> >>   include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
> >>   include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
> >>   4 files changed, 139 insertions(+)
> >>   create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> >>   create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
> >>   create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
> >>
> >> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> >> new file mode 100644
> >> index 000000000000..0f55d18c6119
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> >> @@ -0,0 +1,74 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Toshiba TC9564 Clock and Reset Controllers
> >> +
> >> +maintainers:
> >> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> >> +  - Alex Elder <elder@kernel.org>
> >> +  - Daniel Thompson <danielt@kernel.org>
> >> +
> >> +description:
> >> +  The Toshiba TC9564 is an SoC accessed by a host system through the
> >> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
> >> +  an embedded PCIe endpoint that provides access to various peripherals
> >> +  within the SoC via its BARs.  These peripherals include a simple
> >> +  controller to gate internal clocks, and a reset controller.
> >> +
> >> +  The TC9564 chip has a single input clock.  Internally that clock is
> >> +  multiplied by a PLL, and the PLL signal is divided internally into
> >> +  a set of fixed rate, always-on clocks.
> >> +
> >> +  The clock controller exposes a set of simple gated clocks, which are
> >> +  controlled by two registers.  Each is derived from one of the internal
> >> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
> >> +  the chip, but support for enabling and disabling only a subset of them
> >> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
> >> +  to make it clear that they should never be disabled.
> >> +
> >> +  The reset controller uses two other registers to control a set of 13
> >> +  resets that can be asserted or deasserted.  Here too, only a subset
> >> +  of the resets can currently be managed, and the I2C and PCIE resets
> >> +  are treated as critical.
> >> +
> >> +  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
> >> +  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    items:
> >> +      - const: toshiba,tc9564-clock
> >> +
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  clocks:
> >> +    maxItems: 1
> >> +
> >> +  "#clock-cells":
> >> +    const: 1
> >> +
> >> +  "#reset-cells":
> >> +    const: 1
> >> +
> >> +required:
> >> +  - compatible
> >> +  - reg
> >> +  - clocks
> >> +  - "#clock-cells"
> >> +  - "#reset-cells"
> >> +
> >> +additionalProperties: false
> >> +
> >> +examples:
> >> +  - |
> >> +    clock-controller@1004 {
> >> +        compatible = "toshiba,tc9564-clock";
> >> +        reg = <0x1004 0x10>;
> >> +        clocks = <&tc9564_xo_board>;
> >> +        #clock-cells = <1>;
> >> +        #reset-cells = <1>;
> >> +    };
> >> diff --git a/MAINTAINERS b/MAINTAINERS
> >> index 93abbb315065..ed55ac25ac4c 100644
> >> --- a/MAINTAINERS
> >> +++ b/MAINTAINERS
> >> @@ -28332,6 +28332,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
> >>   F:	drivers/media/i2c/tc358743*
> >>   F:	include/media/i2c/tc358743.h
> >>   
> >> +TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
> >> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> >> +M:	Alex Elder <elder@kernel.org>
> >> +M:	Daniel Thompson <danielt@kernel.org>
> >> +S:	Maintained
> >> +F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> >> +F:	include/dt-bindings/clock/toshiba,tc9564.h
> >> +
> >>   TOSHIBA TC9564 PCI DRIVER
> >>   M:	Alex Elder <elder@kernel.org>
> >>   M:	Daniel Thompson <danielt@kernel.org>
> >> @@ -28339,6 +28347,13 @@ S:	Maintained
> >>   F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
> >>   F:	drivers/misc/tc9564-pci.c
> >>   
> >> +TOSHIBA TC9564 RESET CONTROLLER DRIVER
> >> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> >> +M:	Alex Elder <elder@kernel.org>
> >> +M:	Daniel Thompson <danielt@kernel.org>
> >> +S:	Maintained
> >> +F:	include/dt-bindings/reset/toshiba,tc9564.h
> >> +
> >>   TOSHIBA WMI HOTKEYS DRIVER
> >>   M:	Azael Avalos <coproscefalo@gmail.com>
> >>   L:	platform-driver-x86@vger.kernel.org
> >> diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
> >> new file mode 100644
> >> index 000000000000..540fef71016b
> >> --- /dev/null
> >> +++ b/include/dt-bindings/clock/toshiba,tc9564.h
> >> @@ -0,0 +1,26 @@
> >> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> >> +
> >> +/*
> >> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> >> + */
> >> +
> >> +#ifndef __CLOCK_TOSHIBA_TC9564_H__
> >> +#define __CLOCK_TOSHIBA_TC9564_H__
> >> +
> >> +/* Clock IDs */
> >> +
> >> +#define TC9564_CLK_I2C		0	/* critical */
> >> +#define TC9564_CLK_PCIE		1	/* critical */
> > 
> > "critical" is a Linux driver policy (CLK_IS_CRITICAL), not part of the
> > ID ABI. Drop the comments from the header; the driver is the place that
> > documents it.
> 
> OK.
> 
> >> +#define TC9564_CLK_MSIGEN	2
> >> +
> >> +#define TC9564_CLK_MAC0_TX	3
> >> +#define TC9564_CLK_MAC0_RX	4
> >> +#define TC9564_CLK_MAC0_125M	5
> >> +#define TC9564_CLK_MAC0_ALL	6
> >> +
> >> +#define TC9564_CLK_MAC1_TX	7
> >> +#define TC9564_CLK_MAC1_RX	8
> >> +#define TC9564_CLK_MAC1_125M	9
> >> +#define TC9564_CLK_MAC1_ALL	10
> >> +
> >> +#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
> >> diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
> >> new file mode 100644
> >> index 000000000000..942a284b0d2f
> >> --- /dev/null
> >> +++ b/include/dt-bindings/reset/toshiba,tc9564.h
> >> @@ -0,0 +1,24 @@
> >> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> >> +
> >> +/*
> >> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> >> + */
> >> +
> >> +#ifndef __RESET_TOSHIBA_TC9564_H__
> >> +#define __RESET_TOSHIBA_TC9564_H__
> >> +
> >> +/* Reset IDs */
> >> +
> >> +#define TC9564_RST_I2C		0	/* critical */
> >> +#define TC9564_RST_PCIE		1	/* critical */
> > 
> > You WARN() and error out on those 2 id. Why expose them then ?
> 
> Because you suggested it, basically.
> 
> 
> Earlier, I "defined" these but commented out the
> definition (this was for clock IDs, but the reset IDs
> are the same situation).
>    https://lore.kernel.org/lkml/20261012152408.3729237-1-elder@riscstar.com/
> 
> In response to patch 2, you said:
> 
>    > +/*
>    > + * The PCIe and I2C clocks are controllable, but we depend on PCIe
>    > + * and that relies on I2C, so we don't allow them to be disabled.
>    > + */
>    > +static const struct tc9564_clock_init tc9564_clock_init[] = {
>    > +	TC9564_CLOCK_INIT0(MCU, 0),
>    > +	TC9564_CLOCK_INIT0(INTC, 4),
>    > +	/* TC9564_CLOCK_INIT0(PCIE, 9), */
>    > +	/* TC9564_CLOCK_INIT0(I2C, 12), */
> 
>    Please don't leave commented-out code. The comment above already
>    explains why these two clocks are not exposed.
> 
>    BTW, the comment points more toward CLK_IS_CRITICAL, rather
>    than removing the clocks.
> 
>    None of the consumer will ever need those clocks ?
> 
> 
> We have requested a well-defined clock tree from the vendor,
> and our last request produced nothing new.  I decided it would
> be better to simply avoid defining any clock or reset ID that
> we don't actually use in code, and that includes the PCIe and
> I2C clocks and resets.
> 
> I posted a new version of the series, in which the clock driver
> is essentially rewritten.  I see now that I neglected to explain
> the fact that some of the IDs are no longer defined.
>    https://lore.kernel.org/all/20261104004332.2141282-1-elder@riscstar.com/
> 
> In response to patch 3 in that series, you asked:
> 
>    Could you explain why clock PCIe and I2C that where critical
>    in the previous version have been left out ? they are not critical
>    anymore ?

That question was about clocks. I honestly have no idea what a critical
reset might be. I can only tell that providing an ID just to error out
on it is odd.

> 
> I explained (as I did above) that I omitted unused clocks, but agreed
> to add these back again based on your comment.
>

The ID I commented on above is not a clock

-- 
Jerome

