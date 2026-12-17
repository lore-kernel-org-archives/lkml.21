Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530000;
	b=UaaK3g1MfbIkWPUtH5digginxS+MbfdLDtYeEqQnrzl4ffjg6ThxzrVL8pzT9aNJwmrz
	 mXKjCxYg5Aj75NTgVrHmIrXYEd9OzrHDC1D4M5n+LBXArn5kXX80kYls9FWK5qenFJHpQ
	 Ir1qkI7ofyjrCyI3I7ZrYZrqbxvsgJhho2T2yAONVfqwLaVmRc7OvX0jdfVGGRRULLK2d
	 xqKjhzxpap/4doWtswZX8V8pzXxb6nliBPDr1awg92NtV7xP7OaCEtcHnJgSukDzTC+2I
	 z26rX8YhHli1NWUv/TAK6Xqcj5BlOo4VjsFwAT3iqutG8M44oIEEvH/CYMkd2tPmiuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530000;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nAXkFSpbU5JTLpGSZtrQQ5kQvg2jMRo1NX978gJtPtU=;
	b=fIXDSsl4MJ9plixALg39TeUUPGBLOfKT7aAACe6JRcHqGzEoCCNSr1AyKNSm/mVvarTa
	 BhgslO+MsxsPa4D/sNlG/39ssg2aiLZSb5o+a8CuJHELj042EkNvl+Iu+BKpn8q2gjf/d
	 8hfn8EwKoAtOwWvVoZWtntSRo0wkzOO1Mec9Jp0KeK1g3eemhwMImbrmmjqSwDwR305FA
	 v/5oAKDeFPeER+kiAPENkGsORMDRrzMrS0VtsDMPuefCxrtci1PtGvfRcgfYv91C4Wj/O
	 SKzJUat1UpTnEVKEWIwOIPTz1hp+Uq9tfY85buMTP7muYIctVGm9D7KyXH8SdqNOQQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2jLxpm6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A51606A329;
	Thu, 17 Dec 2026 17:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2jLxpm6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70D3A1F000D9;
	Thu, 17 Dec 2026 17:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529999;
	bh=nAXkFSpbU5JTLpGSZtrQQ5kQvg2jMRo1NX978gJtPtU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L2jLxpm6UjyU2K2z1vz4Ycgz0XLTa1ZSDoqYZxKV9VJp/rIM7aicg0T+aWychGTWH
	 uSEPNX8SOgRrag2wtCMu0Bryyy8cH6QSYn4MBIRqJuQQ0EoAeeCV5VBooxt2ueYerN
	 yq6xC4QqZ9mOGjRjYHWa7oFn2WPVpmtN27Sa1sNMc9Tp6YIBfjtIrYeho0W7tLiHHQ
	 Xri83JX6tZToK6vRlfJYqscRT6tfXqYwiLO6mA2aNgJ/sTe9Wjc9nY7UgJU0oaHNqg
	 /Jo0km12Poh3nhwcILoDddjBrqMJUyRo9ss0MH5Vb+ez5fKMMbHZPHNCMVmUOpt3UU
	 6phWJZ2r3Niow==
Subject: Re: [PATCH net-next v5 02/10] net: phy: dp83867: add regulator supply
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
Date: Thu, 17 Dec 2026 17:53:17 +0000
Message-ID: <179752999798.3147.17960854724287717096@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-2-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-2-ea0221089a80@oss.qualcomm.com>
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

- [Low] The PHY reset line is already released when the new code turns on
  the supplies.

--

net: phy: dp83867: add regulator supply management

This adds dp83867_power_on(), called from dp83867_probe(), to get and
enable up to four optional supplies (vdda-2p5, vdd-1p0, vdda-1p8, vddio).
If any supply was enabled, it then sleeps 200 ms for post power-up
stabilisation. Missing supplies are skipped, and nothing happens when
CONFIG_REGULATOR is disabled.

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
> +		supplies_enabled = true;
> +	}
> +
> +	/* Datasheet section 6.6 suggests a 200ms post power-up stabilization */
> +	if (supplies_enabled)
> +		fsleep(200000);
> +
> +	return 0;
> +}

[Severity: Low]
Should the PHY reset line be held asserted while these rails come up?

By the time dp83867_power_on() runs, the phylib core has already
deasserted reset twice. Once in phy_device_register():

drivers/net/phy/phy_device.c:phy_device_register() {
    ...
	/* Deassert the reset signal */
	phy_device_reset(phydev, 0);
    ...
}

and again in phy_probe(), right before the driver probe:

drivers/net/phy/phy_device.c:phy_probe() {
    ...
	/* Deassert the reset signal */
	phy_device_reset(phydev, 0);

	if (phydev->drv->probe) {
		err = phydev->drv->probe(phydev);
    ...
}

The call chain is phy_probe()->dp83867_probe()->dp83867_power_on(). On a
board whose PHY node has both reset-gpios and the new switchable supplies,
the DT reset pulse and the reset-assert-us/reset-deassert-us delays all
happen while the PHY is unpowered.

That means RESET_N is never held low while the rails ramp up and settle.
The host GPIO is also already driving RESET_N to its deasserted level
while the VDDIO domain may still be off.

Would it make sense to call phy_device_reset(phydev, 1) before enabling
the supplies, and phy_device_reset(phydev, 0) after the 200 ms delay?

This may well be harmless in practice. The DP83867 has an internal
power-on reset, the 200 ms sleep covers post power-up stabilisation, and
I could not confirm that the datasheet requires RESET_N to be held low
during power-up. It also only affects boards that describe both
reset-gpios and these supplies.

>  static int dp83867_probe(struct phy_device *phydev)
>  {
>  	struct dp83867_private *dp83867;
>  	int ret;
>  
> +	ret = dp83867_power_on(phydev);
> +	if (ret)
> +		return ret;
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com
