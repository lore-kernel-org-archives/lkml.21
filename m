Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068524;
	b=dWF+fDDlZw86yvGfUIZS6MqqeXrDtG4UdOTHeRC13IVJI5kdCcuqEIwMKZNfhFdQ3S0O
	 TsQ2ZhLdjARs4l6PoRcNppJzCscSAhLNWAGd+QoP5vvkgiyuN9il5SSEL5ya2KRaCXrRS
	 PvfrKPVrY877Eh+MsZ43fYXzFar+65+j2GffpAm6UCTkrmSZrv/GDNOUIEk89MWIewigs
	 8iIECwjKbk4qDFYdAEOC1zngzl1m2GuZrAaN3F19UKnDnZcNuQf0Svy3wRHUMQ5RSaOvQ
	 WNB4NkW5Y8EUJsJwFG12qqTEDzGSS/FEDaUIodI1lUPCs7Ox8DGHpEC4RZjpiqzYfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068524;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/UZmzZtU0750FAdaGbZXTqSiDxGi2T69gEFQuuk1cBo=;
	b=ImEvRmXq3SBNmrXrJ/vObHa0Of8etgxZZ1D4uL14v8wpwUX5ggt+siRR5VTeVjxsnQs7
	 MZLIYLhjJ7QfiEXWoxXZ8cBuxdFeVyDOVrp1XJ41H+sDn7IMzzYtSCDzekC7n8OqOTGlz
	 rPCe1PjsEhto+ZUmPWBuGiOpUQK/Hz2VLuzGeOXfB5SAXZl6pcQz1ApS8Vx3bXeV/fbTF
	 PfFTfb2hJzVqb47dx+/+qe9T2AMmY5ik6DUXzcqCwprC73ld1JUlGgrZKu1PM9d5hwQT0
	 ChzC9oqNiebOFEG20jU0t3gR60d/IyYq6EGdKSg1mf1NxVItwY3viRL2hkDDhBtbHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtnT+B8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8C1606A31A;
	Wed, 23 Dec 2026 23:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtnT+B8x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47781F000D9;
	Wed, 23 Dec 2026 23:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068524;
	bh=/UZmzZtU0750FAdaGbZXTqSiDxGi2T69gEFQuuk1cBo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WtnT+B8xiXxdzSh4hnu2THzksQ9+5AvipzFsCI8byKsXiNiAg020Dwr/WhBHRsYnl
	 Rc8PGEJKL+vQlteKobBx1PqMYuCk5WqH0SNRf28RjS0jS3V/u7dQDvUhENP/uNDAkE
	 CRMfduggMm4sQm630HTBWM4MR84popr/m6g5/Lk20ZZRM+tMlOU7B7j80Rovxqop8o
	 Kv+ncYhtL1userlF5VUqJP7R0xXA/aa+v8rl9C3Wy5ndnfuFzGNBkh2Vh8QTH0zc+c
	 8jEGmHA+Zb/oyP7w/KbxRq6DuDBVgyXaDFyRHeUuEulZR7t0FfIwNxbGRno2sYisSR
	 l/xEkeKSDTm0Q==
Date: Wed, 23 Dec 2026 15:28:43 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Javen <javen_xu@realsil.com.cn>
Cc: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
 <hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
 "davem@davemloft.net" <davem@davemloft.net>, "edumazet@google.com"
 <edumazet@google.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "nb@tipi-net.de" <nb@tipi-net.de>, "maxime.chevallier@bootlin.com"
 <maxime.chevallier@bootlin.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "daniel@makrotopia.org"
 <daniel@makrotopia.org>, "vladimir.oltean@nxp.com"
 <vladimir.oltean@nxp.com>
Subject: Re: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting
 a provider
Message-ID: <20261223152843.68c66669@kernel.org>
In-Reply-To: <15b6faa82d134906b2ff17dfbd668c26@realsil.com.cn>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
	<20261214064136.617-2-javen_xu@realsil.com.cn>
	<20261219131934.7a36dbf3@kernel.org>
	<b72f392c972347e8a60937794e27545c@realsil.com.cn>
	<20261222120511.59be4527@kernel.org>
	<15b6faa82d134906b2ff17dfbd668c26@realsil.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 02:53:27 +0000 Javen wrote:
> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index b39e945..f8ecb67 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c
> @@ -1973,6 +1973,8 @@ int phy_attach_direct(struct net_device *dev, struct phy_device *phydev,
>  	if (dev) {
>  		phydev->attached_dev = dev;
>  		dev->phydev = phydev;
> +		phydev->mac_no_hwtstamp = dev->netdev_ops &&
> +					  !dev->netdev_ops->ndo_hwtstamp_set;
>  
>  		if (phydev->sfp_bus_attached)
>  			dev->sfp_bus = phydev->sfp_bus;
> diff --git a/include/linux/phy.h b/include/linux/phy.h
> index 21afc20..6ca8a4d 100644
> --- a/include/linux/phy.h
> +++ b/include/linux/phy.h
> @@ -655,6 +655,7 @@ struct phy_oatc14_sqi_capability {
>   *             requiring a rerun of the interrupt handler after resume
>   * @default_timestamp: Flag indicating whether we are using the phy
>   *		       timestamp as the default one
> + * @mac_no_hwtstamp: The attached MAC has no hardware time stamping
>   * @interface: enum phy_interface_t value
>   * @possible_interfaces: bitmap if interface modes that the attached PHY
>   *			 will switch between depending on media speed.
> @@ -730,6 +731,7 @@ struct phy_device {
>  	unsigned irq_rerun:1;
>  
>  	unsigned default_timestamp:1;
> +	unsigned mac_no_hwtstamp:1;

I'm very far from being a PHY expert but why do we need this state?
Can't we evaluate the condition that attach uses every time we need
to know?

But in broad strokes - yes that's what I meant
