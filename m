Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831450;
	b=wyI0+z79nfEBJ59ylApgsLwprGaPtIkI/QWx9U6Ll4GX1viAImdII3ZmCYbzdIDBVaut
	 1fsgxcvlp30ZQY0GS5gMGj/zWTqjB6+z1UuHhzAZsirHQfYnlOWgj79mcdmgJAm/WOIJ9
	 xYIMjnbFE0ktsciIOTI9kzq502+YPqDKoa4PN5Me38cYeKNTqwnw7VYvjYKVws6ywQIog
	 7DPw990O2emUyXgxameYyx/+UbIm+PAryrmmrsTTmrIcg8hA9ZR5Dpm3qwh+Z1Y3eBBuZ
	 iIdI18F/raH3xqjl9OHWvzdLDGP97BrDFtp7VrpERQORjAKrAHcAiUicLcFFIPw0V8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831450;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jpjAOtHb2ehrqj2+vG4CjpYrudS1z//YsK97o5MrJ68=;
	b=Uuw636iOBjGB/cMuO9sKcjVXLdvpT1U/SuZ3e6ZRXvH1f8O5XyJwWQ8RVrGr+BY3Lqyk
	 OdURC1eFoSFpSnmZudSnNRGI1o6VmaXcP9UH/KEIGd1CBIo6I263jtBVD1ea47CWZaq6U
	 VOX47RObLJwHez9OFdyAt36puazHSUxC7hpaTjmQki3FK+jNauwGUyH6heS7b2h5Z2LAd
	 ZHhVMzy/bS9aUiQLTluTxF/4e5JtcXb2PoYXngkAx2IubqFbCMho1F0GHFi3IOaZOtCS1
	 R9RlJYIO+uQbyQD0EXcAh2UQfR+SrftcAjO2BzTwAaaHucFfOnxWU+FOeObMdTETKog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNwkUIxM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E428606A31D;
	Wed,  9 Dec 2026 15:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNwkUIxM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BBAE1F0092B;
	Wed,  9 Dec 2026 15:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831450;
	bh=jpjAOtHb2ehrqj2+vG4CjpYrudS1z//YsK97o5MrJ68=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DNwkUIxMkSJcPXXYiDM+eXMTW1paXpwSFbKJTWna4GnIDP6LnPh4EyRCeYJXZoP/E
	 WAIWxBHcOznxKuW8KPo2ZnyvgNM7kXdS/FQ758EvTl2P1xS38aYOlSs/8hPcNNoepy
	 0XC0qWiw//iy91Kt/OGzWAtx6SKQsbgRZki6D6vZ3HFlzj/pksb7qzp9+sVZv9nHjH
	 Xld3V/JvVknBb/+VRFcrFvy7BTsWArlcdflr5VAhOwWFWow2a1Sk4+C3hKCThJLAwN
	 wUncd93rBcbvtn6+a6LqISl9vkPaH781dUck9ZprwMkMR1VykuIrNoLqDkmZDYMM5L
	 V9+Aq1NjHJeVQ==
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
From: netdev-bot+sashiko@kernel.org
To: tomasz.figa@gmail.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, ansuelsmth@gmail.com,
 andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Wed, 09 Dec 2026 15:50:48 +0000
Message-ID: <179683144895.3148.8337214551887910303@kernel.org>
In-Reply-To: <20261206174843.34371-1-tomasz.figa@gmail.com>
References: <20261206174843.34371-1-tomasz.figa@gmail.com>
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

- [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
- [Low] The patch fixes a long-standing, user-visible bug, but the commit
  message has no Fixes: tag and no stable Cc.

--

net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition

This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
BIT() mask, because qca8k_set_mac_eee() uses the result directly as a
mask. It also moves the fixed offset of 2 out of the argument expression
to address a checkpatch warning.

> diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
> index 9563388930325..c33871f63cb28 100644
> --- a/drivers/net/dsa/qca/qca8k.h
> +++ b/drivers/net/dsa/qca/qca8k.h
> @@ -174,7 +174,7 @@
>  
>  /* EEE control registers */
>  #define QCA8K_REG_EEE_CTRL				0x100
> -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)			((_i + 1) * 2)
> +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)			BIT(2 + (_i) * 2)

[Severity: Low]
Should this patch have a Fixes: tag and go to net?

The old definition has not changed since the driver was first added:

Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx family")

qca8k_set_mac_eee() uses the macro value directly as a mask:

	u32 lpi_en = QCA8K_REG_EEE_CTRL_LPI_EN(port);
	...
	if (eee->eee_enabled)
		reg |= lpi_en;
	else
		reg &= ~lpi_en;

With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. None
of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
--set-eee has never set the real per-port LPI bits on any kernel that has
this driver.

Without a Fixes: tag, stable trees may not pick up the fix.

[Severity: Medium]
What happens with this macro for port 0 and port 6?

The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE_CTRL
and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes ports
with no internal PHY.

The vendor layout appears to define per-PHY-port LPI bits only for ports
1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) or
BIT(14) as LPI enables.

These ports can reach this path. qca8k_switch_ops sets:

	.support_eee		= dsa_supports_eee,
	.set_mac_eee		= qca8k_set_mac_eee,

dsa_supports_eee() returns true for every port. qca8k_phylink_mac_ops
does not implement mac_enable_tx_lpi, so the only thing
dsa_user_set_eee() checks before calling set_mac_eee is whether the port
has a phydev:

net/dsa/user.c:dsa_user_set_eee() {
	...
	if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
		/* Port's PHY and MAC both need to be EEE capable */
		if (!dev->phydev)
			return -ENODEV;
		...
		ret = ds->ops->set_mac_eee(ds, dp->index, e);
	...
}

Take a user port on port 6 (or port 0) that has an external SGMII/RGMII
PHY. It would end up in qca8k_set_mac_eee(ds, 6, e), which toggles
BIT(14) in the global EEE_CTRL register and returns success. The MAC LPI
state for that port most likely does not change.

The commit message says:

    so LPI enable bits are set and cleared properly per port.

Should ports outside 1..5 be rejected, for example with a qca8k-specific
support_eee callback or by returning -EOPNOTSUPP from
qca8k_set_mac_eee()? Or are BIT(2) and BIT(14) known to be the LPI enables
for MAC0 and MAC6?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206174843.34371-1-tomasz.figa%40gmail.com
