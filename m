Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728197;
	b=F2l1PRgLPmFDBThZnir9NoZe1F8ih8FEyjZx5otfWk9VMR6fORvjq1DosTe2tuxereQO
	 ptshnvYjhAR7JaPdKq50QEWP0D4uqM3Uiz3h7Y1eDVlNe6tSgM4t8na/UbdsZnCwPPZ0c
	 6/Hy6YT11Bo8A5NKH58EuQ9NbRPXOkH80qwuZ2oeXhvnBr7YbjWLhRUdyt2BL0Nd7CU2k
	 7HWBp4t4a6wS2Ub5CXHMXTcptZeieHeOUb/wndhbeiGiXRJ+axgwATtJxaXBhoabA2Yl2
	 gBaT4tvmWsFgi7tEkX0XAu5roAC87NwWz+ZbDf2HcygUdixf2VBl4odM+aLTkkhBuxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728197;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1L76pywnUcDn9x2/+kNdccdZ9UpDXo/ND5VtceprwT0=;
	b=yzM0FIYWR+2j8EEy9SmK+ZfBUJEDiuVL78ygonLNFShNrlEA4itm60axgZBp2eOHwh33
	 FgvSNjsn+cXhbCUoLC0IpHwYSt0pLnREOKPJSAiUTfJoS4jpD+RznsA+IP7tDXRT7O+Xt
	 1TJgWQ/3WXB5Q+AfA7KtES/pDo3C0oD8rnODiGbc/xeV2wD0Qj+5vuUgc2wgWPGNmgvWh
	 hBTTn2EX/4H3W1P5Oag4DmiEwSrdfQA7JqZrxIkmIarbEssEUkx0ca5lcrojiz96Faxnk
	 768VPSXNpoGeBPnVcCxpFeDOYS3rpujWjSXxqa3ISvpQ8VlR6FcD0SJuq4dazWzYF4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6b1NOOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CD7606A69F;
	Sun, 20 Dec 2026 00:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6b1NOOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B2E1F000DE;
	Sun, 20 Dec 2026 00:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728196;
	bh=1L76pywnUcDn9x2/+kNdccdZ9UpDXo/ND5VtceprwT0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J6b1NOOrL5t79IZFDF0s0RWKyIi3sVBa6jzx4hlYCzYfLRqpVCkIJeHybsNLv/H7Y
	 CA5s1yDWVPt1YytvjihqOw/RMCl9P5gOssB15YfyM2LNLaPFeXvq8A3QG5WEHWX5cW
	 YSwGDVx94K2MqnQuaaQq4iDPzFvaXFj8dttKu1+XtxRC/0Mf56dKMfpocigNeXKa/B
	 qis/jTiGSNGQEdEDooJ7TgZj2oxF9j4HhAVH0p5CokFQNuepubIfuCh+nO6ZXPR+vZ
	 AVKrwi3b5HFDHdUA59vj0UC9rVdPE5sbjGtbp0M1tVO0AJIxmEpYM4TlytNwdol5lB
	 nyNDRNm5MkPWQ==
Subject: Re: [PATCH net-next v4 9/9] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:35 +0000
Message-ID: <179772819554.3147.14542256444955895857@kernel.org>
In-Reply-To: <20261218-feat_tps23861-v4-9-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-9-932bd38b723d@bootlin.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tps23881_i2c_probe() (drivers/net/pse-pd/tps23881.c), VDD
  and VPWR are enabled unconditionally through…
- [Medium] net: pse-pd: tps23881: regulators enabled before reset GPIO
  acquisition

--

net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

This commit adds support for the Vdd and Vpwr supplies of the TPS23881.
Probe now enables both with devm_regulator_bulk_get_enable(). The 50ms
post-reset sleep also moves out of the reset GPIO block so it always runs,
now that probe can power up the chip itself.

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
The supplies are enabled before the reset GPIO is requested. Is that
ordering intended?

devres releases in reverse order, so with this sequence the teardown on
unbind, module removal or a probe failure after the reset block runs:

	tps23881_reset_assert()
	devm_gpiod_release() -> gpiod_put() -> gc->free()
	devm_regulator_bulk_disable()

tps23881_reset_assert() drives reset and returns with no hold time.
The GPIO is then freed while vdd and vpwr are still enabled.

Some GPIO providers switch a freed line back to input in their free
callback. Examples are gpio_rcar_free(), em_gio_free() and the bcm2835
pinmux free when persist_gpio_outputs is not set.

With a pull-up on the active-low reset pin, can reset be released
again before the 5us minimum pulse noted in probe has elapsed, while
the chip is still powered? That would undo what "net: pse-pd:
tps23881: Add reset assert action on unregister" was meant to
guarantee, namely that the PIs are off before the controller loses
power.

The probe side has a similar problem. The chip is powered up before
reset is asserted. If devm_gpiod_get_optional() returns -EPROBE_DEFER,
the devres unwind disables vdd and vpwr right after they were enabled.
Every deferral then power-cycles both rails, including the PoE vpwr
supply.

Would it work to request the reset GPIO with GPIOD_OUT_HIGH before
devm_regulator_bulk_get_enable(), so the chip is held in reset during
power-up? The de-assert and the devm_add_action_or_reset() of
tps23881_reset_assert() would stay after the regulators are enabled.

Teardown would then assert reset, cut the supplies, and only release
the GPIO once the chip is unpowered. Is driving the reset pin low on
an unpowered TPS2388x safe with respect to back-feeding?

[Severity: Medium]

The supplies are now enabled through devres. That means they are switched
off on unbind, on module removal, or when probe fails after this point.
When there is no reset GPIO, does anything turn the PIs off before that
happens?

The only teardown action that turns the PIs off is tps23881_reset_assert().
It is only registered when the optional reset GPIO is present:

	if (reset) {
		...
		ret = devm_add_action_or_reset(dev, tps23881_reset_assert,
					       reset);
		...
	}

ti,tps23881.yaml does not list reset-gpios as required. The binding
example also sets vpwr-supply without reset-gpios.

On such a board, the devres unwind goes from the PSE controller unregister
straight to the regulator bulk disable.

pse_controller_unregister() does not call pi_disable. It sets
unregistering, disables the IRQ, unlinks the controller, cancels the
notification work and flushes the power domains.

regulator_unregister() for the PI regulators does not call the PI disable
op either. It only drops the supply use counts:

	while (rdev->use_count--)
		regulator_disable(rdev->supply);

Can this leave the ports enabled in hardware while VDD and VPWR are cut?
The earlier commit "net: pse-pd: tps23881: Add reset assert action on
unregister" describes this as the case to avoid:

  "The reset must be asserted to turn off the PIs before powering off the
  controller, to avoid possible back-powering."

When no reset GPIO is present, should the driver disable the PIs itself on
teardown? If not, should the commit message at least mention this
limitation?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-feat_tps23861-v4-0-932bd38b723d%40bootlin.com
