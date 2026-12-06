Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595633;
	b=VyJ+TtMDbgrKicErFhrdf+nQV2uyJA2L8mQsEZA1JDkjTFQjBeANvxcfvnxmJ9scjl72
	 wDTgCJ3xmm0VYX7Yo0MQK3nya/lGVmLCWLqkAA40SudvKk6CbuGcwSHMJfNrcPn9pm4g3
	 NPnsw0ZIJAxvpB7OlpwfrPLovUoO5XgEXhs69EvDf6GESOGmumLB3QeE5iz377o9IbmWo
	 SUWrkClrR3KTLcsZeTvpFX+dhXeDoytEPW9S2cOfxrtY3M3Ed2zoGMz+KCuYE67nhGcPd
	 8eNkcNFDKZA9uU+kZQaFiWvyeQnqxokGA0TbqAXZ3Vtu4dnVVV+bcuB5o0kgfjSSZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595633;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=RMubm+X+bOjAQhq5yhR/a+kfNpjb77dWx8E448A2S4g=;
	b=Z5Vh6fXGmQj6pjXO8T8Gp4GMiO/lTdvd5bmP4J9cwQ1roj2MIRekviqEkw4A8ZsRnt2k
	 rb5nkVlM9dPXdPz5f6dBDVNO0Ns0nWiJZZNFH81t4Dg35wiaQRPG0ZZOB3Zmt6aNbp3u/
	 2g0xcK8xOTPib0dL8NRc0wA1EYYlzRdZTtOmsWCxgtBIawq0uxmzXJCXBHjdob3hjI4eA
	 OxUjxbNNasqMzoPwqVMKN4/+FgbuzRmD9NwH9nY2ZRe49zKXWd4nbIGdVMuZJ95Lznl2R
	 sSiHDbFieSq5tyzMVzx9yoIgraS9YDqaevMohfhd5SKWLnYS217kRv/n6R8B39tm/nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=42uGnJX1;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D347B606A31F;
	Sun,  6 Dec 2026 22:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D347B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=42uGnJX1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=RMubm+X+bOjAQhq5yhR/a+kfNpjb77dWx8E448A2S4g=; b=42uGnJX1oY6LxUQl1CdmdwTE60
	s0hojr9ZI6MNymu/u4ra/Y5qRVh6b3Yw+OhXFiUZu0ayJuo3+j9czxSoRCpBtMqbDMXfChzRGOMtB
	yFPRR3T/Shht6ccE48WqRm6ZZzBb41kX0s8yn2uVrTONtM4MqIOKVSvcq8JK+ZLIaRXs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xaKak-003Zfd-Tj; Sun, 06 Dec 2026 23:20:22 +0100
Date: Sun, 6 Dec 2026 23:20:22 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: jmulesa@gmail.com
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: phy: realtek: add support for the
 RTL8251B 5Gbps PHY
Message-ID: <7e200414-8a6c-4830-8d76-e8cd8855b93d@lunn.ch>
References: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
 <20261206-rtl8251b-v2-2-754bb4264ad0@gmail.com>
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
In-Reply-To: <20261206-rtl8251b-v2-2-754bb4264ad0@gmail.com>

On Sun, Dec 06, 2026 at 03:14:53PM -0500, John-Michael Mulesa via B4 Relay wrote:
> From: John-Michael Mulesa <jmulesa@gmail.com>
> 
> The mass production RTL8251B reports the PHY ID 0x001cc86a, unlike the
> RTL8251BE engineering sample (0x001cc862) the driver already supports.
> 
> On the Sirivision SR-S5G3008, an RTL9303 switch with eight RTL8251B,
> the switch's MDIO buses run Clause 45 only and Clause 22 accesses fail.
> Without a matching driver the PHYs bind to the generic Clause 45 driver.
> As devices-in-package bit 0 is set, phylib then falls back to Clause 22
> autonegotiation, which fails and leaves the PHY in the error state.
> 
> Add a Clause 45 driver built from the helpers the RTL8224 driver already
> uses: standard MMD 7 advertisement and link status, with the 1000BASE-T
> registers and the resolved speed read through the vendor register
> mirror in MMD 31. Clear devices-in-package bit 0 in probe, because
> phy_restart_aneg() also falls back to Clause 22 when it is set, which
> breaks "ethtool -r" and EEE changes.
> 
> The driver doesn't configure the host SerDes. On this board it comes up
> in USXGMII mode, which doesn't change with the link speed.
> 
> Tested on the SR-S5G3008 with OpenWrt's 6.18 kernel. All eight PHYs bind
> to the driver. On the connected port the link comes up and passes ping
> traffic at 5, 2.5 and 1 Gbit/s, and "ethtool -r" and EEE changes work.
> 
> The code and this changelog were drafted with the help of an AI coding
> assistant (Claude, claude-opus-5-5).
> 
> Signed-off-by: John-Michael Mulesa <jmulesa@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
