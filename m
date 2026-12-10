Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865071;
	b=Z7+GpUkPEmNpvFFwWEYxpbq2H1/LlKx6XW2Ks4mLspJdh6AXMLznmt6UFRZ+wxFRvTKY
	 5ahyS8rzhZRc74N37AQC9WPdcuaQuwQUkxeRkntVEAqghuWH7L6dIcvBKuWudqk82hsyJ
	 c5Xrme2W3GsUc3Uad4USRROdqhqHUaEld4v/aBuuhPNmGLe4lZxCfD386bNI9l2378BzG
	 NJ4eEqBsVox6deU9bbfdAPhSsaWoufOskDi3QSrutuT/g03ADaSR6/icM3ewlrowWHB9P
	 dApPtH4gh9VeGP54EcHNUnuiNIEHEsU0Hq/vHFZD7H9SkRRaOmUy6XFEvJ4vmvr6hrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865071;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RP+Zk6bc1F1tAQBObNsB4/TzKkwcnKTZQ+bjvZPzHx8=;
	b=nDC0W43dqMU8bJ5JWkinVCHgbpoNcWRNpg5TOE94b0PFm4DlQh5us/GaBg/a6cMLrkhd
	 9zC+5ctsiKNRtPw+eodoG2Ic4Dy4pf6co+bCbMe2GoC837qxtXQVwlNYQmE9j7+qmwmeA
	 QYl2GhQu18GOm8QEBwVbwH6YV05+l4HYapoQGUasrXQ8GPl/Q7cXHz7PCdk5gr1Jt2+Sz
	 bYglVZD1oOWBNKXnvQQpuKM6Vs1A/a7Z8PpiSy1E/qCUJPqou2QV8WZdWpTG0caF9YBz5
	 bAcR62xAen4b/CY/h24N9NqP+MaKuBcEpIEslOuoSY2JYEOqbsQRleawCaWdkLqjB6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElYBetVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193CC606A33E;
	Thu, 10 Dec 2026 01:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElYBetVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA79A1F0092B;
	Thu, 10 Dec 2026 01:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796865070;
	bh=RP+Zk6bc1F1tAQBObNsB4/TzKkwcnKTZQ+bjvZPzHx8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ElYBetVUFCnTbTbCa4hMDk/ancOcpxv51s06ajd0oTv5JpAYdt6vY2VdH/lxNf0jk
	 7UyVSWWqPWMIzw1gDtk5kIqhkQufjhsJ8iuMdMP7rfqdZapodpda42w5c2WZPzmA5T
	 j0iXoOOypuha55A2LIQi9ExI5XinJNgj07ngUq97mHHsMz5zQviV6quLn3b+vcKaOw
	 mJt92bCPRiCkLyi7z5sEybN5fdTjVBo+cQYDucdBiw5UaNfgiWUmutA4LtcnjeHo6T
	 QpxAoETGI2slupAezIG4V7tjcH6k7JajFBFEOdCG6fez2Noq7AyzZ+XkWMKlfXY33l
	 rSRO1UCC0rF2Q==
Subject: Re: [PATCH net-next v2 8/8] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Thu, 10 Dec 2026 01:11:09 +0000
Message-ID: <179686506930.3148.9071867293891350714@kernel.org>
In-Reply-To: <20261207-feat_tps23861-v2-8-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-8-56cd36af4767@bootlin.com>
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

- [Medium] In drivers/net/pse-pd/tps23881.c, tps23881_i2c_probe() now
  uses devm_regulator_bulk_get_enable() for the "vdd" (3.3V logic) and…
- [Low] net: pse-pd: tps23881: missing direct linux/regulator/consumer.h
  include

--

net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

This commit adds devm-managed enabling of the vdd and vpwr supplies in
tps23881_i2c_probe(). It also moves the 50ms post-reset delay out of the
reset GPIO branch, so the delay now also applies after the supplies are
powered up.

> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
> index 8348545dc7ad0..be65bdf7b5467 100644
> --- a/drivers/net/pse-pd/tps23881.c
> +++ b/drivers/net/pse-pd/tps23881.c

[ ... ]

> @@ -1462,6 +1463,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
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
> @@ -1470,17 +1477,17 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>  		/* TPS23880 datasheet (Rev G) indicates minimum reset pulse is 5us */
>  		usleep_range(5, 10);
>  		gpiod_set_value_cansleep(reset, 0); /* De-assert reset */

[Severity: Low]
This adds the first regulator consumer API call to tps23881.c, but
the file does not include linux/regulator/consumer.h. It only builds
today through a transitive chain: linux/pse-pd/pse.h includes
linux/regulator/driver.h, which in turn includes consumer.h.

pse.h only refers to struct regulator_dev, as a pointer member of
struct pse_pi. A later header cleanup could reasonably replace that
include with a forward declaration. tps23881.c would then fail to
build on devm_regulator_bulk_get_enable() in tps23881_i2c_probe().

pse_regulator.c already includes linux/regulator/consumer.h directly,
next to linux/pse-pd/pse.h. Could tps23881.c add the same include so
it does not depend on what pse.h happens to pull in?

[Severity: Medium]
Because this uses devm_regulator_bulk_get_enable(), devres will now turn
off vpwr and then vdd on driver unbind and on every probe failure after
this point. Is the chip put into a defined state before that happens?

The reset GPIO is requested after the regulators and de-asserted here.
Nothing asserts it again before teardown, so the devres release order
would be roughly:

  pse_controller_unregister()
  reset GPIO put (line keeps its last, de-asserted value)
  regulator_bulk_disable()   (vpwr off, then vdd off)

pse_controller_unregister() in pse_core.c only disables the IRQ, cancels
ntf_work, flushes the power domains and frees the kfifo. It does not power
down the PIs through the chip either.

Could this leave the host driving the active-low RESET input high after
VDD has been removed, and back-power the chip through its I/O pins? Could
VPWR also be cut while the port registers still show ports powering their
PDs?

This path runs on unbind. It also runs on any probe error after the
regulators are enabled: -EPROBE_DEFER on the reset GPIO, a wrong DEVID, a
tps23881_flash_sram_fw() failure, safe mode (FWREV 0xFF), a
devm_pse_controller_register() failure, or a tps23881_setup_irq()
failure. It only affects boards whose DT describes real switchable
vdd/vpwr supplies. DTs without these properties get dummy regulators.

Would it make sense to register a devm action right after the reset GPIO
is acquired? The action would assert reset, and ideally also turn the
ports off. Devres runs in reverse order, so it would run before the GPIO
is released and before the supplies are disabled.

>  	}
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-feat_tps23861-v2-0-56cd36af4767%40bootlin.com
