Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778414;
	b=DyV2pewodSy7/Mf8siOg2ZWiwKIQYUYMq6N2rG2KfhRQftMYQlBZg1d9IU2XQAA49+/L
	 8dGwvowDUJEyrysWJKfdzi6XabqK/eS716RtqiO7QHkvrgOjZ7PEPla3zET9Zx3voykqO
	 U7S/wNQ96BcjilMx/EaGo61JyDRct4v3bCJwvGlUTC828URVxZ1vc6Iuxc47GSaOVcc01
	 nxzguyuxvhK0Wsmz7T9iOvG9yDU+0KmFxcXpKgEvs+zHbiPLAvHv//VDvyoaKYFuTGUqZ
	 V/gYWe6JD2/9krHCBzUrlfQ+lyIRCDFkuhSB6HcoQhK3wSQEBs51PH77qnr+jRjlSug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778414;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gusfZ95SX58R2SkhwZcmE4rkTF8FPvKLUMn51EKhkPU=;
	b=es0BgxH4v7564WXZQFDA+tDRCB7XAq13Bl6cytUe6w5sNXOhlyGHgVhTpGCmJVOrSChC
	 PRt6tcnueWmjQVMfH7GZ0N59E3Ep6AtzAleGcjEFDIHSW/rXGnmPFfN5jbwPL36uBwsDN
	 i6zUjXCAGhnXoaLjngez7eXnFTGTaqrjXAutfcVqn8kYgQg2DHgHhfHZI2ncuLwP63bXg
	 nA1OmZMVsyXpBQ+46kRK+EWuDcnwHNeYnkwOENcEcM5qlpMlzAi/+CPhrY/F557jN0ZQn
	 jfY5vUAi4i/hRVX1Xnp0Bps8OZThxEwB6UsFcl5FMHj6AqxXhwJBiRemFbTW1qfhMlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JKG9pPgM;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85969606A325;
	Sun, 20 Dec 2026 14:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85969606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=JKG9pPgM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=gusfZ95SX58R2SkhwZcmE4rkTF8FPvKLUMn51EKhkPU=; b=JKG9pPgMc1ZMx1JXm5Jy2Yy1KM
	NF1QfJJsRW0xatZ4Qt3u0dr+G76gpPI+GuoJOYXyogfOkYtatGF5rkyUwhqC422uZKiC/LHTJ5wF/
	lpt2HJJRm13M6G5wOB96qUbpEBmJSWv7Zrgu9cOXJazewgNN6U0Zcaq1Ezr5Fr2sm1eM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfIHa-006FV7-KY; Sun, 20 Dec 2026 15:53:06 +0100
Date: Sun, 20 Dec 2026 15:53:06 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
Message-ID: <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com>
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
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>

On Sun, Dec 20, 2026 at 10:47:33AM +0000, William A. Kennington III wrote:
> ftgmac100_adjust_link() derives rx_pause and tx_pause solely from
> phydev->pause and phydev->asym_pause, ignoring the local pause
> advertisement. That violates IEEE 802.3 Table 28B-3 in 10 of the 16
> local/partner combinations (for example, when both ends advertise
> Pause + Asym_Pause, tx_pause is cleared instead of enabling symmetric
> TX+RX pause; when local advertises neither and partner advertises
> Pause, both TX and RX pause are enabled).
> 
> Use phy_get_pause() so negotiated flow control is resolved against both
> local and link-partner capabilities per IEEE 802.3.
> 
> Only update negotiated pause when the link is up (new_speed != 0) so
> link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
> and trigger a spurious MAC reset on NC-SI reopen.
> 
> Fixes: 7c8e5141ca63 ("ftgmac100: Add pause frames configuration and support")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/net/ethernet/faraday/ftgmac100.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 565bda9328146..dafb6fb310996 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1471,10 +1471,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
>  		new_speed = phydev->speed;
>  
>  	/* Grab pause settings from PHY if configured to do so */
> -	if (priv->aneg_pause) {
> -		rx_pause = tx_pause = phydev->pause;
> -		if (phydev->asym_pause)
> -			tx_pause = !rx_pause;
> +	if (priv->aneg_pause && new_speed) {
> +		phy_get_pause(phydev, &tx_pause, &rx_pause);
>  	} else {
>  		rx_pause = priv->rx_pause;
>  		tx_pause = priv->tx_pause;

This looks sensible:

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

However, i think there is another bug in ftgmac100_set_pauseparam():

	if (netif_running(netdev)) {
		if (!(phydev && priv->aneg_pause))
			ftgmac100_config_pause(priv);
	}

phydev should not make a difference here. If pause autoneg is off, you
always configure the MAC with the forced setting.

Everybody gets pause wrong, which is why phylink made it much
simpler. If you are having fun hacking on this driver, you could
convert it to phylink.

    Andrew
