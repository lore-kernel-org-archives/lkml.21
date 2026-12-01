Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122990;
	b=2rM3D7hdmiXi0w9FYIwWvC4dBAHep8YFkwsrO22JNSX3zaIIlYXSlkMzsmfIk+WhwtOX
	 rMhUmRSCOf1auTi6OxL15mzB4GfUs03591HsEJhxQL7JCU5ZCd/f3U/dS/PPWZBicCb4L
	 l9M5rvkzsKMNRAlfLN9NnpVGuKNRBWg0huVE7QuZOyPzD0cR5kAETcjJVQcCDy5I0c1em
	 hIFgXahCpan60iME5VjWVfwqT5V4ivtVCMI9s3lBqV6urfTrxWk0Rdbw/3uHfepKf1Zmj
	 oLCbAYrTs6SZ7R1/qzs1UdsM0IpUBzSju51DscNHWNNeD4DQPbro99RHeyqZ1RBV1Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122990;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6nGmuMpZCEZjQGVyIa1Jy4kE8hiANe0cjnA4MaoQdt0=;
	b=oOewryH/9l3z8yKp4wGWAsu1Ax21VbQsQh3NZFFGpJgJLc78izxyGMvV17FSbtAwcDJx
	 Pk+DmFJn216Xsr8zAUVKqOrdlIPWk1dax60lythZQtcpj6Jnurg9M73f/XvSyFl1ZCs9q
	 3Z2aQlkqiK2fDLuAPelYcRsqpgPwhmkzPsPqUlM5Mu5AdcG9JXvUsUHO5eGe5+JLl5dWb
	 VMexbaMK2BUyhN94zEFXBUk5pqhR2NKSNUY25k3BhQCib5sz+B249rSiUETF69F1m0KBM
	 g50eFYnnOsVdXWID6WIND5T6Un3RhkD+4kzlAriFYAjaaHg5VvtVYmxKDZAO0hzW50Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFtHTWT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86504606A320;
	Tue,  1 Dec 2026 11:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFtHTWT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC3C1F00923;
	Tue,  1 Dec 2026 11:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122990;
	bh=6nGmuMpZCEZjQGVyIa1Jy4kE8hiANe0cjnA4MaoQdt0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZFtHTWT4vy0KqoD2oezeGSY8n8KmBI9RHf6oiq5St6wOqJOPjPFiIbLgBNSQhwVqV
	 41ySlxKo3KVKzV10oKAh275aLp0WApZ5aOUbHr+jUndOz/e48U3KgHrZkwevD7SIQ/
	 wGcqWDd7b4taChqwp9m6sJK94At38e+hPjDInHP0JBNB5Nxw2n1pbTc4liOCWTaGc6
	 Aw4NzN6Me/jblE4ufoYfx0uBWml/zVL36jppLc1KpVPyKgMmhzMEiqSMpIb9L0OvBb
	 irYrVKQWk8nECgm9rO6OR4TVZNeUYmaz7R8fd17qLY5fIGkUTKDMNV7tw1MsNax2Hr
	 eWqrPrWAQgNag==
Date: Tue, 1 Dec 2026 11:03:04 +0000
From: Simon Horman <horms@kernel.org>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
	linux@armlinux.org.uk, shaojijie@huawei.com, runyu.xiao@seu.edu.cn,
	mmyangfl@gmail.com, hvr@gnu.org, danny.kukawka@bisect.de,
	mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
	linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Subject: Re: [PATCH net v4 07/10] net: au1000: restore RX buffer addresses
 when restarting the MAC
Message-ID: <20261201110304.GU804035@horms.kernel.org>
References: <20261121004809.1690280-8-f.fainelli@gmail.com>
 <179557011055.3135.6140198422373932770@kernel.org>
 <b14f881d-78e2-420f-8395-6f10028fe597@gmail.com>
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
In-Reply-To: <b14f881d-78e2-420f-8395-6f10028fe597@gmail.com>

On Tue, Nov 24, 2026 at 07:45:54PM -0800, Florian Fainelli wrote:
> 
> 
> On 11/24/2026 5:28 PM, netdev-bot+sashiko@kernel.org wrote:

...

> > There's no runtime difference. MIPS_AU1X00_ENET depends on
> > MIPS_ALCHEMY, which only supports little-endian, so writel() and the
> > plain store write the same bits.
> > 
> > Would a plain store match the surrounding code better, like this:
> > 
> > 	aup->rx_dma_ring[i]->buff_stat =
> > 		lower_32_bits(aup->rx_db_inuse[i]->dma_addr) | RX_DMA_ENABLE;
> > 
> > The other option is to mark rx_dma_ring and tx_dma_ring as __iomem
> > and convert every access to readl()/writel().
> 
> These are good suggestions as non bug fixes but for now, this will do.

Reviewed-by: Simon Horman <horms@kernel.org>

