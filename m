Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307705;
	b=aMe8vLojzFV8PnL0fQ9aSZyF9GnaVlFEbKhv5r9BoUEXplatOLM2SKddVw75XR6wuXrB
	 pXfHSSreVY+LUGeUcHJCdyPf9eaoikuDORTQm6/dGCwexzFjTjecejOvjDu6owSr9itiR
	 hFw5Kcs2Nhx7h8vSRREiPI2Hx0ZzInYPWtBsfIhVMjzu0DztLymF/tdwKYjdm43QbLEds
	 GOqwtFHnGFgll5CWmNWXt9I/8nnCjBVYMMQYIKX1W/lzN9ENHh3ImTX5vqJm9SUpBuCOe
	 EI2cEzvP4caFyFmR29ST8NH9qgxK6FHMmbV7Da7WMwaWtEuqe8BWTt3l9iM6GnzEjIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307705;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rfNdURtSu5/8KPQOe/eS8u51YG43GRjaHyc+beQtaFw=;
	b=O/a+AE29H2O+JhEATPKJGrRYqyRQUc1h8QCL/NJF7rr50HcEPD+ZS1tUwwFPsiNO0cbL
	 /2QYQjARJjOcb71e/gRSH3L14KSqDw+dUaK8GY9BI5HZx16TK2wACwvxh+ABnSeHB2yYZ
	 0VHXW2Adq3jmoPH10Qgo5s4IspM2d8xzK9klTkNQld3QgX1BGBtEE+sS2zoLnoc6h33FY
	 0pTP1+k71IXAbGXk/6qBQ4JGwfUF0ccrWFipaVAj7ENPrARAheDWEjDXRlPIxplsq/DkY
	 iOi3glkwpLPynRuJtHQ+XF9YfbzjpZnaWKVTNM2drV16I4/Ap3zgDaU0SlJLWGdbNPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF8MJWjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3CD606A33E;
	Thu,  3 Dec 2026 14:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF8MJWjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023271F00893;
	Thu,  3 Dec 2026 14:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307704;
	bh=rfNdURtSu5/8KPQOe/eS8u51YG43GRjaHyc+beQtaFw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lF8MJWjMM99a1SjJ/9tQZVNso357ne+DvthI/29arrRsajXOWGj2UJ25o5iZvMKN5
	 lR6UJLWEStZ7UQlG6VaBKBuD0oKMdpelJXrGVi4mKSnRiG/9nBzXOlMNQyCRhDUlwR
	 nYhmQFuiIUTIX714+YOLIWtRyM7eoZB+2fhdZIMd/7dBd6L2zRytsQ7JwGoxNWKm8t
	 7tP4PP3SFSoEWfqpEA02oQ50ptnOth9ixNHECGFNydOH8ecx1ObfmWSKF7q2P8VeV5
	 iGWvkOcUx5A3m0e8HY7rcJoRQKOFlt7iWrusYBH522soSgdWH6P76IrxEya018u3iB
	 rZDY6dwnTAIsg==
Subject: Re: [PATCH net-next 8/8] net: pse-pd: tps23881: Add support for Vdd
 and Vpwr power supply
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Thu, 03 Dec 2026 14:21:43 +0000
Message-ID: <179630770354.3146.335449007968453480@kernel.org>
In-Reply-To: <20261202-feat_tps23861-v1-8-7d8320369817@bootlin.com>
References: <20261202-feat_tps23861-v1-8-7d8320369817@bootlin.com>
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

- [Medium] In drivers/net/pse-pd/tps23881.c, tps23881_i2c_probe() now
  calls devm_regulator_bulk_get_enable(dev, 2, {"vdd", "vpwr"}) on the…
- [Medium] tps23881_i2c_probe() now powers the TPS2388x itself with
  devm_regulator_bulk_get_enable() (line 1443), but the only wait after…
