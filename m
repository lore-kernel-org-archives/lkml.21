Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727402;
	b=hNlFFtvOP3X6NdaVCxBrJ2F5SpnSJELCZf1In5gQm66/xVT2CTXgaqbVP2kKqo6qrgta
	 QaeZV929P2jd7zAGBlFKGXXKI9VIsNFXkuKb0mGUMx2ZULEWbM/em/dM0b0aqr7rV71J+
	 BwP0Tb9zVlzPzhzpjPNan3LzFkvj5azVUiVEBFnOmKu2uXrVyDj5Jsizm+0NCIVeSd3gO
	 R2WDTPvTgVt0ESx8EVmLNF1ztxqTrU992582EyGwHkyIeDhnQ7fgkp9lhZpozfBSfH1JT
	 wEVnO+wKGhW9iMq92weIa5PISadXgZvhlTt7NOjXSShp51lXWdrpVUoVB4fwuSgJwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727402;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nyUkqHwGfMQ2jDcKg4V+Z02i+U7zV24pyaWNa9fnK10=;
	b=Kq6Zs+VRfQL2KnjtCCGh+63zrpKWYJbuAhMQjebBKmtW/ihVlN+19iateM2TE650t23Q
	 6cbDj/zaSmrQSn4V3hPyiovcKz0z4+e4nqeg41s9SYxiZmb5HjYZndRb8i/uRzcFZ+Vhp
	 kf4oB1UnZ7gr50cUy+kD4/ybAQTdu/UHpvJkXFSNUmq9HjaMB8X+ch0ea7qZWf/GNpL9j
	 edSkFeB8+eZLDhAkIStPikUF0HAkQyPZ0KFQg9d4Yqe/qdXFTwUpLB4T1vVzk3nykZ2bA
	 CMeWmLKamo4yv95gBoedP3F59p9ewDHEH0ebCwne6ms3XLjM/EE8Xdiqo2iuANWiAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeDBBQok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9447D606A33B;
	Sun, 20 Dec 2026 00:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeDBBQok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403A11F000DC;
	Sun, 20 Dec 2026 00:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727402;
	bh=nyUkqHwGfMQ2jDcKg4V+Z02i+U7zV24pyaWNa9fnK10=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UeDBBQokYB/aYsMPVFqQK7IgI16aUVCxCOwoRYxKl5qbVQ4UjEqj5T6Mlw3UIE4xO
	 fxOz9yJy6YgkttlHLGLwc3QkXH3Yoo+qFLQm0xTkcTtnzLHtlh40ee4xe6Zj7hjq0e
	 pudhM0Pwi84G3e/wxZcHb1E6kYK0pRlJYQJhMUcd9wi3EzhKYTH9fy6hGQ845DDMHN
	 PSXXA1f5RDLyei7FttNH2AXp8htMHyvd7OuURTtL8ucxSZfjwUc5Zt7nzv0yVJcynR
	 XOW0dBAKBPMSF4GG2bCfxULB/zLMwEweuJrIHOEP+OM8NshxMoEFPoY/YIhruhIsaZ
	 zQn3T7YzgRlGA==
Subject:
 Re: [PATCH net-next v31 2/4] net: phy: add genphy_c45_pma_test_mode() helper
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, Frank.Sae@motor-comm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
Date: Sun, 20 Dec 2026 00:43:20 +0000
Message-ID: <179772740084.3147.5636300643774962825@kernel.org>
In-Reply-To: <20261217084954.2475807-3-kyle.switch@motor-comm.com>
References: <20261217084954.2475807-3-kyle.switch@motor-comm.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The kernel-doc and commit message for genphy_c45_pma_test_mode()
  in drivers/net/phy/phy-c45.c do not clearly list every case that…
- [Low] In include/uapi/linux/mdio.h, the new register-address define
  `#define MDIO_PMA_10GBT_TESTMODE 132 /* Test mode control */` does not…

--

net: phy: add genphy_c45_pma_test_mode() helper

This commit adds an exported helper, genphy_c45_pma_test_mode(). It
programs the 10GBASE-T PMA test mode control register (1.132): bits 15:13
select the test mode, and bits 12:10 select the Test Mode 4 dual-tone
pair. It also adds the matching MDIO_PMA_10GBT_TESTMODE_* and
MDIO_PMA_10GBT_TESTFREQ_* defines to the uAPI mdio header.

