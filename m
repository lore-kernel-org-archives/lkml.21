Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728195;
	b=h3luDvcxuMSkLE9qOF4/jn0nijXjzPe6jNlh782qAU0cdenWQg2EbpS/IGfPgtxJBAhN
	 +uM5ZWKOVFX8418zwcuu6OxOcb98pGyVdyr76P1w9IKe9rshNhTKst25+H1vw7dBzrasZ
	 M1R1vpGi2HyT0jEi0sq5oyP5uXaVmfqtnb4zMcsi471kpFwS8BrQLoJ585yXP0Tv4T951
	 0Nt9cCRqeKz13oV+xxi0kv3V1zSWntUf7RBjU9nDGm02vyIqvayWXAqJvrTemWnghi5Zn
	 dVtPb12u1XaHzLxG75gQEJIPFXLGTGVIG60/Pvpem1eIgiO/esROb4/6X+QAdG5NixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728195;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=liFNcq/Jo+C0r2eAn/ALhhDmK4Kv9VqeBc14YQ6OD9Q=;
	b=vf7xxJhIiM/YAxkgstNnFP3JbvNl3o0vtMLqzCJk3/E9OEibgDmdXB6mmAhRlK0oZ6Lw
	 AG6zixiwFuDSGHWumWQ2j78tZo/WH+doqtBnjvYZEGAcmHGjCT7mFYIpCjzc+3Qd6XTAC
	 M42TyFMOsD3KVG1+S7WI0qu6tx2EKq7q2FJgNrryNOe2haw48pEr30bSxyfQ95WWUDnsw
	 sym2XJSswrg6WcH/Dgn2TxR/VBsnVW4ykGYVYNYWFVi8c5f2n+J3UX9WwJ7dEQD1x+WQa
	 QRKggCgNKyUqZykW6POsnku0lS0FSIjzlb6WpVcnzq3auJHs3zgzlkWnmeSQOrtwUKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZuP6TYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A20606A68B;
	Sun, 20 Dec 2026 00:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZuP6TYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2AF1F000D9;
	Sun, 20 Dec 2026 00:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728195;
	bh=liFNcq/Jo+C0r2eAn/ALhhDmK4Kv9VqeBc14YQ6OD9Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IZuP6TYCk/sMLoX3BaKv4+7vLKOsfx0ndjKICzTqEdX1ej2j4rSafcwoeqM9wk6O5
	 oYN0B3okWVNQCv5+IWFYhNjpZ/9CS+HsJRg0NJX6c+MZPVvtKs6vLJ0sWoKCxCKalA
	 oRKa/aH/G6ORVw28uCWc3Xf3H+WsFWtTO67cTMwzCtlRMMbWO4Y0YG9klRg9Sa4Qs9
	 nTgY755GFRAZfg8t77rCzIHJ095sm001GR/gtXl0ai/Z2Vc0k3TVBiO6vBTQHMwkzs
	 OAnsNpNJXIoWqV4eo57qK2usWjg/7yhRLfK3zh1cl+e8lmVm+jvA2r/9y1/dJyI0Zz
	 ZuoFOaUL2XVCA==
Subject: Re: [PATCH net-next v4 8/9] net: pse-pd: tps23881: Add reset assert
 action on unregister
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:33 +0000
Message-ID: <179772819399.3147.18205833912724586733@kernel.org>
In-Reply-To: <20261218-feat_tps23861-v4-8-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-8-932bd38b723d@bootlin.com>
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

- [Medium] On unbind or probe failure, the PIs are only turned off when
  the optional reset GPIO is present.

--

net: pse-pd: tps23881: Add reset assert action on unregister

This patch adds a devm action to tps23881_i2c_probe() that asserts the
reset GPIO on unregister or probe failure. The goal is to turn off the PIs
before the controller supplies are powered off, so the ports cannot
back-power anything.

> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
> index 4fb8f72ba49c5..1b868e9aa3be3 100644
> --- a/drivers/net/pse-pd/tps23881.c
> +++ b/drivers/net/pse-pd/tps23881.c

[ ... ]

> @@ -1470,6 +1477,10 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>  		/* TPS23880 datasheet (Rev G) indicates minimum reset pulse is 5us */
>  		usleep_range(5, 10);
>  		gpiod_set_value_cansleep(reset, 0); /* De-assert reset */
> +		ret = devm_add_action_or_reset(dev, tps23881_reset_assert,
> +					       reset);
> +		if (ret)
> +			return ret;

[Severity: Medium]
What turns the PIs off on boards that do not have a reset GPIO?

The reset line comes from devm_gpiod_get_optional(). The new teardown
action is only registered inside the if (reset) block, so when reset-gpios
is missing from DT, nothing on the devres unwind path tells the controller
to drop port power.

pse_controller_unregister() does not seem to cover this case either. It
disables the IRQ, unlinks the controller, cancels ntf_work, flushes the
power domains and frees the kfifo. It never calls ops->pi_disable.

The last patch in the series ("net: pse-pd: tps23881: Add support for Vdd
and Vpwr power supply") adds devm_regulator_bulk_get_enable() for vdd and
vpwr. Once that patch is applied, unbinding a board without a reset GPIO,
or failing probe after the regulators are enabled, would turn the supplies
off while the ports are still enabled. The commit message says this state
must be avoided:

    The reset must be asserted to turn off the PIs before powering off
    the controller, to avoid possible back-powering.

The example in ti,tps23881.yaml uses this exact configuration: it sets
vpwr-supply and has no reset-gpios.

The driver can already turn ports off over I2C. tps23881_pi_disable()
writes the PWOFF bits to TPS23881_REG_PW_EN and then waits 5ms:

drivers/net/pse-pd/tps23881.c:tps23881_pi_disable() {
    ...
	ret = i2c_smbus_write_word_data(client, TPS23881_REG_PW_EN, val);
	if (ret)
		return ret;
    ...
	fsleep(5000);
    ...
}

Could the teardown path fall back to a PWOFF write like this when there
is no reset GPIO?

>  
>  		/* TPS23880 datasheet indicates the minimum time after power on reset
>  		 * should be 20ms, but the document describing how to load SRAM ("How

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-feat_tps23861-v4-0-932bd38b723d%40bootlin.com
