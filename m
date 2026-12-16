Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416700;
	b=28SWTJwteY9xVfD2wB2skDVHqICeRYhO9ektK8bMkRLmzh3yMIPpr/+gbkzR4Aq04E01
	 WrzRJ6usNH7ctd8eTUCu656Ts0gISb76VNVc042kIedgxf2z7zxiTM2XzZUIYi0oxSzHP
	 11KiCkC8meJmDUYcX7uBa9SwrdT4zyLdGBTCXUahSTR9d+3JImJAdx4A70d7AZ1bO5fSC
	 3tj9Ops04qr2eotnDQ9qwnYp+/IngkQjVSUhOOijIQ2dH9d8OFAH/8bfrWsQ8oRjT5nxu
	 oKoZ0AclvcGXBXhIg7qmmzEIHum59s+eIMOlFJy+DoJbPYpFmJoeXs3D1s8Qx3BscWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416700;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1FLIFGkhwMDdcxsnB40lq2ySoFfPOhHzGqQOKeaRL0Y=;
	b=r5THd21ekwDPC6cmuWCIA8bE0ggbUb6UtPdr15bpvgzaftA7ym2IVwf7sap/YVFfd/2o
	 Akt9+VLX4BGU0hCeNy7LGdtxNOLW3sFMK/uoVmD6O80jhWxu0Rx5dNPAOzY8aMl/7HeXK
	 kEruHbAuHTziOXl98cpvy31A6CNIu6Qn9Q2+rJ+CBvW3sXDUbHo9rs0mQIR0/W+HTtWNh
	 811wOfEDK5FTRkc+5Cs7jLLlg2t3RwPIQhLu2elhkZ9oJHO7jM2eUfw7xMH/FrGcEUrwB
	 o8UW0xYzGfuQoz/QkPJkTWRSRD/4EHLB/Gt21sZVzDjwHkz18aIRQYDyVxcs9Yll+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3MeyzuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D70B606A6B6;
	Wed, 16 Dec 2026 10:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3MeyzuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE451F01567;
	Wed, 16 Dec 2026 10:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416700;
	bh=1FLIFGkhwMDdcxsnB40lq2ySoFfPOhHzGqQOKeaRL0Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=c3MeyzuNfuteSebMkqPmd3hk0MWl25xXMNLsExDqXXYYZn9zXbvD2d2DYKeF2TebU
	 +z0gzihOrLzTZW69NO/SAoMApEtvsXW3PCk/PUUB2FUNr51kPVoTicQ9dqYasNXQUC
	 FJtNzTwJejSDYeQRWzI15LkH/e//6qKrkO3E1MrX4rWZj0ynNukVByo/oFpYh0pfJn
	 PIjmI+PrsYjnNF4XxAbJPJcp6n9CIAb6aoibFKDX4c0TkTiwg6gufn9AEtGGo/fnUD
	 uuUd7N7p1ecNosidJ7+gPlAiAJ0MpIgwQc0fnNG7knN8w0YLBkvw9RlfX+qQU4uMM+
	 IcP2uZ2+vd3IQ==
Subject: Re: [PATCH net-next v3 10/10] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Wed, 16 Dec 2026 10:24:58 +0000
Message-ID: <179741669856.3136.3634894959186753412@kernel.org>
In-Reply-To: <20261215-feat_tps23861-v3-10-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-10-a6c9edeaf9e8@bootlin.com>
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

- [Medium] Without a reset GPIO, nothing turns the PIs off before the
  controller's vdd/vpwr supplies are disabled on unbind.

--

net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

This commit adds support for the vdd and vpwr supplies of the TPS23881.
Both are enabled at probe time with devm_regulator_bulk_get_enable(). The
commit also moves the 50ms post power-on delay out of the reset GPIO
block, so the delay now runs whether or not a reset GPIO exists.

> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
> index 1b868e9aa3be3..de78cca508772 100644
> --- a/drivers/net/pse-pd/tps23881.c
> +++ b/drivers/net/pse-pd/tps23881.c

[ ... ]

> @@ -1469,6 +1471,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>  	if (!priv)
>  		return -ENOMEM;
>  
> +	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
> +					     regulators);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "Failed to enable regulators\n");
> +
>  	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
>  	if (IS_ERR(reset))
>  		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get reset GPIO\n");

[Severity: Medium]
If there is no reset GPIO, what turns the PIs off before these supplies
are disabled?

The regulators are the first devm resource acquired in
tps23881_i2c_probe(), so devm disables vdd and vpwr last on unbind. The
only step that powers the ports down before that is the
tps23881_reset_assert() action. It is only registered inside the reset
block:

	if (reset) {
		...
		ret = devm_add_action_or_reset(dev, tps23881_reset_assert,
					       reset);

The previous patch in this series ("net: pse-pd: tps23881: Add reset
assert action on unregister") explains why that step matters:

  "The reset must be asserted to turn off the PIs before powering off the
  controller, to avoid possible back-powering."

Nothing else seems to cover the case without a reset GPIO:

  - ti,tps23881.yaml only requires compatible, reg and interrupts. A DT
    with vdd-supply and vpwr-supply but no reset-gpios is valid.
  - The i2c_driver has no .remove or .shutdown callback.
  - pse_controller_unregister() sets unregistering, disables the IRQ,
    unlinks the controller, cancels ntf_work, flushes the power domains
    and frees the kfifo. It never writes TPS23881_REG_PW_EN to power the
    ports down.

With at least one PI powered, unbind would then tear down in this order:

  devm_pse_controller_register release -> pse_controller_unregister()
  (no reset action registered)
  devm_regulator_bulk_get_enable release -> vdd and vpwr disabled

Can VDD be cut here while the ports are still delivering power? That is
the back-powering case the series is trying to avoid. VPWR would also
stay up if it is shared, always-on, or still held by enabled PI
regulator consumers.

One option is to disable the ports over I2C, or register a devm action
unconditionally, before the supplies are released. Otherwise, could the
commit message say that this configuration is not covered?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-feat_tps23861-v3-0-a6c9edeaf9e8%40bootlin.com
