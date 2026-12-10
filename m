Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908733;
	b=W9zA7EdzgTU3TQd+0sk3h2GNnv42QQBDm1CBINIdgqVjWWCm1B4yRa0XR0CQcMqMqgYH
	 r0aWnuC0ayi2rAv9+EIyqDYxuR+JZzx2kKeEDe50UerCrYUvkh5JWsci1HTp+BknMSitR
	 V/xfzZS+OUqJUPpu4XFQ8XIg7TT4g7usyFC/pthbG5NBiDYP+UnCOvjxcrubWjqdbzC8W
	 2Ga9WyrabJJ4EIGko+qfO2n01LDWTdbQl6sC8B5kYuGsB+OgWQEXvHj3V3jtZyMVRZL0a
	 jvwZgkaXYh+9lAI+4VgpHOqn+AML8q2dTbFic2g2FQI2XLT1dTfodKt0MoGNkwOk72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908733;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/N8/R+HKBPafzFeKydE5aBF77YE4d1lZm8gYFWc5WAk=;
	b=W+9UEZ8WbfU8j2bgIvYa3nBSPKus0R6n+0HAncp9A51+GdcvtCCLBIb8kBbDVNg42MAf
	 Cp+eybr8J40HGZYm9esdlmkZkmNSztJ+sr90w1HLOkE4u/m6rXHKpEREDyuH2ne0CMDg3
	 nTLJl3oSnVK3n2WM11ZJ0deS9hN9FXjSLjUMUR+0M+dYOy3CNM9KTUDI2wPmMw2dQlstv
	 C0l8KezI+UD1G8Wxmw7lLuRp2AbsupyAzzABuY6mx+00S7efBF5I+py1SBzHvXbdaWy9P
	 eCQZ8I6JPCSxfNxzyhK+Sw9mvcAhRSmMn45fDz8S27wsBJlbU7vx0rqAJ3U8SNI1NuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ST/gFaoa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6CA606A338;
	Thu, 10 Dec 2026 13:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ST/gFaoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063651F00A10;
	Thu, 10 Dec 2026 13:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908732;
	bh=/N8/R+HKBPafzFeKydE5aBF77YE4d1lZm8gYFWc5WAk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ST/gFaoanEJCo9EHsQKBk7mSCX+1I3IdkFCuIfJZdj2Rl9aFCBDso45KQA547LCwY
	 B2emabwIutknmF7JXrMV3mwOCNJ+14Z03B7wo0wik6h6e4ybPEEi+0mDYnILW4P40j
	 x92zu77F+ham4W8dz0XJsH6mJTNSz5G9JyHrQ/XDB0A1v6GfUB06dAuv0BRMEtmAQ3
	 9p0W6l30Wb6YMMKEHkda1LEt781KVYosSII7IMfadEzbC7bdtGdgz0TajSf9obt6d5
	 QCngMWsQX1BxgucurHZCPWlmdF2lf/kH9R1VpoxfNAW4voozOAtGrmsxUSD4MLwomn
	 Rz0/7FEhYxKCg==
Subject:
 Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device tree
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 13:18:51 +0000
Message-ID: <179690873160.3148.6541400233279268252@kernel.org>
In-Reply-To: <20261207221352.64396-3-wafgo01@gmail.com>
References: <20261207221352.64396-3-wafgo01@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The DT reset GPIO is requested and deasserted too late in
  probe.
- [Medium] b53_switch_reset_gpio() in drivers/net/dsa/b53/b53_common.c
  still drives the reset line with the non-sleeping gpiod_set_value()…
- [Medium] On the new DT path, failures to get the GPIO are silently
  swallowed.
- [Low] In-tree boards change behaviour and the commit message does not
  say so.
- [Low] The comment in b53_switch_reset_gpio()
  (drivers/net/dsa/b53/b53_common.c:1026) still reads "Reset sequence:…

--

net: dsa: b53: Get reset GPIO from device tree

