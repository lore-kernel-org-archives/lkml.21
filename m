Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200790;
	b=RoVrHJv3WgTwVvMFs8i6LLLqUgYiy/yS/bfey4jG1SbC14nA1VTB8W7tKJdldIHj9ZjJ
	 /WfoP20NDxFwrrZjEEtKEBDKWQDWutY/3aHTJ6iaLjl2tZ6Igh9boxODaUFZflASOFZwN
	 MB+LHXjJX3dzYyvywN33pHHixHYt6WYvI6PnFjuNaol/uZlKtqRUfR+H/1sp+howm8KU6
	 SgrZQoywQJMYMpFyzk04ILiIHgJdLGqfP+dM+4hP9bskBB/ac0Kq5POmgxCQgEMM1SIeZ
	 DafqZ6igMEiTV6WsISvDXtHS/jdoQqHqSz7/zLrz6UM5VOcUNkPLA8KFencTpXZWGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200790;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RstSrpKmaEAWsoQtqH/cFrQrsIByCPfj8U80IJH1evI=;
	b=nEQ2jLakqAUIbXBEQTARmP2TezfCa3AiooaHacgqyWMrJ3zI0nEwvsJoNrWTdG3+FXbK
	 gLmNhaaVfUbEoEFWxuYRtgf0WQdqPyvtyU7+5AfEAYRIalPIU+RCGRAQGSPlotGSOoyzY
	 xawWhTE5Ry361qFEH4kirfDuK5IbkJ4MshC4iga38w39RM1ZkQJxFEsj7nNOsuGk1Z0sQ
	 RcG6l2gpD0W3kRGM+Q4lgzkyUr4kugTArfavqlenVBfafW4As7/MQeUzprlI3xRz/gGqS
	 GV0DGx7Mo4INFTt+UEtk/9ViGBXwwW3c3Qt/IP5inV8VS8rs/uPTRrSkHA6DmFOMvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkXdggPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78729606A684;
	Sun, 13 Dec 2026 22:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkXdggPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F5751F00936;
	Sun, 13 Dec 2026 22:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200790;
	bh=RstSrpKmaEAWsoQtqH/cFrQrsIByCPfj8U80IJH1evI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RkXdggPghz/U5t/KBo4MAJIYkLmF9jfrNzbzat6nT3H7BYYGAjHVsOZKSVVe3AUUx
	 d4+r5Ajq34WDNe3XwkUW2Hjxy2ymn4efpDofHtbMlW8pwxzv8ZqsI7NDnuTJDTRVCZ
	 +0zXGsAul+fsVuaDzw1XoPMdAKc0RvQF8tQSHxP++fALbFKpULJ0Q9BAU3xNjl7Rvm
	 MNctuZmrvuHRlCQTiFyGBNPYJu6dlzFAF5hcgGmEQuYkUjQ3erOohVkr6YvrSWzn7Q
	 C9KdZDlldzA8HvFp/Uwwi+W2RjOEPLkMQXv4vTMt5tTpE+rpS4HAWgK5sQtm8qWPZ9
	 LJdgFGmEt9vGQ==
Subject:
 Re: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 22:26:28 +0000
Message-ID: <179720078859.3136.11340661432064630470@kernel.org>
In-Reply-To: <20261209213540.409737-3-wafgo01@gmail.com>
References: <20261209213540.409737-3-wafgo01@gmail.com>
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

- [Medium] Commit "net: dsa: b53: Get reset GPIO from device tree"
  acquires the DT "reset-gpios" line too late in probe.
- [Medium] On BCM47xx, b53_switch_get_reset_gpio() hardcodes gpio = 8 for
  BCM47XX_BOARD_LINKSYS_WRT310NV1 and requests it with…

--

net: dsa: b53: Get reset GPIO from device tree

