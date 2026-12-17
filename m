Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512346;
	b=do8Wg0tJrRDLXhhWouW/HXN9UVypxxolM9CSDUfcT6NsXrdU2bDM73x7ZkfLMXdw39p3
	 Cr67Yi4s4LAFBhsmrayjQVCicnhb8RF/tw6NOjdreum/YTbAtmJC8s6Hjd3ZFxDkBiL7M
	 hjioT6+JH9FdhDuo1p9gcGrqq4srinohZvfPyURv/zsMFJusjbwvV1Ha9/HH2cPLzMOco
	 M7o/KqeSY9/VhSboiNArMOvkeRW2mJxdFbKRLIDGbLxutbc3kHDM3PMGFXMS8gwqLsdRZ
	 gW+NGuldRvLNndVTi3e2O+TSe9kRqSfQ3NQzK7X/JionKvhy4Y24xDp/fSVYHp3NwZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512346;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mpOWModqxPGwt+OtAHMz+mmmTtJAJoyxhA4ROyN/Wr8=;
	b=qkFFDxw7BIxKIBNLlWIE2dhvTEPpyqhGXFw2JBHDVogEwxq8fs9oyPoxyZOx3fYGNq5a
	 Q2iFIEmnPk0QjkHQmwsmDf+nrb5C7TmqQplIzSgexgk3CTKvjq4WWHjUGWKxbLyQeA6uB
	 2baoU3JaQTrcBzPa/QyeiaWK3bbuwxQrOc2g/S8pEaavqzRRJc7ZLJy1BVUeXz19yCfbp
	 OruC3rdQBS01qKNS+a1U6pfxHs2WuZc8c1Ya8AC7wkdyo9ra8wjLBXNPnJAXpSJrWam6Z
	 Z9qH2lSJ/+6EpV3GlAxjo1VrO6qjmtZkeASE65+LE03RVCy62/ua6z6jHBOVXD4REcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3icM8+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B474F606A31D;
	Thu, 17 Dec 2026 12:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3icM8+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0A6C1F00936;
	Thu, 17 Dec 2026 12:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512346;
	bh=mpOWModqxPGwt+OtAHMz+mmmTtJAJoyxhA4ROyN/Wr8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P3icM8+w4bNId+lfiDjzyTE2pkUaZBliZqBvuwKKwAwTemCREf+almwaFH5CXbob4
	 NRNHD+G49pquG7UAb/6jy5cGp+ySW8a6uRZve9sHHxy1IYwbQrcwl/KC502OxMfi9P
	 pDTHwEcYL8/Sg9x2vKtjuqBoLl+InwFidXquGNrpGKJhnlR9+YF7XLB3zhBbh9Vc4Q
	 Bs5Z7QrFbFPrP2hUE5SWqqhY7W2H2FxhJu+pU9hjkWBNaQ70u3CF8jwV22QXcCpMBo
	 JY1C65gwsbfxfLzDSJWmETQJGyORqWVUegSjWlVu0Jf1KMwfahP+lh/3EMVs6PmN9y
	 Tiq1fqQno0YuQ==
Subject:
 Re: [PATCH net] net: stmmac: dwmac-motorcomm: reset the controller on resume
From: netdev-bot+sashiko@kernel.org
To: cornelius@wichering.eu
Cc: netdev@vger.kernel.org, me@ziyao.cc, g.nespolino@gmail.com,
 maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 12:59:05 +0000
Message-ID: <179751234530.3147.12313457234024505236@kernel.org>
In-Reply-To: <20261213175622.307949-1-cornelius@wichering.eu>
References: <20261213175622.307949-1-cornelius@wichering.eu>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] motorcomm_resume() in
  drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c now pulses…
- [Low] The new comment in motorcomm_resume() (dwmac-motorcomm.c:204-210)
  states a root cause as fact: the OOB WOL logic is left armed after…
- [Low] The commit message calls this a move of usleep_range(2000, 5000)
  into motorcomm_reset(), but it also changes the probe ordering…

--

net: stmmac: dwmac-motorcomm: reset the controller on resume

This commit makes motorcomm_resume() do a full SYS_RESET of the YT6801
controller, as motorcomm_probe() already does. The goal is to recover an
RX path that is dead after s2idle. The eFuse settle delay moves from
motorcomm_probe() into motorcomm_reset() so both callers get it.

Closes: https://lore.kernel.org/netdev/CAKx9m6PywVwkirvkAtz144c-yg71c2+OcNYOTM4Bjtd8dF2PaA@mail.gmail.com/

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> index 42f0b11a7b606..6621c0ccb6ef0 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> @@ -167,6 +167,13 @@ static void motorcomm_reset(struct dwmac_motorcomm_priv *priv)
>  	reg |= SYS_RESET_RESET;
>  	writel(reg, priv->base + SYS_RESET);
>  
> +	/*
> +	 * After system reset, the eFuse controller needs time to load
> +	 * its internal data. Without this delay, eFuse reads return
> +	 * all zeros, causing MAC address detection to fail.
> +	 */
> +	usleep_range(2000, 5000);
> +
>  	motorcomm_deassert_mdio_phy_reset(priv);
>  }

