Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728116;
	b=KXQC7maBZLIAa91PuGsS1L283QCJbUWnRktfNMhX1O7X+t37gKV3psff0ytwE9/9CHps
	 uI89GgVu76ym1z7wWbhki9o53ELVnRomIbnp3Pbeng2eJ0U51+TpP9kJMn5R4jh7VMHMX
	 zPG4ukKjEfRqmE7zITajZVEFHlBSxgfgk0InWk3MFmF+f9P1sZqa5hMOimesWxlfsh+q4
	 dIEiTO35ky+nn0NuoCvBKR0UwgkpZPn18vQtTfCdAq0He8MonDYjqEPaOqVYdCfx1Alb/
	 mXCOvtXqGUakd7oPvdcX6I22mu1r8+ZnYuxaFJELZakrn2XOAqbspJfbP9EjikN+4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728116;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=J+H3pR7O6WSWvKFZ6fqhPOlGzIroDnhktSK0oG9Nvyo=;
	b=MAX8aLnNai7SzjJyL9CE2TBb8xM9BBx5BnqlKEWjn01HkhOvVex4wtLPhWHhXS8+U5pO
	 dObEyYsKAsKYHsy0Me5Ayaj+TJfk43mHSSKQiNdqNrc9EBF3EcdRlM3gGI7Rp0mS+XzOS
	 Ig83h4IzvH3nPCPI1j50tgNaLzbnAqfttNDd5L5gqST2GaXOheXeiGJzNhkdUl/Q2scGy
	 hg1atUnqi5a1VQPJtW7USQMmc2Rf10ixLvAdlzFzK88V7ob4DsCDiDHS9lWowalydBqj3
	 59nVfdDpLS+nc+GqW3sYj3D1Nck19vvtN7/r1R+t0fIZkZ60n80z8IfQOxHeosXyyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0rwJldc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9410606A32F;
	Sun, 20 Dec 2026 00:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0rwJldc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59AED1F000D9;
	Sun, 20 Dec 2026 00:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728116;
	bh=J+H3pR7O6WSWvKFZ6fqhPOlGzIroDnhktSK0oG9Nvyo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W0rwJldc5QM8UbKTY5fODesrBp66jt6ZSNmHDUsjM4rcGHM4kIBICpHQXfcwXcaOZ
	 h57X6fIpEu4MIc0ZSBVTcfparorqK20iUXwFU9nOhrx5dDyN8tlJcd2MQOd8CFyafI
	 3ue7+g/tolw43iNMXpJg3zjFSwsPJLYGIvH6gOn/lrYxJsuKYGZ0or13aJUDFBN/OE
	 ZnaGmMoualxyF87fi3rRlzXACO1oPxjSTWJWQqSPbxL+bfmUWToomtcIQ3W0/wJZ3i
	 ndlS4rQZczgI3F/qcRo1lstlinXqFuo7T0CcufjllfvGyeGLCuCuoNgFEWvR+iukiW
	 QTakGfOwqkakw==
Subject: Re: [PATCH net-next v6 02/10] net: phy: dp83867: add regulator supply
 management
From: netdev-bot+sashiko@kernel.org
To: mohd.anwar@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, richardcochran@gmail.com, andersson@kernel.org,
 konradybcio@kernel.org, alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
 joabreu@synopsys.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Sun, 20 Dec 2026 00:55:14 +0000
