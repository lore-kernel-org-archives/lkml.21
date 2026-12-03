Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305956;
	b=V0TnNILGs2wlah6A1JvtjA6VaghM8zYyzN2dE+hAxUZX/lLhs+1B+43QwBmHmaQTjrM4
	 UaCKSP2i0bKDQkvA4NDEsEIUMNfbawLRUu+FRPZwt2GGigG4eT3rcownglU2PCOG5YRoB
	 cLKuretl1yphpmNLeZnZWDoMuZsaTxgtxWbuPBHr6aKVjD7P5pDaHEGjNdYh3Z0xph5BO
	 bruzYhcsJLLw64lvuQNc/6g+kewa8q30Jvbqt3kLiR50FapC69pDuzM5mpaaWwK3b7c2h
	 ePspfBQ+ElLIrL1Nv113/RIXFQG5MklTpUDFSP8sNDdXH23tiqNoUdVbsBrOuQffXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
	b=d3uzjunTgGMKaSvPtJFbsKXAO56Ex5jc1sabNBn2g4UZa8wbfZhfbbk7HN3MQcApCSHq
	 ok7YY/Jv74DNx4H+dnjh5lFV8gEyH3F1CYOvY4YTKIvi+fRXFFs4e2pPRG4nCw6jOYJJF
	 VGDivlNNT3Z5Sx+jOrq270wBtn4C0HBMFGPS94Y88U2HDq6nzwu4XTixZfhB2vtZkvXu5
	 wCr3N5TBe21QqKbn6lqYqOgzloCVWKblo107GwCJw/qa0YwbToOMbN5x0pitRx2DU+6Tf
	 la4yauIegbRo8EXhTEGKUqPjEdgANrMpQISqQWw2gRUDurm1KlmJSbJf364QlZ5pyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e96t3GJi;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24FF606A692
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24FF606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e96t3GJi
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so112027235e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305954; x=1796910754; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
        b=e96t3GJidlLWzCv5/D/VACu29VGi41VhZyJo89fyMEXgREhBO2YZlXfxEHxWWfpB4k
         1y2kyYg3zbRAoOpnkqNzPkKHKmKU5JU4Gnrdlgb+lIu84JJWAIjsXytEgLKDoQQLU2d3
         gMG95Px7T34VtXarTMSIv0J5b2SmJAe2Sp+ujUAcDwlKToZFOpFD1l5Ptb9VatGTaLnz
         4Tci/geSuMnMCGlBHOXu5cW5MPrR/kxhVNJqVDFmaMUgmRK1loAcm/ud06Me/1GAln01
         NuozbV0liiF87oGJWqpefExWU0ncqsAxFjCOx+vxX/o/MXduPrmHo24n1IEOAONoPtz9
         IC1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305954; x=1796910754;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZXIp+Xcw8/nXtCv0oMAjJ3WNWlnb4ZjmhIbDgK+I3U=;
        b=1v5KiwTmqG54yaGqCodRcol9M485Sl+12nOoVwGgGO/ToUj31NrqFrWG6EIx0BRAnj
         PFvGHnHmkC6rR6vuK360s0IxWY6rkHouNUVD201yUpWYtWjaTIROEx2GhewOjlEElymJ
         gStcqx+pwfbykQBW0YVvuoGqFsBoXdOp/1FTQSEMbeE03yX//0ewZVVSFp+o/qTnJat0
         /UBAjjnLvSbrk8p8bhIJoWifdRC8w61NT3gFlCL9e34JRtcYmR/GVIZ9Lj3QMuDCg6UF
         DiqkuJHFd6NN2HlkOLKY0AGOH2wpl63xzLA/kFg49VhT7+auwpdeKARDX++0t7wnXgdi
         l/sQ==
