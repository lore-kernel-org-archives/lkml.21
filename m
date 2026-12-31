Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741704;
	b=iHzB6z00DTRl4diROLaHG2f/f8L8HybpEZI5ZIb06PPEScEsgezXNWQQce9PxqQt3Zvn
	 BIcjPeUmrFcEj5DUtdngilzY6J9szMSZkzstCkQxHC0KmJTkSJTm8I7QdiNA8C+/FSvp3
	 0mM2sBgcgPMRtmEsgCcJWUVKfPyxyRDx8+Fgd3LXJmfuJxCNpWsrXzucU7EhKdwZiVhgB
	 f6UG6Qg2871SMitLdOAVE4a3PZH0VqKCKeu0/dHRrbqFLR5LrqL//AfJCXIg7AXyqZLEW
	 ybQK3DLQFwquYIqJjO56fn8ceqK6lwQimfjBYRkmgLHdnewC7NhWtF2j2xm4I7mbTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741704;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vd7c4StS/IJpExdh3RqXIT5c8pTVl7EYLHip65EA/wM=;
	b=UtGgaOubhrD9t+xTZnPRSWe+YFkCcJ25zoKxx17IqWl9FAMRanrz/kxszQK5/DXDdQqM
	 gKRVV1xVXnxQBRsnRCaAK/IEM7zNY+hpQySPZY2tbHv5hdXP4KGsUT8kP2hq0SWAbLJBA
	 Lk6tlSA+Tn1Q44dDlsl4lSMnBwQ96V0bY84+VkxRqNjVGACEAn+lfgq/n9pdYFn41EL0o
	 uMXpe0klLd6xXk8fFVlcPOjjAJw9ghvOLyFddp+KaxKeJAjHxiBTTGiw2xrVxXZ/r1hwx
	 uTfp91Fb3wh6Cqf1Rfnhl+olLqksi7XdHNZ9DAf9uoS2EU7zNAmdELnSVg5iUZE0AhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UslyWu4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20111606A31F;
	Thu, 31 Dec 2026 18:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UslyWu4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670651F000D1;
	Thu, 31 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798741703;
	bh=Vd7c4StS/IJpExdh3RqXIT5c8pTVl7EYLHip65EA/wM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UslyWu4NbRHt1vn3BeqaBgNL/mmS1vf2emlqM4aDZJXpfb55MS5keIfadorMreoHy
	 4QRiQGFKFAL21BVT+ab04EFk3Fe9xG0pFiLJqYTtP72IAUcu5m4iQEagtFCaXkx8wr
	 iVqtk/9VIzUUKYc2X8x8yus6U6LbVpy30IRRd2irEoez4LtwSyiD5whrmXfv/Dlh+V
	 Etew5Va0/WaqpGh9vU/DfVMiOD5cWyUS5XZ0OGWUw0qPrLaFredXTEkrtbDt8VU9SI
	 1DzcmSNe1Ztj8r3ST39XSrKCGjkZRpdQtppf1sxm9dqgyMxk67VunHms+LZzMxNMYY
	 qLsntZFtUyqdA==
Date: Thu, 31 Dec 2026 10:28:22 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Finn Thain <fthain@linux-m68k.org>, Geert Uytterhoeven
 <geert@linux-m68k.org>, netdev@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: macmace: free IRQs and DMA rings in
 mace_close()
Message-ID: <20261231102822.55dc8de6@kernel.org>
In-Reply-To: <20261231073810.2236865-1-0xbeac@gmail.com>
References: <20261231073810.2236865-1-0xbeac@gmail.com>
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

On Thu, 31 Dec 2026 15:38:10 +0800 Yuansheng Yang wrote:
> mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
> and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
> them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
> and dma_free_coherent() for both rings.

Please stop sending this. It's an ancient and likely unused driver and
you can't get the fix right in 3 attempts.
-- 
pw-bot: reject