Message-ID: <179772811494.3147.6997561131114222128@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-2-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-2-c0f7e076b0b3@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes dp83867_probe() return -EPROBE_DEFER whenever
  a described supply (for example a GPIO-controlled fixed regulator, or…
- [Low] dp83867_probe() powers the PHY rails and sleeps 200 ms in
  dp83867_power_on() before running dp83867_of_init(), which can still…

--

net: phy: dp83867: add regulator supply management

This patch adds dp83867_power_on(). At probe time it acquires and enables
up to four optional supplies: vdda-2p5, vdd-1p0, vdda-1p8 and vddio. If
any of them were enabled it then sleeps for 200 ms. Absent supplies are
skipped, and nothing happens when CONFIG_REGULATOR is disabled.

> diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
> index b4b4931c6f8ce..ed8b3089e8e0b 100644
> --- a/drivers/net/phy/dp83867.c
> +++ b/drivers/net/phy/dp83867.c

[ ... ]

> @@ -730,11 +731,45 @@ static int dp83867_resume(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +static int dp83867_power_on(struct phy_device *phydev)
> +{
> +	static const char * const supply_names[] = {
> +		"vdda-2p5", "vdd-1p0", "vdda-1p8", "vddio",
> +	};
> +	struct device *dev = &phydev->mdio.dev;
> +	bool supplies_enabled = false;
> +	int i, ret;
> +
> +	if (!IS_ENABLED(CONFIG_REGULATOR))
> +		return 0;
> +
> +	for (i = 0; i < ARRAY_SIZE(supply_names); i++) {
> +		ret = devm_regulator_get_enable_optional(dev, supply_names[i]);
> +		if (ret == -ENODEV)
> +			continue;
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to enable %s supply\n",
> +					     supply_names[i]);

[Severity: Medium]
What happens to the PHY if this returns -EPROBE_DEFER and the MAC attaches
it before the regulator provider has bound?

With this change dp83867_probe() defers whenever a described supply has
not bound yet. One example is a GPIO-controlled fixed regulator behind a
GPIO expander or PMIC GPIO. fw_devlink also parses the new -supply
properties on the PHY node and holds off the PHY probe until the regulator
device binds.

While the PHY is unbound, nothing stops the MAC from attaching it. For
stmmac this happens from ndo_open:

stmmac_open()
  stmmac_init_phy()
    phylink_fwnode_phy_connect()
      phy_attach_direct()

phy_attach_direct() then binds genphy permanently:

drivers/net/phy/phy_device.c:phy_attach_direct() {
    ...
	if (!d->driver) {
		if (phydev->is_c45)
			d->driver = &genphy_c45_driver.mdiodrv.driver;
		else
			d->driver = &genphy_driver.mdiodrv.driver;

		phydev->is_genphy_driven = 1;
	}
    ...
}

After that, none of the DP83867-specific setup in dp83867_of_init() and
dp83867_config_init() runs. That covers RGMII delays, FIFO depths, the
CLK_OUT mux, IO impedance, the rxctrl strap quirk and the SGMII clock.

The regulators are also never requested, because genphy does not ask for
them. If that regulator is the only switch for the rail, the PHY stays
unpowered and genphy cannot talk to it.

fw_devlink does not seem to prevent this. The supplier links on the PHY
node only create SYNC_STATE_ONLY proxy links on the MAC, and these do not
gate MAC probe or open.

The genphy fallback is long-standing phylib behaviour. Does this patch add
a new and fairly likely source of deferral for boards that describe the
supplies?

> +		supplies_enabled = true;
> +	}
> +
> +	/* Datasheet section 6.6 suggests a 200ms post power-up stabilization */
> +	if (supplies_enabled)
> +		fsleep(200000);
> +
> +	return 0;
> +}
> +
>  static int dp83867_probe(struct phy_device *phydev)
>  {
>  	struct dp83867_private *dp83867;
>  	int ret;
>  
> +	ret = dp83867_power_on(phydev);
> +	if (ret)
> +		return ret;
> +

[Severity: Low]
Could the power-on come after dp83867_of_init() has parsed the DT and
nvmem data?

dp83867_probe() enables the rails and sleeps for 200 ms before it calls
dp83867_of_init(), and that call can still fail.
dp83867_of_init_io_impedance() passes nvmem errors back up, including
-EPROBE_DEFER:

drivers/net/phy/dp83867.c:dp83867_of_init_io_impedance() {
    ...
	cell = of_nvmem_cell_get(of_node, "io_impedance_ctrl");
	if (IS_ERR(cell)) {
		ret = PTR_ERR(cell);
		if (ret != -ENOENT && ret != -EOPNOTSUPP)
			return phydev_err_probe(phydev, ret,
						"failed to get nvmem cell io_impedance_ctrl\n");
    ...
}

It can also return -ERANGE for an out-of-range cell, and dp83867_of_init()
returns -EINVAL for bad DT values.

On any of these failures phy_probe() re-asserts reset. The driver core
then releases the devm regulator enables, which turns the rails off again.

On -EPROBE_DEFER, each retry power-cycles the unconfigured PHY and holds
up the deferred-probe worker for another 200 ms. With fw_devlink=on,
nvmem-cells is parsed too, so the window is mostly limited to
fw_devlink=off or permissive. It also covers nvmem layouts that register
cells after the provider binds.

The OF variant of dp83867_of_init() does not touch PHY registers, so the
rails could be enabled once parsing succeeds. The non-OF variant does read
RGMIIDCTL over MDIO, so any reordering would need to keep power-on ahead
of that read.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com
