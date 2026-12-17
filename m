Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508898;
	b=s/606tug5JGQlmm85RwbWtE1b7KSjwNZ/zc8gbAkCjT2gYFJIs3pYU8JTXR0WdwQpKiG
	 QDSsStEN2ztK37qHJehI7BGu5j+lAz13G5a12qwhrDQsxZd5YGtvbNQiWy3LcNgVpjoGo
	 /1QpHAux6HnqcR0qNgwjXczutM0etOhLDGoI1m4lraO/yMc+MaJjzR4LXqxiEov+lJWuN
	 jMo9wKtUEMrYWPoFofUHVhxoWgLLIQHVyM73QtujFKyTx9axd83ghgdt3YZ15qekoK0+l
	 DCHUKBJQHa7XrM5wZIer1u0zpBQZaXGlUxe5WxkkO9cfzIFVLpNss958luoP0dWpLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508898;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=xyUTCdkafp0l5009dfhxgyj+6UlU8dyVQ9dPaCEyOvM=;
	b=3my+VsYN1nZNhL5qugOeLax8QGpMADFgbQ690YQTkd2Vgjic6iyvnTO3SQC5F5+5ebGG
	 2jwRxLqIT2k+CpCPUsjq4w9JKJVb5V2fv/LuC1bFe9iLRPAU2pFyS3DbqUFf8SEF4yPNt
	 LTdT0cGT1BZTOQIMvEOocGMLOqDtl20IGwbrD58f9Koz4/gR21LPoRLyTj6OkCa5c6XIa
	 J1z06IRsxVTE7aAtNlsAHHu+F3C7v7eB9J2bHtIbrdvOeyJD3k5MkIfktooXSelQWglVN
	 AJY3dlMnK3lZzcDVGd1gmT5EeU8nQxXx/1N1AM3+n5r28kj0nEovtMiGbgc9U2+8dgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=NMu9vVeN;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDAE606A31D;
	Thu, 17 Dec 2026 12:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=NMu9vVeN
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6A0F1A143F;
	Thu, 17 Dec 2026 13:01:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797508893; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xyUTCdkafp0l5009dfhxgyj+6UlU8dyVQ9dPaCEyOvM=;
	b=NMu9vVeNhzEKKJ7qpe6Bh2EfIC9B5nPI3/Q9hCWwi8oUWv3yV9Y9BfwA//iTBWZu6NkuIZ
	tIFiW+IyZLenwqogjDFA7EBk8ENo5rbzzkUefdgAMWutN+2RuxoCwgUTplFXx6+xCrdreI
	hHaXEG/ia/uPKM5/WS6RbIg/7nUrdQtIEvd5iPXOiX7kjCSdFbrUXs7qgLJpXN0vENqC29
	WXcmjdthtguh16ngdVf6tRHFxIzBQphmO/YIRrF/aeU7t1zSfAS1L4llDktIC+fhdOaURZ
	RiKbcYVRIxqaTqauaxnRKKsRiiwWu1Jy8ONfxqTIW8iSW4+4+ixQUOfjF92V+g==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:01:29 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>, Conor
 Dooley <conor.dooley@microchip.com>, davem@davemloft.net, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Madalin Bucur <madalin.bucur@nxp.com>, Marcin Wojtas
 <marcin.s.wojtas@gmail.com>, Alexander Duyck <alexanderduyck@fb.com>,
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>,
 kernel-team@meta.com, Stanislav Fomichev <sdf.kernel@gmail.com>, Bobby
 Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org, Dimitri Daskalakis
 <dimitri.daskalakis1@gmail.com>, Daniel Zahka <daniel.zahka@gmail.com>,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/5] net: macb: Let phylink manage the carrier
 state
In-Reply-To: <20261216105015.599270-3-maxime.chevallier@bootlin.com>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
 <20261216105015.599270-3-maxime.chevallier@bootlin.com>
Message-ID: <db0a3a76332f9d7b8b092560dede3659@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 16.12.2026 11:50, Maxime Chevallier wrote:
> Macb uses phylink, and therefore shouldn't manually handle the carrier
> state.
> 
> This should have no effect, as in these 2 cases, phylink would have
> already set the carrier off.
> 
> The remaining carrier state handling in macb needs to be handled
> separately, as it needs further rework.
> 
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---
>  drivers/net/ethernet/cadence/macb_main.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/cadence/macb_main.c 
> b/drivers/net/ethernet/cadence/macb_main.c
> index 9f6111661b40..36d82f858d8d 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -3647,7 +3647,6 @@ static int macb_close(struct net_device *netdev)
> 
>  	spin_lock_irqsave(&bp->lock, flags);
>  	macb_reset_hw(bp);
> -	netif_carrier_off(netdev);
>  	spin_unlock_irqrestore(&bp->lock, flags);
> 
>  	macb_free(bp->ctx);
> @@ -6454,8 +6453,6 @@ static int macb_probe(struct platform_device 
> *pdev)
>  	if (err)
>  		goto err_out_phy_exit;
> 
> -	netif_carrier_off(netdev);
> -
>  	err = macb_alloc_tieoff(bp);
>  	if (err)
>  		goto err_out_unregister_mdio;

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de

Thanks,
Nicolai
