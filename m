Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846298;
	b=JQKWPwNjAR7zDhPTNCF/raeBtxTSPkFw0SSvgzvT+MOH6ack9rxSdonwrW82zCHy/6fa
	 UZQYCCPHDk0induF3DIUggBRsvPOh3tHiTiB1LYo0o4Xv/8AVLPfVwK3B6lsykuAz8EWL
	 6oF5+TIqdUVvijnvWzDnHzOrSQzMgKV/wnisviz2r3qGo2ZKtC8152FQcrZ+WlBzdTT+1
	 dwqohG+NtBYeQulXCZojCdbuNqVGUbFef3zd18CD7+RDKBl+97ggISIkzj/sSp7jCxqWb
	 uNtbHRrjw1LaW39FTvGcR2pzMykYOl6u4w9r3jLXqz9UAnJ5OQSVr2nL7IcSohyaTOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846298;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ElpRuOhqvKq9NFIRlqV02bRsuLT3vzW2UBgdCVOWxyk=;
	b=JixtORJjs95zWErq+7nWQrotFCLAljK0d7orhtBdd3AYNgHjQHXeg/vKIv1wEu3C2Mjn
	 Pv6pkDMGXFr1myXAP16/ktGtOgThpnN/3AqMAN0icTt0H/dBlzs0GRaJoizaKRO7dNYZ3
	 fXhLXZfIZ+IjewlLOfKWpOHAmgKpwWJsm9Gfy+57D+MRxnXokNuUDbZUllCUtirelC5g7
	 oUk1RitcVa1YYdu8o6ukH0tCWfyzsZSx/aXIkxz8X3xpN/fP+CuX9cFxctbEm+zczoUeX
	 /Lgzcq7fp4VYJFHoVBuKvxmcqT5CoaJWvhc3NA9zn/7SKuq0xeyCkZRtKFelpSwHxhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VGbkG8/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B73606A680;
	Wed,  9 Dec 2026 19:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGbkG8/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895051F00A18;
	Wed,  9 Dec 2026 19:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846298;
	bh=ElpRuOhqvKq9NFIRlqV02bRsuLT3vzW2UBgdCVOWxyk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VGbkG8/pdjE4m/4y2lxifw6Tcg5mZj17Yv2aQtSSedKYNfpZ+yOd+843JtxO1GFSt
	 lxPCMN+Uy8hAjQOzMHEadQoHyOKb6FOwPxSLNDatjsmDCWglQPB/nzfDMZQLua+91V
	 FyUdKSD81p9ipkCXIw76LqSum/xkjV1LMxmHMinZtCjASKZitoCwBPqbCrGGWtjVh9
	 DV7tIfXMXyuKl4YeCiJi9pQL0wdvS3A2Dgate2xmXAmDf6AgkHSLXVjzcZoUkkfP0a
	 lY5KQ53nIeFfwU+mByOaA8mooJpHyNRMfR20x4Tm2OTbb5VnqtyEUSINiw6l/H34QH
	 lc/h5X6iCPT+A==
Subject:
 Re: [PATCH net-next v7 2/3] net: mdio: Add Cortina CS7542 bus controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 19:58:17 +0000
Message-ID: <179684629709.3148.1832768443429760785@kernel.org>
In-Reply-To: <20261207-b4-cs7542-mdio-v7-2-6c0301b27eaf@gmail.com>
References: <20261207-b4-cs7542-mdio-v7-2-6c0301b27eaf@gmail.com>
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

- [Medium] After a timeout, the driver can return data from an earlier,
  timed-out transaction as the successful result of a new one.
- [Low] The switch out of automatic PHY polling at probe does not wait
  for the poll engine to go idle.

--

net: mdio: Add Cortina CS7542 bus controller

This commit adds a platform driver for the Cortina CS7542 MDIO controller,
which provides Clause 22 read and write access. At probe time the driver
switches the controller from automatic PHY polling to software-initiated
transactions and keeps the MDC prescaler set by firmware. Each transaction
polls the completion bit with a 10 ms timeout.

> diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75xx.c
> new file mode 100644
> index 0000000000000..48d755bb74498
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-cs75xx.c
> @@ -0,0 +1,128 @@

