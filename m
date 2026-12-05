Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491343;
	b=CGjWkY7HDMEIzy0JW2UT8JmB+Rgi0j5PMyy0ZLuLJur/vkTQh5n2g6LPDgYgCfDSksLl
	 HZn4kzIxM8diDR4VX+ntunE7vyNRozMhXoW65zcIGKHL5k96USnn95u3Wr3jctsuGZj85
	 /zyxXWfhH3iy/RBxA04yIsvTTOTUDyCaTfMBtjfkbRu512ewqJ8iJFi8c322wvCeOXkq/
	 FFqwAYj+8jfrO/SQTWSb6J90zIzRQMw+fmnvjU+kOxsODxzoryDlUvTAQ+DHKFs+wGXm6
	 2UZHmyUsoMxqju16oiyr9R5FGV52VL5bVvt3MGp7x6519ShLGoFl5MBHjPV7a6S1OCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
	b=HaJTwet0vuq5+efyDxVnSudMAPuu68+NjRZXxiQ8XRSfGDFkW/yEg+BKMaRjr3Hn+opp
	 C697fFmUTu/URacZuK9gsLRyeCSz5N/OzZRB7r/Q+eNkU2BQa3Jq8FD88ppHkjmj9ZTdn
	 RRSbf2yQmFi9zWeGasetOISDAZdSxQPlA4lLb0oRb9KKWKhuJt+sZn7iziCQVo3/zzmJh
	 dN8Nuuons8Ej30pQsVEYMkrcDox2k3a4vmjiUSifb+w3FaK+/P3cGsi1UYz0t9NlPFP/N
	 dIrROo7X8XQluye9df+B09ZjVT3i+G5msQQlRcFa7ZSqRJSIUih0NGyyRSiQ4/cTqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4uRb+43;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591BA606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4uRb+43
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1327892a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491342; x=1797096142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=a4uRb+43b/fIPSpCUsoXyWNpFXBIrcXNVlTADhU5D8pFLJCDgUZJR/IdQ8WYL2DU/o
         cfDx8Xel9ZD8+2RQJuQPlGhotKX37KRK7JBa5Tr8mqwnUq7qYv/tClf4EdvAbv06IFax
         llBjm/ttx4yP0ESUZkapQ2XGiTjWG6xq1TKGPifawQ7k52WL19cIvmybrHL+paiKkjaw
         ympKypcJ4RqI8xzdlpPIMCEgFZkbewG+CIM8C0W/aQnt5FdPd/vnxJpRImds5g2tSyIr
         2dd5DfsjDBRbbMtzByVcFnH2ZSxXYY5NLtrsW5sbFvVj9EbNft5xZMdZwL1zvs0T7NcY
         wSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491342; x=1797096142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=BghK3e+O5myb9RukKts92z2+5BlTmkr47GPKU7PmVTDHkaAyqvIXMglH4HoHFkcVd7
         4VRva46wBdrmalcKUDRxh4d72xgXYeyduf/xwRi04hqiLbzkgdl9WMSK/jXnhfJQxKy8
         q78SqJPWe3c6pgFZHIk5Nb6/NyaqYphbvOmh2TwIe8Gl7zFctZufvsqrAczRVdf/xtWF
         /JCiCmyEdHU6X4nt+s4V7MgY1a+B0b6xbuGCG+8AAK1VUBVnuhexrLf2ttXctNIZ4GAF
         jREsDYhz7pDjEL4ZwURfLfsjO6P7/moCSkQL2DeAn3Abnysca5W/+27HahjkAE4Ox2AW
         CBnw==
X-Forwarded-Encrypted: i=1; AL+hErFeofTpjpdhbrAOipVQ/A6srgB0ZZOfhHKJbpBTTe9x8sPIEa6EEJqJHrleZzwWZcNitRregWHkvlME79Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4zuKz5Lb62Ec7jiXdCNvPzCEfL5LbbaJoMk5EAW5UrwlrFw6z
	r+1YiQcRqqG7FWlaavT7wL1Cz1ZkVQcWt/U//SpLxYcoNEeL4Psnfeg7
X-Gm-Gg: AZFdTZdNgw24SdCc5P+p9pw8Isieqaup1oTC9SgrF05czmEev+KKWOz2dk6AmuQygQG
	BhlJirNd1p86epfwq1zMdbeKVqVPuR8NE3DYI0yA5bTR443nhCazFXOxHii+6T7FPy4hc1RAcBM
	8OF8Yrg00d8I//LFP1FV1Ly3n4fpUfkBTUMXzlB2Fm4WFcR2rkGtNg1RsUivO/0Xq0631IQJ+2a
	vNzLdjYt43I39tMVVQDi7b6m7yagyDdu3MAQM3zMhKX1bc2dakz+crvmjF44uenbLOwYWPj2hnv
	RtN0cj+R26kL/1PaGwly3xLuVldCuLp4Ho52++OMeG0MtZP4pCyhLuTZLGTVNeOfp10c/GEfeCj
	nTnWA4UsiYrS099g7Oq0tVkBcSt/+oZWR8m47BlZRUBu914EqmBs/vmVikBa2vjYGu9JzaGAhhC
	h+6xwGXOsBVXoL/uEXTcvSbGal9wAU/gQLw4rcYFNaFZj04XPC4erblU7k9ijyfy+LvaBkTnMIW
	YR1jvnup7UbNI60hIWQM4aaltD8ugz4zLHfvBoEPiq8yBXwLRhrdHu7+Bb7+fTj3toM6pRhGfQZ
	i5R3hV8XyG1mZGTw3e8oFnFBnf/Az/C0xD7aHafoVukI1eGrcgDqqxWdaT0EZW2HP9GDH/bf9UM
	DbajrEMZvG3X1r6mR/QnkHNrC+oz35LKQc4wj/lkcciWG
X-Received: by 2002:a17:90b:1809:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b5e06978aemr5711420a91.48.1796491341794;
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 01/13] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
Date: Sun,  6 Dec 2026 01:21:40 +0800
Message-ID: <20261205172152.3142989-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mtk_poll_tx_pdma() resumes from ring->cpu_idx, and that field is only
ever written by the poll function itself. mtk_tx_alloc() resets the
hardware CPU and DMA indices of a new PDMA ring, but leaves the software
cursor at the value it had when the previous ring was torn down.

Start the software cursor at descriptor zero together with the hardware
indices.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Link: https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe0..e4b703a79d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2749,6 +2749,7 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 		if (mtk_is_netsys_v2_or_greater(eth))
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
+		ring->cpu_idx = 0;
 		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
 		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
 		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-- 
2.53.0

