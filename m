Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121300;
	b=RLWZb/PQOK4nQokNbjnBCtA03nwqtUPx6g4hxJ9gQaSLcOLMfxUU+17NXhxxW3MYP3Uc
	 MMxmxmIM7C3DCP2yQGKFSOxuubqBWi5tJZxfKU5hFQk45KlNV/K0pgSEoLiL0Mk+2SMMu
	 haGF2TdeOuTwqmxbAu0xTyFlfqWb6CnkJcWaI2dHobqrd1kD0+usiyjJvl3IG7zRw7loT
	 fN7f2+yEdF3IyHCEke/vvAeftfKmkbcArxtwI06MqkahuEwIv06BTSYicg7cYskMSixZf
	 NY7g+/oeW1YOx8ArZKlcjKFoG20UsJWyb+s1kOXaANGwMYBur6LBO6aLuy8owNLPGPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121300;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=2rUwoKFX0QY+3Hzha2F3jZ95m/2dbwoZRuN1gCz8/14=;
	b=viirDV+80ANz2Gj6Mb4eVL4J6E4Re6sUGbdH8piMnrrJwSVDdWAKvpVc2K8GpmhJwtT/
	 m1Tpi4Cjml3ALUH3HEBxegajxUSf8iZ+rQ9dczvllwjxiAXRclyQbtIdhHyf8eYloB759
	 SC0aSedqwdJGHGzsdIp9dxHqwh1zKEkQ63Jej6gCwZ9TW4yDEDpUp0YARaaRtnPGoteAR
	 SjEzDYtpbHfkNyG4QNaozbwYyyO1ArdTnSFvPOzyrFJe1THf3BPEPo/wDsLVpva4ldfSl
	 wJHUZG7iUvuMIW0zB3lLuvOQ9ABOmiMpW/dvAQEAVbDmVDnDLM2tdox0pY2cWfGSXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UQd13T19;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9A5606A33E;
	Tue,  1 Dec 2026 10:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9A5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UQd13T19
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B1A4FC2B9CB;
	Tue,  1 Dec 2026 10:35:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2D74F603CB;
	Tue,  1 Dec 2026 10:34:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2471211EA115A;
	Tue, 01 Dec 2026 11:34:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796121292; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=2rUwoKFX0QY+3Hzha2F3jZ95m/2dbwoZRuN1gCz8/14=;
	b=UQd13T19wJdG6bQLKbY4gykwsy9wGWdBw6XZ7HIZV4Iug8JM929B5laFg15iBJ0HKyUKb8
	lEXdhK2rgRQg+zSMTVkiXK6SU+QQLneEGNqEajy4NQpkYgWFa324gi+P+rOmfpliCgQLT1
	qHnyKNo41abrupa8fbI1VWgW6hjQAsxZM+56r8K6MgMwGt3OIBStOe7nHQ0F2GPyb5njT9
	x7S2Q8yhRkG6ge+AjluNDOpWeJ14HYvLKSDkDB64OS6jAEr6IUkiUNpACE7ZZaavG2aE4f
	J6IkrOlZoS/RtgNflrsDtcZcckLAOLic7z69oGP9ijaKLjoULwFoTzbscVAuAQ==
Message-ID: <368fde0f-d512-46ea-b077-f613911c624b@bootlin.com>
Date: Tue, 1 Dec 2026 11:34:45 +0100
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
Subject: Re: [PATCH net-next v5 1/4] net: ethtool: tsconfig: allow selecting a
 provider
To: javen <javen_xu@realsil.com.cn>, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, nb@tipi-net.de
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 daniel@makrotopia.org, vladimir.oltean@nxp.com
References: <20261201094454.1150-1-javen_xu@realsil.com.cn>
 <20261201094454.1150-2-javen_xu@realsil.com.cn>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261201094454.1150-2-javen_xu@realsil.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/1/26 10:44, javen wrote:
> From: Javen <javen_xu@realsil.com.cn>
> 
> A hwtstamp provider can obly ne selected with ETHTOOL_MSG_TSCONFIG_SET
> when the device already has an active time stamping source: a MAC
> implementing ndo_hwtstamp_set(), a PHY flagged as default_timestamp, or
> a previously selected dev->hwprov.
> 
> This patch makes it possible to select a PHY time stamper on a MAC
> without time stamping support. New phy drivers are expected to reply on
> dev->hwprov rather than default_timestamp.
> 
> Signed-off-by: Javen <javen_xu@realsil.com.cn>
> ---
> Changes in v5:
>  - new file.
> ---
>  net/ethtool/tsconfig.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> diff --git a/net/ethtool/tsconfig.c b/net/ethtool/tsconfig.c
> index 2db0e7ba8b9f..9c983666a1b0 100644
> --- a/net/ethtool/tsconfig.c
> +++ b/net/ethtool/tsconfig.c
> @@ -300,14 +300,16 @@ static int ethnl_set_tsconfig(struct ethnl_req_info *req_base,
>  	struct hwtstamp_provider *hwprov = NULL;
>  	struct net_device *dev = req_base->dev;
>  	struct nlattr **tb = info->attrs;
> +	bool has_hwts;
>  	int ret;
>  
>  	if (!netif_device_present(dev))
>  		return -ENODEV;
>  
> -	if (!dev->netdev_ops->ndo_hwtstamp_set &&
> -	    !phy_is_default_hwtstamp(dev->phydev) &&
> -	    !netdev_ops_lock_dereference(dev->hwprov, dev))
> +	has_hwts = dev->netdev_ops->ndo_hwtstamp_set ||
> +		   phy_is_default_hwtstamp(dev->phydev) ||

Isn't "phy_has_hwtstsamp() enough here ? We just need to check if there's some
timestamper available, the PHY's "default_timestamp" field shouldn't
matter, no ?

I may be missing something though,

Maxime

