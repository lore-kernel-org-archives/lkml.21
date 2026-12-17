Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508927;
	b=b2Ue6gyFvNt35ZV082AGwqXqXjXK5gW/ytuIIQ41YKOtZJcQ1AEtmTn3pB5pqqgzqdT8
	 I97WNJvYSyg0xEytRfxwOIQkCtPmmx79XkiGBdtdOPSbV/mO/YMK5srlSRjrHgtJ80tKi
	 fUNzcbSTmPSIXfiyKb0UDCSQZHuTMKBLeIYfncW3jlb3PAGcVWa06KsaV6Og0O1S7g3xw
	 BnVe/s4L4EhNB0r9hxbZlqORxq3L9HiaptvjfcMVnIqNxQHvl5y2Zn8UrkQhnfKcCVvnq
	 rKkQ4MutpSuDQj9ORz+2++/7Ag8MjP2ZUZ24q99IJ0iZA80YBLmfTeiYteDUs4rUeew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508927;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=45/ueFsz6Lbd56G4IXXWvrQ63Jh7W6WCpXhGDt8Pz7o=;
	b=kVxcacAd7/2TTv3hgGISycFhd8Dgrp05rWONEAs5Wu9gxADH950bLSZPh/2iWdZ8xZ0k
	 Li7+Zw/ckvk9iNHSbgF0UEBwUn8uawxO9vUV67O64ML3Tmz/mrj1aMKlD+izFJfTw7qtQ
	 yW7oHYwAxe1uelvxI6JHDum+ZBb2FfwhGSlrvJFKjvVZUIlgbsDZ1zTHgGfzVqRA/B/oN
	 rZbbRRXx82nAdtwuQvYXsWkxy5iG28Q3oUoBsdFNqg1HlM9wS6eIge7yvqvggswmoPuyh
	 hrpcJgvLREm8fBwE4A3wwwxK4dkPbetggnXjprdmY9bHhKrevyGD5EbXYYJ2yyg6vMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=u+rKJyXZ;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5D3606A31D;
	Thu, 17 Dec 2026 12:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=u+rKJyXZ
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CD349A143F;
	Thu, 17 Dec 2026 13:02:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797508924; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=45/ueFsz6Lbd56G4IXXWvrQ63Jh7W6WCpXhGDt8Pz7o=;
	b=u+rKJyXZQJMhH9GfRkmADZSpvVvvGHWg4SrLnMIcH4P954HMPyLKeo0YBfPO3BA1PMX98F
	ER4ys36BfUGOjduiIxD+W/WXg9zqtSucJ3IjYKDa4HPVlI5NVOeiBurnPOPafr9uE8eHBG
	vJYVMInbin7f1Nug42JeGfjUvaNI8H4vXPT7fNZnr1oCKN2Q063Ums+mEWxKLV2eQIBadn
	yS+6rKJa/wqZ11cozaGzGTzIZNVw0MUDYveoj2T2Hpq7rocjIpdcB5rUN5ntSNbC45NDEZ
	C+Z12k5Q2Wav9b8H75Indy7+2RZP2/dbqAbbofs3oArvo0q8UGLF9kOsjLQoDQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:02:03 +0100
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
Subject: Re: [PATCH net-next 4/5] net: dsa: Let phylink manage the carrier
 state for user ports
In-Reply-To: <20261216105015.599270-5-maxime.chevallier@bootlin.com>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
 <20261216105015.599270-5-maxime.chevallier@bootlin.com>
Message-ID: <8984cf76cae02306bc1b71b85f95532a@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 16.12.2026 11:50, Maxime Chevallier wrote:
> The carrier state is set to off on user ports, right before setting
> phylink up for the port in question. phylink_create() will set the
> carrier off too, so let it do so.
> 
> This should have no visible effect.
> 
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---
>  net/dsa/user.c | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/net/dsa/user.c b/net/dsa/user.c
> index 041f9060c8ef..d4c855271e9c 100644
> --- a/net/dsa/user.c
> +++ b/net/dsa/user.c
> @@ -2816,8 +2816,6 @@ int dsa_user_create(struct dsa_port *port)
>  	port->user = user_dev;
>  	dsa_user_setup_tagger(user_dev);
> 
> -	netif_carrier_off(user_dev);
> -
>  	ret = dsa_user_phy_setup(user_dev);
>  	if (ret) {
>  		netdev_err(user_dev,

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de

Thanks,
Nicolai
