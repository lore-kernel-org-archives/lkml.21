Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028120;
	b=ApygQXvAHwn5bdIczc3mLvEkihBLP7JrbHEEwoYuJgBFs/pL3hW5cx5AB9Ju7swSqjE2
	 U854S79JrXUU/ime/Cvz+E2Zr+k1kyT8O8wI3kXwoc13jIe0BfbAEZK3nY6kO+nG187t8
	 M7RG+lq49/ofarczpGDfGAaJO7HWhxMzG3N3lgaK1EVNeM8yZD2oXhU+boYH3B/y/hQUq
	 DWFuve6sD/xpwywUJBGadoXW1U8OCGF3pq0I7xlCVDlj+8FAWoNb0EtZ53oZ1AhROV/SK
	 wSjXLAnhqFvlZn7UcwKDxTQx7BYGvdjKGpUHcXV+hURJmDq+sxbc/BBWOMelx+k559w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028120;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UX0DujLYy7nE+BAJs4Sb8ab8Ju0rt/kXkBWo2xR/xyc=;
	b=FLFngb4Wy0l/BaQZmAp9a5o+fA0bjwYJI1cjj73F+iVhIcr0FHfdvjSzBoaMzbeoxYwE
	 kZmjYSkibSjajfL3w3yhalUPIiiIWk9vz7lbYtPLkRtMwEgra6VNpqaeyGmRw/EJ2ADUL
	 NGEJutqt7ICPPSErg99OdyKn8dt29S0gXWw/eHWJFYirBxP/yNtYB2Uuw+dYMsT0H48M0
	 O+k50mdYOuTMwxaEBS+gDPWHlQXo5z8WJp2K0kfUxKHoRPhwXaeYJiIQ0x9Dh/PkJJf8q
	 UsVlbuIfJZe5c9x7f4Ig9h/pVi2EmiOmPYiAIEu/DC+68ecfe8iMdCl7yr2AnMnkOgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhRCXQX0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7EE606A31A;
	Fri, 11 Dec 2026 22:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhRCXQX0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028120;
	b=apNCXbC+W3lqcAA+M+3uBTdtsFRXk4U/+jp6vYtgllHwFLpE7tKrD9mZWYtckiEEDyGL
	 57Q5yJ1cqpFo2waYt1JaTArKQz2b0owozxZ5wzbXkvVEKKgGjgVZ2fkcdAM01MTKAFMXk
	 Jl9BgHXqZPzt1wKZO6HFHvPpxSjWXQHrQ9Wnp/Phqeb2yw5R5x0Mo+CRO+9C5f9YpiqHW
	 CHQuKVniNfQRkK1gef3UO6Mk6lQuDFRkYYXBNGBk9Iy2fXgmVyRSui3HfUANg/kNlva4i
	 cPZ3tMetNwyo8fqx/fkCL2h3pno2iWUVVU1Z+IuU5v8apPRvyEk54pv+ZnnonmAUg3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028120;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UX0DujLYy7nE+BAJs4Sb8ab8Ju0rt/kXkBWo2xR/xyc=;
	b=QsAo0fQLMzntHMR/ozJWks4e0Xd05LyTiDQdufZPWwBPH5vzO1/slac8/wLLv8IdvlYx
	 /zq+CuvLbti3L/cx4hzrLn/QlzsGulGLKf3vedvKKaDhb7Nr+EcgGeNMAIJPNZfn+zAO+
	 3NUX+PyG1ph7Fyq8jyCNK+Y/cMp2qrele6lfK/PiW///E+gc0fSg89+pDooIt0x36T4V7
	 5+szEwC6PXjvjp1zavk/zKLbBOCxL7YpPAb1+5vpDm07Xu8JoWE8jBFIe0HfStALpIKDO
	 WS8YGcG1Vi2xj8UgBSO1hSmV3K1CJKMyywGFREZ+Y44BbM6i8wY6aYoS7RPL3dUsW0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C58F01F01564;
	Fri, 11 Dec 2026 22:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028120;
	bh=UX0DujLYy7nE+BAJs4Sb8ab8Ju0rt/kXkBWo2xR/xyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JhRCXQX0doaIfrNRAwFoFWNv2V5Kc47xi39VdW7u2BVZQ7Rm1z6hfGRHmKuJgx7ag
	 IiQOoB6azkHGWQm2Fs+TcTxGM6iIsLZaokM7tRmhwnOjkA0MLzC1LcD5g9KTiNHKxh
	 DChkYgD8J82j686AishcE2XQu4MB+joPGac6oonfqeYTtWwrUyxhra9s0Lu2R3jyZ0
	 Y3zKnwTkKF5e/cFsUA8Og3Z8hz2s2IQXj1+pPjs/8Nndgymfw5ykVFEngzDLvJDAu3
	 /K2oLyMlXgqkq7T+iiPAecECAoBE22R5WLxZBIgCyOtKduVKD+PJJh8Qkq5W9mY/wC
	 HMLogkA+og4ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E65C52B32;
	Fri, 11 Dec 2026 22:28:39 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:28:37 +0000
Subject: [PATCH RFC net-next v4 1/5] net: ethernet: mtk_eth_soc: honour the
 RX checksum feature flag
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
Message-Id: <20261211-mt7620-ethernet-rfc-20261208-v4-1-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797028117; l=1213;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=SC5Hx4ZR6CE6uHTASeCvwKDfUGRMfYGM9AXHpFysF3Y=;
 b=jzjEONYp++K+xLM3JQOgGhun0p/EvVX5KEh3iuunlULMrYbNhIev6+sYbyqAhP2kpAwYW4icU
 ATrgnp2qKJAA7geCntO1XMVQfzLD7EHTTK5vOqq0e+R8YHgWpwe4+2v
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_poll_rx() marks a frame CHECKSUM_UNNECESSARY whenever the receive
descriptor reports a valid L4 checksum, including after the user has
cleared NETIF_F_RXCSUM. NETIF_F_RXCSUM is part of hw_features on every
supported SoC, so it can be toggled, but turning it off has no effect.

Only trust the descriptor bit while the feature is enabled.

Fixes: ee40681037c0 ("net: ethernet: mediatek: add HW LRO functions of PDMA RX rings")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index ba0ba0e89309..4d2baee8a645 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2387,7 +2387,8 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 			rxdcsum = &trxd.rxd4;
 		}
 
-		if (*rxdcsum & eth->soc->rx.dma_l4_valid)
+		if ((netdev->features & NETIF_F_RXCSUM) &&
+		    (*rxdcsum & eth->soc->rx.dma_l4_valid))
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
 		else
 			skb_checksum_none_assert(skb);

-- 
2.53.0


