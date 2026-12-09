Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820011;
	b=G/ts5xa/Srg7hJD7+0VYIWH0ckCFsYFSltOXG4XSOOR3utHS7WTKmqcxlV0ZfZ8Zteq7
	 dOryNR4U57MFR/L2KH8T8tSdeZZTCAasVnHg9TVkwn2D0PrePRZruOU4dW3noHmmgYPg6
	 xtBU2fHwvitZxOQXBC9lH00H76LILsleTVCiGzHlrcP/KNLq6HUWoqojxSFfl46/VLhYW
	 8bMTG5HVWD/sZdk5ruHQ2/3j9fETngAXLZxtvo6FSBXxyux4VBbQcBfQyCubLC98fIc8Q
	 /HuElV4IbiZ+ZUh2orzpgvWhRg5AWq8yuwldp1KmC540OYTphKQWqetw4JCj1fPG3Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820011;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LUBTC+NDxCXqUFY6P/U6o5uBUM+Fjy/5r0IEaxbH+Z4=;
	b=CXVM+a3Pfxt3LQsmrXZTCll54kKf0cML4IvUfRLfg4rddo4mVxK3U9IzlYspJkqlEJlM
	 zqnalVwYfu3+y8lCFvLfAcgyg/Al2c4y/Wr+KxV1r+JvTMSjAY3WKtKHNTgDUjbGiKTq5
	 fL4M8UpU4RG//kIpOfwI6haKKALRmSNSMxc6lUAPT+H6RCrbpHC+89oaopwaZBxAQbv3Z
	 5bDmwv0CEXQY11FD3332hUViyXoAA3etAfdhAUcCgFSXmuKqoJsBO5/L/9N2IHEW8yrBU
	 w+vvweaKsrjvzNpzBa/dpnsxRUJAa+ptTngcoDYCv8TpR5YL0Uh1xgtoCDAl7M7dgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIuK0GbV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127C2606A680;
	Wed,  9 Dec 2026 12:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIuK0GbV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF1A1F0092B;
	Wed,  9 Dec 2026 12:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820010;
	bh=LUBTC+NDxCXqUFY6P/U6o5uBUM+Fjy/5r0IEaxbH+Z4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mIuK0GbVMuOYx70YtSBMQ6rMV0eritfm7mlbOKGYlkThsKvYvlZtw0qDfxtuF9F2t
	 7nytPCFnpJa6uofJwfWuZZGNdgX8yd2ptTkZnAMDxOHlUiyCYSqAI84W+c5PpP/wee
	 w6hPRuI8rLjJetSA/cdDeU2IA83/N43vaYZ5bXFq86+1ae7GFP+xB6FApckkal9E3q
	 CeTrVUbEPW04GpMFV+knywFWIP8yXcC4A4ZsZk43i6a+nHHWeK81nH83wnfHWlHEyD
	 JIFmy+yeATbCrMGmUGNa5PgrYTAouD/Sxj3bDxsoBvcMrCqHFi8Wtgzdw/h2MpmtIj
	 59g3r+0HSCnQg==
Subject:
 Re: [PATCH net-next v6 2/3] net: mdio: Add Cortina CS7542 bus controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:40:09 +0000
Message-ID: <179682000948.3148.11943677612786813565@kernel.org>
In-Reply-To: <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
References: <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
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

- [Medium] When a transaction times out, cs75xx_mdio_wait() just returns
  -ETIMEDOUT.
- [Medium] cs75xx_mdio_probe() switches the controller from automatic PHY
  polling to software-initiated accesses.
- [Medium] Correct operation depends on two pieces of PER_MDIO_CFG state
  that are set up only once, at probe.
- [Low] Part of the commit message for "net: mdio: Add Cortina CS7542 bus
  controller" is a changelog against an earlier version that was never…
- [Low] In the read path, cs75xx_mdio_wait() acknowledges completion with
  writel(MDIO_CTRL_DONE, PER_MDIO_CTRL) at line 41, before…

--

net: mdio: Add Cortina CS7542 bus controller

This adds a platform driver for the Cortina CS7542 MDIO controller. It
does Clause 22 reads and writes through a polled register interface.
Probe switches the controller to manual mode, keeps the firmware MDC
prescaler, and uses managed clock, bus allocation and registration.

Link: https://lore.kernel.org/all/sashiko-outbox-251027@kernel.org/

> Report timeout errors directly without tracking a pending transaction.

[ ... ]

> Allow a 6 to 20 us timer window between register checks instead of
> requesting usleep_range(1, 1). The first check remains immediate
> and the transaction timeout remains 10 ms.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-251027@kernel.org/

[Severity: Low]
This isn't a bug, but these paragraphs read like a changelog against an
earlier revision that was never merged. The tree has no cs75xx driver
before this patch. So there is no earlier usleep_range(1, 1) or pending
transaction tracking for these sentences to compare against.

The behaviour itself is described correctly. readl_poll_timeout() with a
20 us delay ends up in usleep_range(6, 20), the first read is immediate,
and the timeout is 10000 us.

