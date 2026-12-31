Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741350;
	b=jBdBGaXzNvkVv6hjJ4UTyVOGxPamw0OSl+m6hyYPFRVF+hStCkjrlOtoIKNzt6h6YiZo
	 VXZe81vQuVdrlfni4zh7GoqvQvDcwbiMjiwXJYdwSrNAdiAd7SLcW+S8qL7CVgFdXD35r
	 kXHf7DvgtCmlhGCpixjJEEtI7hbX0DxgUCXpYXZOlIW2NzcGpWxe7tHusBtf8hSs8GPZS
	 0nVH5RlIuy9/Sq4u5uLk4kNgdqMMI7JnNIzMu+2JgcErt+yG2NfWErrGVY1/WuWLGaAzv
	 loWE89fKXqqhRPRJ/sEG1o1hL0P2IyBG5BWwXokdNtA5vlkn0qoQXeZbosSwGdP61+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741350;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=FfRRxh2KpvD9BGSGpKFwiiSLbWL5gbiM1TpS5ZwWdhA=;
	b=gxhXSnCQdeHygiDg/RmZf4ZRPeg6kIE06RTWY908afU8JjvbhomqxFpVlXr7NRE5wtPt
	 m99xLHSqzRkiW2gdy4gHPQHxhPY948XmQVs+uMbSP6bLroAQpSBlkiFzHmeR3frbR6Uvr
	 sq7cqeSyj3Xi18s//ueQYvxDpELBS0WFf9T/Kl/rskeQurvRBulZ8EOM/DRoLbGp5u7W+
	 kWodQd/Qb1ebq2C4eeix0cha16ej+p+cCkl6ns7KcJFwjUQIqzddwop99O6n/vaGad5zs
	 tk/9UU+PJtFTSg1REEq9E7g9DBwt5DD4DWusrIXLiWOX0ZnJo3OxOBp7gK1v7EvO1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=f1YPmLy5;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9B0606A31F;
	Thu, 31 Dec 2026 18:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=f1YPmLy5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=FfRRxh2KpvD9BGSGpKFwiiSLbWL5gbiM1TpS5ZwWdhA=; b=f1YPmLy5p1e9vy8klQBnkO25cd
	DM+NbQQr4y9fTQP9s3zYfa1NeM/n40gPQDy8+XyoI3oH4k4Fwfwf2n12VUv4g4QpTdhSVT8CleO/7
	3yWCtbO+mgYS6XnBLjb+nShpGmcViazKIOGUVt5AC73dhKgG30xJjxd8Wl68wwa/J9YQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjKmb-007kto-9M; Thu, 31 Dec 2026 19:21:49 +0100
Date: Thu, 31 Dec 2026 19:21:49 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: phy: realtek: Reset after clock enable
Message-ID: <41e02dba-9777-47a1-ac8d-30914daeefbb@lunn.ch>
References: <179874026250.2065838.6055071206807447815@benettiengineering.com>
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
In-Reply-To: <179874026250.2065838.6055071206807447815@benettiengineering.com>

> +	/* The PHY needs a reset once its input clock is running */
> +	if (priv->clk) {
> +		phy_device_reset(phydev, 1);
> +		phy_device_reset(phydev, 0);
> +	}
> +

It would be normal to have a sleep of some length after asserting the
reset. And another sleep after clearing the reset. You need to ensure
the PHY is actually ready to accept MDIO bus transactions, since MDIO
has no way of determining if the PHY accepted a transaction or not.

    Andrew
