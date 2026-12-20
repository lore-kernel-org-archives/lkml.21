Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805048;
	b=PsA3C0iDuAmsvMcQLAwiX7aXiy5ypiClrO3XuuHORGhLtPXpT/3fDRQhCtnTdAB1ukkm
	 BtpdImTQoRy2jfxjJv0BtDf00ub2xokLmS3PGRnQe6tDVPA/1YPF0FMBr8zpPJJ/wpBdg
	 08li0TyNZnKgtSoQJzJS+fCaMMeM+llO03Q21XOEmc4nJNesjaWB8kKQrBIv7eDK2I8ML
	 ezs/1Xwsbt/E+bmYIYb+/c1PXqBB88ckmgnIlBiSZd8YrkPg/iBpX8Vaf3sn9QztBCzli
	 a2ko3HVyptF3ja7QvlbjUIYSLIiE/suh9VaZ9ZdERehAswICH+RVPmmpaZL79uO1OJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805048;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=fa8MgyiluWpaJRMrZrErgr1732rbSAEpPgq20ZVWHsE=;
	b=govOrJdA8ZifKAOTDs/HNqAFtJFZcnxyc3ytNQ1Wpir8lo1EQ1amoHe8xxwL9YAn2YTM
	 RSbw665UCefCGI70KW1D4rdD7XxbIsXg17OM0igXrPIFGGXDuZWlCvA6+j5MrmUQCocnb
	 lA6U/e4U9IzhLtiVvAwHl6383FAIda3tM8WRWEBfdl5fw3Q7n1IKHFhYSUuFMHepFV5oa
	 HBxww8MEF7E804mKNXhBijJ+8gMV65kqSQsByMsqa9/d4XddJ5pQZ58Vdws1IyhqR8zDv
	 2hUTz2u+IKMHSu+ji223ZrX2sPOezWUZKzRvFXlRQ8rZhMJAzMAyFrov8OfyrJiIj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LHphv6qM;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E934606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E934606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LHphv6qM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2E4681A1B66;
	Sun, 20 Dec 2026 22:17:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E747D6088F;
	Sun, 20 Dec 2026 22:17:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6E1F9103C1264;
	Sun, 20 Dec 2026 23:17:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797805037; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=fa8MgyiluWpaJRMrZrErgr1732rbSAEpPgq20ZVWHsE=;
	b=LHphv6qMOugt8r4VZcBVHrJWnp+hayNK4e8YlvmfKq13ybXstlUeDvTdvRuw65ztXHGlmT
	POMMknxHbFcqOhQuhh8LQ0ubaFWq733NIB5fD/UMmUVOUSW5Mh4T0RdG5IvlIFEdD+xfoz
	CSCR5/w+Mp5zqQwe6X/tfon0gTPe1RtVfDxTSb61i/TVe7tdjUiVPMzK/ZM/221DHs6BoI
	XARQBSrLgRV44mXx8qYFAg9/qIff1zQA6AK5pAdBBFApHmLl2ZtK0YOHGrbirHkhZIG4ma
	xmcn4jWWI7ek0w7bxS5j6ERPrMTWQ1IBinI/nJ1JGuZhwWsBL/u9s+F9z1ICbg==
Message-ID: <4b41a35a-adbd-44a0-91af-45807bd401c9@bootlin.com>
Date: Sun, 20 Dec 2026 23:17:09 +0100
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
Subject: Re: [PATCH] net: stmmac: fix TX ring use-after-free during XDP reload
To: wen.yang@linux.dev, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Kurt Kanzenbach <kurt@linutronix.de>,
 "Nazle Asmade, Muhammad Nazim Amirul"
 <muhammad.nazim.amirul.nazle.asmade@altera.com>
References: <20261220194515.141565-1-wen.yang@linux.dev>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261220194515.141565-1-wen.yang@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/20/26 20:45, wen.yang@linux.dev wrote:
> From: Wen Yang <wen.yang@linux.dev>
> 
> stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
> still up. It calls netif_tx_disable before stmmac_disable_all_queues,
> hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
> or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
> stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
> dwmac4_setr_addr()/dwxgmac2_set_addr().
> 
> Move netif_tx_disable() after NAPI, tx timers and IRQs are stopped,
> and wait for in-flignt XDP redirects before freeing the rings.
> 
> Fixes: ac746c8520d9 ("net: stmmac: enhance XDP ZC driver level switching performance")
> Signed-off-by: Wen Yang <wen.yang@linux.dev>

Interestingly, this is the third time someone tries to fix this, hopefully this time
is the one :)

Adding Nazim [1] and Kurt [2] in CC, please look at the sashiko reports from the
previous submissions too, see if this version with synchronize_net() makes the bot
happy. This looks OK to me.

You're missing the target tree (net) too, and I'm not convinced this is the right
Fixes tag, Kurt and Nazim had:

77711683a504 net: stmmac: ensure tx function is not running in stmmac_xdp_release()

[1]: https://lore.kernel.org/r/20261105053916.22353-1-muhammad.nazim.amirul.nazle.asmade@altera.com
[2]: https://lore.kernel.org/r/20261022-stmmac_xsk_crashes-v4-0-15c0c750bb96@linutronix.de

Maxime


