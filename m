Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774260;
	b=Lhz3xjJ8CQG5Y5yH8KZ24XOS+AXWNVWwisQlfho9uVYBLyQpIMfxTIeQjPAOv/Vx9fYs
	 TxqX/K4BdjHb9ElxeUzlGrivLkRYiZdeCIGrjjeKtUVxrGSW1/oDGr7pZgBZ3a5VHhUYL
	 YKTnv0OVPT/2Gmp09NJfHMY+rM+lD/hcFg2NVc5cTyB9xIhG5aT2w3O9zt0LlVZp5Aefe
	 ojNMqEL+vyownV9Jcs0LuX0rBqYhiIKtDna8qIP7WmwwbOlYUKdzDMDR8fEIS6877WCVO
	 5fHa79RiuOJVsFy3zemjcjz6V7vVm3v9pqx54gL9ZKSUpS0DZn7Y2he66G9cTzmz4Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774260;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9X2ILfMobda+m6BYEe+5FhzakSDbXm5Q/ntKQBhrh1Y=;
	b=CUNPuIY6Y8Tj64Z/LELDWfs1iOhZTf6n6XBV72rASsYmt6Jf78WKNZDf83AGhzrrW2z5
	 IGRiX0AdKyM+mFhDOP7ll76xbn6yr8yxoOTLRgmVrWVP/ZJYChUCYvbYybKAqWSIKtDK7
	 dkeEYi/5M5c8ZEmy1nvf8UMq9uAaaomNvcxWCEufzmXdWF1dq6tsdNTl+7RKOx+ZrxHoH
	 coU3La6kP5UzD1H/zX6iyXS0edBS1hb/K/GLjdVV2XDqNwEyOf73atXH05Q5UEhqLLSiB
	 Ivjr3PFMiACwavx9mYlw/Gq1+XznwSf9dy/kXz1yAb1xh/7b3Vntqq3JmRk+adhDRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0C7606A31D;
	Tue,  8 Dec 2026 23:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xb3Si-000000004S1-2HTI;
	Tue, 08 Dec 2026 23:57:20 +0000
Date: Tue, 8 Dec 2026 23:57:16 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: dormancygrace@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	"Chester A. Unal" <chester.a.unal@arinc9.com>,
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?utf-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
	Landen Chao <Landen.Chao@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
Message-ID: <axiZXDT3muhpVkrU@makrotopia.org>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>

Hi,

see my comments inline below:

On Tue, Dec 08, 2026 at 08:33:26PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
> tuning values that depends on the SoC package, written partly to global
> registers behind PHY address 1 and partly to each PHY.
> 
> Add a PHY driver for them. PHY package state makes sure the global
> registers are written once; the sequence holds the MDIO bus lock across
> page selection, restores the page on errors, and is only marked done
> when every write succeeded so that a failed attempt can be retried. The
> per-port part uses the phylib paged accessors. The package is taken
> from the SoC information.
> 
> The tuning values come from the Ralink initialisation sequence used by
> OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
> 
> The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
> have not been verified.
> 
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  MAINTAINERS                   |   1 +
>  drivers/net/phy/Kconfig       |  10 +++
>  drivers/net/phy/Makefile      |   1 +
>  drivers/net/phy/mt7620-ephy.c | 175 ++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 187 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index b6331b007ae7..be89e141c5c8 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17057,6 +17057,7 @@ F:	drivers/net/phy/mediatek/mtk-ge-soc.c
>  F:	drivers/net/phy/mediatek/mtk-phy-lib.c
>  F:	drivers/net/phy/mediatek/mtk-ge.c
>  F:	drivers/net/phy/mediatek/mtk.h
> +F:	drivers/net/phy/mt7620-ephy.c

The driver should be in drivers/net/phy/mediatek/

> diff --git a/drivers/net/phy/mt7620-ephy.c b/drivers/net/phy/mt7620-ephy.c
> new file mode 100644
> index 000000000000..a07d1b47bfda
> --- /dev/null
> +++ b/drivers/net/phy/mt7620-ephy.c
> @@ -0,0 +1,175 @@
> [...]
> +struct mt7620_ephy_shared {
> +	bool bga;
> +	bool initialized;

Drop `initialized` and use `phy_package_init_once()` instead.

> +static int mt7620_ephy_config_init(struct phy_device *phydev)
> +{
> +	static const u16 local[] = { 0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313 };
> +	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
> +	int ret = 0;
> +
> +	/* Retry failed initialization; do not retune the other active PHYs
> +	 * when one port is reattached or resumes from power down.
> +	 */
> +	phy_package_lock(phydev);
> +	if (!shared->initialized) {
> +		ret = mt7620_ephy_init_shared(phydev);
> +		if (!ret)
> +			shared->initialized = true;
> +	}
> +	phy_package_unlock(phydev);

Should be done with phy_package_init_once(phydev). Did you actually see
the shared init failing, ie. are you sure the retry is actually needed?


> +	if (ret)
> +		return ret;
> +
> +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> +	if (ret)
> +		return ret;
> +
> +	return phy_write_paged(phydev, 0xa000, 16, local[phydev->mdio.addr]);
> +}
> +
> +static const bool mt7620_ephy_bga = true;
> +static const bool mt7620_ephy_qfn;

Remove those two.

> +
> +static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
> +	{ .family = "Ralink", .soc_id = "mt7620a", .data = &mt7620_ephy_bga },
> +	{ .family = "Ralink", .soc_id = "mt7620n", .data = &mt7620_ephy_qfn },

Keep it Simple:
	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
	{ .family = "Ralink", .soc_id = "mt7620n" },

> +{ }
> +};
> +
> +static int mt7620_ephy_probe(struct phy_device *phydev)
> +{
> +	const struct soc_device_attribute *soc;
> +	struct mt7620_ephy_shared *shared;
> +	int ret;
> +
> +	/* The integrated MDIO bus uses the hardware's base address zero. */
> +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> +		return -EINVAL;
> +
> +	soc = soc_device_match(mt7620_ephy_soc_match);
> +	if (!soc)
> +		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
> +				     "MT7620 SoC identification unavailable\n");
> +
> +	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
> +				    sizeof(*shared));
> +	if (ret)
> +		return ret;
> +
> +	shared = phy_package_get_priv(phydev);
> +	phy_package_lock(phydev);
> +	shared->bga = *(const bool *)soc->data;

