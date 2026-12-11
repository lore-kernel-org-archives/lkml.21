Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976263;
	b=L/uFJ1THAYK1Yga6Hvp+PiuxBn+vw+hu6XfmRPQiWDt4CgEzzpde1UhKJuVnmKQWfq9w
	 usi7Z98Uu69XuvfTqkTzIIq7gxrv3woV090nlQVcwF1/LgSsk8rE1AVelCsyWfaGyE0iC
	 vqVAK2F3K/dUwSEqciohe9nlWanqNS3jzMqmDQbSM9Ns3dKYdmz7nGJuOE4y09gY8Fb5w
	 rXB5wZfqAtIuo77bcNpc0UbpsqINX2nwgITQvDzC+0vu8KEn99yHjvtdMzfoBrWA7MqD0
	 lXbhFOGwQ18GP9fykcuWcdeJLu8qiPFNGf3too2qExukpCo3po4/wuyFVTnw2qMwHog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976263;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=6gBSEZQxlnNLOS6oZVQjOY4LZkt5UUIaolgU6Qe/b2g=;
	b=shAPk0rwoIOShKZHdnKZuDGF0rz+RlolBYksXDJlgsYG+mlz/MYH/1yETKLiKATTEmLd
	 qNX8Rs0jgDKHI2zNtPWdZKbB/agDeLdt6ud4ovjnDg0//oC0sX3sxS5+hhlXcf8yd5tt3
	 E+LWiMqYTRO5zD5AFZJBenSCB9Ss3in5pl8nC7oFYNnzzmd2mQGevKzzWZyUOLpYf0Q3p
	 u5YiktqUkrsPSWbgks83Zee7oZS2EDCQXZMzu1vTEsRHU8t32aT6HydSWgeHpW+iqQSnE
	 tnrU8oguH1q0D5Jxj6tNPH8oZ88AOnVa7Yi9q3ocGwzvQGcAjO739dOFg91bBKKY8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=vCrxloRi;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64452606A31A;
	Fri, 11 Dec 2026 08:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64452606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=vCrxloRi
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0BD54A1631;
	Fri, 11 Dec 2026 09:04:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796976259; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6gBSEZQxlnNLOS6oZVQjOY4LZkt5UUIaolgU6Qe/b2g=;
	b=vCrxloRixmrxkIYbtR9nEg2OYuSW1I68+iSgSqjeeG9D7nW6Wp2M10uz+tAibeFlRnhCe/
	6cd9WwoEu+ZP5Ltn/RiltUxOTTbqDc345RHhV1jFuPvWm5iGEu/DGS1AOmIT0rDJfafV6M
	chQys1cCm1/fso4FTStpiO+CL8wyLAT68hA83YLPT/TGZpi3bvJzTrwZAEllBUw++7c6+m
	LrvwlDud5NlyMZs9jXaiMG+Z5bbfYBZN5F9P5VyQ0LnfpLvgb1sAN4L9doGYg9lXtL/Roy
	OnViTRFwVTQtHyqnZwX/8Otu0k1/WW7xKGtvrYmWs42xFD1ZW0Xbz3ruhQMICg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:04:16 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tristram.Ha@microchip.com
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Oleksij Rempel <o.rempel@pengutronix.de>,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: lan78xx: Skip VLAN table programming when
 fixed link is used
In-Reply-To: <20261211025146.12851-1-Tristram.Ha@microchip.com>
References: <20261211025146.12851-1-Tristram.Ha@microchip.com>
Message-ID: <e9432012950127c8e2faaf0a3d6168ba@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Tristram

On 11.12.2026 03:51, Tristram.Ha@microchip.com wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> The driver needs to program the VLAN and multicast hash tables 
> everytime
> the link is up after a link change.  However doing that takes a long 
> time
> like up to 400 ms and will impact other driver operation when the 
> device
> is connected to a switch and just acts as a conduit.  As that setup 
> does
> not involve a PHY these programmings can be skipped.

What operation is impacted? With a fixed link this only runs on open and
resume?

> [...]

> @@ -2547,6 +2548,16 @@ static void lan78xx_mac_link_up(struct 
> phylink_config *config,
>  	if (ret < 0)
>  		goto link_up_fail;
> 
> +	/* Programming the VLAN table and hash table will take up to 400 ms.
> +	 * This can affect other driver operation when this device is
> +	 * connected to a switch and just acts as a conduit.  As a PHY is not
> +	 * used the hardware problem fixed by below code likely does not
> +	 * happen.  Even if it exists it is not likely those functions are
> +	 * used as the device will be put in promiscuous mode.
> +	 */
> +	if (dev->fixed_link)
> +		goto done;
> +
>  	/* The RFE clears the VLAN/DA hash filter (VHF) on a link down/up
>  	 * cycle, so reprogram both tables from their shadow copies.
>  	 */
> @@ -2558,6 +2569,7 @@ static void lan78xx_mac_link_up(struct 
> phylink_config *config,
>  	if (ret < 0)
>  		goto link_up_fail;
> 
> +done:
>  	netif_start_queue(net);

Fixed link isn't always a DSA conduit though. Without promisc you'd lose
the VLANs after reset_resume. Maybe just check the filter bits in 
rfe_ctl?

> [...]

Regards
Nicolai
