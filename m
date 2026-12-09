Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846297;
	b=bBmZh67tAkCSDTAuOF1kVam+LLhDGKgl1OdnzPSRferba1TxouUItWv0A2Cbo3NY6d13
	 Tu8477k95QZLyZ86/MVH0fT8UTuOd8OH//u7M8k/4+rt5wf4F3QLb2MNvPyr9dfJ18HED
	 IroWBOU/KlXQUo3mExU6Rsgpa+ncd4xi6etgM1h4zbzMSaBltZdXn8LDi8o/oTTORSU1A
	 NsdLPVQFt6st/KC3bQEoWFe1QCQOyMkbWf2mIQhj9lefbitFWn6HEliaHDVqmcWTgUOvO
	 ff5ASFeiGlVY0lthf5WMDBf1+hPu3BNP57pPILedUCaaZCejkYzKnXa/r+06dSEO5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846297;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1N+Y2oYCpMz2uKRSScmk6EcM4E8L8dudCWXlk7VHq1c=;
	b=ttD43bwGme+plxIm1JGAsiP+gcqbMKF04BfNbNglZVowDvl+45Df9PeU+JFROoaA2iva
	 FgqN3OCmKuwIocfQsE4awegDdspAXdz6kEumPETjwCIkPADesfWHVrb5I7+bbuhEHe0he
	 u7VMJvBUFM8sgMZHUcn/7mEknizVH7vzV+J/xdkScFjYPsyqypumP7vUmQsNtuNhjOKV8
	 34roL1Wb70Bg2nmbMP66zNzUqiZCKrC+X/gEsebUUz+ElwQ3XwmwnZAgTVyj7Hw1iEQ2b
	 l+kDrJcNZSK1TlDwR+784z0P6eiKa4NFRJLcuncWS13/wEhdwJkiepOVkvA9ysUNXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVZgDJZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49472606A686;
	Wed,  9 Dec 2026 19:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVZgDJZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 079D51F00A1B;
	Wed,  9 Dec 2026 19:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846296;
	bh=1N+Y2oYCpMz2uKRSScmk6EcM4E8L8dudCWXlk7VHq1c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QVZgDJZEclqdshcPi+6LP2wvUaiCSdLC6rFO9by6kFlTpJCh4QIJr7Hb1TsKTaPij
	 FGG00Y/oPjGneq2uV2eEb0sLdjeOTWQXWCgezxCEO4kcElI0IuEvISpg+TArHl4kZR
	 dv8Lq2d3MuOYHUKrMvLYdG2n8I9E3HXXvVlY8qrg3NKkwzu9eM6N+KNW9n3ikPlFu3
	 ilDufejjbyNT6mFDnU4CIERy9iUlaSB/qUBAonpJ2bayJzBVVmfVbnmJgrk8w8Trxk
	 wh/mCpkvz5r/GeZA38lW4B1vieYXmGalFJxiENVjSku2G3Njg7sL/9zQ1pVqxVJwh2
	 xAllO1RHhQKTQ==
Subject: Re: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 19:58:15 +0000
Message-ID: <179684629556.3148.15839347303117433955@kernel.org>
In-Reply-To: <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
References: <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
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

- [Medium] Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
  forbids the generic mdio.yaml `clock-frequency` property (`clock-…
- [Low] Concern: the compatible `cortina,cs7542-mdio` has no in-tree
  consumer, and the commit message's claim that "the driver preserves…

--

dt-bindings: net: Add Cortina CS7542 MDIO controller

This adds a YAML binding for the Cortina CS7542 Clause 22 MDIO
controller, built on top of mdio.yaml. It requires a single reg region
and an APB input clock. It also disallows the inherited clock-frequency
and suppress-preamble properties.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> new file mode 100644
> index 0000000000000..9993c45857318
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> @@ -0,0 +1,55 @@

[ ... ]

> +description:
> +  Clause 22 MDIO controller with a programmable 16-bit MDC prescaler.
> +  The MDIO register interface does not provide a preamble suppression setting.
> +
> +allOf:
> +  - $ref: mdio.yaml#
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-mdio

[Severity: Low]
In this patch on its own, nothing in the tree matches cortina,cs7542-mdio.
The commit message says "the driver preserves firmware-assigned MDC", but
there is no code here to check that against.

Later patches in the series appear to cover this. The commit "net: mdio:
Add Cortina CS7542 bus controller" adds drivers/net/mdio/mdio-cs75xx.c.
Its cs75xx_mdio_of_match table contains:

	{ .compatible = "cortina,cs7542-mdio" },

cs75xx_mdio_probe() uses a single unnamed clock and one reg region. That
matches the clocks and reg maxItems: 1 constraints here. The commit
"MAINTAINERS: Add Cortina CS7542 MDIO controller entry" adds entries for
both the binding and the driver.

Will the driver patch be merged together with this binding?

> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: APB input clock
> +
> +  clock-frequency: false

[Severity: Medium]
Should this binding forbid clock-frequency?

The description above says the hardware has "a programmable 16-bit MDC
prescaler". The required APB clock feeds that prescaler, so MDC =
APB clock / prescaler can be programmed to the requested rate.

mdio.yaml defines clock-frequency as the "Desired MDIO bus clock frequency
in Hz". That describes the board and the devices on the bus, not a
particular driver. The commit message gives driver behaviour as the only
reason:

  "The driver preserves firmware-assigned MDC, so exclude the common
  clock-frequency property."

suppress-preamble: false is different. The description justifies it with
an actual hardware limitation.

The binding has unevaluatedProperties: false, so a board DT that states
its MDC requirement would fail dtbs_check. Under
Documentation/devicetree/bindings/, clock-frequency: false appears only
here and in an unrelated watchdog binding (qcom-wdt.yaml). No other net
or MDIO binding does this.

Later in the series, cs75xx_mdio_probe() in drivers/net/mdio/mdio-cs75xx.c
only does a read-modify-write to set MDIO_CFG_MANUAL:

	cfg = readl(priv->base + PER_MDIO_CFG);
	cfg |= MDIO_CFG_MANUAL;
	writel(cfg, priv->base + PER_MDIO_CFG);

MDC therefore depends entirely on what the bootloader left in bits 31:16.
The DT has no way to state or correct that rate. If a later driver wants
to honour clock-frequency, the binding would have to be relaxed after
DTs have already been written against it.

Could clock-frequency be inherited from mdio.yaml instead? The driver
could then keep the firmware divider only when the property is absent.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf%40gmail.com
