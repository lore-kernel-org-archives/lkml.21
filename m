Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723483;
	b=PHcsFijpIEGVrh/Em0tZ5+mcjK5KHq0iil0UL8RPNY6mCMgPxU+pVTIAa2/5JgzPmok1
	 Pi4V0V58odECUtVFoyG0Z2QC5V83zjy3AusKEvDNCxjk9e+RhiEcE+lgBObFi4oy+MU/k
	 WS9KCpV0w5rcIE8cP5eB7GbFHxc7XENVYXWCflNUs1WgxH2u3OOmvQAx94qyo7pkUnZDM
	 QMLobiqBn6ZtLzxj5gvUKh5S6j1lEEwQfXNHn9iFcUSyyaZcyJpjx2h2iNuandWFOnLjs
	 pjmNkM/4kkznwhtWGsN5mEvwxttmUBWrinzN5HBiMlRZrnA7cBRIZGfKs8Y/8/cDhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723483;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RYY+bNb+dy16gWIaF1Jl6T6qJHezNDbu2I1Rw4Vy9jM=;
	b=5Kpb2GKFaILTZlFa0BF5HQMNMM88sdXuiYAksej6Vfix52A8IZxrc5syO0TMXXOhkKoz
	 k/mee+zmU78dm5ooqVJSAbnN6bzMKzUGWaRlnpBSon9WNbV8Z/QlchgApUui3hevwdVta
	 /W/CvLnUPFodP43+Ax46rZhpifd6wxVYxmYkdbnexFtmfoH3B0yrPjQIreqP7vhSNzEHr
	 xoqtiN469HByJ4R5YMU/tpZHLHDamy61ZADen5LBWFokhR/R1frB5+6jtxpHrA9XIm/6x
	 HHXYqY6/qGBYcSohhik89f0WZMBOse4nv8EajtxvTA3Rb9vJYH3A8P78uZ9QvJ/64ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8loJldD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E542606A68C;
	Sat, 19 Dec 2026 23:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8loJldD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CF61F000E7;
	Sat, 19 Dec 2026 23:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723482;
	bh=RYY+bNb+dy16gWIaF1Jl6T6qJHezNDbu2I1Rw4Vy9jM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C8loJldDO4tgOIcLHzxK0zbRWFHMHzWFCkMDpgH4g4PqKgMilhunGJeB2vqLqHNph
	 n09O5tr4EfQxT93kmWIKvpsfeYnHOqNvx5VoCzSM2WT54qrchQGWQWwek/LI0VRNYy
	 SfglP2gajcRoTQqI/VHYhtGig6hYfvtsaeOZ+4ZeVyS0+jMT3CD4dgj1f7OT1ww0TR
	 hcNvhcy4GxeScgYX+J4eFS1+MnzO+A15mzvVsLBG6WQNJ8uOa4M1+y6NVsoV6Pn/Fj
	 JoBBhWYCw24clpkMV30jzbSx8RAh0WDlczjkX+GAVYxaDiW1yNJgf++ummr3s/WG10
	 Zp4iUjZ1g1upQ==
Subject:
 Re: [PATCH net-next v3 2/4] net: dsa: b53: Get reset GPIO from device tree
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 19 Dec 2026 23:38:01 +0000
Message-ID: <179772348155.3147.14586286215759648772@kernel.org>
In-Reply-To: <20261216220536.320251-3-wafgo01@gmail.com>
References: <20261216220536.320251-3-wafgo01@gmail.com>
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

- [Medium] The new DT reset GPIO is requested (and so first driven
  deasserted) too late in probe.

--

net: dsa: b53: Get reset GPIO from device tree

On platforms other than BCM47xx, this commit reads the b53 switch reset
GPIO from the "reset-gpios" DT property. The reset sequence now uses
logical values with the cansleep variants and msleep(), and the BCM47xx
NVRAM GPIO is marked active low. DT lookup errors are propagated so that
-EPROBE_DEFER works.

> diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
> index df00a5ae46c9d..c329411dbb28b 100644
> --- a/drivers/net/dsa/b53/b53_priv.h
> +++ b/drivers/net/dsa/b53/b53_priv.h

[ ... ]

> @@ -488,19 +489,25 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev

[ ... ]

>  #else
>  static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
>  {
> -	return ERR_PTR(-ENODEV);
> +	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);
>  }
>  #endif

[Severity: Medium]
Is the reset GPIO requested too late in probe to help a switch that
starts out held in reset?

This devm_gpiod_get_optional() call with GPIOD_OUT_LOW is the first time
the driver drives the line deasserted. It is only reached at the end of
b53_switch_init(), and no settle delay follows it:

drivers/net/dsa/b53/b53_common.c:b53_switch_init() {
    ...
	dev->reset_gpio = b53_switch_get_reset_gpio(dev);
	if (IS_ERR(dev->reset_gpio))
		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
				     "failed to get reset GPIO\n");

	return 0;
}

The probe-time identification reads all happen before this point.
b53_mdio_probe() reads the PHY ID and returns -ENODEV if the OUI does not
match:

drivers/net/dsa/b53/b53_mdio.c:b53_mdio_probe() {
    ...
	phy_id = mdiobus_read(mdiodev->bus, 0, 2) << 16;
	phy_id |= mdiobus_read(mdiodev->bus, 0, 3);
    ...
}

b53_switch_register() runs chip detection before it calls
b53_switch_init():

drivers/net/dsa/b53/b53_common.c:b53_switch_register() {
    ...
	if (!dev->chip_id && b53_switch_detect(dev))
		return -EINVAL;

	ret = b53_switch_init(dev);
    ...
}

The is5325() branch of b53_switch_init() also reads B53_VLAN_CTRL4_25
before the GPIO is requested.

The MDIO core does not cover this case either. mdiobus_register_device()
only handles a reset GPIO for devices with MDIO_DEVICE_FLAG_PHY set, and
the switch is a plain mdio_device.

Suppose the line is asserted when probe starts. That can happen with a
board pull-down, the power-on state of a GPIO expander, or a bootloader
that left it asserted. Would these reads then go to a chip held in reset,
so probe fails with -ENODEV or -EINVAL before the line is ever released?

The 50ms/20ms pulse in b53_switch_reset_gpio() only runs later, from
b53_switch_reset() during b53_setup(). By then probe has already failed.

For comparison, mv88e6xxx_probe() requests the reset GPIO with
GPIOD_OUT_LOW before it calls mv88e6xxx_detect().

This is still the case at the end of the series. The later commit
"net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G" adds another
b53_switch_detect() call in b53_mdio_probe() before
b53_switch_register(). That puts chip access even further ahead of this
request.

Could the reset GPIO be requested and deasserted before the first
register access?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216220536.320251-1-wafgo01%40gmail.com
