Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841856;
	b=qeErjqrotsQo862LtnQEKSMIwzR5UH2gvWwmW5e9qDi5AHaRc37eQG1PzCOgZ+oquoyk
	 +CUALF30Qlmxnx9E68CgS3EbBGml8b3i70rxK7zyYdd/aOII6i7jMEPyIva2dVGmJ8oFF
	 1TijA/gVE4fTbUuF39WeNN7oNXiBxlzxi6GXYYTybAmWdFTer+AyBivMhS5jffFjRV10E
	 uuUrNQN02jUOTaH6CZRf3XEMF87BTpb9yh3dCYyUJ5dphMW4rioWAXgZtY+QJeHIH2pmh
	 1KwLY7em0zupNGoBkdHNOQTdRqf6Mz/gP2vKQZz7Wf+ukHudDpmEyHvfcQ/rrdAaRfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841856;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EF4npeXtxT3msSUyFhiNqdKdyuqCwKV8P/zGc8MYfF8=;
	b=VleCJQG640PAbUICwjdmbSf6Z6fdVj3wGNDTaj+SwwWKBvkWM3wUml/LWseWfgF68Om/
	 CUel3fpZKp2+WCchiraqPjEslf70Cl/6ZFeA8AzLU5NOYAjO6CHKGvBtR4S61ZVtftCM4
	 tKcsmo2mwvBl/lNoxLVFa3aNWJYxBCADdbCDfDYh5fWz8bi7YYGf3xLWwKCeJbFPwTcCj
	 Q6p//wXSRjqahsPiaQkDoLwS645DGZ2vAKz5tpvxsNcna3CtC3oHRQLy8IU37i91vtvxR
	 TooOgFL6fue56i5ufUlVhEy35GgPZwyYg8pJFs0CEThP70KvV5+edcQGshUCe1FoY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D30t1ZzC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C09606A684;
	Wed,  9 Dec 2026 18:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D30t1ZzC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1441F00936;
	Wed,  9 Dec 2026 18:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841856;
	bh=EF4npeXtxT3msSUyFhiNqdKdyuqCwKV8P/zGc8MYfF8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D30t1ZzC4heKzP9gj35nUvE0wcO8W2Tv+LUntvKddZVJQKUowG8YQUOWqa+I/4Bcb
	 cB47N1G+7VIkJRjpWeTXM8fUHGmqhL52kGgJsgQrD5x+w+vrVJv6ia3IcpQpHHsd0A
	 2bEp8gPDYe9PZ+HmSW7zMCbnNDhK5Faa3yhadeLSwvo4/0xIhgUE9FC875hUVFo/mM
	 U4FJmGKZjAJH25Fj/oAcWhKu9271M8fRgrU0CorLD1bK52KTtO9VhGwAX7KzJ/KVTc
	 i5vrS/mb6DNkoaNdQR55ngtJJ5Ia29gcWLYLcBowEtgjDZ1nZj6Uf3btEW2Aedbsyd
	 6BAEgtSBYmSfA==
Subject: Re: [PATCH net-next 01/13] net: ethernet: mtk_eth_soc: reset PDMA TX
 completion index on ring setup
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:15 +0000
Message-ID: <179684185501.3148.11968031571601709602@kernel.org>
In-Reply-To: <20261205172152.3142989-2-hjf3108@gmail.com>
References: <20261205172152.3142989-2-hjf3108@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "net: ethernet: mtk_eth_soc: reset PDMA TX
  completion index on ring setup" explains the mechanism but not how the…

--

net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup

This commit resets ring->cpu_idx to zero in mtk_tx_alloc() on PDMA-only
SoCs, alongside the existing reset of the hardware CPU and DMA TX indices.
Without it, mtk_poll_tx_pdma() resumes from the software cursor left over
from the previous ring.

Link: https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d

> mtk_poll_tx_pdma() resumes from ring->cpu_idx, and that field is only
> ever written by the poll function itself. mtk_tx_alloc() resets the
> hardware CPU and DMA indices of a new PDMA ring, but leaves the software
> cursor at the value it had when the previous ring was torn down.

[Severity: Low]
The code change looks correct. Could the commit message also say how this
is triggered and what users see?

As far as I can tell, any close/open cycle of the DMA rings on MT7628/MT7688
triggers it. That covers ifdown/ifup and the reset and recovery paths that
call mtk_stop() and then mtk_open(). The ring setup path is:

mtk_open()->mtk_start_dma()->mtk_dma_init()->mtk_tx_alloc()

After the reopen, mtk_tx_alloc() allocates a zeroed ring->buf, points
next_free at descriptor 0 and resets the hardware DTX index. However,
cpu_idx still holds a stale value N, so mtk_poll_tx_pdma() starts at buf[N]:

	cpu = ring->cpu_idx;
	dma = mtk_r32(eth, MT7628_TX_DTX_IDX0);
	...
	while ((cpu != dma) && budget) {
		tx_buf = &ring->buf[cpu];
		if (!tx_buf->data)
			break;

The loop breaks on the NULL tx_buf->data, so descriptors 0..N-1 are never
reclaimed. free_count is not incremented for them, and
netdev_tx_completed_queue() never reports their bytes. BQL accounting then
stays unbalanced, and TX can eventually stall or hit the watchdog.

Once new transmits fill buf[N] and beyond, can the poll also unmap and free
skbs from N onward before the DMA engine has sent them?

This patch carries a Fixes: tag. Would it help stable maintainers to have
the trigger and the user-visible effect spelled out in the message?

Also, the Link: tag points to a commit in a GitHub fork rather than a lore
discussion, so it adds no review context. Is that link meant to stay in the
final commit?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
