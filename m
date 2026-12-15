Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348733;
	b=ZQIz1BRCRYJegg7kT8upIt6sWulVxylZb5UAe16cQT6bHE1CTl8Ca+EIYprTZAjup4DW
	 AmJC92A2gaemD/JZV5oMEsN3A1Nvac2KVnNLtLRC5P+G7tli9fn3Pc5pXLL2QwvXoq1c3
	 baZZQo/MMlrXwLIQVEk/e3GaKVN0SjbfY7Ic73wm+/dBmTVcRnUE172k0pAU3wxllvZ2h
	 63NfCwlCMSgP7P5jqIbU3xLGGDnv+vqtdOtiVbQfaCGONuWMo/U1KxC0Lqy/PjViTAJub
	 97UxTlfKLBIbFdfgepbLMDJcVYbJJg7leK3aW6V2ziUDBPKejetX6YZDROy7w4RckIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348733;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DAvLQ6pr4mBgu01yFLBLRPBTRLe0M83dtgELtFule4s=;
	b=465qPypdedZQmdfw2UDfvHr8V0VMi3O9MQUF28E9FGWhfNx4fQYutuiD9JY7eBbp+8WD
	 FzaaZ7mXVgiiEF6E8VrFlQBKupViezYY4It8T3ANSe9R+RuubyST/R5ByJgNnJSFVgWqZ
	 UvOw1q3vS2H2bzOLQLyW1qWlme8HeooYFzx77dQx7ElDMxehnJOHdfs1Y9hHVfJfYrmj+
	 cE91IuPrXhrSSClq5nr7EmKdjON3ge2BOAuZPH+TIKl7/oHOabxXy3fJqImpwEsWeX4jI
	 iCmDibJ3Djb5B0xOQ9qGSXV3ISKGyfEq9dBwoCtZYtmJZg4FIF43U/B3C0uapuQ5Veg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+DJzYGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61819606A321;
	Tue, 15 Dec 2026 15:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+DJzYGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B6B1F01568;
	Tue, 15 Dec 2026 15:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348733;
	bh=DAvLQ6pr4mBgu01yFLBLRPBTRLe0M83dtgELtFule4s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k+DJzYGbkJB+KKtK/gQZtfDIVCweocgutTwQM9DsYjEgs9Z8ppSOtMKOG5z2CCzJM
	 A+jYfOJxKh7m4ll3EXjTxRWWBKvoZnYtyM4pE36zjONfyRbKkbC1qOJioKq2aR5ChC
	 9vZL+YcaTpJHhmdggIScAweZtWpxiQ3R7+B0Ljd9BFOBW3E/BgeihVwUKsJpoWfOzj
	 XwibYn0+QMAGvQFRw3STDWZQti673/+/a26Vso533r/aEbvoVyAUI8tUFXx1xm8kxc
	 cIRNaHSRAliwcV3oz4s+eY1ef5mzxPVs4R05JjkyrTw+Pq9wSEGF0x1TQCSSssXshk
	 Aybqq0GJgAxTg==
Subject:
 Re: [PATCH net-next v9 2/3] net: mdio: Add Cortina CS7542 bus controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 15:32:11 +0000
Message-ID: <179734873172.3136.1440095438694665432@kernel.org>
In-Reply-To: <20261211-b4-cs7542-mdio-v9-2-a51569316896@gmail.com>
References: <20261211-b4-cs7542-mdio-v9-2-a51569316896@gmail.com>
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

- [Medium] cs75xx_mdio_suspend() sets priv->suspended in the regular
  .suspend phase (DEFINE_SIMPLE_DEV_PM_OPS), and cs75xx_mdio_resume()…
- [Medium] When cs75xx_mdio_wait() returns -ETIMEDOUT, cs75xx_mdio_xfer()
  returns immediately.
- [Low] The MDIO_CS75XX Kconfig help says the driver keeps the MDC
  prescaler set by platform firmware.
- [Low] net: mdio: commit message re-adds Sashiko and review Link
  trailers

--

net: mdio: Add Cortina CS7542 bus controller

This adds a platform driver for the Cortina CS7542 Clause 22 MDIO
controller, which is clocked from APB. The driver programs the MDC
divider from clock-frequency, or keeps a nonzero divider left by
firmware. It requires firmware to leave the controller in manual mode
and blocks transfers across system sleep.

Link: https://lore.kernel.org/all/09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch/
Link: https://lore.kernel.org/all/sashiko-outbox-261883@kernel.org/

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
Does this help text match what the driver does? In cs75xx_mdio_probe(),
the firmware prescaler is kept only when there is no clock-frequency
property and the firmware divider is nonzero:

	if (device_property_present(dev, "clock-frequency")) {
		...
		divider = DIV64_U64_ROUND_UP(priv->apb_rate, 2ULL * freq);
	} else if (!divider) {
		divider = DIV64_U64_ROUND_UP(priv->apb_rate,
					     2 * CS75XX_MDIO_DEFAULT_HZ);
	}

In both of those cases, cs75xx_mdio_configure() writes the new divider to
PER_MDIO_CFG.

The help text also leaves out that probe fails unless firmware has
already set MDIO_CFG_MANUAL:

	if (!(cfg & MDIO_CFG_MANUAL))
		return -EOPNOTSUPP;

Only the commit message describes this requirement. The
cortina,cs7542-mdio.yaml binding in the same series does not mention it
either.

Could the Kconfig help describe the divider behaviour correctly and
mention the manual-mode precondition? Could the binding mention the
precondition too?

> +	  Transactions use bounded polling.
> +	  Device Tree describes the PHYs sharing this management bus.

[ ... ]

> diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75xx.c
> new file mode 100644
> index 0000000000000..3865b42a59d16
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-cs75xx.c
> @@ -0,0 +1,221 @@

