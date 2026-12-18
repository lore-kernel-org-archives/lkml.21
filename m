Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554944;
	b=Rw/tQMpPRz60z2yJq4zfGDtBQsCCzznm35E7REZb8gasYtxZEoklPCDKwW3y7buNcgy3
	 mJhSc7Ye6uUxsy0L12YbM1/VwC3l+Olqg32M1snRbxS4rYxWYwoE5Q1GcrrcETPAJzGxP
	 yvLKG/2yoA54tSdJuZ5FevQp3UgyTyoLlM8WBkkBCN7UrPAivtumd8IYpCn/B9YTs7yRe
	 +AwpJHvCGjtIlJEsNAxh0LhwgvgNCGi9KAReMAZO9h4AT/TKuboV8i0szt3cfTVvFD7+k
	 n8IMlnVNU2uRrxL238C6AKPDOniD0AAqwGMNS0KgVI6s3wKozckb4E0yMH/74IPa9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554944;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VwBpZdPDtPqp2cPYiITyaRflrR8sIzcmUId0mNL4s6U=;
	b=nglWizaIS1c4z2k8hCkRct8Yf+5/cslKaOZ+YIjh2WjX5OaN3+uBj8l0s4KxHYSUu2la
	 60M/PJxWILZJn+QdL83rHvTiunqB1UbeT7+sFZ/cHMRcwJQn+k1OgPDBkriLVVnC3tBLq
	 tnBg4aaFUqVB22Tyj/d8yTJ3XBhvllpIG/Xl76O8RiFrrwdRb/yF69rnnJhdkOG2l3zvx
	 YIjoOGRgkNI6j3HOx5zv/c/Z5/EUt10bywaQFYlNIYBYY/qKaOA9R0sReQHdxxfB8awje
	 gLuNb6tT8TAkHgC+0kTRS3M5Q6mKHa8z5zVc8RjADk9+wo1evl6pvqqGTwNn6RsuZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQBbLAHR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C02606A323;
	Fri, 18 Dec 2026 00:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQBbLAHR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CBE71F000D9;
	Fri, 18 Dec 2026 00:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797554944;
	bh=VwBpZdPDtPqp2cPYiITyaRflrR8sIzcmUId0mNL4s6U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OQBbLAHR7r5FrfMEGQXEWKB5yJBZ4xtAEDd7s3+7vsOa3hrR+gduBzUQ//AAcwhFf
	 DYBBS0eNCodlLutDmmW13TKUDFVr5n9YUWKdg6kO5zY7a2587MSUuiQWzcklNfH+XE
	 1Y23gYVOkWwA5JU0vLLnsVwg/X21wVBpAplmklytB0nc17pZ9RJHKDbnbJ9EqMIIDL
	 dk/GbFkHNBmDud9dVIxP/mYk73TRvN2Uqw7XXzVB+PMlJli0XYhCifPYm1G177emN/
	 sqt6vaKe0dZMzU++m0JUImaAGk2XAsAy9mYkHlu5iSiELZMIVWZP6S/fvLNoGwxaUH
	 82GH+iI9+u24Q==
Subject:
 Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator management
From: netdev-bot+sashiko@kernel.org
To: elder@riscstar.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hkallweit1@gmail.com, linux@armlinux.org.uk,
 daniel@riscstar.com, ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 devicetree@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 maxime.chevallier@bootlin.com
Date: Fri, 18 Dec 2026 00:49:02 +0000
Message-ID: <179755494298.3147.9098095213155782489@kernel.org>
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
References: <20261217001248.2558159-3-elder@riscstar.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/phy/qcom/qca808x.c, qca808x_power_on() turns on
  the avdd18/vdd/vdd18/vdd125 supplies.
- [Medium] The QCA8081 rails come up only after phylib has released the
  PHY reset, and no reset pulse is ever issued once power is valid.
- [Low] net: phy: qca808x: unconditional fsleep() in qca808x_power_on()
  if !REGULATOR

--

net: phy: qcom: qca808x: Add regulator management

This patch makes qca808x_probe() turn on the optional avdd18, vdd, vdd18
and vdd125 supplies for QCA8081, using devm_regulator_get_enable_optional().
The regulators stay on for as long as the device is bound. If any supply
was found, the driver waits for the reset-assert-us delay before
returning.

> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c

[ ... ]

> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
>  
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] = {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev = &phydev->mdio.dev;
> +	u32 count = 0;
> +	int ret;
> +
> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret != -ENODEV)
> +			return ret;
> +	}

[Severity: Low]
Does count still tell us anything when CONFIG_REGULATOR is disabled?

QCA808X_PHY only selects QCOM_NET_PHYLIB and does not depend on
REGULATOR, so this file can be built with CONFIG_REGULATOR=n. In that
configuration the inline stub of devm_regulator_get_enable_optional()
in include/linux/regulator/consumer.h always returns 0. It never
returns -ENODEV.

Every pass through the loop then increments count. count ends up as 4
and the if (count) guard is always true. A kernel built that way calls
fsleep(phydev->mdio.reset_assert_delay) on every probe, even though no
supply was enabled. On a board that sets reset-assert-us for its reset
line, each bind of the PHY waits that long for no reason.

The impact is only a delay at probe time. Still, the count logic relies
on a return value that the stub does not provide. The other optional
stubs, such as devm_regulator_get_optional(), return ERR_PTR(-ENODEV).

Should qca808x_power_on() return early when
!IS_ENABLED(CONFIG_REGULATOR), or is there a better way to tell that a
supply was really found and enabled?

[Severity: Medium]
Does this power the chip up with its reset line already released?

By the time qca808x_probe() runs, phylib has already deasserted reset,
and these regulators are still off at that point:

mdio_device_register_reset()
    gpiod_get_optional(&mdiodev->dev, "reset", GPIOD_OUT_LOW)
phy_device_register()
    phy_device_reset(phydev, 0)
phy_probe()
    phy_device_reset(phydev, 0)
    phydev->drv->probe()
        qca808x_probe()
            qca808x_power_on()   <-- supplies enabled here

Later deassert calls, such as the one in phy_init_hw(), do not toggle the
line, because mdio_device_reset() returns early:

drivers/net/phy/mdio_device.c:mdio_device_reset() {
    ...
	if (mdiodev->reset_state == value)
		return;
    ...
}

On boards with a reset GPIO, the PHY therefore never gets a reset pulse
after its supplies are stable. The reset-deassert-us delay is used up
before the chip has power.

The reset pin is also held at its deasserted level while the chip has no
power. The same sequence happens again on every unbind and rebind:
phy_remove() asserts reset, devres turns the rails off, and the next
phy_probe() deasserts reset before the rails come back.

Could reset be asserted with phy_device_reset(phydev, 1) before the
regulators are enabled, and released with phy_device_reset(phydev, 0) once
they have settled? at803x.c in the same directory already calls
phy_device_reset() from driver code.

> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);

[Severity: Medium]
Is reset_assert_delay the right value to wait on here?

That field comes from the reset-assert-us property. ethernet-phy.yaml
describes it only as:

  Delay after the reset was asserted in microseconds. If this
  property is missing the delay will be skipped.

Its existing user, mdio_device_reset(), uses it only for that:

	d = value ? mdiodev->reset_assert_delay : mdiodev->reset_deassert_delay;

This gives the property a second meaning, the power-up settle time. That
meaning isn't mentioned in the commit message, in the qca,qca808x.yaml
binding or in a code comment.

A board with supplies but no reset line, like the binding example
(vdd18-supply without reset-assert-us), ends up with fsleep(0). A board
that sets reset-assert-us for its reset pulse width gets that pulse width
as its power-up delay.

As soon as qca808x_probe() returns, phy_probe() starts MDIO accesses:
first phy_disable_interrupts(), then qca808x_get_features(). The latter
calls qca808x_is_1g_only(), which treats any read error as 1G-only:

drivers/net/phy/qcom/qca808x.c:qca808x_is_1g_only() {
    ...
	ret = phy_read_mmd(phydev, MDIO_MMD_AN, QCA808X_PHY_MMD7_CHIP_TYPE);
	if (ret < 0)
		return true;
    ...
}

Could this drop 2500baseT_Full on a PHY that has not finished powering up
yet?

Would a dedicated, documented power-up delay, or a fixed value taken from
the datasheet, work better here, before device trees start relying on
this meaning of reset-assert-us?

> +
> +	return 0;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217001248.2558159-1-elder%40riscstar.com
