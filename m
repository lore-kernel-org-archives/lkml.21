Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588651;
	b=mePmnZ7NmE4azifZVBxIdP1d2B9Dqv251RJ18haamH/x5RcAQPWBpyFw4GBMks04AyKo
	 vycMgzVH7vwAJVeXV7m55RsJXQ4sW3SNz3SFhy7IER98gx3WrgvAYycmC5D1p9uKsgbhq
	 QTnuL5dSrsl8dihkZuUUcpmDewLMJxe2NP9Vths4J9LUHmhDJ21//8y5aW7gLNTopVtl1
	 jP1fF2bkOe36PzdOFP4C7/cvcvenjVX8MOx84XNjZc4BcgkaLxggMNq/WNNN3iEcqgh/l
	 CGufgkjxNeAbGDjJtJW8Go2yaBcxHGtOBwnb1cRcedK0gChV1H3o0WhQNb/pTyLJWSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588651;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DN6ukpSWhuhLrMTO8v1jQzyylR8KcmA4hSNP3ux329U=;
	b=rA6Ei/2EmtC904kC1/JunK6Gw0JCy9r5jk14iKR1qFkpfJAg8zubEr0e+ukY4Xp1puuM
	 XM0c9SXIwU//WsgwMyVMuKqOA2w5WgNDKnsmljm4AQM0UoTxzCurSsvPfvXpLEt782fSj
	 zUA8vKdPZMXz4bM/ZRA30iaCtrXaeKzgPSTRDpdK3wBXjbkUDSpTwR3/PDBtTC+ow6Uf/
	 FW0sKlHJh4vxr+Lm7i+B2ClfcPgrUMmFMgc3uoPykuX8niubEP42xnzH//DgSsx9JUZI+
	 yY4IQ7Ei8XxQOWI9Uf8/TBJvOcsIvSU+sq82/MQpw64HH6RlgW5e8vXT6JhjI8rqPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY2j4h2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CA9606A31F;
	Tue, 29 Dec 2026 23:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY2j4h2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79D11F000D9;
	Tue, 29 Dec 2026 23:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588651;
	bh=DN6ukpSWhuhLrMTO8v1jQzyylR8KcmA4hSNP3ux329U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JY2j4h2+hDEPIlDhmjN25cZJeGg5DxB01jrGHYuX9V6dqYw042vZcO9Jbu3JKgO2h
	 ausQ6CFgab9E/ePGZz0CnrSH51OTTo/7+kIlzAbujLJtsuQro+rShMq5k+2UeQK7UO
	 d68uCK5STqMcN1tLi+FuVu0nfOiDzWG9nJIkbgmhBDCOyNpWi3lTXb8XytKpdHM9gj
	 XN66RQ8tEmjeSZWAwUw0vLCDkZ7BsIbA0m8Z1+x+1J9/qERhKRBCVEJ09sCFVBrhhb
	 z4pzjUCzq3njPD8Zb5FhavPMO5BZ3lF5gBa//gQn6G0UmwUGoV4NnOg+uysSjelIfE
	 XP0+cXzDfefgg==
Date: Tue, 29 Dec 2026 15:57:29 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: william@wkennington.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, joel@jms.id.au, andrew@codeconstruct.com.au,
 ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com,
 jacky_chou@aspeedtech.com, benh@kernel.crashing.org,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
Message-ID: <20261229155729.37d69748@kernel.org>
In-Reply-To: <179798696414.179043.4309114362920804744@kernel.org>
References: <20261220104733.891104-1-william@wkennington.com>
	<179798696414.179043.4309114362920804744@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 00:49:24 +0000 netdev-bot+sashiko@kernel.org wrote:
> > diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> > index 6d2fe5c2f3903..85e7ca356022e 100644
> > --- a/drivers/net/ethernet/faraday/ftgmac100.c
> > +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> > @@ -1447,10 +1447,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
> >  		new_speed = phydev->speed;
> >  
> >  	/* Grab pause settings from PHY if configured to do so */
> > -	if (priv->aneg_pause) {
> > -		rx_pause = tx_pause = phydev->pause;
> > -		if (phydev->asym_pause)
> > -			tx_pause = !rx_pause;
> > +	if (priv->aneg_pause && new_speed) {  
> 
> [Severity: Medium]
> The commit message says:
> 
>     Only update negotiated pause when the link is up (new_speed != 0) so
>     link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
>     and trigger a spurious MAC reset on NC-SI reopen.
> 
> Can that reset happen with the current code?

Fixed in the meantime by commit c69ce234438b
