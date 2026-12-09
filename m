Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842483;
	b=XEa6mnpFVT+stUzpxptM/6loc1KZfVfQ3yjcoOVMrTN6HLuBMj1dfdKILenPELDV0rt6
	 HfMKqH2gXvDumMO+buJP1J9dxcEGiKooLoA7+egzCqgT2OvD4gPwyTTpeukNjG5Vp0La2
	 0wFEHUQrnuYeFLYeQnrfKlgCfpwPMzz2LQABaZt1+VRZlG+TFmFXWA7J4/5L2TUCdja9i
	 ygKTqFXbvzvShqwdDKFQXBq7o0bIw+QOH2CCrQH/HUnnAjsgd6Yx6sfmyMY/rNpetuOye
	 gr4Bxu4457BMaGqXVkEsKU7qtBVolz1XOom1LbhiTx2S4JM4g8JSYg2T7al8XuXV8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842483;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SKZiGWdB8pwVVW+mMxr5BhI0WiKWNSDXM6rJcsZy6+c=;
	b=Kvj/J/1ufy506QnUzZbaVG4lUpjSDixzB7PDYm4rfPSzWFY4ZnkLqYM3uJQ6ez862a2K
	 V23/MvNCLJp1gXcY97MOH0LTwlfWbZQaCCqU3Wxs6mgulx5/k8ySDd6LEDjynZx/3uHZP
	 sb1hcO/4EgnvHGP5TGAFfjUJkrVXmhXvc8B7bS8NkGbScGl9ceWDp7ncnrhOO3N+kUO7l
	 dURPj7t2709eFUYtQLI2yg2FULM0/gWtDgRhHBiGg1cgR0wnhffMSMPUY3DeNGCHOSOEb
	 clXkFoe7cPvHMF5ERlhdZEt6/gSXIS5quXU0l8jM0om9zOBDJJaQUzCY8KcXoSSzgjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a18wDV8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6335606A31D;
	Wed,  9 Dec 2026 18:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a18wDV8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC2B1F0092B;
	Wed,  9 Dec 2026 18:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842483;
	bh=SKZiGWdB8pwVVW+mMxr5BhI0WiKWNSDXM6rJcsZy6+c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a18wDV8eMqQ3QmFUayWoSKjpowsxAAe6NV7pQb6Q8TpedjXCK6fD5NkSY1F5DjXM9
	 +ReiYXqZoub+iNWRqLBaTwAtVHI5fCa4xca6YHWScM1kPUwNwxquKd90Qy8aTbJZQ0
	 F+7QPek3DFim6GAoLI3RyU7ebEfRXBbc7+HtiFfBzTCWBtyZutf3hbqvoIXMBW68ZF
	 aTOho7CXm2d7/ubkscMsfdfCkdc/YrEo6nPu9drzDuD4o23m6C0Af98gxYj0RpTDwM
	 KZVCVdy3WluU9RAHAxkurcotNEd5AOeuWjp3CCS4IFMKwXId8U1geblvPNx6nLr4P7
	 uMoa1uzovgiaQ==
Subject:
 Re: [PATCH net-next 1/5] dt-bindings: reset: add HPE GXP reset controller
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, marcello.bauer@9elements.com,
 linux@armlinux.org.uk, tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 georg.hackel@9elements.com
Date: Wed, 09 Dec 2026 18:54:42 +0000
Message-ID: <179684248206.3148.17154029595477835803@kernel.org>
In-Reply-To: <20261205-umac-v1-1-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-1-0796aa6e51c7@9elements.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Possible wrong hardware description:
  Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml describes…

--

dt-bindings: reset: add HPE GXP reset controller

This adds a binding for the HPE GXP SoC reset controller. The controller
is a single register with one reset line per bit, and a line stays
asserted while its bit is set.

> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
> new file mode 100644
> index 0000000000000..715e26f8fe41a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: hpe,gxp-reset
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#reset-cells':
> +    const: 1
> +    description: Bit number of the reset line.

[ ... ]

> +examples:
> +  - |
> +    reset-controller@c00000c0 {
> +        compatible = "hpe,gxp-reset";
> +        reg = <0xc00000c0 0x4>;
> +        #reset-cells = <1>;
> +    };

[Severity: Low]
Is this register really a standalone MMIO block, or is it part of the GXP
system register bank?

GXP already describes its shared SoC control registers as a syscon.
hpe,gxp-sysreg is listed in mfd/syscon.yaml. snps,dwcmshc-sdhci.yaml uses
a hpe,gxp-sysreg = <&syscon offset> phandle to reach the MSHCCS register
inside that block. hpe,gxp-i2c.yaml also points at a shared system
controller syscon.

The example address 0xc00000c0 is in the low AHB control area of
hpe-gxp.dtsi, between timer@80 and the UARTs at 0xe0/0xe8/0xf0. System
registers would be expected in that area.

If 0xc00000c0 is inside the sysreg window, this binding would put a
single-register node layout into DT ABI that doesn't match the hardware.
Two nodes would then describe the same physical register.

The later patch "reset: simple: add HPE GXP support" in this series binds
reset-simple to this compatible. reset_simple_probe() claims the region
with devm_platform_get_and_ioremap_resource() and does read-modify-write
under its own spinlock in reset_simple_update(). Any syscon regmap users
of the same register would use a separate mapping with separate locking.

When a single reset register sits inside a system controller, the usual
approach is to make the syscon, or a child node without its own MMIO
claim, the #reset-cells provider.

The tree doesn't show where the sysreg block starts or how large it is,
so this overlap can't be confirmed or ruled out from here. Can you check
the GXP register map and confirm that 0xc00000c0 is not part of the
system register block?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-umac-v1-0-0796aa6e51c7%409elements.com
