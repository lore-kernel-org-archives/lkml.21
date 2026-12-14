Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256520;
	b=s8gV7K1cSBvdarHWmdhQWADhAGWYJvmonn3EBRegiFkY8Xt5FctseUYdGmvOx7cK+pt/
	 htnMcPwWwP6B611FWb/PfwpG/NPb/6S+oDEWPKwBFw6gaCtFK7upFrtD8NhF6DLbsgs/x
	 KmCTFflhU6wgXuyarrenpxV9QyKzYFNqiEc/BP5u675djxzPUXv3iEae8IRxtZGYD7eXk
	 i+WdCqcFPJJ/bkPKf/oY8tbM9dS7vtSFfLls1BACw2QU9qmQxbRs8NZJjhwOrFrpiocCW
	 7eguBvglssVED+bIbLx5RpvSrEdom2/QB2NAINlckmCKlhShbpIZVXUQ5aEQEFuzzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256520;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=O6aEsZ3UzGRczk7WeO6TMAMBkLAihOQBb69piC+12XU=;
	b=GH6jhN21SOcrQZ+jHu+zBnDSI3fAUY6knONc/NkmyCbf8gTmxJYFg+lOQDnDjDM1maQY
	 iSG/4I0KbmBYHd06ntqc1cks2QrTxfU6IS2W+Fl53kp+3lJzJR+b4elAt2MVshxolv102
	 sd213VpyTog009FeAhBwm446Saj5OsoeHa1HQdk7eHRhZZjBqTM4cX09/zCYggyDHsjXt
	 o9KEFzqGdF8kDqOWQ8nK3crxDLlu0a3dA5+OvIyJXbxYrWUvD86PSIO6QiDtEmjRuwjNt
	 7UiKwU77n0T/BL3npyjTVrtm0rQXxYwV+L/c0D1dH5Fv6kXeMJ2+bpmdmSbT1k4Jk4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=t0okyHpD;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B1A606A331;
	Mon, 14 Dec 2026 13:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B1A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=t0okyHpD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=O6aEsZ3UzGRczk7WeO6TMAMBkLAihOQBb69piC+12XU=; b=t0okyHpDoEMIfRahdNWTjQ5Nos
	Fw2MAY/7TfTRGwZEHYuz7L0DPAtICdLoNNF8a84h3AtgQdQ4qHRb7Uf9u1pGjYOmGBUJqTbJ57cH5
	ypNw77Xeg2orjtMj1jjh599w5E9zANPRCcwejxEcd8wZXe6Qpvj6JFl3NiMas+ohfHxA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xd6Vj-0055Vr-Gy; Mon, 14 Dec 2026 14:54:39 +0100
Date: Mon, 14 Dec 2026 14:54:39 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: dormancygrace@gmail.com
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Daniel Golle <daniel@makrotopia.org>,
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
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the
 MT7620 embedded PHYs
Message-ID: <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com>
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
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com>

On Sun, Dec 13, 2026 at 11:44:50PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
> tuning values that depends on the SoC package, written partly to global
> registers behind PHY address 1 and partly to each PHY.

This did not apply cleanly to net-next. As a result, none of the CI
checks have been run.

       Andrew
> +static int mt7620_ephy_config_init(struct phy_device *phydev)
> +{
> +	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
> +	int addr = phydev->mdio.addr;
> +	int ret = 0;
> +
> +	if (addr >= ARRAY_SIZE(mt7620_ephy_local))
> +		return -EINVAL;
> +
> +	/* Leave shared tuning retryable after an MDIO error. */
> +	phy_package_lock(phydev);

Is this because of an LLM review? MDIO errors don't happen. If they
do, they are generally fatal. Don't make the code more complex trying
to recover when there is probably no recovery. Ignore the LLM.


> +	if (!shared->init_done) {
> +		ret = mt7620_ephy_init_shared(phydev);
> +		if (!ret)
> +			shared->init_done = true;
> +	}
> +	phy_package_unlock(phydev);
> +	if (ret)
> +		return ret;
> +
> +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> +	if (ret)
> +		return ret;
> +
> +	return phy_write_paged(phydev, 0xa000, 16, mt7620_ephy_local[addr]);
> +}
> +
> +static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
> +	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
> +	{ .family = "Ralink", .soc_id = "mt7620n" },
> +	{ }
> +};
> +
> +static int mt7620_ephy_probe(struct phy_device *phydev)
> +{
> +	const struct soc_device_attribute *soc;
> +	struct mt7620_ephy_shared *shared;
> +	int ret;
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

Generally, there is a call to phy_package_init_once() here, in order
to initialise share registers.


    Andrew

---
pw-bot: cr