On platforms other than BCM47xx, the b53 reset GPIO is now read from
"reset-gpios" in device tree. The reset sequence now uses logical values
and the cansleep variants. b53_switch_init() now returns every GPIO lookup
error, not only -EPROBE_DEFER.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c8..4ba1b0dab1d15 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -3363,9 +3362,9 @@ static int b53_switch_init(struct b53_device *dev)
>  		return -ENOMEM;
>  
>  	dev->reset_gpio = b53_switch_get_reset_gpio(dev);
> -
> -	if (PTR_ERR(dev->reset_gpio) == -EPROBE_DEFER)
> -		return -EPROBE_DEFER;
> +	if (IS_ERR(dev->reset_gpio))
> +		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
> +				     "failed to get reset GPIO\n");

[Severity: Medium]
Can this make the switch probe fail on the Linksys WRT310N V1?

On that board, the BCM47xx version of b53_switch_get_reset_gpio() hardcodes
gpio = 8 and requests it with devm_gpio_request_one(). The board code
assigns the same GPIO to a gpio-keys button in arch/mips/bcm47xx/buttons.c:

bcm47xx_buttons_linksys_wrt310nv1[] __initconst = {
	BCM47XX_GPIO_KEY(6, KEY_RESTART),
	BCM47XX_GPIO_KEY(8, KEY_UNKNOWN),
};

That button array is registered from the device_initcall path
bcm47xx_register_bus_complete()->bcm47xx_buttons_register().

Before this patch, a failed request such as -EBUSY was ignored. In that
case b53_switch_reset_gpio() simply skipped the reset.

With the IS_ERR() check here, if gpio-keys claims GPIO 8 first, the error
reaches b53_switch_register() and the switch never registers. The same
thing can happen after an earlier b53 probe deferral, because the devm
release of GPIO 8 lets gpio-keys take it before the retry.

The commit message only mentions -EPROBE_DEFER. Is failing the probe on
other errors intended here?

I could not find any in-tree code that creates a b53 device on BCM47xx. So
this would only trigger when out-of-tree or board code instantiates the
switch.

>  
>  	return 0;
>  }
> diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
> index df00a5ae46c9d..1e5caa6422a2d 100644
> --- a/drivers/net/dsa/b53/b53_priv.h
> +++ b/drivers/net/dsa/b53/b53_priv.h

[ ... ]

>  #else
>  static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
>  {
> -	return ERR_PTR(-ENODEV);
> +	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);

[Severity: Medium]
Is this GPIO requested too late in probe?

On the DT path, this request with GPIOD_OUT_LOW is the first thing that
takes the switch out of reset. It only runs at the end of
b53_switch_init(), and by then the driver has already accessed the switch
several times.

b53_mdio_probe() reads the PHY ID and bails out if the OUI does not match:

	phy_id = mdiobus_read(mdiodev->bus, 0, 2) << 16;
	phy_id |= mdiobus_read(mdiodev->bus, 0, 3);
	...
		dev_err(&mdiodev->dev, "Unsupported device: 0x%08x\n", phy_id);
		return -ENODEV;

b53_switch_register() then runs chip detection before b53_switch_init():

	if (!dev->chip_id && b53_switch_detect(dev))
		return -EINVAL;

On 5325 parts, b53_switch_init() also reads B53_VLAN_CTRL4_25 before it
reaches b53_switch_get_reset_gpio().

The MDIO core does not deassert reset-gpios for a non-PHY mdio_device like
this one. mdiobus_register_device() only calls
mdio_device_register_reset() when MDIO_DEVICE_FLAG_PHY is set.

The reset line can be asserted when probe starts, for example because of a
board pull, a GPIO expander that defaults low, or a bootloader that left
the switch in reset. In that case, wouldn't these reads fail with -ENODEV
or -EINVAL before the GPIO is ever requested, leaving the switch held in
reset permanently?

The reset pulse in b53_switch_reset_gpio() runs only later, via
b53_setup()->b53_reset_switch()->b53_switch_reset(), so it is never reached
in that case.

For comparison, mv88e6xxx_probe() calls devm_gpiod_get_optional(dev,
"reset", GPIOD_OUT_LOW) before mv88e6xxx_detect().

This also seems to persist through the rest of the series. "net: dsa: b53:
Setup BCM53134 IMP SerDes for 2.5G" adds another b53_switch_detect() call
and b53_serdes_init() in b53_mdio_probe(), both before the reset GPIO is
requested.

>  }
>  #endif

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209213540.409737-1-wafgo01%40gmail.com
