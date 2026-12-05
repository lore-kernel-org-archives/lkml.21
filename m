Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458788;
	b=d++lhLZwcCwcW5h3jd1Xr0xmBKpVFcM2t5mwN92xFRPY8e/wuf+6O3ZRuTxFYNtVZ1rA
	 iaRtErER8phTYep2V/b+keLo1P8QSF9jM1ORLGtpTXxHQXWTQ9umpwgyCuzS37OMS0cuk
	 tJ+Pvkjtks5Zfg8cjZi/UNu50BBTfpY77jr/k4W6glV/3X5jQ60hVqVz+4uzQbtz2rx33
	 jUPADNbdxmE5cQQcyy0BY6Ku1Z82esDYq65bcsBJHqln2h3eymF/YW+aY7rz0D/zb3zL0
	 Z+BxL7bSAPkNVrEENnldOCtqk0y7BH5Ob7/cyPYdLQe3XIJYMmoMgSYk5UIai1l5q0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458788;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=R//JuJfPEt3gFXG3Qr4A+HsaP1rWI2cYbAD7FBdEOwY=;
	b=MwMweFHadXZJSQ1kYJ5XCtEZig0BRQOvdyrI7XV8LPklx9LmInzaFN20pqz9A23PwEaO
	 Yj8caq9mvEdgOrFUdtvqGqS3R6b6jawvj5Ee8/QfFr1411JStNr9ZIJ8hTwincUp/Teol
	 tFxqt5y/QsI7vRobNwA5sTHmp13s7kKpole41sMyfYyMMF8euUY7q0w2tw9y03KLvEXt9
	 ttWJMDtxfkOq424xG6mo0kzaWmVzesdT202I04DMAQ2LFxN4cFzWThznZKg7hXqD2oJ0r
	 VhnhOdper/iBZ6f1extXLn52Z78kVCNoI6K1r+os5qVIFgL3r80GqThdlVBWmA12zPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OnE2AQ5g;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48E5606A6B4
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48E5606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OnE2AQ5g
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9E3FB1A1979;
	Sat,  5 Dec 2026 08:19:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 736FE60766;
	Sat,  5 Dec 2026 08:19:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9AE1D11EA00CC;
	Sat, 05 Dec 2026 09:19:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796458785; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=R//JuJfPEt3gFXG3Qr4A+HsaP1rWI2cYbAD7FBdEOwY=;
	b=OnE2AQ5g4tkSzm+iKQfjpn0Zn4cWa7Xdxn6o9OYVBmHeyeTRHZ3rJZ3uxZY/9tk0r4WIZ5
	hF/5nlECJ40BqjQkPyWbITyfjJa/ba2vHt2tuneUocRsvVmTqS83Htm6vtEyfb9LcUNeUD
	fFHITg4/0b8mTTHwJzCk8jyt94As6+5JqYVQriX2BYU7iO6aC5et50u7TA1pk7gDMk/6Z/
	FHcProEF2oU/slpS06bh0Ohp2NPP5KkaxuylUmrQUzUlGAQvkrSkheD30/ri/t+Y6RHtwO
	VGL63WhOhtgce8BNGcvsPbzrdqLynDRBP+m5eaHms/hvgcxVCpsPcXkPjmrmGA==
Message-ID: <3e912124-c7a0-41a5-b859-b5225384050b@bootlin.com>
Date: Sat, 5 Dec 2026 09:19:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 2/4] net: phylink: add MAC_500FD
To: Hee-Suk Kim <hskim@dilluti0n.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Daniel Golle <daniel@makrotopia.org>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org,
 javen <javen_xu@realsil.com.cn>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>
References: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
 <20261205-giga-lite-v2-2-5b84410edb9f@dilluti0n.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261205-giga-lite-v2-2-5b84410edb9f@dilluti0n.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/5/26 05:00, Hee-Suk Kim wrote:
> Add a MAC capability for 500 Mbps full duplex. It is placed between
> MAC_100FD and MAC_1000HD because the capability bits are expected to be
> ordered by speed.
> 
> Signed-off-by: Hee-Suk Kim <hskim@dilluti0n.com>
> ---

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

>  drivers/net/phy/phylink.c |  1 +
>  include/linux/phylink.h   | 29 +++++++++++++++--------------
>  2 files changed, 16 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 6f5af388210d..c6aef11f544e 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c
> @@ -327,6 +327,7 @@ static struct {
>  	{ MAC_2500FD,   SPEED_2500,   DUPLEX_FULL, BIT(LINK_CAPA_2500FD) },
>  	{ MAC_1000FD,   SPEED_1000,   DUPLEX_FULL, BIT(LINK_CAPA_1000FD) },
>  	{ MAC_1000HD,   SPEED_1000,   DUPLEX_HALF, BIT(LINK_CAPA_1000HD) },
> +	{ MAC_500FD,    SPEED_500,    DUPLEX_FULL, BIT(LINK_CAPA_500FD) },
>  	{ MAC_100FD,    SPEED_100,    DUPLEX_FULL, BIT(LINK_CAPA_100FD) },
>  	{ MAC_100HD,    SPEED_100,    DUPLEX_HALF, BIT(LINK_CAPA_100HD) },
>  	{ MAC_10FD,     SPEED_10,     DUPLEX_FULL, BIT(LINK_CAPA_10FD) },
> diff --git a/include/linux/phylink.h b/include/linux/phylink.h
> index a7b6294cc4a0..d03634d8ab70 100644
> --- a/include/linux/phylink.h
> +++ b/include/linux/phylink.h
> @@ -79,21 +79,22 @@ enum {
>  	MAC_100HD	= BIT(4),
>  	MAC_100FD	= BIT(5),
>  	MAC_100		= MAC_100HD | MAC_100FD,
> -	MAC_1000HD	= BIT(6),
> -	MAC_1000FD	= BIT(7),
> +	MAC_500FD	= BIT(6),
> +	MAC_1000HD	= BIT(7),
> +	MAC_1000FD	= BIT(8),
>  	MAC_1000	= MAC_1000HD | MAC_1000FD,
> -	MAC_2500FD	= BIT(8),
> -	MAC_5000FD	= BIT(9),
> -	MAC_10000FD	= BIT(10),
> -	MAC_20000FD	= BIT(11),
> -	MAC_25000FD	= BIT(12),
> -	MAC_40000FD	= BIT(13),
> -	MAC_50000FD	= BIT(14),
> -	MAC_56000FD	= BIT(15),
> -	MAC_80000FD	= BIT(16),
> -	MAC_100000FD	= BIT(17),
> -	MAC_200000FD	= BIT(18),
> -	MAC_400000FD	= BIT(19),
> +	MAC_2500FD	= BIT(9),
> +	MAC_5000FD	= BIT(10),
> +	MAC_10000FD	= BIT(11),
> +	MAC_20000FD	= BIT(12),
> +	MAC_25000FD	= BIT(13),
> +	MAC_40000FD	= BIT(14),
> +	MAC_50000FD	= BIT(15),
> +	MAC_56000FD	= BIT(16),
> +	MAC_80000FD	= BIT(17),
> +	MAC_100000FD	= BIT(18),
> +	MAC_200000FD	= BIT(19),
> +	MAC_400000FD	= BIT(20),
>  };
>  
>  static inline bool phylink_autoneg_inband(unsigned int mode)
> 