Could the notes on changes between versions go below the --- line, as
Documentation/process/submitting-patches.rst describes?

This patch adds a new driver rather than fixing a reported bug in existing
code. Are the Reported-by: and Link: tags appropriate here? checkpatch also
expects a Closes: tag after Reported-by:.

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

[ ... ]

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
What happens to a transaction that is still in flight when this returns
-ETIMEDOUT? Nothing aborts it or waits for the engine to go idle. The next
cs75xx_mdio_read() or cs75xx_mdio_write() then always does:

	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
	writel(..., priv->base + PER_MDIO_ADDR);
	writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);

CS75XX_MDIO_TIMEOUT_US is a fixed 10 ms. It doesn't depend on the APB
clock rate or the firmware prescaler in PER_MDIO_CFG[31:16].

A Clause 22 frame takes about 64 MDC cycles. A large prescaler that puts
MDC in the low kHz range can make a frame run past the timeout, and so can
a stalled engine.

Suppose the old frame completes after the next request has cleared DONE.
Could that completion satisfy the new poll? cs75xx_mdio_read() would then
return PER_MDIO_RDDATA from a different PHY address or register as valid.

For writes, could a write be reported as complete when its frame was never
sent? Or could the frame go out with ADDR/WRDATA rewritten mid-frame?

The commit message says this was a deliberate choice ("Report timeout
errors directly without tracking a pending transaction"). Nothing in the
driver shows whether the hardware latches ADDR/WRDATA at START or ignores
START while busy.

> +
> +static int cs75xx_mdio_read(struct mii_bus *bus, int phy, int reg)
> +{
> +	struct cs75xx_mdio *priv = bus->priv;
> +	int ret;
> +
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
> +	writel(MDIO_ADDR_READ | FIELD_PREP(MDIO_ADDR_REG, reg) |
> +	       FIELD_PREP(MDIO_ADDR_PHY, phy), priv->base + PER_MDIO_ADDR);
> +	writel(MDIO_CTRL_START, priv->base + PER_MDIO_CTRL);
> +	ret = cs75xx_mdio_wait(priv);
> +	if (ret)
> +		return ret;
> +	return readl(priv->base + PER_MDIO_RDDATA) & 0xffff;

[Severity: Low]
Here DONE is acknowledged before PER_MDIO_RDDATA is read:

cs75xx_mdio_read()
  cs75xx_mdio_wait()
    writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);
  readl(priv->base + PER_MDIO_RDDATA)

Is RDDATA guaranteed to stay valid after DONE is acknowledged? If the
CS7542 clears or re-arms the read data latch on the acknowledge, every read
would succeed but return 0 or stale data.

Would it be safer to read RDDATA first and then acknowledge DONE? That
order works whichever way the hardware behaves.

> +}

[ ... ]

> +static int cs75xx_mdio_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	/*
> +	 * Select software-initiated accesses instead of automatic PHY polling.
> +	 * Read-modify-write preserves the firmware MDC prescaler in bits 31:16.
> +	 */
> +	cfg = readl(priv->base + PER_MDIO_CFG);
> +	cfg |= MDIO_CFG_MANUAL;
> +	writel(cfg, priv->base + PER_MDIO_CFG);
> +	writel(MDIO_CTRL_DONE, priv->base + PER_MDIO_CTRL);

[Severity: Medium]
Firmware may hand over the block with automatic PHY polling enabled. Can
an auto-poll frame still be on the wire at this point?

Nothing waits for the engine to go idle after the mode switch. Right after
it, devm_of_mdiobus_register() issues the first PHY ID reads.

cs75xx_mdio_read() clears DONE again before START, which narrows the
window. With a slow firmware prescaler, could the late completion of an
auto-poll frame still satisfy the first poll?

The scan would then read RDDATA that doesn't belong to the requested PHY or
register, and the PHY could be missed or misidentified.

> +
> +	bus->name = "cs75xx-mdio";

[ ... ]

> +	return devm_of_mdiobus_register(dev, bus, dev->of_node);
> +}

[ ... ]

> +static struct platform_driver cs75xx_mdio_driver = {
> +	.probe = cs75xx_mdio_probe,
> +	.driver = {
> +		.name = "cs75xx-mdio",
> +		.of_match_table = cs75xx_mdio_of_match,
> +	},
> +};

[Severity: Medium]
What happens to PER_MDIO_CFG across system suspend? MDIO_CFG_MANUAL is set
only in cs75xx_mdio_probe(). The prescaler in bits 31:16 is preserved there
but never saved.

There are no .pm callbacks. If the SoC powers down the MDIO block, CFG
comes back at its reset value. cs75xx_mdio_read() and cs75xx_mdio_write()
would then run with MANUAL possibly cleared and the prescaler at its reset
value.

Could PHY accesses after resume time out, return invalid data, or clock MDC
outside the IEEE 802.3 limit?

The firmware prescaler isn't stored anywhere, so it couldn't be restored
even if PM ops were added later.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-b4-cs7542-mdio-v6-0-228e312ff14b%40gmail.com
