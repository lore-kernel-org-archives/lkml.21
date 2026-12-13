Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173951;
	b=qPPiy6Ln1tWhzdW0s0HCaknk9flrBYmKhFCJPntWNJ8QIXJOVFW6pYL2j/OmrL6qeal3
	 zix0vKdhcCn605hEKaLUpOnf9WBrrO9C1b3gnRVS3+otRkGZHfHMs66+fZJQSB7CirNrX
	 wbWaqQl+HppHzxkuYq1xLee8a9Mi07gv58ex9ZFIIFjXiYVQ+6p8kARmkYm6krgnrHrlW
	 SUyFWAERF9iDdBrg9KClr5tFJeCPVvZNL6DnUY4pEYJMbE+A6eGG6CJfnLdhzE3sfMxHq
	 NI723s1ZpyYQpNsj1gJt3F9s6NaeFOo1N6t0ipQuVuKfRJY4LlgxAPjkqz7+UD0zJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173951;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cqB769WhR5jfjqFzKq1d6vSifyrx+3gpgTuaQvgliMQ=;
	b=wz1J4HrO5+P075d30QCzWOOY+VPzI3wsPR/GV/tlm5tP8fNaeujqzQMp2bL8WFVbTiNy
	 kpQAsLGDQaz6TKSBItM0QPKHYiZYtUUJxFvq5T6FX5XTg9uaZZs/sawWTtCyTfbu4Lqml
	 nUeCtCjfLHR9mNU2g8G4HWyaIDSTIuQ3NiaXH9/yhdXGxbEroTsiUwtStKIZS1HLFV3Rp
	 mosmVYyC/WlbDN2ePWLRJldIq2H1YD6uGL2cqXd3AXbMruvW/eu5goRb8SL4vtUQW5vG5
	 onwEeG9noBC76AaxuErNBFvK4PtVj3Z6aHn+TaVYv8Jeea0hIEvxlZikq2XRnmCWl8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyjQ3d7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E104F606A31D;
	Sun, 13 Dec 2026 14:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyjQ3d7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92EEA1F00936;
	Sun, 13 Dec 2026 14:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173950;
	bh=cqB769WhR5jfjqFzKq1d6vSifyrx+3gpgTuaQvgliMQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SyjQ3d7frB3oEBlZUxbeNsdv8VK690QoFg18iJguhFIPv0p3gfNirdaEX2mbGYj0Z
	 /WQ/np+Us6EWD4Lep/Bht9KI3MLUnKeEPtU15KQozXTYiDGr0ot+dMP7ynZl7i44P9
	 YcVhX4lRc/sw0CEuBuANXvJLjSHwP99chW2NH7m7uvjgO2wjO7yII+AC3wd3sV0Sc8
	 B9qg4IpxiI+cHMkzuQk98ZZxb6cDSsZoDcm4EjpRwGChcuGrcV152wOWAZijPZ8n2x
	 nxziwyKGLx8X76FC5vpfijfcZZshpXtAztf9+WNBaK+v0v+1iKWAv3mySzdNDbsAaP
	 xpmlkg/Tm0hCg==
Subject:
 Re: [PATCH net-next v10 2/3] net: mdio: Add Cortina CS7542 bus controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, Markus.Elfring@web.de, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 14:59:09 +0000
Message-ID: <179717394912.3136.14724983774892054825@kernel.org>
In-Reply-To: <20261212-b4-cs7542-mdio-v10-2-acff498e6b00@gmail.com>
References: <20261212-b4-cs7542-mdio-v10-2-acff498e6b00@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The driver rejects MDIO transfers while marked suspended, and
  the error it returns puts the PHY into PHY_ERROR.
- [Low] cs75xx_mdio_xfer() does nothing to recover the engine after a
  timeout.
- [Low] The MDIO_CS75XX Kconfig help says the driver supports access
  "retaining the prescaler configured by platform firmware".
- [Low] MDIO_CS75XX depends only on OF_MDIO && HAS_IOMEM, but
  cs75xx_mdio_probe() cannot succeed without a clock framework.

--

net: mdio: Add Cortina CS7542 bus controller

This adds a Clause 22 MDIO bus driver for the Cortina CS7542 controller.
The bus is clocked from APB, and the MDC divider comes from
clock-frequency or from firmware. Firmware must leave the controller in
manual mode, and each transaction uses one bounded poll. System sleep is
serialized with the MDIO bus lock, and transfers are rejected while the
device is suspended.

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

[Severity: Low]
Should this also depend on a clock framework, such as HAVE_CLK or
COMMON_CLK?

