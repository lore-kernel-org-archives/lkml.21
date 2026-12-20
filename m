Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727961;
	b=ff5d0nGppqKdXHyVbf/fK96cyNnDjejZlzPgGRazkwUWwMgcrxYJBt+MVQ4LbGe9aFO3
	 DkCprRANbPpSZetN77pGZGOT0I8ylWCSO0lIVaMmTwWA0NP/FTgdeBwe1+2l8PkIDQUB+
	 3/63w/3j35dL2Oi1F6MWIQCQE20CP6lkNn4g9GbPAQyQQ06PpoJrw9IrGSQDKYrOXxu6t
	 P3VUp2HzBCIp52WK0ZnQr9hw2dQ9qDpbYj7/+CDkJW0WkOeNgossGxbFq7qFUoSTNXb6r
	 HP9KwjpyzwT6clKr5W8xJR0iRzQ/1o/Pino/KJTSMULFNLjTKCo4wsEcruPDkurFkBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727961;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u9RC8nli1rruLqjtapgXYkhIqEkzCiOE1JkCLu4vCiU=;
	b=dehHEATBWfOMvyTJWWg344Fmu1LsP+uay3Uh36vCy4KfLDQ7WLwn8+lqNwV3jUqP4IK+
	 bzKaxyGZNVgGmDjTkTRp68a6lRgdXdL2/UoUpFaxh4Xjg7c6gC4NNfMAtqlJlIjn2+jD1
	 Vlt6zeVRoTHmYZv2mTKoumSlU200b8ZoSzlsnFz5a9UkjYERBiR1u9gpbDhAK9MQTpPRy
	 XC//3nTP8FaxHlXFrPRgLRNNFJGm7sTqdSGie9x4nFceNNfG7/+Z9eJChqVTvmWPuctCO
	 R1s1iXcl6DH55eFbH1FR16xs2uwf+z96aKpPXn7Jp+DGOZF0jnCujuCzbxCOufrLodQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+JmExOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74796606A32F;
	Sun, 20 Dec 2026 00:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+JmExOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA521F000D9;
	Sun, 20 Dec 2026 00:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727961;
	bh=u9RC8nli1rruLqjtapgXYkhIqEkzCiOE1JkCLu4vCiU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M+JmExOfsNVQdrzEBsRCz5i6T3DIk90vfhIy2FY8TGqXnoYfeN93bYcAxqe7RUMNf
	 /vqewuiMbdn0rVb3G2wZvfSVRUu6B7OLy8rF3+pxMhqonE+t3MM1QwxB22Jl2pp8K4
	 eexaavQfnRLWpsX7HLaxoMDuW5s91jRUiBuMdHT9iB8kNChC2+0Qpx+qpOb/Lq1m9m
	 IsR+RRS7i+AKw4ayq1cTSz/E3NqSoplfwYm+Z5VpIFzKkbqNSHby8oQPejeyPLKQ9g
	 DbdwKM//38wIGpZlg8a3nR/katXjoocs8oel8Lyo8wCx/5eGCcxPkmi+dTZLJsrchr
	 BBiNjt9HzGOXw==
Subject:
 Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620 embedded PHYs
From: netdev-bot+sashiko@kernel.org
To: dormancygrace@gmail.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 joey@tinyisr.com, nbd@nbd.name, daniel@makrotopia.org, naseefkm@gmail.com
Date: Sun, 20 Dec 2026 00:52:39 +0000
Message-ID: <179772795961.3147.2503981041254255886@kernel.org>
In-Reply-To: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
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

- [Medium] The MT7620 code assumes the MDIO provider has set
  GPC1.PHY_BASE to 0.
- [Low] Patch-revision history and review/test provenance are in the
  permanent changelog above the `---` separator.

--

net: phy: mediatek: support the MT7620 embedded PHYs

This commit adds support for the five MT7620 embedded Fast Ethernet PHYs
to the existing MediaTek FE SoC PHY driver. Shared analog tuning is
written once per package through PHY address 1, with the BGA or QFN
values chosen from the Ralink SoC bus ID. Per-port tuning is applied in
config_init() and is selected by MDIO address.

