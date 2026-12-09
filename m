Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830294;
	b=gkqbIYBZAt+CHRWsxz9H1Xqx73SNsUBkXqxgogLfEjB8aX5X+DfG4Q5xpYlRto+F7QHq
	 xK0knDLHfddxQTLis4lOs7msbTNFOpNLYE6UEMWb9PPRtPZrBI7n6u5+21XG53U+iPExy
	 K01Mtkz8Q5NiHhMa0hEwM9SxfIDPE89J5dOiYVHObXKKH4LjMPLdivSZaA8BcFmAz0Rd4
	 CxW5MM3E/FKfVH91pFboblE3kOVZb2XRe90PY9wFX7rvI6Um9TSYxvqF+Buj05RyNgfBq
	 +Bb3pOHJ5/ow/G0zV8ST5zeF3qxlyaL/33ANsrxu7v/NPgaea7BgbAzbM3oPGQ2zilA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830294;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bhMrGuHHN9OwpqIr8fwfn4sLOZlJD5pcXSu9tv86rug=;
	b=0W5kARKzkHDS0S/Kr18VH7aykQHf4OPKZQfWTsR6tJm79lMGicpeUFU5G8G5gudbnOv1
	 iDXUgbmXppwFZECJ4qJjKqunBLkg1Cor44eDluk45vjfKAPNyZ49c1ignPFIu3P7Y1liP
	 8njy9LG9ChdiL8xx4aS8mEPS0ohNf8BS1O4n6Zs7U0exT8O0RAkqcmtCvdFVFHcBaDfYy
	 kDJpKeZWMwmUoztRp+Q11oVXNNYtaRDzQIoHYJaLgHicqbDxmuXwKnlaVIABmMOyBfayz
	 0v3M1fGkkwEiCXDSN2tJmaR1rHbCpQC/QR15zn91S8yNGz7st3yE7qLyzyrVfbMksSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCOdHzkw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A03606A699;
	Wed,  9 Dec 2026 15:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCOdHzkw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796830294;
	b=haVguqxTULnd61R2WSrX5iDSwIEioqM4N+NdZ5iCdQS2XkrC1T2vq1TFUSGuGqYGEnTt
	 GYShaTnnpld4hCz82LnbZn2CfRTeuyCKzU/NXUh+sVhfiuwuYdwb2N4rvoX8DLOyLlQIS
	 wQ7drxBzTMtjMUcMVupeyhDr2wZvs8EFLS3sgtz1l+ruYqD2dE3Bp+gXLTK991ZlvwpPk
	 j+7JMeLR0sp/kg4iuymlE6RH4YRT/RjsmO+0U1vvv0KMbdzsuZROBfCQxI10fzUAHko/i
	 jZ2HK7bnAQQaCx7f6cRv10P7+fozTdNeaGCNDXRj7R/ZN2lJmWS6c4jza7wpTb981/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830294;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bhMrGuHHN9OwpqIr8fwfn4sLOZlJD5pcXSu9tv86rug=;
	b=kjb/CS9KSu+cnnUeb26WFk7JKbuHg0Fo3kzx1S3DdqqR/ltUabTF9AtEu9gk/NJ1eNGd
	 QqMNV7Dr+wcZGPr4bN1AgOS0FLkgix/rfAslJWKZIM+GyVE1wYWUgYzidq9k5KJZJlDjO
	 ZzgNBqUMc59tOWL3RkoX9G73hJqKDETGWjF6qUf+oqDjR9/zdL8ZSJcUg8LX61OZKpeR3
	 COqZyb7rUtvqskHEa+CsD/XLY1aPB/JuxhA9XzU7uXXjodgl+7tRyZIEXbVGGDr1Oluus
	 3I4i70SZN480jKwZYAKgXe/Kwa/FtcIVtXR5iBK0r7Omwb5t8asyeCMOuMsEdQlAz0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9ABC1F00A2B;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830294;
	bh=bhMrGuHHN9OwpqIr8fwfn4sLOZlJD5pcXSu9tv86rug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dCOdHzkwKSgQRvkHEZzE1ivxC5E68a0mmEU5tiZWQuWaFn6tghrBQL1/SrE/HkbCz
	 /n2e3HmcCy3GKkTwLZM5MOzIQ81gpgq3CIahkKPjthl+DLNyQ0nyXdCb4hsdvxMU9Y
	 xQd7vNLW0gB3Dr03nrkOykNu77TfUPbdBTWtXeM/xt2rNukQb/5y9ZE0idoUmFx3Am
	 yZPhb4v9IpL5FkOKLDA+KWQwmX4DJmRl8krofRDzYlpwAd3WFXEzAL9HoGTTicyHHF
	 qQW7LpD73oHYgtyAf4oH4SKFE12jE4Gd1kXuYIW2RCbT+Ou1EHVk2vtdz+Hzddd8e/
	 Op2xCSFWsUnCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35FE651A02;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:31:31 +0000
Subject: [PATCH net v2 2/3] net: ethernet: mtk_eth_soc: do not unmap
 completed PDMA TX buffers twice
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
Message-Id: <20261209-mt7620-pdma-net-20261208-v2-2-be0ed4f7627d@gmail.com>
References: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
In-Reply-To: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ho Jie Feng <hjf3108@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796830291; l=1734;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=XSt9rtMOijMW/KNgqOfuYpUci/3bTEv/GkDlGoJWR+E=;
 b=ecg+xClxJzFrN7NvbFGkR+Ys2DMmel/sn8i9RQBuoGEwQlcsYIRQps02GzUOUcG4RO2LZo5RA
 8xTRXt/X3ogBmh3KpiVq2ufryNQhE3Hsn0XosOPNJr1wq/s+IIp5ZnI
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
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index b857bc437a06..3a8a2bfd3552 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
 			else
 				dma_unmap_page(eth->dma_dev, addr, len,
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


