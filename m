Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914182;
	b=Iu7NA6ODq61g2PXYAclYLU7paHUx4B0o7qKjGueZNi+DDZo6awYJbzUVlxy//1jdUZJP
	 57xih8m5YLoho1l6K1WSbITxm08EdAVOzsjJfu+CdJBNsZ8KHHZuihT5ZR298EEa52n6u
	 LECa85EkSGuPFqghjldzW6XSRj6VCjaPpLbGTbfqn0wGpB9IgWoUmGnn1EtOV75FDk0/f
	 0eKLaR29LmPzLJQooIE90i76LH1j5OoA6tDohj4eVZKT/KlBaOZj6BYb4ekljg0JGAdQQ
	 37JeB/hpLflQow63FtLPKfXYec0YwWnWWeTne96BeUDSWSbn2u1FR3Vy55E8WUfWr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914182;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=o3K0uqcq1BCjy8RqVNcDNVSpjwGqpODta8DtMMRTF6M=;
	b=bu1LDTUE43ZxWeZl2VfYet2mLoEt3Uzbi5e06JkBsjoeL70Y5U3TvZlr9eTslGVWYpcU
	 7qsnXrXmxq99ZwA7B9HDJ2dErv7mNy/p0ttsPDFqQLWVSKUx0O6dWXTq4/GBAZYyCGtMg
	 73YSAI9Od75DZK1zDqpGCLhiERRW0zHHoatl/ZHwFUCpwIRqo0mtTn/d/jB9jX/rceOfm
	 BfefRUcN7qYbM2KQdkFpNy5/X3HvD+1mw1RFQe6jrpT0lx97xIb8PltHv8P8X+pKLj/HR
	 k3e2RmnyNPu8tlY8GXmL1IZ8NH+AMd/KKlFI2h4SjitWK4cxA75QIJ11phw20ImLEQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=BY+ZpxxS;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB5D606A32F;
	Thu, 10 Dec 2026 14:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB5D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=BY+ZpxxS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=o3K0uqcq1BCjy8RqVNcDNVSpjwGqpODta8DtMMRTF6M=; b=BY+ZpxxSf2ORuSKJTcI7Q1AscP
	677JUmX9/PvWX0EvBXQ3xi7CMfIpymm6KL7VP9uZGnJM0CxHt6Du7IWURZ9MSP3zQsCn0d5IjnPS0
	v/H6c8yAhWptcu8eRYuQO61tM3tL1mf4jyA9a85odNHTgDhU4RJFdq12/UfPY6gbueUs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbfSb-004PCW-1J; Thu, 10 Dec 2026 15:49:29 +0100
Date: Thu, 10 Dec 2026 15:49:29 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: qu hua <NicoleBarnes6102@outlook.com>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>,
	Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH net] net: phy: avoid synchronous request_module() from
 async probe context
Message-ID: <c5232c6e-8024-4b0f-8653-bcf1365a1ed0@lunn.ch>
References: <DM5PR20MB2134A252A54520D0D7EC7A77D2542@DM5PR20MB2134.namprd20.prod.outlook.com>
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
In-Reply-To: <DM5PR20MB2134A252A54520D0D7EC7A77D2542@DM5PR20MB2134.namprd20.prod.outlook.com>

On Thu, Dec 10, 2026 at 06:07:20AM +0000, qu hua wrote:
> From: luna lite <nicolebarnes6102@outlook.com>
> 
> When an MDIO bus is registered from an asynchronous driver probe worker
> (async_run_entry_fn()), current_is_async() is true.  For example, on
> SpacemiT K3 Pico-ITX, k1_pcie_driver sets PROBE_PREFER_ASYNCHRONOUS and
> probes r8169 inline via:

As you have seen from the other thread, the fix is not obvious. I
actually think it would be good to add a comment here explain why the
current code is correct, and that the MAC driver needs to probe
synchronously. That should avoid developers trying to fix the wrong
thing.

	Andrew
