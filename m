Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192989;
	b=4DDxeBf6TV12MEAKXOvXKfaszMu4YPdnDsD3ppiM1zV2JDb74Sxg1oLj24hPMYYlm0dC
	 gmdTibaH8yH2EwmM9J5bHuUOHqSLEMrkxuzeX+RwltNphXvkenalvc0CcktwO9ANHTUqG
	 ZeDHiI8FxyZKi9fBoGDtDW9SfZMQlrXsE52jGRRPQebfSJBq0hHNmoToR/4CmdYCnwbS9
	 Szn297xHM0M44cCn/utgsKsNHkiJg/Gs83TPsJfeygKFoPDjr9PeNsIdtp3BGWcdzSrpa
	 uPSWN99voSLWjThw1YBi3qP7ejbVI1/E7SK5q5j7ykva+ZwDedimNC6OC8TmRb90YVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192989;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iHXbpwRWn6Dj8wwXM6mh4Cs9qzewsq9KbbF1By5d2oM=;
	b=f4hoGuhWczyCrpZiQVOmzcGm4LVy+eHgKJ6xFC7XZB1KBWxXmZ8KTJO+xc85yFAPFxcJ
	 hAy8V2MXNz/FZNg02qCnUdiT/O+lxIqbUkBnYJxEmOGE5U0v6j0O/kq99KAzHWwMFegSH
	 a49J1tGSqGwoi+vfutMnP3ZNJ1G2kmuk95DoLZY15lzEEssVPXv0xb9HZI0bvf9dB7mDg
	 AlfOltPpdkgs+ylXHCSiX7ePMJZymhtGA7Cb+In0yJ66uJOtbpy9vF9vjmZkksvx4mhVl
	 Mf+q1YsCLwuMXtvxG4QiPkvMat0b6NiF8IAEGEuzX/Jzv+DIimCVyrYfgYcjyOS8Clg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acGIj6iL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B858B606A339;
	Sun, 13 Dec 2026 20:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acGIj6iL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B89B1F01563;
	Sun, 13 Dec 2026 20:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192989;
	bh=iHXbpwRWn6Dj8wwXM6mh4Cs9qzewsq9KbbF1By5d2oM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=acGIj6iLT7ZfXfYe2PJZz5p9b8ag1UoA3gLzLC5eIU5eYZWnDM01CHzTd4IkcvRHR
	 /rUAOdC+il23OmD0RiDRyjgb0SNdLHqnCdZTNOUemFeL9zRDbl5/7jvudL3zOq0uu4
	 3vpHxkKlEoBwC4ByeTfoNwZR3gIDOOGZ5IgwXpMxRy2UhLhr1fHTKnHxKOzCrQbSsN
	 iyQf3r2iAcqSJvArmtzvtFNxpzKs4YDDXYDyYsDF+ka6UMxj3ewXn+K1V7pqnj6WrE
	 cbXIRALSbsjXcAEAD3tBpugS7G5u0p+Kgj50WLIIiDo7JfGAb/PghYs6rL93LZwIVy
	 s88aZAFRZyckA==
Subject:
 Re: [PATCH net-next v8 2/3] net: mdio: Add Cortina CS7542 bus controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 20:16:28 +0000
Message-ID: <179719298811.3136.3545345440540909605@kernel.org>
In-Reply-To: <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
References: <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The resume path cannot restore manual mode, which contradicts
  the commit message.
- [Medium] One wedged MDIO transfer leaves the driver unable to recover
  and blocks every later system suspend.
- [Low] The MDIO_CS75XX Kconfig help says the driver supports the
  controller "retaining the prescaler configured by platform firmware",…
- [Low] cs75xx_mdio_configure() acks DONE in hardware (line 64:
  writel(MDIO_CTRL_DONE, CTRL)) but never clears priv->pending, so…

--

net: mdio: Add Cortina CS7542 bus controller

This adds a Clause 22 MDIO bus driver for the Cortina CS7542 controller.
The MDC divider comes from clock-frequency when that property is present,
and otherwise the firmware value is kept. The driver rejects firmware
auto-poll mode, drains a pending command at suspend and reprograms the
controller on resume.

> diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
> index 6f272fae4bb55..3fd35d6be760c 100644
> --- a/drivers/net/mdio/Kconfig
> +++ b/drivers/net/mdio/Kconfig
> @@ -87,6 +87,18 @@ config MDIO_BCM_UNIMAC
>  config MDIO_CAVIUM
>  	tristate
>  
> +config MDIO_CS75XX
> +	tristate "Cortina Systems CS7542 MDIO controller"
> +	depends on OF_MDIO && HAS_IOMEM
> +	help
> +	  Support Clause 22 PHY register access through the CS7542 MDIO
> +	  controller, retaining the prescaler configured by platform firmware.

[Severity: Low]
This isn't a bug, but is this help text accurate? cs75xx_mdio_probe()
does not always keep the firmware prescaler:

    if (device_property_present(dev, "clock-frequency")) {
        ...
        divider = DIV64_U64_ROUND_UP(priv->apb_rate, 2ULL * freq);
    } else if (!divider) {
        divider = DIV64_U64_ROUND_UP(priv->apb_rate,
                                     2 * CS75XX_MDIO_DEFAULT_HZ);
    }