With CONFIG_HAVE_CLK=n, the stubs in include/linux/clk.h make
devm_clk_get_enabled() return NULL. NULL passes the IS_ERR() check in
cs75xx_mdio_probe(), and clk_get_rate() always returns 0:

	priv->apb_rate = clk_get_rate(clk);
	if (!priv->apb_rate ||
	    cs75xx_mdio_frame_us(priv, U16_MAX + 1U) > UINT_MAX / 2)
		return dev_err_probe(dev, -EINVAL, "invalid APB clock rate\n");

So the driver can be built in that configuration, but every probe fails
with -EINVAL and a misleading "invalid APB clock rate" message.

> +	help
> +	  Support Clause 22 PHY register access through the CS7542 MDIO
> +	  controller, retaining the prescaler configured by platform firmware.

[Severity: Low]
Is this help text accurate? cs75xx_mdio_probe() keeps the firmware
prescaler in only one of three cases:

	if (device_property_present(dev, "clock-frequency")) {
		...
		divider = DIV64_U64_ROUND_UP(priv->apb_rate, 2ULL * freq);
	} else if (!divider) {
		divider = DIV64_U64_ROUND_UP(priv->apb_rate,
					     2 * CS75XX_MDIO_DEFAULT_HZ);
	}

If "clock-frequency" is present, the firmware divider is replaced. If
firmware left the divider at 0, a divider for the 2.5 MHz default is
computed instead. In both cases cs75xx_mdio_configure() writes the new
value to PER_MDIO_CFG at probe and again on every resume.

The commit message mentions the clock-frequency override, but it does not
mention the 2.5 MHz fallback for a zero divider.

> +	  Transactions use bounded polling.

[ ... ]

> diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75xx.c
> new file mode 100644
> index 0000000000000..61b88c7c6726d
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-cs75xx.c

[ ... ]

> +static int cs75xx_mdio_xfer(struct mii_bus *bus, u32 addr, u16 data)
> +{
> +	struct cs75xx_mdio *priv = bus->priv;
> +	int ret;
> +
> +	if (priv->suspended)
> +		return -EHOSTDOWN;

[Severity: Medium]
Can this push a polled PHY on this bus into PHY_ERROR across system sleep?

cs75xx_mdio_suspend() only sets priv->suspended = true. The hardware stays
clocked and usable. From then until cs75xx_mdio_resume() runs, every
transfer returns -EHOSTDOWN.

A PHY state machine can still be running in that window. When the PHY
has mac_managed_pm set, mdio_bus_phy_suspend() returns before calling
phy_stop_machine():

	if (phydev->mac_managed_pm)
		return 0;

The same applies to phylink_suspend() with mac_wol=true. That path only
sets PHYLINK_DISABLE_MAC_WOL and turns the carrier off, without stopping
the PHY. stmmac with PMT WoL is one example.

The poll work runs on system_power_efficient_wq, which is not freezable.
It can run after this device's suspend callback. On resume it can also
run before dpm_resume() reaches this device. After a sleep longer than
the 1s poll interval, the timer has already expired and fires right away.

_phy_state_machine() tolerates only -ENODEV:

	if (err == -ENODEV)
		return state_work;

	if (err < 0)
		phy_error_precise(phydev, func, err);

phy_error_precise() calls WARN(1, ...) and sets phydev->state to
PHY_ERROR. phy_is_started() is then false, so the poll is not re-queued.
On the MAC-WoL path, phylink_resume() does not restart the PHY either.

Would this cause a WARN splat, or a panic with panic_on_warn? Would it
also leave the link down after resume until the interface is brought down
and up again?

No other driver in drivers/net/mdio/ gates access this way. Returning
-ENODEV instead would not fix it either, because on -ENODEV
_phy_state_machine() returns before re-queuing the poll.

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

[Severity: Low]
What state is the engine left in after a timeout here?

When cs75xx_mdio_wait() returns -ETIMEDOUT, the engine is not aborted or
reset, and DONE is not acknowledged. The next call clears DONE, rewrites
PER_MDIO_ADDR and PER_MDIO_WRDATA, and sets MDIO_CTRL_START. It does not
check first that the abandoned frame has finished.

cs75xx_mdio_wait() polls only MDIO_CTRL_DONE. If the stalled frame
completes after the new call's DONE-clear write, the poll sees DONE
straight away. Could the next read then return the old frame's
PER_MDIO_RDDATA as its own result?

The controller may sample ADDR and WRDATA live rather than latching them
at START. In that case, could rewriting them mid-frame also put a mixed
frame on the wire, for example a write to the wrong PHY register?

The commit message notes that the engine can stall. How the hardware
behaves when a timed-out frame completes late is not documented, so this
has not been verified.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-b4-cs7542-mdio-v10-0-acff498e6b00%40gmail.com
