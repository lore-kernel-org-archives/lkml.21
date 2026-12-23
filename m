Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065209;
	b=w+ZOOPXGT9Vqq2cAEsoqVLI9GvqDHaQPqmEeC+xM1PmkUr2TssbuaO4wkDqIvsz7Mn/B
	 xYu20cOqAx/2sCC9NywGphFbadv/hNOMaHUD1TOJkVyrxFlZ20zGa7fEVlSLLtqv6jb0k
	 AA0q0YwXpO0hNdoydc+5fUQXI6czdbb0Uw0d/wH40AWn/BBvssIuE/6nCgJH3gzHnOqOR
	 l36Ve7uQPUlyP8DAQ3f0h3moANwkkGRGG68icTay5noeHFoKPMlphmjJgTVHPYOPLKLoa
	 bApd/W8XsOh+jCZudvuA2GpWK4U/Q9ClS+5aN+e8K/zIY0XAr+1bQAzDHqVCaGA+a3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065209;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ozjz9iNqskSzoLWxorpybD87Gn3xPskgnYbh0NBGDo8=;
	b=40HeScn8PkHdDBJmr5Ztz6d4FOzWORllRmWJ6b+pdKSZ/HE2rmLEDE2hHpyjCQ+L+W99
	 oxwQ/kfnGWyd7Qsd8vsaie+vm1++K2xuSjZ2dcMo5meyRKfOsOZR32UWfUPgcWpk9nY4j
	 rWcg7Q1mVG+PULBSFiRmeFqR3Dnl0YWubFoSSwCz1HrBGb6oEk9h+AMRNsvKDfJx6C0m+
	 /w7S6YoevKTDeyMfLcM07r4l57CJ0a5njr+T2NfU1ype5vnFmgNtwpmbC4N6ZPgTqi7Fe
	 Nxq5rJaKhGpcjAANoCcgD5ays7WQiN5UVrCHktc8je0OpupZHbrjdIpuFgN+l6w/Iqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yHyqyQPs;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7D7606A31A;
	Wed, 23 Dec 2026 22:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yHyqyQPs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ozjz9iNqskSzoLWxorpybD87Gn3xPskgnYbh0NBGDo8=; b=yHyqyQPs9OJB+5CABTsO1foBNf
	dpsDHZGVsKpQ7qPE0j4z1soiIM71ShibEwRPSvkukSiodQlLu8CrpLnruxxKQYZaN21ZhC/ctCUA6
	eLnPBbO2WpxwpHJfbHQBYJt3QngV9TLjFGi+UiHj8m/ZrtbCdJM9d1xrV1/ch8LJoMkE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgUtc-006q2Y-1W; Wed, 23 Dec 2026 23:33:20 +0100
Date: Wed, 23 Dec 2026 23:33:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
 <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>

On Wed, Dec 23, 2026 at 09:30:46PM +0800, Shawn Guo wrote:
> On Wed, Nov 04, 2026 at 05:59:13PM +0800, Hongmei Xu wrote:
> > AQR113C does not correctly report its supported speeds in the PMA
> > extended abilities registers. Without a get_features callback,
> > phy_probe() uses genphy_c45_pma_read_abilities() directly, which
> > produces an incorrect supported mask.
> > 
> > Add aqr113c_get_features() that calls aqr111_get_features() as a base
> > (which uses phy_gbit_features as base and forces 2.5G/5G that the PHY
> > misreports) and sets 10000baseT_Full explicitly since the PHY also
> > misreports 10G.
> > 
> > The AQR113 likely has the same issue since it is a closely related
> > variant, but this fix is limited to AQR113C as that is the only
> > hardware available for testing.
> > 
> > Fixes: 12cf1b89a668 ("net: phy: Add support for AQR113C EPHY")
> > 
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> 
> This patch is now in linux-next as commit 184ee52965c3 ("net: phy:
> aquantia: add get_features() for AQR113C"). While bringing up Ethernet
> on Qualcomm Nord RRD, which has two AQR113C PHYs, I found that the PMA
> abilities registers are fine. The missing speeds came from how the PHY
> was described in DT.
> 
> With a PHY node that has only "ethernet-phy-id31c3.1c12" and no
> "ethernet-phy-ieee802.3-c45", the PHY is created with is_c45 = false,
> and without a get_features callback phy_probe() calls
> genphy_read_abilities(), not genphy_c45_pma_read_abilities(). The
> Clause 22 BMSR/ESTATUS registers on this PHY only show 100M.

Many PHYs which can be discovered via C22 but are actually C45 call
genphy_c45_pma_read_abilities() in there .features call. This is more
robust than assuming the DT author added the
ethernet-phy-ieee802.3-c45.

	Andrew