On non-BCM47xx platforms, this patch makes the b53 driver read the switch
reset GPIO from the "reset-gpios" device tree property. The reset sequence
now uses logical GPIO values, so DT can set the polarity. The BCM47xx NVRAM
GPIO is marked active low to keep its old behaviour.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c8..8db0251952187 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1020,15 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
>  {
>  	struct gpio_desc *gpio = dev->reset_gpio;
>  
> -	if (IS_ERR(gpio))
> +	if (IS_ERR_OR_NULL(gpio))
>  		return;

[Severity: Medium]
b53_switch_init() only passes -EPROBE_DEFER up from
b53_switch_get_reset_gpio():

	dev->reset_gpio = b53_switch_get_reset_gpio(dev);

	if (PTR_ERR(dev->reset_gpio) == -EPROBE_DEFER)
		return -EPROBE_DEFER;

	return 0;

With devm_gpiod_get_optional(), NULL means the property is absent. An
ERR_PTR means reset-gpios exists but the line could not be obtained, for
example -EBUSY if the line is already claimed or -EINVAL for a bad
specifier.

Should those errors fail the probe? As written, the ERR_PTR is stored and
probe succeeds. This IS_ERR_OR_NULL() check then skips the reset on every
b53_setup() without logging anything.

>  
>  	/* Reset sequence: RESET low(50ms)->high(20ms)
>  	 */

[Severity: Low]
This isn't a bug, but the comment still describes physical levels, and the
code now writes logical values. With a reset-gpios flagged
GPIO_ACTIVE_HIGH, the line goes high for 50ms and then low.

Could the comment say assert(50ms)->deassert(20ms) instead?

> -	gpiod_set_value(gpio, 0);
> +	gpiod_set_value(gpio, 1);
>  	mdelay(50);
>  
> -	gpiod_set_value(gpio, 1);
> +	gpiod_set_value(gpio, 0);
>  	mdelay(20);

[Severity: Medium]
The descriptor can now come from any DT GPIO provider. What happens if
reset-gpios points at a sleeping controller, such as an I2C or SPI GPIO
expander?

gpiod_set_value() in drivers/gpio/gpiolib.c does:

	/* Should be using gpiod_set_value_cansleep() */
	WARN_ON(desc->gdev->can_sleep);

Such a board would hit this WARN on every switch setup, and would crash
with panic_on_warn.

The only call chain is
b53_setup()->b53_reset_switch()->b53_switch_reset()->b53_switch_reset_gpio(),
and it runs in sleepable process context. Would gpiod_set_value_cansleep()
with msleep() or fsleep() fit better here? That would also avoid a 70ms
busy-wait.

>  
>  	dev->current_page = 0xff;
> diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
> index df00a5ae46c9d..c407f1ce5f878 100644
> --- a/drivers/net/dsa/b53/b53_priv.h
> +++ b/drivers/net/dsa/b53/b53_priv.h

[ ... ]

>  #else
>  static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
>  {
> -	return ERR_PTR(-ENODEV);
> +	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);
>  }
>  #endif

[Severity: Medium]
Is the reset line released early enough for a switch that is held in reset
at boot?

devm_gpiod_get_optional(..., GPIOD_OUT_LOW) is the first point where the
line is driven to its deasserted level. It is only reached from
b53_switch_init(), and the switch registers have already been accessed by
then:

b53_mdio_probe()
    mdiobus_read(mdiodev->bus, 0, 2) / mdiobus_read(mdiodev->bus, 0, 3)
    -> returns -ENODEV if the OUI does not match
b53_switch_register()
    if (!dev->chip_id && b53_switch_detect(dev))
        return -EINVAL;
    ret = b53_switch_init(dev);
        dev->reset_gpio = b53_switch_get_reset_gpio(dev);

The MDIO core doesn't release the reset here either. mdiobus_register_device()
only handles reset GPIOs when MDIO_DEVICE_FLAG_PHY is set, and the switch
node is not a PHY.

If a pull resistor or the bootloader keeps the switch in reset, wouldn't
probe fail in b53_mdio_probe() or b53_switch_detect()? In that case the GPIO
from DT is never requested.

[Severity: Low]
This also changes behaviour on an existing in-tree board. The brcm,bcm53125
switch node in arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
already has:

	reset-gpios = <&chipcommon 10 GPIO_ACTIVE_LOW>;

BCM47094 is ARM, and CONFIG_BCM47XX is MIPS only. This board used to get
ERR_PTR(-ENODEV), so the property was ignored.

With this patch, the driver claims chipcommon GPIO 10 at probe. It pulses a
50ms + 20ms hardware reset on each b53_setup()->b53_reset_switch(). Probe
can also defer on the GPIO provider now.

The polarity matches the new sequence, so this may be fine. Should the
commit message mention that existing DTs like this one are now honoured?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207221352.64396-1-wafgo01%40gmail.com