X-Forwarded-Encrypted: i=1; AL+hErGgejYg2qTU/p4QhFfUy/GUxfA9I30swoYshFYgfLj+1l3KVMZTzCcvm1s/lr2UgyusisQhAsRt2qRrFVM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RZJ/eZJ7DFPAd5z0uUl5i9tXnq/4T60ch2VnaxOLx9K6bQZD7
	jT9FzlN0T7kB3R6aVrciVty5gxBQ6wKYF8M4WGTGdf4GQhXy4IHK2BsRanZE4X3qgLI=
X-Gm-Gg: AZFdTZchWB59J8hOtq4tIWDXtcdmZ7kNoYV+t8a4I5aVmI924Zpq3mvPr9rmb+ribj4
	M54vaL2nbL3163et5ZbAQP1T6B9hxhy5wXdva8kjhNx7XqirB0+lnyTqScQ8ahxRu+U/EyXSM2e
	47edsysSBf4JQXou1Q57sWVzimiHGhSVThUO5gCbucYlZInyVk3wW1KJzFkreA/bJr+VuHx8GXi
	8zbDriEQ97nfbFAOmhTNqUqGu+IjUWwCmFHCqH9HnbTNG8szUXPW0JLiqWhKwYTlfXgF9pTRQ+n
	OltWPMwc+3/pY9kb50WmPgxSmzYnbphIZj7LypRF7S0Qn4Hu9vlyCx/v6r/y4m69Q8kmhVndLij
	WciAaVt/Ebj+hBAw5mNq4NRVJ6dOtcveQB//aTrH0T4yIddRw4y8QG1dWrXJPhqtmk/gsU+kjqa
	1x5MmE1OaOiK1nl1pWJ55vfwYgkJ/qPA7ZeV3IbvICfzx3KzHdYAOztcw89c74+yURaL0bIssd0
	GAdD4USbFUGuw0HgmGF3xlmtIZ5LRVRTtzQCE6rzZVTKOj+WyEhJdNa3So5MFWYIEGsL2e2leZd
	p4oQXZXmoQr760U2TAwrJysiR8NDBaQKs8ueQHTkFUVlUubu
X-Received: by 2002:a05:600c:a115:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bba5e19362mr413141285e9.33.1796305954356;
        Thu, 03 Dec 2026 05:52:34 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c77sm84047065e9.2.2026.12.03.05.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:33 -0800 (PST)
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
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261201160810.2422466-2-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
Date: Thu, 03 Dec 2026 14:52:29 +0100
Message-Id: <179630594987.3767986.13646328260055227206.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7027; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QkabBnUNjbWUcyoXoLnAaQQojDgABLRKKxPLmTLzP04=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCJfLxBvlzjlzQ/hfluHx5wo1bFVGypfHbPU7mW5+rs
 +m691yso5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABPJF2X4p2F96sfiB8fmM8Sr
 c/x7XvNEsIAhKHzXkXvTHOexKiSf+MDwVyIqlCXgqU5qgjtnRMyh2zeE/5eLSxrr9CcXPumtULv
 MCgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> Define the binding for the clock and reset controller present in the
