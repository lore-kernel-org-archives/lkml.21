Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503201;
	b=gQ/Oyzb0j/sYqxTkgLgurV3G5OjutTjnLbq2CrxJGGyosGs4GbLwRNUjzuYLdj8H4UMV
	 JR5lV9Cf56PZuuU7mnBtKo/VVWKQGVsUU677dRGIbS7fsH7eE6rSBbk+mAEPKCuy2F5rR
	 P8IwOPxQEhwold+N+3HQOZv1hETP6zF0qEqAnM+9JM/qQ8fO1wNqoZL+tVKMxAUET/XBx
	 5yfII/rFh34Ka5UYtTG9CpKYz/RK5NtMeQjtr9iZ78qYvelW4my8DYx8HwXjnR7a/V+Bj
	 MOK8mmtWdd9Lw71PJZj8Yl3FFxWF2eQ887Z/b7A+zo/00WjzWQ31wbJbVlD/dC6mxlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503201;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=zfGEeah7DF4a33tH5EV8RfX6FHSO56RA1jOjH3dASog=;
	b=LTCNYZzNUvKY4dHYwKim4yZWognDnfaXpwfK2UVKuE1NTPJHwDN+YkdAqXt1uQNMTsEV
	 ghC9aL4LNRYwoxp+H8liqNE7V5spl52U5aUZtw3oB5GM9ZZkP5aRZzkW18ZpfwySaEcYK
	 1338kDeZuxOKuAx6lZbCNUuUKDEp4kXEi49YUk5B+oz8VHgw/jfX+n3HyydrSiLVvjZEr
	 A58WTXgBQrb0s8x5P7ngPVWMkTR+hflEZPzMhL63oE9WGmDjiE9snKP4MXpidbtTZm5wY
	 TuAcm3nJgOP2JVgsmSrMdTY8HDfFFCVKLOQMkQRORDk5amCv+yESSl1Se2W8/8hACGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=JzmA0b0a;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B006C606A31D;
	Thu, 17 Dec 2026 10:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B006C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=JzmA0b0a
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2CC79A1643;
	Thu, 17 Dec 2026 11:26:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797503190; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zfGEeah7DF4a33tH5EV8RfX6FHSO56RA1jOjH3dASog=;
	b=JzmA0b0aYsGTXqAnUXGKPvZe8fSeAgJ4qOSaVFOlLFeVuYzwSKBelIGQOi974yKLJJCJGw
	sikD8UbtCCIZ5ZD/mxyHAhAZMqdek6czjRhJugRZ9ub4+YvrGNGRkhTgk+0eikAVUlxKUI
	s91nFh1nOh2Q1KSaazgbwKZofPCGqn6J+viR1bz899VreoiQcAA3l1yVJvpDqcdXReUZZd
	tqAkdR6zCcb2tYBMdD7Y6KCYSOXj/gAWpi4aOB0IQSQiI4Ep4YMMnd5GksQewkkxsllOLT
	9ayPf31e3B4NzQWtHT7Sj1BoQYfBPpvlKRq6ogp0v5z/q4/rlv5Ibi/H1+RBiQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 11:26:28 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tristram.Ha@microchip.com
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>, Oleksij Rempel
 <o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: lan78xx: Fix a display message
In-Reply-To: <20261211025130.12830-1-Tristram.Ha@microchip.com>
References: <20261211025130.12830-1-Tristram.Ha@microchip.com>
Message-ID: <8d221401dff593159c123eb0cc0687f6@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On 11.12.2026 03:51, Tristram.Ha@microchip.com wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> The hyphen in the displayed message for using fixed link is not in
> regular ASCII code and so unsupported terminals cannot display it
> correctly.
> 
> Fixes: d39f339d2603 ("net: usb: lan78xx: refactor PHY init to separate 
> detection and MAC configuration")
> Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
> ---
>  drivers/net/usb/lan78xx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
> index f7126d802b4b..ad8b4d693a94 100644
> --- a/drivers/net/usb/lan78xx.c
> +++ b/drivers/net/usb/lan78xx.c
> @@ -2643,7 +2643,7 @@ static int lan78xx_set_fixed_link(struct 
> lan78xx_net *dev)
>  	};
> 
>  	netdev_info(dev->net,
> -		    "No PHY found on LAN7801 – using fixed link instead (e.g. 
> EVB-KSZ9897-1)\n");
> +		    "No PHY found on LAN7801 - using fixed link instead (e.g. 
> EVB-KSZ9897-1)\n");
> 
>  	return phylink_set_fixed_link(dev->phylink, &state);
>  }

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