- [Low] In tps23881_i2c_probe() the devm-managed regulator enable (line
  1443) is registered before the reset GPIO (devm_gpiod_get_optional at…

--

net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

This commit adds handling for the Vdd and Vpwr supplies to the TPS23881
PSE controller driver. tps23881_i2c_probe() now gets and enables both
supplies with devm_regulator_bulk_get_enable() before the reset GPIO is
requested.

> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
> index 5736f052732a2..759b3039ce21c 100644
> --- a/drivers/net/pse-pd/tps23881.c
> +++ b/drivers/net/pse-pd/tps23881.c
> @@ -1419,6 +1419,7 @@ static int tps23881_setup_irq(struct tps23881_priv *priv, int irq)
>  
>  static int tps23881_i2c_probe(struct i2c_client *client)
>  {
> +	static const char * const regulators[] = { "vdd", "vpwr" };
>  	struct device *dev = &client->dev;
>  	const struct tps23881_info *info;
>  	struct tps23881_priv *priv;
> @@ -1439,6 +1440,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>  	if (!priv)
>  		return -ENOMEM;
>  
> +	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
> +					     regulators);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "Failed to enable regulators\n");
> +

[Severity: Medium]
On device trees with no controller-level vpwr-supply, which regulator does
the "vpwr" consumer end up with?

If the property is missing on the controller node, of_get_regulator() in
drivers/regulator/of_regulator.c falls back to a recursive search of the
child nodes:

	regnode = of_parse_phandle(node, prop_name, 0);
	if (regnode)
		return regnode;

	regnode = of_get_child_regulator(dev->of_node, prop_name);

Before the earlier binding patch in this series, the binding only allowed
vpwr-supply in the pse-pi nodes. The example in ti,tps23881.yaml still has
it only there.

On those DTs, the controller's "vpwr" consumer would silently resolve to
the first PI's supply (vpwr1 in the binding example, found via channels ->
pse-pis -> pse-pi@0). No dummy regulator message would be printed.

That supply then stays enabled for the whole lifetime of the device. Can
the first PI rail still be turned off when the PIs on it are disabled?
The other PI rails (vpwr2) are not held, so the PIs would be treated
differently.

The commit message only says Vdd and Vpwr are enabled at probe time. Is
this binding to a PI supply intended for existing DTs?

[Severity: Medium]
Now that probe can power up the chip itself, is there still a power-on
delay when no reset GPIO is present? The only wait after power-on is
inside the reset block later in tps23881_i2c_probe():

	if (reset) {
		...
		msleep(50);
	}

	ret = i2c_smbus_read_byte_data(client, TPS23881_REG_DEVID);

reset-gpios is optional in the binding. Without it, if vdd/vpwr were off
before probe, the DEVID read and tps23881_flash_sram_fw() run straight
after the regulators are enabled.

The regulator core only waits for the regulator's own enable/ramp time. It
does not wait for the chip's power-on reset.

The comment in the reset block cites a 20ms minimum after power-on reset
and a 50ms delay before SRAM loading. Without that wait, could the DEVID
read fail or return a bad ID (probe fails with "Wrong device ID")? Could
the SRAM and parity firmware be written while the chip is still in POR,
leaving it on ROM firmware or in safe mode (FWREV 0xFF)?

>  	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);

[Severity: Low]
What state is the RESET pin in when the supplies are turned off during
teardown?

The regulators are registered with devm before the reset GPIO, so devm
frees them in the reverse order. This happens on unbind and on a probe
failure after this point, for example in tps23881_flash_sram_fw(),
devm_pse_controller_register() or tps23881_setup_irq().

The GPIO descriptor is freed first, and the line stays deasserted. Then
vdd/vpwr are disabled. Nothing asserts reset before power is removed.

If the RESET pin is not fail-safe, could the host drive the unpowered
chip through that pin and back-power it? Before this patch the driver
never removed power, so this state could not happen.

>  	if (IS_ERR(reset))
>  		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get reset GPIO\n");

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202-feat_tps23861-v1-0-7d8320369817%40bootlin.com