> Toshiba TC9564 SoC.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v4: - Reset IDs are now defined in a separate header file
>     - Clock and reset ID symbols now have a "TC9564_" prefix.
>     - A missing space in a guard #endif has been added
> 
>  .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>  MAINTAINERS                                   | 15 ++++
>  include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>  include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>  4 files changed, 139 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>  create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>  create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
>
> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> new file mode 100644
> index 000000000000..0f55d18c6119
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Toshiba TC9564 Clock and Reset Controllers
> +
> +maintainers:
> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +  - Alex Elder <elder@kernel.org>
> +  - Daniel Thompson <danielt@kernel.org>
> +
> +description:
> +  The Toshiba TC9564 is an SoC accessed by a host system through the
> +  upstream PCIe port on the PCIe switch it implements.  The chip includes
> +  an embedded PCIe endpoint that provides access to various peripherals
> +  within the SoC via its BARs.  These peripherals include a simple
> +  controller to gate internal clocks, and a reset controller.
> +
> +  The TC9564 chip has a single input clock.  Internally that clock is
> +  multiplied by a PLL, and the PLL signal is divided internally into
> +  a set of fixed rate, always-on clocks.
> +
> +  The clock controller exposes a set of simple gated clocks, which are
> +  controlled by two registers.  Each is derived from one of the internal
> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
> +  the chip, but support for enabling and disabling only a subset of them
> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
> +  to make it clear that they should never be disabled.
> +
> +  The reset controller uses two other registers to control a set of 13
> +  resets that can be asserted or deasserted.  Here too, only a subset
> +  of the resets can currently be managed, and the I2C and PCIE resets
> +  are treated as critical.
> +
> +  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
> +  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: toshiba,tc9564-clock
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  "#clock-cells":
> +    const: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - "#clock-cells"
> +  - "#reset-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    clock-controller@1004 {
> +        compatible = "toshiba,tc9564-clock";
> +        reg = <0x1004 0x10>;
> +        clocks = <&tc9564_xo_board>;
> +        #clock-cells = <1>;
> +        #reset-cells = <1>;
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..ed55ac25ac4c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28332,6 +28332,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
>  F:	drivers/media/i2c/tc358743*
>  F:	include/media/i2c/tc358743.h
>  
> +TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Alex Elder <elder@kernel.org>
> +M:	Daniel Thompson <danielt@kernel.org>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> +F:	include/dt-bindings/clock/toshiba,tc9564.h
> +
>  TOSHIBA TC9564 PCI DRIVER
>  M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
> @@ -28339,6 +28347,13 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
>  F:	drivers/misc/tc9564-pci.c
>  
> +TOSHIBA TC9564 RESET CONTROLLER DRIVER
> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +M:	Alex Elder <elder@kernel.org>
> +M:	Daniel Thompson <danielt@kernel.org>
> +S:	Maintained
> +F:	include/dt-bindings/reset/toshiba,tc9564.h
> +
>  TOSHIBA WMI HOTKEYS DRIVER
>  M:	Azael Avalos <coproscefalo@gmail.com>
>  L:	platform-driver-x86@vger.kernel.org
> diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
> new file mode 100644
> index 000000000000..540fef71016b
> --- /dev/null
> +++ b/include/dt-bindings/clock/toshiba,tc9564.h
> @@ -0,0 +1,26 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#ifndef __CLOCK_TOSHIBA_TC9564_H__
> +#define __CLOCK_TOSHIBA_TC9564_H__
> +
> +/* Clock IDs */
> +
> +#define TC9564_CLK_I2C		0	/* critical */
> +#define TC9564_CLK_PCIE		1	/* critical */

"critical" is a Linux driver policy (CLK_IS_CRITICAL), not part of the
ID ABI. Drop the comments from the header; the driver is the place that
documents it.

> +#define TC9564_CLK_MSIGEN	2
> +
> +#define TC9564_CLK_MAC0_TX	3
> +#define TC9564_CLK_MAC0_RX	4
> +#define TC9564_CLK_MAC0_125M	5
> +#define TC9564_CLK_MAC0_ALL	6
> +
> +#define TC9564_CLK_MAC1_TX	7
> +#define TC9564_CLK_MAC1_RX	8
> +#define TC9564_CLK_MAC1_125M	9
> +#define TC9564_CLK_MAC1_ALL	10
> +
> +#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
> diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
> new file mode 100644
> index 000000000000..942a284b0d2f
> --- /dev/null
> +++ b/include/dt-bindings/reset/toshiba,tc9564.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#ifndef __RESET_TOSHIBA_TC9564_H__
> +#define __RESET_TOSHIBA_TC9564_H__
> +
> +/* Reset IDs */
> +
> +#define TC9564_RST_I2C		0	/* critical */
> +#define TC9564_RST_PCIE		1	/* critical */

You WARN() and error out on those 2 id. Why expose them then ?

-- 
Jerome

