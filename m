Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879646;
	b=5cu2i82VSHowdGSZ1uHL6IfmWMdiYXvn8G7Wtyt8qFHWgfAguYLYxkaHe0L7B9Q1ZHcT
	 1VGXeBh9v6LwUd/yQ1uXpEg/HHeXeam6DGmtOaKT8lHB67QROxP2qwnUlQhtvw7mi1W6R
	 exiqmEgXCJ0EVP2ixsQAFjSF5zZCZSTpDRPuRGodasYJ96mQIvvCS9geVtHpFPIsuF6N3
	 C0RrXSLhOY4Xk7L54eUAXgaSgGNV/O9yyXzl4WRUqR2BXPiEJHteuyza3NOVHoLDWybwA
	 u/dtQfosgxBDoLZIG5ht0TarXuta4Yoo0HxwdULSorW/jPu8YRlrekjKXuiH7bF3Dyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879646;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mOQTrLOh4slbsj6jSJky9Azs6+GcngwrNYhWfNlfWxM=;
	b=fsdOoIbAzfV9PN08FYMM2ZM4QYBq7rgOxiRQbrs1LAAUGAvJQ8cgF0b/JwmXR6oiDeC/
	 JJbQEkaAM9NP8GbWCRuX8tgOJJdZhuQlZujkZp3AaeUCrae//PbmBDQqlEeh5Kr6ui8hW
	 pKPEJZhh+p3/Sq+i3MUYFn9UyTe/Tfcpav70WZQ3FQew8p+x4S2axaD9rkgs3pBkkHkEA
	 dRuPaXIHyMDgpL8LCYLFRAj2fKsThKidz9PyWrwKAqdL0vU0/S3WJ19jmrkyceHqMYfwP
	 sdyutjtjyJDnQaEdzYGF2A0IZraO7HHuMi2NjonvajIRpWuZoxYYTOPZaTYG74upl6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEf3LZat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4166D606AB1D;
	Mon, 21 Dec 2026 19:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEf3LZat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD8891F000DD;
	Mon, 21 Dec 2026 19:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879645;
	bh=mOQTrLOh4slbsj6jSJky9Azs6+GcngwrNYhWfNlfWxM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kEf3LZatZ4CS/6DNfC6+Alm+6WpYq+qnKH5JUxXsWq7cXpEOh3T10WkB6qRDKET8I
	 HLKm6cRCGG69LmQo/v7QrzDujxfH6r5lrovlQT3JlWSUjtr5dd40ID8SS6sLT7V/Qw
	 bkNYUZu8G4K+o47NbnTdOwKBAppHFAnCHpubzmetu/J24xyZ3gzJMJ7U7oJncq0DDi
	 X1eBBKkTNBor4dBbTNR/jV7cVcIRRYkNtFggcwH3Pog0En3xYbMh+1MiM0S+FVrMU2
	 5SBsiWnqDjHrpsEROiHw2/RCu04CluV8H5pxW3VrSp3/vA/lbjWndsydd06ngHKxEV
	 rH3L70NgsP0fQ==
Subject:
 Re: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset controller
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 ratbert@faraday-tech.com, marcello.bauer@9elements.com, linux@armlinux.org.uk,
 tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 georg.hackel@9elements.com
Date: Mon, 21 Dec 2026 19:00:44 +0000
Message-ID: <179787964439.3147.12386142076949050350@kernel.org>
In-Reply-To: <20261217-umac-v4-1-5b09ed224277@9elements.com>
References: <20261217-umac-v4-1-5b09ed224277@9elements.com>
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

- [Low] The binding in Documentation/devicetree/bindings/reset/hpe,gxp-
  reset.yaml describes one 32-bit register (reg = <0xc00000c0 0x4>, one…

--

dt-bindings: reset: add HPE GXP reset controller

This commit adds a devicetree binding for the HPE GXP SoC reset
controller. The controller is a single register with one reset line
per bit, and the binding describes it as a standalone device on the
GXP AHB bus.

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

[ ... ]

> +examples:
> +  - |
> +    reset-controller@c00000c0 {
> +        compatible = "hpe,gxp-reset";
> +        reg = <0xc00000c0 0x4>;
> +        #reset-cells = <1>;
> +    };

[Severity: Low]
Is this 4-byte register really a separate IP block? It could also be
one register inside a larger GXP system control region.

The commit message says:

    The reset controller is a standalone device on AHB bus of the GXP SoC.

No register map or block boundaries back this up.

The GXP SoC already has a shared system register block.
Documentation/devicetree/bindings/mfd/syscon.yaml lists
hpe,gxp-sysreg, and other GXP peripherals reach their control bits
through it with a phandle plus an offset. For example, in
drivers/mmc/host/sdhci-of-dwcmshc.c:

dwcmshc_hpe_gsc_init() {
    ...
    soc_ctrl = syscon_regmap_lookup_by_phandle_args(dev->of_node,
                    "hpe,gxp-sysreg", 1, &reg_offset);
    ...
}

drivers/i2c/busses/i2c-gxp.c uses the same block for the shared I2C
INTSTAT/INTEN registers.

In arch/arm/boot/dts/hpe/hpe-gxp.dtsi, offset 0xc0 under ahb@c0000000
sits among small sub-blocks, between timer@80 (reg = <0x80 0x16>) and
serial@e0/e8/f0.

What happens if 0xc00000c0..0xc00000c3 falls inside the hpe,gxp-sysreg
block or another shared control window? This binding would then add a
second, overlapping node for the same hardware. The reset driver and
the syscon users would do uncoordinated read-modify-write on
neighbouring registers.

Moving the reset function into the sysreg syscon later, as a child
node or a provider, would change the DT ABI. Could you check the GXP
register map and confirm this register is not part of hpe,gxp-sysreg?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-umac-v4-0-5b09ed224277%409elements.com
