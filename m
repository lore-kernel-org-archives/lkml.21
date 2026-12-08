Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743863;
	b=O/qE7LwcvfpfBwQg4RzrDAwEi7vKAIca4P5D4tkxurEELUUnvR/WVsXJ7UgOqHO7hvKc
	 7XcuyAntDdLJLXsjC89ULNLHZqL7HwlufUJri7AoeGHlzOGPeQLZjmoFlHSKHVFHDZZDJ
	 om4nSqIOQXGKjoL3lfJGlFNoVtof8Mwl+2JXh+DSGRncwEIuC8p+0RfnpAUMVr4aQdSAi
	 sIGpMM1Qz8JqAIQDM2aZyWP2sN/LdX+vtW60Y4+Wz9PwPeRfnpbqgWOyo8pVUw9ZQjMxc
	 NrpWQQI0TO4qJBGdoFimzKygb4uXeC2bDCvUgAbGoSjc+JsxRXijBwQU6DjPgY8qqdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743863;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8EvzKDUU5oUbaLJeMF9VKcw8rsQtyq9hUeqf/GVUxdw=;
	b=YY8a1Hk7Z2UAThP9tStAyGGGmpwyB4n+F/xVJrG8t7g64Mqbxh7hF+ow9oMx5DcNuer/
	 m5WDiNuqdhpMpSOMBdJrHXJQjHTqGfbJ+tThWOBnQ5nbQNxP9ggXY5TsmNY0t5Cl/03md
	 W2p/naCDyOMcWEEYz3COtIk8jVB0WUc8Akqdv95C1TvViDqdZDQqudxtS6glMCIiT3Ad5
	 U2IuhVhKYMekmsV3jU1YICqK8uTxitcB05xGLQwJInp/5oqCU1wrx4lk5jlF3gx3vTROE
	 22Xa2NUCxmRhMdMzu0QZdZ55lNkdz+8OaiZI+Ez8doNb8nULEhZASz1x/UY5bVske9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me2mC3nY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A324D606A684;
	Tue,  8 Dec 2026 15:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me2mC3nY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796743863;
	b=YMTu7YRIKxCNxJje+xnjM5lAuLRtPwFmnvy52LWaLjXB1qqVc94gqHVLvWbXLs2D1Xo4
	 /FsVRUukaOVSEd+JBPsA90eBUc8mtefPqIcbOQy3Ls0fMTLt6YtRK4Y1J9mBPaJmANzJK
	 3j/nxE0pEZ4btvrxeDXFI0ly2RrTMdSAUb/kfyzgdZDAEtgIu4dzqXsBjIaVYVy0XuYNd
	 eun1Vq2zJ/EFJ5u/jfs9hxmOYjlwHulB4KLmvyFlFd4ej7E6Q/9QRoOAiEuzDLsZSr47F
	 0VS1L9fY1FppGV4nPuF4nS6hlmc3r8jf7TmW0ZfAeus76MA/MKngoN/DTGyr0MsOGOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743863;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8EvzKDUU5oUbaLJeMF9VKcw8rsQtyq9hUeqf/GVUxdw=;
	b=Xa/H3pCND583uGNO5CDkpoXBXhRvQaYvxq5tl1MG/FbEoo4FgQhADXHBbJVpklqee3N8
	 VIYHtbvMDzgB54N6xHLVYNeJhDx/ave684iD3/TE9O2fTIVU8CT2M27fA2qObkBuYVnO7
	 Nn3sUkNmiGfA0oZE/wQELTfM7xYhxV4WJG2gHc6RTndMuWpO7jF3QvNvQ2+oaWp+dyJ/x
	 xnSicH727W7/eJ5m3PFsF2FJVNddwm6kXqshER69MWbdHVUOMXhHJJ8RJtoYBxKW4i9eS
	 bC4sC6lZVge6eRRT5b13goIWfNP2bzt4qV6RYH7C08ZOW2inPG5q8bSgHV6HCmIoTjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 611A51F00936;
	Tue,  8 Dec 2026 15:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743863;
	bh=8EvzKDUU5oUbaLJeMF9VKcw8rsQtyq9hUeqf/GVUxdw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Me2mC3nYpEuT8KSQIDJrs0LAHf9KuVMdQU7e6aIjKKYhPZWWVX3ydJ9L27FVA2u58
	 M0/ySWuYxpBBE1chj29pe4qyEAOEM2ryyY1zuKVYNGlH7cXzbErK99xcvBhL4c13CG
	 Eu0JWpeJnqnUCNtMSYEQoIC5hzqJqgepMS1Cx0qeui1WK/FstaeJLOBbdsAEaXt+dD
	 BCPKvPVqQ5aXZeYGbov4ilT+tfEisy8H1wkRrWKdSkTFIWHFOSp8N/LDMEGr05mZne
	 miFLUv9+DuqNYfCzzg2W5Wz/hZv5598prjUccuJXgVQzhVpATyIVzXLpMpMvKrxK5V
	 UQ3lSCbGpJZwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E14A9513A8;
	Tue,  8 Dec 2026 15:31:01 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:30:35 +0000
Subject: [PATCH net 2/2] net: ethernet: mtk_eth_soc: do not unmap completed
 PDMA TX buffers twice
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796743860; l=1728;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=HCeqwIW2AUBAJKoCgQ45s9xRgAJWAvsQt1LYTNSQH1Q=;
 b=VDjUBHl4T+R/4ddJmNPlZ46ObxcthNrQDE+YRTWVEGeVq0qyFB7wf/CNh5llsfjhYeX2YmIRx
 V1sMLVpDqAkA6LSw/9749GsbF8o/SUkfCXLOZGwAvvopMkaceitrOGp
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

On PDMA, mtk_tx_unmap() decides what to unmap from the lengths stored
in the tx_buf, but only clears the flags and the data pointer when it
is done. A buffer that has been completed by mtk_poll_tx_pdma() keeps
its stale address and length until the slot is reused.

mtk_tx_clean() walks the whole ring when the interface is closed or
the hardware is reset, and unmaps every such buffer a second time.

Clear the lengths once the buffers have been unmapped.

The lengths only exist with CONFIG_NEED_DMA_MAP_STATE, so this is
limited to configurations that keep DMA unmap state. Found by code
inspection; not reproduced on hardware.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index afc92e39c5fa..1d60af957d1e 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
 					       dma_unmap_addr(tx_buf, dma_addr0),
 					       dma_unmap_len(tx_buf, dma_len0),
 					       DMA_TO_DEVICE);
+			dma_unmap_len_set(tx_buf, dma_len0, 0);
 		}
 
 		if (dma_unmap_len(tx_buf, dma_len1)) {
@@ -1439,6 +1440,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
 				       dma_unmap_addr(tx_buf, dma_addr1),
 				       dma_unmap_len(tx_buf, dma_len1),
 				       DMA_TO_DEVICE);
+			dma_unmap_len_set(tx_buf, dma_len1, 0);
 		}
 	}
 

-- 
2.53.0


