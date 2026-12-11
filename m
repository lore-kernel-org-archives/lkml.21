Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029552;
	b=akWCuihtz44iD3ZUYlRzEEcjZcSsYPhBcr8b118ChWIveFlIdZQ8PMxiY5C9mqN8V3tp
	 XtDB7CvMHStDFqME46kfKkAC+mVRkDM57kgvuNmQamD2kebdpj58uHpUf9veIB51bHk18
	 7wDvdoSYN2FBAZRgs6n3HzGalm31qV94x87WQumCcWgUm3VMPkxy3+qsSXnVg0W2Pwxo4
	 Mwnhj9pRhGhumq27FTqxzXFQiD+ZWTkPAUtOLFRh1BUFmSMZfpMkMrQGG7xvMKE70t5l1
	 sB+zCIZa5d24FaWxW9aOTmb4p+c/fhSa8G/6shlJ3nnrzZbVSxcEtLA7KKFmhFBR07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029552;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IbcLXiF86JpQ2wAseZe0N+dSyab8bTdFyuV/iGwyQNw=;
	b=gxPgAYhd0muyco45qgCanoM+ueMOD3wmYG4QYDl0BUBpJmA4bOu5LHjfOVQHFTvrSsSZ
	 nJXAJNFvBTMDsIYJv9iWcZgKBabqe80smu26GmRq4iQ0OInB80xi/JYAx4KoWaCbbyIH4
	 9lZQ8DpanHTdi9gtBhOdkyVejHg43tlk29MIufr+SOs41R0qE2yIzUEtizWi1JFUuDgtV
	 yPfcgsu/1I0VatCFTFn3PawjATG9QriI5+fpfDTDrEgclZLZ0cl0SPnf787Ypq1E2PZvG
	 TNgelU5G3GN7iMws9EFkSMhq1Bv/rtrtsRx+fJSGNw1wp/MR6wr2e0O38AkCknYPgOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hKWrizWB;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0A2606A31D;
	Fri, 11 Dec 2026 22:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hKWrizWB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=IbcLXiF86JpQ2wAseZe0N+dSyab8bTdFyuV/iGwyQNw=; b=hKWrizWB9y+RVT2dl4eX+7VaQB
	pQxU6Rk/UhgXjZyLSV90G1L2iuRIK2brmmsgwcL4nqBg7s3b2CCVed854sXpLoDD8Fsl8LEOTJ5oe
	PE1Qw70UN7EsGLNvDEI597syikHHtDPJX3EiSMyQQ/E9GY+zS2O4lqlMpM3rBWMquauY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xc9TF-004grv-Kc; Fri, 11 Dec 2026 23:52:09 +0100
Date: Fri, 11 Dec 2026 23:52:09 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "theo.lebrun@bootlin.com" <theo.lebrun@bootlin.com>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"radhey.shyam.pandey@amd.com" <radhey.shyam.pandey@amd.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] net: macb: check pdev->dev for wakeup around PHY PM
Message-ID: <a2daa527-61b3-4863-bc15-50e33a8335e9@lunn.ch>
References: <DM5PR20MB21341E6339092FD707BA766BD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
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
In-Reply-To: <DM5PR20MB21341E6339092FD707BA766BD2542@DM5PR20MB2134.namprd20.prod.outlook.com>

On Thu, Dec 10, 2026 at 04:01:13PM +0000, lite luna wrote:
> macb_probe() and macb_set_wol() keep Wake-on-LAN state on &bp->pdev->dev,
> but the phy_exit() and phy_init() guards in macb_suspend() and
> macb_resume() check &bp->netdev->dev, which is never wakeup-capable.
> 
> Both guards are always false, so a WoL suspend calls phy_exit() while
> the MAC is armed for wakeup.  On ZynqMP SGMII this drops the PS-GTR lane
> refclk, and on resume phy_init() logs "phy_power_on was called before
> phy_init" and reprograms the lane PLL.
> 
> Check device_may_wakeup(dev), like the other PM checks in these
> functions.
> 
> Compile-tested for 64-bit targets; not tested on ZynqMP hardware.
> 
> Assisted by Antigravity and Gemini for code inspection, patch drafting,
> and build verification.
> 
> Fixes: 6c461e394d11 ("net: macb: In ZynqMP resume always configure PS GTR for non-wakeup source")
> Fixes: f22bd29ba19a ("net: macb: Fix ZynqMP SGMII non-wakeup source resume failure")
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>
> ---
> Note: this patch shares hunk context with Nicolai Buchwitz's pending
> macb patch "net: macb: don't disable an IRQ wake that was never enabled".
> Because this was not reproduced on ZynqMP hardware, please route to
> net-next if preferred.

It would be good to get a tested-by: for this patch, that WoL still
works as expected.

      Andrew