Link: https://lore.kernel.org/r/af1e2928-07e2-4963-a326-8254076cd265@lunn.ch

> Sashiko flagged the probe race in v6. I reproduced it in a host
> test with two threads and stubbed MDIO operations. Pausing the
> first probe before it locked the bus let the second succeed before
> any shared writes. With this change, the second probe waited and
> got the same result even when I injected an MDIO error.

[Severity: Low]
This isn't a bug, but should this paragraph go below the --- line?

It refers to v6 and to a private host test setup. Neither will exist in
git history. Documentation/process/submitting-patches.rst asks for
revision and testing notes like this to go below the --- separator.

The paragraph before it already explains why the package lock is held
across phy_package_init_once() and the tuning.

> diff --git a/drivers/net/phy/mediatek/mtk-fe-soc.c b/drivers/net/phy/mediatek/mtk-fe-soc.c
> index 0b0d6c1fefbda..f36da18aebc34 100644
> --- a/drivers/net/phy/mediatek/mtk-fe-soc.c
> +++ b/drivers/net/phy/mediatek/mtk-fe-soc.c
> @@ -1,23 +1,150 @@

[ ... ]

> +static int mt7620_ephy_init_shared(struct phy_device *phydev, bool bga)
> +{
> +	int i, oldpage, ret, restore;
> +
> +	/* Global analog registers are accessed through PHY address 1. Keep
> +	 * the bus locked across page selection, tuning and page restoration.
> +	 */
> +	phy_lock_mdio_bus(phydev);
> +	oldpage = __phy_package_read(phydev, 1, MTK_EXT_PAGE_ACCESS);

[ ... ]

> +static int mt7620_ephy_config_init(struct phy_device *phydev)
> +{
> +	int addr = phydev->mdio.addr;
> +	int ret;
> +
> +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> +	if (ret)
> +		return ret;
> +
> +	return phy_write_paged(phydev, 0xa000, 16, mt7620_ephy_local[addr]);
> +}

[ ... ]

> +static int mt7620_ephy_probe(struct phy_device *phydev)
> +{
> +	const struct soc_device_attribute *soc;
> +	int *init_err;
> +	int ret;
> +
> +	/* The switch sets GPC1.PHY_BASE to zero, so MDIO addresses 0-4
> +	 * index the per-port tuning table directly.
> +	 */
> +	if (phydev->mdio.addr >= ARRAY_SIZE(mt7620_ephy_local))
> +		return -EINVAL;
> +
> +	soc = soc_device_match(mt7620_ephy_soc_match);
> +	if (!soc)
> +		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
> +				     "MT7620 SoC identification unavailable\n");
> +
> +	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
> +				    sizeof(*init_err));

[Severity: Medium]
What happens if the MDIO provider sets GPC1.PHY_BASE to a non-zero value
from 1 to 4?

The package base is fixed at 0 here. That means
__phy_package_write(phydev, 1, ...) in mt7620_ephy_init_shared() always
writes to absolute MDIO address 1, not to base + 1.
mt7620_ephy_config_init() also indexes mt7620_ephy_local[] by the absolute
phydev->mdio.addr.

With a non-zero base, EPHYs at addresses below 5 still pass the address
check and probe. Each one gets another port's per-port value. The global
BGA or QFN tuning goes to whatever device is at address 1, which could be
another EPHY or an external PHY on the same bus.

EPHYs at address 5 and above fail probe with -EINVAL and fall back to
genphy without tuning. None of these cases reports an error.

The commit message says:

    The switch sets GPC1.PHY_BASE to zero before resetting the PHYs,
    so MDIO addresses 0 through 4 select the per-port tuning values.

No in-tree MT7620 switch or MDIO driver does this today. The provider is
the unmerged DSA RFC mentioned below the --- line. The OpenWrt sequence
that supplies the tuning values also supports a non-zero base.

Could the base come from the hardware or the provider instead of being
hard-coded? For example, lan8814_probe() reads the package base from a
PHY register before it calls devm_phy_package_join().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mt7620-fe-phy-v7-1-0321d629b44c%40gmail.com