> diff --git a/drivers/net/phy/phy-c45.c b/drivers/net/phy/phy-c45.c
> index 828af4c4e9d4c..0693ea343b8bf 100644
> --- a/drivers/net/phy/phy-c45.c
> +++ b/drivers/net/phy/phy-c45.c
> @@ -1444,6 +1444,60 @@ int genphy_c45_fast_retrain(struct phy_device *phydev, bool enable)
>  }
>  EXPORT_SYMBOL_GPL(genphy_c45_fast_retrain);
>  
> +/**
> + * genphy_c45_pma_test_mode - configure the 10GBASE-T PMA test mode
> + * @phydev: target phy_device struct
> + * @test_mode: test mode selector, optionally OR'ed with a transmitter
> + *             test frequency selector
> + *
> + * Program register 1.132. Bits 15:13 select Normal or one of Test Mode
> + * 1..7; bits 12:10 select the dual-tone pair transmitted in Test Mode 4.
> + *
> + * @test_mode must be one of the MDIO_PMA_10GBT_TESTMODE_* values. For
> + * modes other than Test Mode 4, bits 12:10 are left unchanged. Test
> + * Mode 4 requires a valid frequency selector to be OR'ed in, using one
> + * of MDIO_PMA_10GBT_TESTFREQ_DUAL_TONE_1..5; the reserved encodings
> + * 000, 011 and 111 are rejected.
> + *
> + * Return: 0 on success, -EINVAL for an invalid mode or frequency
> + * selector, or a negative error code on register access failure.
> + */
> +int genphy_c45_pma_test_mode(struct phy_device *phydev, u16 test_mode)
> +{
> +	u16 mode = test_mode & MDIO_PMA_10GBT_TESTMODE_MASK;
> +	u16 freq = test_mode & MDIO_PMA_10GBT_TESTFREQ_MASK;
> +	u16 mask = MDIO_PMA_10GBT_TESTMODE_MASK;
> +	u16 val;
> +
> +	/* Reject bits outside the two supported fields. */
> +	if (test_mode & ~(MDIO_PMA_10GBT_TESTMODE_MASK |
> +			  MDIO_PMA_10GBT_TESTFREQ_MASK))
> +		return -EINVAL;
> +
> +	if (mode == MDIO_PMA_10GBT_TESTMODE_4) {

[ ... ]

> +	} else if (freq) {
> +		return -EINVAL;
> +	}

[Severity: Low]
This isn't a bug, but could the kernel-doc and the commit message list
every case that returns -EINVAL?

Three pieces of text describe the frequency bits:

  - the @test_mode line says the selector is "optionally OR'ed"
  - the body says "For modes other than Test Mode 4, bits 12:10 are left
    unchanged"
  - the commit message says "Other modes leave bits 12:10 unchanged"

Taken together, they suggest that a TESTFREQ_* value passed with a mode
other than Test Mode 4 is accepted and ignored. The else if (freq) branch
above rejects it with -EINVAL instead.

The check for stray bits outside 0xFC00 (bits 9:0) also returns -EINVAL.
Neither the kernel-doc nor the commit message mentions it.

The Return section gives "an invalid mode" as a cause of -EINVAL. However,
every 3-bit value of bits 15:13 is a defined MDIO_PMA_10GBT_TESTMODE_*
value, so the mode field alone can't be invalid. The actual -EINVAL
causes appear to be:

  - bits set outside bits 15:10
  - a frequency selector combined with a mode other than Test Mode 4
  - a missing or reserved frequency selector with Test Mode 4

Only the last one is described. Could the kernel-doc state that frequency
bits are only allowed with Test Mode 4 and that bits 9:0 must be zero?

[ ... ]

> diff --git a/include/uapi/linux/mdio.h b/include/uapi/linux/mdio.h
> index 2806f60ed1054..eea7b2ed6217b 100644
> --- a/include/uapi/linux/mdio.h
> +++ b/include/uapi/linux/mdio.h
> @@ -63,6 +63,7 @@
>  /* Media-dependent registers. */
>  #define MDIO_PMA_10GBT_SWAPPOL	130	/* 10GBASE-T pair swap & polarity */
>  #define MDIO_PMA_10GBT_TXPWR	131	/* 10GBASE-T TX power control */
> +#define MDIO_PMA_10GBT_TESTMODE 132 /* Test mode control */

[Severity: Low]
This isn't a bug, but this line doesn't match the defines around it. It
uses single spaces, while MDIO_PMA_10GBT_SWAPPOL, MDIO_PMA_10GBT_TXPWR and
MDIO_PMA_10GBT_SNR use tabs. Its comment also doesn't start with
"10GBASE-T" as theirs do.

The comment "Test mode control" is also used for the
MDIO_PMA_10GBT_TESTMODE_MASK field define added later in this file. As a
result, the register address and the bit-field mask have the same
description.

Would a tab-aligned "10GBASE-T test mode control" fit the rest of the
block better?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217084954.2475807-1-kyle.switch%40motor-comm.com