cs75xx_mdio_configure() then writes this divider into PER_MDIO_CFG at
probe and again on every resume. The commit message describes this
correctly, but the Kconfig help does not.

[ ... ]

> diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75xx.c
> new file mode 100644
> index 0000000000000..68bd0b436df5c
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-cs75xx.c
> @@ -0,0 +1,230 @@

[ ... ]

> +static int cs75xx_mdio_configure(struct cs75xx_mdio *priv)
> +{
> +	u32 cfg = readl(priv->base + PER_MDIO_CFG);
> +	u32 previous = FIELD_GET(MDIO_CFG_DIVIDER, cfg);
> +
> +	/* Switching from active automatic polling can stall the engine. */
> +	if (!(cfg & MDIO_CFG_MANUAL))
> +		return -EOPNOTSUPP;

[Severity: Medium]
The commit message says:

    Drain a pending command at
    system suspend and restore the manual mode and divider on resume.

Does any code path actually restore manual mode? Nothing in the driver
writes MDIO_CFG_MANUAL. cs75xx_mdio_configure() only checks the bit. When
it is clear, the function returns here, before the divider write and the
DONE ack, so the divider is not restored either.

cs75xx_mdio_resume() is just cs75xx_mdio_configure() under mdio_lock.
DEFINE_SIMPLE_DEV_PM_OPS() also installs it as the .thaw and .restore
callbacks.

Suppose the controller loses register context and CFG comes back with
MANUAL clear. That could be the reset default, or firmware re-enabling
auto-poll before a hibernation restore. In that case resume returns
-EOPNOTSUPP, which the PM core only logs, and the mii_bus stays
registered.

cs75xx_mdio_xfer() would then keep writing MDIO_CTRL_START without
checking the mode. The commit message says an active auto-poll engine
stalls manual transfers. Wouldn't each later PHY access then wait out
timeout_us (at least 10 ms), fail with -ETIMEDOUT and leave
priv->pending set?

Should resume set MDIO_CFG_MANUAL itself, or should the commit message
be changed to match what the code does?

> +
> +	/* Finish any outstanding manual frame at its original MDC rate. */
> +	fsleep(cs75xx_mdio_frame_us(priv, previous ?: U16_MAX + 1U));
> +	cfg &= ~MDIO_CFG_DIVIDER;
> +	cfg |= FIELD_PREP(MDIO_CFG_DIVIDER, priv->divider);
> +	writel(cfg, priv->base + PER_MDIO_CFG);
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	return 0;
> +}

[Severity: Low]
cs75xx_mdio_configure() acks DONE here but does not touch
priv->pending. If pending is still true when cs75xx_mdio_resume() runs,
can this write consume the late DONE that cs75xx_mdio_drain() expects?

The next cs75xx_mdio_xfer()->cs75xx_mdio_drain() would then poll for a
DONE that never comes and return -ETIMEDOUT with pending still set.
Every later transfer would fail the same way.

For pending to be true at resume, a transfer has to run after
cs75xx_mdio_suspend() succeeds, and then time out. That looks unlikely
but possible. cs75xx_mdio_suspend() does not mark the bus as quiesced,
and cs75xx_mdio_xfer() checks no such state. An MDIO user with no
device link to the bus could therefore still issue commands after the
controller has suspended.

Would clearing priv->pending wherever configure() acks DONE avoid this?

[ ... ]

> +static int cs75xx_mdio_xfer(struct mii_bus *bus, u32 addr, u16 data)
> +{
> +	struct cs75xx_mdio *priv = bus->priv;
> +	int ret;
> +
> +	/* Discard any late completion before changing the command. */
> +	ret = cs75xx_mdio_drain(priv);
> +	if (ret)
> +		return ret;
> +
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	writel(addr, priv->base + PER_MDIO_ADDR);
> +	if (!(addr & MDIO_ADDR_READ))
> +		writel(data, priv->base + PER_MDIO_WRDATA);
> +	writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);
> +
> +	priv->pending = true;
> +	ret = cs75xx_mdio_wait(priv);
> +	if (ret)
> +		return ret;

[Severity: Medium]
When cs75xx_mdio_wait() times out here, priv->pending stays true and
nothing aborts the outstanding command or resets the engine. pending is
only cleared once DONE asserts, either in cs75xx_mdio_drain() or after
a successful transfer.

If the engine never completes the command, won't every later transfer
busy-poll in cs75xx_mdio_drain() for timeout_us and then return
-ETIMEDOUT?

cs75xx_mdio_suspend() also returns the same drain error to the PM core:

    guard(mutex)(&bus->mdio_lock);
    return cs75xx_mdio_drain(bus->priv);

A non-zero return from a .suspend callback aborts the system suspend.
pending never clears, so wouldn't every later suspend attempt fail the
same way until the driver is rebound or the system reboots?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-b4-cs7542-mdio-v8-0-d94db449281a%40gmail.com
