Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411764;
	b=x/Ww4WRkgn6GBJavQ+1RGA1JjIf8yKu/8utiC86Gywbz3miL0ecymQJ/hSV8gPECTCjt
	 5MhhQwHqz9V+y1t8/G/3ljvUuM2ZptYmQd9fQ+rlDR8syDp2oqL763lltuL80hzm5qmcM
	 ZGt9S/6YSNOqR+TDcYtPQNdLa7CeX59sf/rIEfOpKWtJROuhLtJF7AMOCHH4msxRGLnsp
	 /kwXInDh8qTal590CyFOtJ0RXgY2GWzFOKvAx48YMWekc/NwpRyDuj9Xu/ElL4I2RFQEl
	 +E6mR/8m6JjrWoPoDF8+tnRmZg16fonBCOaD/fjXnBeeXJCVc3EU579ZsiHwwjeMkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411764;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=plAQF6tqAEmCWYdzOgDN/twCuJDX7EM/9ew3kUVWKZU=;
	b=bifpGj/sb5DJWOWAdSSAcc1VUqSwL8iYqThGskjA+TGVgSE5ffg4Y5FMiZCnh6d8atz/
	 pMwLgb0mlJyFTVC+9S+DdvwHnipW7Q6loYr/Mrs0pKH2ZuPCa7YfO1GI5sUw9IWrbhEvW
	 cWxXkeLMyOMsjHYwN2ttTfxD52cCb7col8k7PtpYceekuHk3bVbDNjDT4MkvB+rMlJ2WD
	 X8qIli1B18cewou6wYSVu2NFs9BT/5c39Q1soj4jLH8L+MwfIse1R3EXmm/6Taap0RLh5
	 gKH+zwczOk6LrM00M6DR0jJ2qtneEX08qD5UtRK+A/gXfo5KDJl29gMcI4altDk7BbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=O5CO2zfL;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E1D606A32D;
	Fri,  4 Dec 2026 19:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=O5CO2zfL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=plAQF6tqAEmCWYdzOgDN/twCuJDX7EM/9ew3kUVWKZU=; b=O5CO2zfLQLEpwStaGLm9mjYbaL
	VghZl+dDGhGq9RPKiaFubSOLLqBcyqVz2DOW8hV8uaKnlIu3sQLYL98j+3oL5I+DRhm/dW3dIgvzQ
	vWxU0xCBMd4shvjfAAlc8nUqPjYiRwtL1l7SKpvi/1tW28XAkIfk2rtptOmTGdShpHkY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZYl1-003IKF-1o; Fri, 04 Dec 2026 20:15:47 +0100
Date: Fri, 4 Dec 2026 20:15:47 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: javen <javen_xu@realsil.com.cn>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	nb@tipi-net.de, maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	daniel@makrotopia.org, vladimir.oltean@nxp.com
Subject: Re: [PATCH net-next v6 3/4] net: phy: realtek: add PTP clock support
 for RTL8127a
Message-ID: <f3e6036d-348f-4ebf-9e85-cab8f7f725ba@lunn.ch>
References: <20261204021116.66-1-javen_xu@realsil.com.cn>
 <20261204021116.66-4-javen_xu@realsil.com.cn>
 <86ad2d6d-9c39-41a8-8e44-12093d2b5301@lunn.ch>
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
In-Reply-To: <86ad2d6d-9c39-41a8-8e44-12093d2b5301@lunn.ch>

On Fri, Dec 04, 2026 at 08:08:53PM +0100, Andrew Lunn wrote:
> > Changes in v6:
> >  - Drop a stale sentence from the commit message and the unused time_set
> >  - Use phy_read_mmd_poll_timeout()
> 
> So you still have PHY code in the MAC driver?

Gerr. I'm wrong here. This is in the PHY driver. Please ignore me.

Sorry

	Andrew
