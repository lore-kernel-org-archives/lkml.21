Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771468;
	b=Gv6y92j0u/1OmEw0OkcQTr2MXCBo46AjCEnulFDq7KKv0tp4b+PcKmp9TFolYAZzyakl
	 proXgE1vG4EkSUjXwcHKj0Je3OqNEQ2MxZO7nxv3lWWKOj4NGYFdMJcBsy1lak7hQcg7Q
	 eg+d79yL7iwajwReyvRDomNN5obPCEgEsX0Ije1DtV7szKP0mIdqRGh7NNgPPezU2lbnt
	 poT/dUq0Xo0beKIhJScgsz5pei4MxVgE36osn5EM4OZIcewukqUpvqPY9qEMPiTb0IiVo
	 yw3lfRQfMIrUAb2sPhFUspGb17nnuTVdZdYf9lgjvSa59H3QWHIwo/holEbPKSeZfig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771468;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=y2CymURSUm5HV7whqoBPDhAzjvY7Y0xJIWa4XIEyhzk=;
	b=a9XiH6AtOwMkMP7u8L45dOTE83XivnlpazkA5731Ig7z+nKuLskstTIGmjM2unIYQxkr
	 vOJP8HmwsdQTBAd12ZIFPWrpNykEPrZh5JwdBkq5TU7l0PR5DC/u+246a8RSbK515F6uu
	 0hrZRKeMIlwfIzhOBrJRWXAe2FqvFrCb4x5z0AHEMJsKopt4DWeh8BvuTiYeoKJJ7lp1a
	 QyJduA8ZnPfxVeFCh7jaFmwmrloTqR8zeMz4ACkZB8fzqDS+xplysWceMH93eM5mbQtr3
	 afdityiVDW+ggKbPtLVycBzMXcXxsNHlSSOxzs7WShNmbofubMPWI6k2aEI4XrDAcyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=xoyyU7LO;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC24606A32F;
	Tue,  8 Dec 2026 23:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC24606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=xoyyU7LO
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B136CA167B;
	Wed, 09 Dec 2026 00:11:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796771464; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=y2CymURSUm5HV7whqoBPDhAzjvY7Y0xJIWa4XIEyhzk=;
	b=xoyyU7LOsXOS6tDcU5GtUqpd0YHNHAd2j6FUczFcrEQ++W/ly1sX7Lumf1nJLD6ETiTqXZ
	1UbrYxD+KnpY2e/WNcu695QHvsAFeogVkEYAinjVej/ZCGjU0OgdjlaDey7wgTF/XwwU08
	VdDxiz915R5fj1ZtMcnBSL8fXvJADkhgGVCwtvA+hN72OKlMvsQXuoMySUfIrmM2jGmLIF
	kmZ1PNMLpjiivs/e6POLr2vSR1YbTVAmn9GzUBD3RNqMNB2Mmeh/QZCw581oDr0EL+cZD1
	Nzjdsz5yru+vrPGDquVrlYbtD2FWhnMhJbSdr89lkdSY4qI9rqyPW0MZzpYwKA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:11:01 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Harry Bit <idleassetsd@gmail.com>
Cc: theo.lebrun@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 conor.dooley@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: macb: subtract TX ring DMA base when
 computing TBQP index
In-Reply-To: <20261208160357.61923-1-idleassetsd@gmail.com>
References: <20261208160357.61923-1-idleassetsd@gmail.com>
Message-ID: <434aa25307e5272bd49344b5ad03d22f@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Harry

On 8.12.2026 17:03, Harry Bit wrote:
> In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
> descriptor DMA address, not a ring offset. Dividing it directly by the
> descriptor size gives the wrong index unless the ring base is aligned
> to the ring byte size.
> 
> For example, with ring_dma = 0x4000, slot = 8, desc_size = 24, and
> tx_ring_size = 512:
>   queue_readl(queue, TBQP) = 0x4000 + 8 * 24 = 0x40c0
>   tbqp = 0x40c0 / 24 = 690
>   macb_tx_ring_wrap(ctx, 690) = 178 (expected 8)
> 
> Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.
> 
> Found by code inspection while bringing up Phytium PE2204 GEM (not hit
> on hardware). Compile-tested on arm64.
> 
> Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is 
> lagging")
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---

> [...]

I ran into the same issue on RP1 (Pi 5 / CM5, 24-byte descriptors) and
added an equivalent fix to the Raspberry Pi kernel [1].

[1] 
https://github.com/raspberrypi/linux/commit/65e933d3e2f0a90aeea5931d841de32043a572f5

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
