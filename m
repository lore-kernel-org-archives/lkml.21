Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416698;
	b=TNWmF77llFzhqfanImiUwlhQ4wVPbgbhyZOiM6nnCK70SbPdZAFL5wVKUaAGmhj4rahx
	 IkblzDU1/2kCUbxVMTjGAmJe94KBhQKdzL5KM3vbB3HdIxbA2y8ub5Jb8kppo7wW7TXQl
	 j7xavU1jzJxzThAIf/64ZY0e3bAAYjaFMZDUnqF+j4u/kOGiDJE+PcU/BnCCD79pEZRiX
	 9f6/Oz/bRFYc3yhOoaxSMYmNkwncoubzNEhzbGdmFjk2SScOgdChaxEjT4fBZqD1rNNZI
	 +9G29q20A0ejgCTQ2UYP26xC4iwzdedklRGzplP1AZGZ/ZGST+aBNu9KN7g9ZbQ66Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416698;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=83vIv4JUWDUKf7GkUy7krjVFuNTQQctoEyn0Gymj0dI=;
	b=EJQLp6kqdo+aFbeHTugaGwxWKyMmSzWizDhtsf6yWJ41VQOjxsg+HgDsboEPYqAWvK94
	 vrI9uTZLyYrAHP3YsfErrTVOW315D7xGgx07r8xrz4Fdyyi4jIMqoiyZ7LuTl4EXbd4fq
	 UeGRugdDtOnz3vYSbso+ECz+PZ2yBPGsVo7tNec7yRLH+xy8wyr7riyudwV9a/NRL6h7M
	 bxr8WiH/8y7r1rDVmzUVHncELTWZZhI4eTdBKSuLRYu7QCa4f2h102kJlBrvzqrimSJci
	 4n9xydz5vO2YHB07oRkBJrtR82eAyk6dTlIgUtTiEOU1uv8ddUYeMPCd5+Y6PT9P3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7IkaCaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7BE606A6B0;
	Wed, 16 Dec 2026 10:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7IkaCaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571D71F01568;
	Wed, 16 Dec 2026 10:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416698;
	bh=83vIv4JUWDUKf7GkUy7krjVFuNTQQctoEyn0Gymj0dI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A7IkaCaCkO/cWqz6qVCnYo6axiHcqtw9K+NioI8uLTjTZwEeJrGRIPmEsfVis+gzT
	 /iVzoAumS0wT9IMnaQNyAnIbEmCuRNoBV16Lktt5jPHVZM7SSK3HALrQ63aJJRhDnk
	 JyEt6hXDmjN4wZcwYlhYuwm+sb3NX9tEY3XKg8QijYiHQmmoZZEHWGVVATFEBmSHnS
	 pUGD2+BxZyc4YjqMwclbBvYtoycgrFFBKWZhCvQxA45nYKLvhIUKVH/AbbMK+pKtDX
	 c2YnUAIR75hUVQZw0sVF55ORZnoNgHwnGlS/4gfS0BRdYaf+D8gfs6/WMqQZD4VdTJ
	 erAki0K48OuHg==
Subject: Re: [PATCH net-next v3 09/10] net: pse-pd: tps23881: Add reset assert
 action on unregister
From: netdev-bot+sashiko@kernel.org
To: kory.maincent@bootlin.com
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Date: Wed, 16 Dec 2026 10:24:56 +0000
Message-ID: <179741669685.3136.10508386293296976840@kernel.org>
In-Reply-To: <20261215-feat_tps23861-v3-9-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-9-a6c9edeaf9e8@bootlin.com>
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

- [Medium] This patch exists to make sure the TPS23881 PIs are turned off
  before the controller loses power, so that back-powering cannot happen.

--

net: pse-pd: tps23881: Add reset assert action on unregister

This commit adds a devm action that asserts the TPS23881 reset GPIO on
unregister. The goal is to turn the PIs off before the controller loses
power, so that back-powering cannot happen. It prepares for a later patch
in the series that adds Vdd and Vpwr supply handling.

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
The commit message says:

  "The reset must be asserted to turn off the PIs before powering off the
  controller, to avoid possible back-powering."

What turns the PIs off when the board has no reset GPIO?

The reset comes from devm_gpiod_get_optional(), and the
tps23881_reset_assert() action is only registered inside the if (reset)
block. With no reset-gpios in DT, nothing turns the PIs off on unbind. The
same is true when a later probe step fails, for example a wrong DEVID, an
SRAM firmware load failure, a devm_pse_controller_register() failure or
an IRQ setup failure.

pse_controller_unregister() in pse_core.c does not turn them off either:

drivers/net/pse-pd/pse_core.c:pse_controller_unregister() {
    ...
	if (pcdev->irq)
		disable_irq(pcdev->irq);
	...
	cancel_work_sync(&pcdev->ntf_work);
	pse_flush_pw_ds(pcdev);
	kfifo_free(&pcdev->ntf_fifo);
}

It never writes PWOFF to TPS23881_REG_PW_EN, and it never sets
TPS23881_REG_OP_MODE to off.

The last patch in the series, "net: pse-pd: tps23881: Add support for Vdd
and Vpwr power supply", calls devm_regulator_bulk_get_enable() for "vdd"
and "vpwr" before the reset handling, whether or not a reset GPIO exists.
Devres runs in reverse order. On a board that has vdd-supply and
vpwr-supply but no reset-gpios, teardown would then disable the supplies
while the channels may still be enabled.

tps23881_pi_disable() already turns channels off over I2C by writing
TPS23881_REG_PW_EN. Could a similar I2C fallback write PWOFF to all
channels when reset is NULL, so the same ordering holds on those boards?

>  
>  		/* TPS23880 datasheet indicates the minimum time after power on reset
>  		 * should be 20ms, but the document describing how to load SRAM ("How

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-feat_tps23861-v3-0-a6c9edeaf9e8%40bootlin.com