[ ... ]

> +static int cs75xx_mdio_xfer(struct mii_bus *bus, u32 addr, u16 data)
> +{
> +	struct cs75xx_mdio *priv = bus->priv;
> +	int ret;
> +
> +	if (priv->suspended)
> +		return -EHOSTDOWN;
> +
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	writel(addr, priv->base + PER_MDIO_ADDR);
> +	if (!(addr & MDIO_ADDR_READ))
> +		writel(data, priv->base + PER_MDIO_WRDATA);
> +	writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);
> +
> +	ret = cs75xx_mdio_wait(priv);
> +	if (ret)
> +		return ret;

[Severity: Medium]
What happens to the abandoned frame when cs75xx_mdio_wait() times out
here? Nothing acknowledges DONE, waits for the frame to finish, or aborts
the engine before the error is returned.

The next cs75xx_mdio_xfer() clears DONE, rewrites PER_MDIO_ADDR (and
PER_MDIO_WRDATA for writes) and sets MDIO_CTRL_START. DONE is the only
completion signal, and it does not say which transaction finished.

If the old frame completes after that DONE clear, could
readl_poll_timeout() treat its DONE as completion of the new frame?

If so, the read path would return PER_MDIO_RDDATA for the previous
PHY/register as a successful read. A write could be reported as done
without being sent. Rewriting ADDR/WRDATA while a frame is on the wire
may also corrupt that frame.

For this to happen, the hardware would have to run more than 2x slower
than the APB/(2*divider) frame-time model, or stall and then finish late.
cs75xx_mdio_configure() already allows for a frame still being in
flight:

	/* Finish any outstanding manual frame at its original MDC rate. */
	fsleep(cs75xx_mdio_frame_us(priv, previous ?: U16_MAX + 1U));

Should the timeout path also wait for the frame and acknowledge DONE
before returning the error?

> +
> +	if (addr & MDIO_ADDR_READ)
> +		ret = readl(priv->base + PER_MDIO_RDDATA) & 0xffff;
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +
> +	return ret;
> +}

[ ... ]

> +static int cs75xx_mdio_suspend(struct device *dev)
> +{
> +	struct mii_bus *bus = dev_get_drvdata(dev);
> +	struct cs75xx_mdio *priv = bus->priv;
> +
> +	guard(mutex)(&bus->mdio_lock);
> +	priv->suspended = true;
> +	return 0;
> +}
> +
> +static int cs75xx_mdio_resume(struct device *dev)
> +{
> +	struct mii_bus *bus = dev_get_drvdata(dev);
> +	struct cs75xx_mdio *priv = bus->priv;
> +	int ret;
> +
> +	guard(mutex)(&bus->mdio_lock);
> +	ret = cs75xx_mdio_configure(priv);
> +	if (ret) {
> +		dev_err(dev, "manual MDIO mode was lost during sleep\n");
> +		return ret;
> +	}
> +
> +	priv->suspended = false;
> +	return 0;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(cs75xx_mdio_pm_ops, cs75xx_mdio_suspend,
> +				cs75xx_mdio_resume);

[Severity: Medium]
Can this gate leave a PHY in PHY_ERROR after system resume?

cs75xx_mdio_suspend() and cs75xx_mdio_resume() run in the regular
.suspend/.resume phase. The suspend side does not power down or unclock
anything, since the APB clock stays enabled through
devm_clk_get_enabled().

Only the mii_bus and PHY child devices are guaranteed to suspend before
this controller and resume after it. The Ethernet MAC is a separate
device, and fw_devlink does not create a link from phy-handle. A MAC
that is earlier in dpm_list therefore suspends after this controller and
resumes before it.

On the way down, if the PHY has mac_managed_pm set,
mdio_bus_phy_suspend() returns early without stopping the state machine:

	if (phydev->mac_managed_pm)
		return 0;

The phylib polling work, or the MAC calling phylink_stop(), phy_stop()
or phy_suspend(), would then get -EHOSTDOWN from cs75xx_mdio_xfer().

On the way up, the MAC's phy_start() or phylink_start() can run while
priv->suspended is still true. _phy_state_machine() ignores only -ENODEV:

	if (err == -ENODEV)
		return state_work;

	if (err < 0)
		phy_error_precise(phydev, func, err);

The PHY would move to PHY_ERROR, and phy_start() refuses to restart from
that state. The link would stay down until the interface is cycled.

There is no CS7542 MAC driver in the tree yet. Whether this happens
depends on the MAC driver and DT layout that end up using this bus.

Would moving the gate to .suspend_late/.resume_early
(LATE_SYSTEM_SLEEP_PM_OPS), or to the noirq phase, keep it outside every
regular .suspend/.resume callback, including the MAC's?

[ ... ]

[Severity: Low]
Should these two Link: trailers be in the commit message?

The second one points at a Sashiko review report for an earlier
revision of this driver, which has not been merged yet. In the v6
review, Andrew asked for the Reported-by: Sashiko tag and the
sashiko-outbox Link: tag to be dropped. His reasoning was that this is
new code, so the issues the bot found have not affected any users. v7
removed both tags, but v9 adds the Link: back.

The first one points at the v8 review thread. Links to earlier
postings normally go in the per-version changelog below the ---
separator, as Documentation/process/maintainer-netdev.rst describes.
The useful context from those threads is already in the commit message
body, for example why automatic polling mode is rejected on Almond+.

Documentation/process/5.Posting.rst also says a Link: tag should only
be added when it leads to information that is not in the commit
itself.

Could both links move below the --- separator, into the changelog for
the next version?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-b4-cs7542-mdio-v9-0-a51569316896%40gmail.com
