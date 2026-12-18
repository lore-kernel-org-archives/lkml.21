Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600054;
	b=RAJcu/Y4ONo0LSrcOcMadwwPwNwe3Ze5HF5ZhiSkUHS3qpkdHXPj9V5fVeYE4Yco61jf
	 LLYuqBky0ulwiRLM84PlIJVUivkwCuRJBGIlB4ZWtVX38aZd1jT3vzktwMeX3G3h7XyS+
	 +d/53PECAp4po0cerNPfM37yI9FSmEEjzsEaEBZGL7o+CnmjPthUWMUYkog9QkYTeoIIJ
	 oIFd3XCEO19WCl1CZ88Ygm6sP10bs3X7BBvjYV+WYtSrzhqcSCDTCSa17hB75o7KZkX+E
	 QmVvZNzAVDsYjFH7qLeuz5lIUWmYt7hJW9DPj26p6zQ2qcHgZl8qrpry3+BBkUMestw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600054;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=swtJ4lIhujSzg99JLlSIIjv6qqCkl3R457wm+55pMKs=;
	b=tbDk9dHKpFMB3hwbccxtR//R8yPGL8+/ks+PrQIHN5zjtgsuhhpPdv152c722YoCoI5E
	 KQchkeQUGYlpvMVI8vhdaZoFHRJCbgu4Nph4ActJ1GJUYzQN8wIRhd9bV/q1ehNKGeGSC
	 n9byV6KbgA46lBeI7MHkk9dhy28ER1vMIGsipnal8FjzrhQPYf+IkmLui5tKzKNEJanGu
	 aI1pf0znogE9YIae2nAV20wIZd0DkYzrkz/1+Q8aJvxa5dPIOZ6Ev26GHEJEErkwRKg0u
	 orYLKpx6kRO33PWJAQYQ7ux1nj58G/06Oj8LqfW0H1slA+s98rnNk7wFeLJFscS35lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hRbWy9L6;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AC5606A331;
	Fri, 18 Dec 2026 13:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AC5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hRbWy9L6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=swtJ4lIhujSzg99JLlSIIjv6qqCkl3R457wm+55pMKs=; b=hRbWy9L6FcWc2kNfh0kfXTK9He
	hq8715BpdzGf/HDnjUcZWO/rDsl7hMbdMbKPuoIEevJ3unzR5sHa6Wwcbdes3zrfiuvVrg6ja9qyQ
	RaJxfhEu+4tBqKt8SbpublRKBzKbKj8AAY0sHZ/qbjD+eJq70W/G8z2rn3eUcf6Sg7RY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeXsv-005tdy-TS; Fri, 18 Dec 2026 14:20:33 +0100
Date: Fri, 18 Dec 2026 14:20:33 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI
 fixed PHY
Message-ID: <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-12-william@wkennington.com>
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
In-Reply-To: <20261218085656.3904602-12-william@wkennington.com>

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index d6a116fac5e70..33a8fd47cb086 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
>  	.link = 1,
>  	.speed = SPEED_100,
>  	.duplex = DUPLEX_FULL,
> -	.pause = 0,
> +	.pause = 1,
>  	.asym_pause = 0
>  };
>  
> @@ -1955,6 +1955,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
>  		goto err_register_phy;
>  	}
>  
> +	phy_support_asym_pause(phydev);

I cannot say i understand what is going on here, but it seems odd you
set .pause = 1, .asym_pause = 0, But then say
phy_support_asym_pause().  Does the fake negotiation used by
fixed-link result in symmetric pause being passed to adjust link? Can
async pause be configured by ethtool --pause?

	Andrew 
