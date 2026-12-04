Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411352;
	b=wjyp/7x74P1e5W6pp+v0AelTCvDoAlZMugTct1WYZWerz06LdONteGbb7dAgY6m66HqB
	 z4pAVdTp4k4Kxkun9Ht2fGrFmqn57KbxBd2lUqbkj0BchEF8cjNYJxdy1CtISDSQ78qr+
	 gXe/zxdFaCQvxfPMrxJRQ122Bznf/sp8wIlIhy+t2r2OyBtQh45ffpeoP0m2cIqCaKyoD
	 T6SYJKUO4yErmiXV6ibBY0LXb41Qxn+Q6IjltOOmFzF/1U3zlpqHa2vmazK91xCB4vywS
	 XvNdk8t1RQSkr62jdCb7Myx+PzTPy3/WRqeAsi5aLR5UYBZ7ioo3XRZDNukUbKD62Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411352;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=XlrxpbWUY3E1OubnnPJHDQmMGze2zdY3u5lgmtshO3I=;
	b=JI0RUCibPr4zLcJZOzxcSC66nql5o7JziOZIzabtw06MEBSSjYOzvVGf853BCL9LFh2W
	 VxyALx+TvYeR3utxDyHyqPaBAWrs429n/3tTZRdPnDO/psB+tZkRCmiWVS9cJglviUO2k
	 hYAi6Jg1MgcbGBQt2OLpv3v8TgepyeJCi432t0PlygHUQBHf9K2F8gNR2p9UGaTvF4dVR
	 SefohVU5SQ699hFXyiM/ugPa9IJYLuhiRxy43tfcSP08vVJHYwbYUOufP5uRnej3y11ep
	 eh/jlqNtl+g/3FFngP4mE4CchMu0jLfgni+UrSvfARjTK5r1jpc0vNf0J88C0GwEaLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iXZbkewU;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76872606A322;
	Fri,  4 Dec 2026 19:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76872606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iXZbkewU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=XlrxpbWUY3E1OubnnPJHDQmMGze2zdY3u5lgmtshO3I=; b=iXZbkewUfoJeYbT6g1nYpXDUs8
	s1SwaaX46LX4lfF6z5QGnMH/YmgPmgI0x0mWr0NdfLz1tShnmBd95w9n6SmGP9rhs5i9ALw5t0hqA
	oE7na8HlSoNudjr0suRusNKzvUYhcJYWqkjcMih3ymn3dbon5skAHRmEyxI4CFDmrQv4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZYeL-003IGG-AQ; Fri, 04 Dec 2026 20:08:53 +0100
Date: Fri, 4 Dec 2026 20:08:53 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: javen <javen_xu@realsil.com.cn>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	nb@tipi-net.de, maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	daniel@makrotopia.org, vladimir.oltean@nxp.com
Subject: Re: [PATCH net-next v6 3/4] net: phy: realtek: add PTP clock support
 for RTL8127a
Message-ID: <86ad2d6d-9c39-41a8-8e44-12093d2b5301@lunn.ch>
References: <20261204021116.66-1-javen_xu@realsil.com.cn>
 <20261204021116.66-4-javen_xu@realsil.com.cn>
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
In-Reply-To: <20261204021116.66-4-javen_xu@realsil.com.cn>

> Changes in v6:
>  - Drop a stale sentence from the commit message and the unused time_set
>  - Use phy_read_mmd_poll_timeout()

So you still have PHY code in the MAC driver?

I had a quick look at the code. I don't see it access any MAC
registers, it is all PHY. So why is this in the MAC driver?

Please don't ignore what i said. New code should not violate the
layering. If there is a legitimate reason for this code to be in the
MAC driver, please explain, in detail, what it is. Otherwise move it
into the PHY driver.

    Andrew

---
pw-bot: cr
