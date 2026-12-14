Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282136;
	b=TV/yLcxNOmsykRWmDSieZLXnPNNiNdv5FGFRm5fs362VU5zcDi4N3tIfJLzbJuNNIDV7
	 9OQwlxVMjBP627k5g3MlAH0hv9zBP08SasQKlpFtHTZbzD1Q53947Vj95xR4kJBiNgnRZ
	 FgmnhrzlM/Vrx54Kfy0oT4H3YQDzgUZeksT5H9yOUErAlsehKaD6wQcwW7DZN7K4XyfFJ
	 CyJ49NrxxrKB/DdPZACXdkDNV5zHmAw4l9KdjISMjgzNBMi+OVaNjO865b3/cHu/dJnr0
	 jwnlwyE30DaLMPOMr6QdVW/OTcQVBUHPQY2v918NexEQ+Wgjq0LBdlyB6/Xk1e9m5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282136;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uhMydKgO8p/41VYtVOm4n0ZFsUp4vZp248d3ekQ0f/g=;
	b=N1CVR71loo28TkdnJFFmn2BFov6MbIWT9Rzz/uYgsGKDAk8F6tF9SPVAyp/ZSdU93Qld
	 XVp1sXNFz71IiKi3xmd9U3aiFpveWzrh8sdjbEkoSr5iRGgH+k6BCKZFcKvIPJ0PL+HGu
	 LB5TvmpKsILu3rPmbFsNLfgkBO2sDeK8yiDXFTqc4Fn6KlLKGMYC9AcNE26K1r1tqNElR
	 g15XFNbgpj22MVW0mxKxMayz8ONzH2Ea0qo9qmY1e0CEcwfxWhfBVLK8lFY85zOjsb6nO
	 x67S2pAVzVpBjIjVSjxUdikSffx+vf93on2bD21+tsxLUb+AaghTqpJh8V4NkRUMjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XevsnwCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3639F606A31D;
	Mon, 14 Dec 2026 21:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XevsnwCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40481F01574;
	Mon, 14 Dec 2026 21:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282136;
	bh=uhMydKgO8p/41VYtVOm4n0ZFsUp4vZp248d3ekQ0f/g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XevsnwCIDOh+xOHISEUFbXJ5yKeA/roxhVjfa2VzowaG9A1DmfzcEHvOYfUwnTiZV
	 8isxt17ZwD/pQGrUbMpvUAN3JJRpQOZk8WE1/mjH40wRONNIgW5fCldbpfY2ioQvaF
	 o78aNEq6ZpYh1Hr6deWvw5PW2tQ3SmdJ2pQoE3cWQgDalpPZ3pMoG00btxSpg74pcN
	 vaQaSiDmW2b6qTWplRDedXIcGbnIhwhdFYTk8yj9L+hRDmiy9jEgkQnRLH5EaWZYq1
	 4HOHOT3Bt5eb0rGHh63I7tl85c2NHk09n6ihZYHJBqF2NQuYbYyc9pbnnSo5AhqQS+
	 xcCZAvN/OCnbQ==
Subject:
 Re: [PATCH net-next v7 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
From: netdev-bot+sashiko@kernel.org
To: jszhang@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 sebastian.hesselbarth@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com
Date: Mon, 14 Dec 2026 21:02:14 +0000
Message-ID: <179728213441.3136.741792223581225750@kernel.org>
In-Reply-To: <20261211145940.9010-2-jszhang@kernel.org>
References: <20261211145940.9010-2-jszhang@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new binding says the first clock, 'stmmaceth', is the MAC
  reference clock *before* the SL2610 divide-by-two, so it must run at…

--

dt-bindings: net: Add Synaptics SL2610 DWMAC

This adds a binding for the Synaptics SL2610 integration of DWMAC 5.40a.
On this SoC, system-controller registers control the PHY interface mode
and the routing of the shared MDC/MDIO signals. The commit also adds the
compatible to the common snps,dwmac.yaml schema.

> diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> new file mode 100644
> index 0000000000000..42e8bf4463d1e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml

[ ... ]

> +  clocks:
> +    items:
> +      - description:
> +          MAC reference clock, divided by two by the SL2610 clock logic
> +          before reaching the MAC. In RGMII mode, the DWMAC IP automatically
> +          selects the transmit clock rate according to its speed selection
> +          bits. The reference clock must run at 250 MHz for RGMII or
> +          100 MHz for RMII.
> +      - description: Peripheral register interface clock
> +      - description: PTP reference clock
> +
> +  clock-names:
> +    items:
> +      - const: stmmaceth
> +      - const: pclk
> +      - const: ptp_ref

[Severity: Medium]
Will the stmmac core get correct values from this clock?

The binding describes stmmaceth as the clock before the divide-by-two. So
the MAC receives 125 MHz (RGMII) or 50 MHz (RMII), but clk_get_rate() on
stmmaceth returns 250 MHz or 100 MHz.

The stmmac core treats plat->stmmac_clk as the CSR clock. For example,
dwmac4_core_init() programs the 1us tick counter from it:

drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c:dwmac4_core_init() {
    ...
	clk_rate = clk_get_rate(priv->plat->stmmac_clk);
	if (clk_rate >= 1000000)
		writel((clk_rate / 1000000) - 1,
		       ioaddr + GMAC4_MAC_ONEUS_TIC_COUNTER);
    ...
}

With this binding, that writes 249 instead of 124 for RGMII, or 99 instead
of 49 for RMII. EEE/LPI timing would then be off by a factor of two.

Other users of the same rate:

  - stmmac_clk_csr_set(), to pick the MDC divider
  - stmmac_usec2riwt() and stmmac_riwt2usec(), for RIWT coalescing
  - csr_clk_mhz, which is passed to stmmac_safety_feat_config()

The glue driver added later in this series (syna_dwmac_probe() in
dwmac-syna.c) does not set plat->clk_csr and does not account for the
divider in any other way. The pre-divider rate therefore reaches the core
unchanged.

If pclk is what actually drives clk_csr_i, all of these values come from
an unrelated clock whose rate changes with phy-mode. In that case MDC
could exceed the IEEE 802.3 2.5 MHz limit if pclk is faster than the
reported stmmaceth rate.

Should stmmaceth describe the clock that actually reaches the MAC (or its
CSR clock input), with the divider modelled in the clock provider? Or
should the glue driver compensate for the divider?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211145940.9010-1-jszhang%40kernel.org
