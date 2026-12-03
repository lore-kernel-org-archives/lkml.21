Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265487;
	b=P0QPk4LsB7Fw7SOEVKaX1aftlVKOJ65nno7EsikwK8CMa8ajZfdBJYJJz5gRgDUmF87q
	 Glg8JIqQL5svARal/xz3mb2Xt+pd2Q2oDgf/x/8+zhM5NQboNJNF2DFXeO3ozfmuALZ2N
	 h82r3/FktUlwIXqq6Uun4i5s//kVyqf4IP7vwRaY7VvTQqGPSf+zPimhcw/p0QvNkyfRj
	 S6BAihbHLQeO2vRCDzEgMdaYOfUVDbWR2CJn58JHaZsa/bGZulcwf/UNK36Us+0q0XMa3
	 ct6uJzAr2WZ0zmmE6tgCsM50yIPg40J8CG8608QjVPcbwZ0L6El7U2zi0htzuCKgdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265487;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wv9fDZCuJIzN63lMzRYAf4yPs4/DvELkrq/Pf7UoQAU=;
	b=e2G+JVedRAspyUIeGf3T8w7ny6StJOMMRqBypXBh9CFuxf80ufg84MRbaJK3pSTcxO+6
	 1mLW11WygJvvqeP5ZAAuYC2M/JdCtoqCF80n616Ryct2Z6B9gd5HNcUpftFTDSnYyFiQ9
	 nFAL2CFHovUFH2UuYmCgCfcwpontsO61d2G+nJtdlUYWdLW4B8Tqi9+4geG2s/k/BID35
	 z1iViGsnr+0mNg6NrXFiMvRkTciMoWpkV8lbhdZN0pUROxVbKu3FDpes1OLJIoXyS8F2k
	 BDT98GDS/XUm93jLJv+ztrPQ2y01TmhdJYcl/zhspKMww0Rixta5eyExOtkGCaVpn7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4LcsDrxO;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC53B606A684;
	Thu,  3 Dec 2026 02:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC53B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4LcsDrxO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=wv9fDZCuJIzN63lMzRYAf4yPs4/DvELkrq/Pf7UoQAU=; b=4LcsDrxOd1VZeVx1Aa2GEqI7h/
	bG2VGh4WeM+v7R6g2g5WYC3nkwd3PD1+bZ1+0oeptUhPBhSdEQ5aKMc1PjJtdTNP/8TAwYicaR2HX
	G5dhhpgkovhnpvV5WRpg1UTWv9pfMiI6P1dDIjYwtW9iqGEp3uQG+i2cy4h49y0EApeo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYwha-002wCy-KF; Thu, 03 Dec 2026 03:37:42 +0100
Date: Thu, 3 Dec 2026 03:37:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Javen <javen_xu@realsil.com.cn>
Cc: "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>,
	"maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"daniel@makrotopia.org" <daniel@makrotopia.org>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>
Subject: Re: [PATCH net-next v5 2/4] r8169: hold MDIO bus lock while loading
 firmware
Message-ID: <95978163-95dc-4958-a0b3-0885674daea5@lunn.ch>
References: <20261201094454.1150-1-javen_xu@realsil.com.cn>
 <20261201094454.1150-3-javen_xu@realsil.com.cn>
 <7cbb093d-bfd7-4efb-899d-f888ee20feee@lunn.ch>
 <a3d73fd9133144f28e716ca6f034c5c0@realsil.com.cn>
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
In-Reply-To: <a3d73fd9133144f28e716ca6f034c5c0@realsil.com.cn>

> I agree. But most of Realtek nics are single chip, mac and phy are
> highly integrated. Some of the chips share the same PHY ID, but they
> have different mac version which should be applied different
> firmware. In this case, I think firmware here can not be moved into
> PHY driver for the bad design.

We have dealt with bad vendor design before, where ID 2 and 3 are not
sufficient, or not even filled in.

Look at the Marvell mv88e6xxx switch driver. Some generations of its
integrated PHYs have the OUI part, but the model is 0. The data sheet
even says this was intentional!?!?. So the MDIO driver, which knows
the switch ID, traps reads to ID2, and if it finds the ID value is not
reasonable, it replaces it with the ID of the switch. The Marvell PHY
driver then knows what sort of PHY it is dealing with.

Please don't use bad design as an excuse for layering violations.

If there are other design issues, just describe them, and we can
figure out a workaround.

But step by step you need to move all PHY code out of the MAC driver
and into the PHY driver. And i will not accept any new code which
touches PHY registers from the MAC driver.

	Andrew
