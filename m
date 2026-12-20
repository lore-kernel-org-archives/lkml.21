Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727910;
	b=kCl85jRTpVdelBLWwiGo0Vht6GQsrBKsgld9/OcNl4zDXciCD5425bntXCZOQTsD5UUL
	 Knh7MKefbmyUqOasTLqLPh8qHeF9xqo5cTgVnzkAKlpOWEIrKy6TZe7JVExd5ASDsPEqZ
	 4GOQXYK6+o9XOdYVe6GiL5KZpvSvI6qU2fNzqU/NPU0kyYsVUzDNa2CMu2GEuDi9HB4W6
	 NvKERWSciWrAXI4nLrQi8EigdZ5IOirWF64nZbWQD3n5EX6fURLJsSQWB3QoCbXg0GpzH
	 TsTKhZL/JU69LrCmqk32x7Pkc5zUVJoxeSxb/sLB7moKPALlGmAHZZmEaaAxSCdv8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727910;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uM7HSeEVCFNmvQB7e2YguAvFTnZtjxXT8XpTHttZ2dE=;
	b=gSzb4P4/eqsjGRdIhnTxaZdqQYYmvkrBVgPqbqlKdajrgg0K3jlwPnOl/f8LyXLbdAHf
	 WpeIkrL3p9jxcnACjz/62jceqGVH5iDXk2wA/DsoEUiS8ccj29LdYYXPCAyWjc3JGJgiE
	 BtM/1am2KG1urloWShR0UC0FwZgtjR+uIC0fgZCYCa+x2UkXOPTd89y4b528Biy2H25AJ
	 rJ0zZTqV7AS3ag/1A9ptjFYIPKVSSdeeWI2F5qDZbAtl3OpEr4J0VDII+nj40mc3T/Qyh
	 OUyvNidq+rEjm4qXHFCvAJwcEDbg4BOJGrX+ClKU+hzCZCBU4Xa5o4ygOOn7J5lagng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gwo1L5Fq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA60606A32F;
	Sun, 20 Dec 2026 00:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gwo1L5Fq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F4B1F000D9;
	Sun, 20 Dec 2026 00:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727909;
	bh=uM7HSeEVCFNmvQB7e2YguAvFTnZtjxXT8XpTHttZ2dE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Gwo1L5Fqav6+IVqek/4YTnyko9QIibBBJ4BVjW50DJLkhMWhWPB+VM2sWauw1awaT
	 2sj4p39s1UFbb6AkOn56/00B9UF2nqrYe4jykCJJiZW5iLrSsLDNy4ZbYthX5A1B9C
	 bnCQjYBYEkaFxlbi0kBxTUmRk4zO0NFmIWT4ljckOCqXuj+zSgGYna74QoKhX4OC1Z
	 x5OnzEUW5Gd086+UqpKtfAu+5IRp9VItrmj4xjuehhJIW8cMbbxEfmqpFKRmXpFLDm
	 OP2SFMgWuY7zckTXAAgLvM8j82gGDUE7GMwsm0GC6X1rMmYqqC9Pq+r3EQCkT9uo79
	 a6gnAQZQCC60Q==
Subject:
 Re: [PATCH net-next v10 1/2] net: ethernet: mtk_eth_soc: skip page_pool
From: netdev-bot+sashiko@kernel.org
To: sandeeph@loljews.com
Cc: netdev@vger.kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 daniel@makrotopia.org, mason-cw.chang@mediatek.com, frank-w@public-files.de,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:51:48 +0000
Message-ID: <179772790848.3147.8013755229818609632@kernel.org>
In-Reply-To: <patch-9b7210778ac5499368ba933c257d0f9d@loljews.com>
References: <patch-9b7210778ac5499368ba933c257d0f9d@loljews.com>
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

- [Low] The subject line "net: ethernet: mtk_eth_soc: skip page_pool"
  looks cut off.

--

net: ethernet: mtk_eth_soc: skip page_pool

This commit adds a ring->buf_size <= MTK_PP_MAX_BUF_SIZE check to the
page_pool setup in mtk_rx_alloc(). Rings larger than that fall back to
the existing netdev_alloc_frag()/mtk_max_lro_buf_alloc() path. With
current MTU limits every ring still fits, so the new check only matters
once 9K jumbo support is added.

Link: https://github.com/mediatek/mtk-openwrt-feeds

> net: ethernet: mtk_eth_soc: skip page_pool

[Severity: Low]
This isn't a bug, but the subject line looks cut off. It doesn't say
when the page_pool is skipped.

The change only skips page_pool in mtk_rx_alloc() for rings where
ring->buf_size is larger than MTK_PP_MAX_BUF_SIZE:

	if (mtk_page_pool_enabled(eth) &&
	    ring->buf_size <= MTK_PP_MAX_BUF_SIZE) {

SoCs that support page_pool keep using it for every ring that fits.

Seen alone in a shortlog, the subject reads as if page_pool is being
removed from the driver. Could the condition go in the subject? For
example:

  net: ethernet: mtk_eth_soc: skip page_pool for rings larger than MTK_PP_MAX_BUF_SIZE

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/patch-c389a2c7359fa031d97b153db89af4c8%40loljews.com
