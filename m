Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348356;
	b=E1HzejZ4MkATxSYMXR0LIuU2zR6NUb5CCyi8WByXWwbjaFtNZdTz4ccGew9uCgLBC6a3
	 lg1y+b0hZOzkesI+ATFTTbBrbmWSweI2nli27XTuiWjLmV07BEi5bUJjJaroF10rdMXRI
	 nfarxTX9+UsIsP7MQDUi45iKqPKcif9i+Efl3UxvOJSqt2wHtt7MrkeGATWRQd7368va8
	 Dyi2YRQ0ljYigfzy/rgYX4nyArAKFYyuCSg0uQrV40C8QMI0H5RGOu1WcQNWNJA6Rc7WV
	 3EEM8TIrv2H0xd0VKAl7iJdwXgdpIz/N0IxW4DkaCwIiVgwgPWWXDy3w67mqQo26oHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348356;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=w+0cSrhjuw23n80Aw64efqP1+C41V+A6EpGLKPu30sw=;
	b=VNtCbOQxXvXlarD9SICD6zNDEYIRwdAGeSjdWF7FbYzwESy+QZ/7sK9vp0WPWWEIjpsx
	 S9DdVAvrTtf5C2iHSFxwxdZlkGkO5pvmSjYH3Ld7S5izROM0JAdXxHsNtvY4jeAnBfTse
	 IOrcbq+MgpMq7FE8DIQXbPdNMu7kZUAZJSs6P+YMybFmcns6gRlzjMviMTmtjZcV/wynW
	 aB4j0is3iDTChJ0QtytCXA+bAG0LxFASTVcAgrQELCfnnF+KPXu13InUeTvwytIE6Gz+4
	 jreCOLwscU+W/Z60FwVLV8Pl7mpJW0QCn+2dBclva+ENg/spT5LVvNKmQ2PLU3Pha+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=yBVNiB5T;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2005606A324;
	Tue, 15 Dec 2026 15:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2005606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=yBVNiB5T
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 482F0A167C;
	Tue, 15 Dec 2026 16:25:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797348352; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=w+0cSrhjuw23n80Aw64efqP1+C41V+A6EpGLKPu30sw=;
	b=yBVNiB5T60rl4zqYxQ7G8CtlwGOtwPJI7K8pwaCelFSwngEPAmT7WFRUet5lSbIdZRMkY7
	c39odb+OtQjV7P77R+7PBaLdlVrY0VToPseBmkFzRDspNnlN/9eASpyNCvrjUypivdd4GW
	D2tLQSElV1laPMRWlhq/gv/pTMoj2bAkJWm7TTrh5oUPEEJ+3gYo+OyrEoULHMnTLbiQhL
	BvsjmHU/R89B+1owxrTLCPBieq7BB24sInT72sSJRD7dSJOLK33/p5qt70nuDtFL0m/QFj
	1u/zbqpoFukL/Wx6NNF0jPGNI4/1woYZwWalcXGLEcxj/Zmb4n3TikoBVasgcA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:25:50 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Conor Dooley <conor.dooley@microchip.com>, Russell King
 <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 1/3] net: macb: Add ethtool pause parameter
 support via phylink
In-Reply-To: <20261215103115.3694808-2-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <20261215103115.3694808-2-tarun.maddipatlavenkatasaikrishna@amd.com>
Message-ID: <323257de660beb14d70ec9c6b2c4d002@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Tarun

On 15.12.2026 11:31, Tarun Maddipatla wrote:

> [...]

> @@ -1124,6 +1124,8 @@ static int macb_mii_probe(struct net_device 
> *netdev)
> 
>  	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE |
>  		MAC_10 | MAC_100;
> +	if (macb_is_gem(&bp->info))
> +		bp->phylink_config.mac_capabilities |= MAC_SYM_PAUSE;

In addition to Andrew: only Versal sends pause after 3/3. Gate on 
MACB_CAPS_GEM_HAS_RXWMARK?

This also conflicts with Tristram's patch:
https://lore.kernel.org/all/20261211025047.12777-1-Tristram.Ha@microchip.com/

> [...]

>  static unsigned int gem_get_tsu_rate(struct macb *bp)
>  {
> @@ -4625,6 +4641,8 @@ static const struct ethtool_ops gem_ethtool_ops = 
> {
>  	.nway_reset			= phy_ethtool_nway_reset,
>  	.get_eee		= macb_get_eee,
>  	.set_eee		= macb_set_eee,
> +	.get_pauseparam		= macb_get_pauseparam,
> +	.set_pauseparam		= macb_set_pauseparam,

Any reason why not macb_ethtool_ops too? Probably without at91ether

> [...]

Thanks,
Nicolai
