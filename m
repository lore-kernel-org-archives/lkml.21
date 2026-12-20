Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777573;
	b=IJpZuyM1gUxNwFVeu/4JJJDrIdr+Hfzc2wh53ZMs3tRbH57PvLEsMwdc8zkxNOgzKIbH
	 zY9oHG/l+KxOzv8DR1JSOOay+KcZEtFEuVDfqtM5Vy6jt6OdOVjdoRejKegEucMIDDxY/
	 yDRm9MSIh35l8fqW6+H++gh4AUxEbn+S7Nuvk1hrS7E8sJ8EKx1iJBTVSN/Kp14H8pr0l
	 1U/CTFGKP40XDRUhdDvz3AIvBhDrxFR5JaSD3k90qqxs6ad/KCWDO6aMgR756HE6RvIFx
	 XxaOoIbkhRMPbrX+FKEPfXhGn60CRrLFjpfX4pGVOl2i1RbjSXMaLgbglyaE9UWn0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777573;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=vA+skgM+M6lxjANks9yVgYFS0PEX1HSV+T7VkB3oIHM=;
	b=CEYo4L5oydqAC1UR2oIYVNJpdWDaIEhUHhJFfYSN47Cg37Tt086Py5y5BdtKXMrYfAHQ
	 owKQ4qQGIEcv3Zk33LyHMmnS32u4UeybzTxGcvmfMsA35L3iFEqmbpgsFuEMtOz+ubN3v
	 V7Pi4jH3Jl9f/a3SVkVkgKYmnUqQLu/TYRjEWyBcSY3hhtzy+gT4/0CmPIlPBFR67Z04W
	 UP6fMUQq2Cfx3A1mKCmjh//AQ8Pus4AsPmsq2DbZav456MlyXXYyCRhte+q+qDwe0XW59
	 dm+G5QH2avwelWSf5TGWvyetSgirzhqH7DnMgzQiKVVc3ToHkdieBD/MjSIQ3gY/6OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="QW/RAisX";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FC3606A31A;
	Sun, 20 Dec 2026 14:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QW/RAisX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=vA+skgM+M6lxjANks9yVgYFS0PEX1HSV+T7VkB3oIHM=; b=QW/RAisXJBQGU6CdSLwZzyLkfJ
	NsSxSfgf9hTon3+SQiMzOJ+1OSkc6Blm0dgBpENUIULVrJKKmWq5F0jlBwd19FI9rvwRbRBYpsQeC
	Mt0eJKvr+IhIU0FHI2GFeVfRlikUloS+lPNToG4AezvVrsCJjm4Vn/3cNzdaV9Hli3tU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfI4F-006FLO-VJ; Sun, 20 Dec 2026 15:39:19 +0100
Date: Sun, 20 Dec 2026 15:39:19 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v5 3/4] e1000: attach a CE4100 PHY through
 phylink
Message-ID: <51a92ef3-4535-4bbc-8237-aa73728e00b5@lunn.ch>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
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
In-Reply-To: <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>

> +static int e1000_mdio_register(struct e1000_adapter *adapter)
> +{
> +	struct device *dev = &adapter->pdev->dev;
> +	struct device_node *np;
> +	struct mii_bus *bus;
> +	int err;
> +
> +	np = of_get_available_child_by_name(dev->of_node, "mdio");
> +	if (!np)
> +		return 0;
> +
> +	/* Without phylink, e1000's own PHY code would drive the bus too */
> +	if (!adapter->phylink) {
> +		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
> +		err = -EINVAL;
> +		goto out;
> +	}

I don't think this can actually happen because of:

>  
>  	if (hw->mac_type == e1000_ce4100) {
>  		err = e1000_phylink_init(adapter);
>  		if (err)
>  			goto err_phylink;
> +
> +		err = e1000_mdio_register(adapter);
> +		if (err)
> +			goto err_phylink;
>  	}

You only register the mdio bus if phylink was successfully
initialised.

> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			struct phy_device *phydev = netdev->phydev;
> +
> +			/* phylib leaves the PHY's setup to us on resume; the
> +			 * lock keeps its IRQ handler and state machine out
> +			 */
> +			if (phydev) {
> +				mutex_lock(&phydev->lock);
> +				if (phy_init_hw(phydev))
> +					e_dev_warn("PHY setup failed on resume\n");
> +				mutex_unlock(&phydev->lock);
> +			}
>  			phylink_resume(adapter->phylink);
> +		}

This is probably wrong. There should not be a reason to bypass phylink
and go direct to the PHY.

    Andrew