[ ... ]

> +#define CS75XX_MDIO_POLL_US		20
> +#define CS75XX_MDIO_TIMEOUT_US		10000
> +
> +struct cs75xx_mdio {
> +	void __iomem *base;
> +};
> +
> +static int cs75xx_mdio_wait(struct cs75xx_mdio *priv)
> +{
> +	u32 val;
> +	int ret;
> +
> +	ret = readl_poll_timeout(priv->base + PER_MDIO_CTRL, val,
> +				 val & MDIO_CTRL_DONE, CS75XX_MDIO_POLL_US,
> +				 CS75XX_MDIO_TIMEOUT_US);
> +	if (!ret)
> +		writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	return ret;
> +}

[Severity: Medium]
What state is the controller left in when readl_poll_timeout() returns
-ETIMEDOUT here?

Nothing aborts or resets the frame that is still in flight. The register
map also has no busy bit that could be checked before the next access. The
next cs75xx_mdio_read() or cs75xx_mdio_write() then does this:

    writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
    writel(..., priv->base + PER_MDIO_ADDR);
    writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);
    ret = cs75xx_mdio_wait(priv);

Suppose the timed-out frame A completes after transaction B has cleared
MDIO_CTRL_DONE. Can A's completion satisfy B's poll?

If so, cs75xx_mdio_read() returns PER_MDIO_RDDATA as a successful result.
That value belongs to A's PHY and register, or it is corrupted because
PER_MDIO_ADDR was rewritten mid-frame. In the same way,
cs75xx_mdio_write() could return 0 even though its own frame never ran.

A timeout here means the frame really did not finish within
CS75XX_MDIO_TIMEOUT_US, because readl_poll_timeout() checks the condition
again after expiry. One way to get there is a firmware-set prescaler that
gives an MDC below about 6.4 kHz. A 64-cycle Clause 22 frame then takes
more than 10 ms, and the driver never checks the prescaler field. If the
frame time is between 10 and 20 ms, every other access could return stale
data as success.

This depends on two things the driver can't confirm without the
datasheet: whether the controller still sets MDIO_CTRL_DONE for a frame
that already timed out, and how MDIO_CTRL_START behaves while the engine
is busy. Should the engine be reset or quiesced on timeout, or confirmed
idle before a new transfer starts?

[ ... ]

> +	/*
> +	 * Select software-initiated accesses instead of automatic PHY polling.
> +	 * Read-modify-write preserves the firmware MDC prescaler in bits 31:16.
> +	 */
> +	cfg = readl(priv->base + PER_MDIO_CFG);
> +	cfg |= MDIO_CFG_MANUAL;
> +	writel(cfg, priv->base + PER_MDIO_CFG);
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);

[ ... ]

> +	return devm_of_mdiobus_register(dev, bus, dev->of_node);
> +}

[Severity: Low]
After MDIO_CFG_MANUAL is set, does anything wait for an automatic poll
frame that is already in progress to finish?

The comment says firmware may leave the controller in automatic PHY
polling mode. Probe sets MDIO_CFG_MANUAL and clears MDIO_CTRL_DONE back to
back. Bus registration then starts the first PHY ID reads:

cs75xx_mdio_probe()
  devm_of_mdiobus_register()
    ...
      cs75xx_mdio_read()

An auto-poll completion that arrives before the first manual access is
harmless, because cs75xx_mdio_read() clears MDIO_CTRL_DONE before it sets
MDIO_CTRL_START.

The case that matters is a poll frame still on the wire when the first
manual MDIO_CTRL_START is issued. If setting MDIO_CFG_MANUAL does not
abort that frame, could the manual transfer overlap it on the bus? Could
its completion satisfy the manual MDIO_CTRL_DONE poll instead?

Either way, the first PHY ID read during bus registration could return
the wrong value, so a PHY could be missed or bound to the wrong driver.
This also depends on hardware behavior the driver doesn't document:
whether auto-poll signals through MDIO_CTRL_DONE, and whether setting
MDIO_CFG_MANUAL aborts the current frame.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf%40gmail.com