[Severity: Low]

The commit message calls this a move of the delay. Doesn't it also change
the probe ordering relative to the PHY reset release?

Before this patch, motorcomm_probe() did:

  SYS_RESET pulse
  motorcomm_deassert_mdio_phy_reset()
  usleep_range(2000, 5000)
  motorcomm_efuse_read_mac()
  ...
  stmmac_dvr_probe() (MDIO scan)

After this patch it does:

  SYS_RESET pulse
  usleep_range(2000, 5000)
  motorcomm_deassert_mdio_phy_reset()
  motorcomm_efuse_read_mac()
  ...
  stmmac_dvr_probe() (MDIO scan)

There used to be a 2-5 ms gap between releasing the PHY/MDIO reset and the
first eFuse and MDIO accesses in probe. That gap is now gone. Resume is not
affected, because there the deassert was already followed directly by
register programming.

Would moving the usleep_range() after motorcomm_deassert_mdio_phy_reset()
inside motorcomm_reset() keep the old probe ordering and still give resume
the eFuse delay?

> @@ -195,10 +202,13 @@ static int motorcomm_resume(struct device *dev, void *bsp_priv)
>  		return ret;
>  
>  	/*
> -	 * When recovering from D3hot, EPHY_MDIO_PHY_RESET is automatically
> -	 * asserted, and must be deasserted for normal operation.
> +	 * The controller may come back from suspend with its OOB WOL logic
> +	 * still armed, which blocks DMA interrupts: the link comes up but
> +	 * nothing is received. Writing OOB_WOL_CTRL_DIS does not reliably
> +	 * disarm it, only a system reset does. The reset also deasserts
> +	 * EPHY_MDIO_PHY_RESET, which is asserted when recovering from D3hot.
>  	 */

[Severity: Low]

Is there evidence for the OOB WOL root cause stated in this comment?

The commit message does not mention OOB WOL. It says the RX path goes
dead, that only a system reset was found to recover it, and that part of
the failure is not understood.

Nothing in the driver arms OOB WOL either. The suspend hook is plain
stmmac_pci_plat_suspend(), and motorcomm_init() still writes the disable
value on every resume:

motorcomm_init() {
    ...
	writel(OOB_WOL_CTRL_DIS, priv->base + OOB_WOL_CTRL);
}

The wording "does not reliably disarm it" reads like a confirmed hardware
erratum. Could the comment stick to what is known, i.e. the RX path can be
dead after resume and only SYS_RESET recovers it? Alternatively, could the
commit message give the evidence for the OOB WOL mechanism, such as a
register dump, a vendor statement or a test?

> -	motorcomm_deassert_mdio_phy_reset(priv);
> +	motorcomm_reset(priv);
>  	motorcomm_init(priv);

[Severity: Medium]

Does this reset leave the internal YT861x PHY at its power-on defaults
while phylib still thinks it is configured?

motorcomm_reset() has to call motorcomm_deassert_mdio_phy_reset() after
the SYS_RESET pulse. That suggests the pulse also puts the internal MDIO
bus and PHY into reset.

Nothing afterwards asks phylib to reprogram the PHY. stmmac sets
mac_managed_pm = true, so mdio_bus_phy_resume() returns early and
phy_init_hw() is never called. yt861x_config_init() is therefore not run
again. For example, the auto-sleep setting from the
"motorcomm,auto-sleep-disabled" property would be lost:

drivers/net/phy/motorcomm.c:yt861x_config_init() {
    ...
	return ytphy_modify_ext_with_lock(phydev,
					 YT8521_EXTREG_SLEEP_CONTROL1_REG,
					 YT8521_ESC1R_SLEEP_SW,
					 sleep ? YT8521_ESC1R_SLEEP_SW : 0);
}

On the MAC WoL path (priv->wolopts != 0), stmmac_resume() skips the PHY
handling, and phylink_resume() takes the PHYLINK_DISABLE_MAC_WOL branch:

drivers/net/phy/phylink.c:phylink_resume() {
    ...
		phylink_mac_initial_config(pl, true);

		/* Re-enable and re-resolve the link parameters */
		phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_MAC_WOL);
    ...
}

phy_start() is not called there, so config_aneg is not run again either.
The PHY would then renegotiate with autoneg on and all modes advertised,
while ethtool still reports the user's advertisement or forced
speed/duplex. Is that what happens here? Reaching this case requires the
YT6801 GMAC to report PMT in dma_cap.

Before this patch, s2idle left the device in D0.
stmmac_pci_plat_suspend() calls pci_save_state(), so
pci_pm_suspend_noirq_common() skips pci_prepare_to_sleep(), and the PHY
kept its registers.

The commit message says "The stmmac core reprograms the MAC and DMA
afterwards". Is something also needed to reprogram the PHY, which the
same reset clears?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213175622.307949-1-cornelius%40wichering.eu
