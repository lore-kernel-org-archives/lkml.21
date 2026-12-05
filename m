Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491359;
	b=uBmIj7A8N2t5skhr1eAWrm3avvTrg7JrtVYf+mwaGX4CkjSQvURuXbrROrlQiJ5igDTI
	 o5HzP7bDIHooD3W3foUJnXC73jF7KWIb8p++S4LdfWGwanqdQo+o5G+j69xoLvy3IyGAX
	 HDB6EDmDHIcbuxpzYgBBla7Wcmda0fbNBgGR13mI62toa/wNV0j9P2m9/Gt3EcVeLTB2W
	 eZdwE27BMQZ3ZWUY+rvGliwBnMXLXrXR2sdAI6JWD3cLKyS0oWKXpYW8t54WFAo09goZT
	 kVT7Lf9uHA1FNKqiz7qtgc3FqW/qnnIrpgVWRLKFhTaXjISoNdn+hYV9XPcPaZB7YFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
	b=yGnO0FwXmERxevDjze7PFIzSD4np6jGeyhXP3bJyytU1dyr41Z19VVoTOyyD52ZTioEy
	 GFqCy01TDH0rhLPWE+xdeU9pDtcZ9/3PqlyMWO2JzdzKXGoMKMs9scr5JPq4lo1DFW0nD
	 2ZbOjSFUXD8lL/mmaLvWGe6BbayMjDz+vR4ryysaCu/VefE6NnFhLJbSDhtXsmUTSufT9
	 1miqjJJhT4I5iVR63Y6Jq9K4d3eFoUbc3n86jXzZKYX/oX0Kz73AeZikp2mKu4dAN8bTL
	 yrSlC5vMJpF86vhytoT0MSIct2up8CSwh1lS1WUkvzwmGyVOCDrwlCQOB91fQq4Zlug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GnDUD/c2";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88F9606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88F9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnDUD/c2
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1605059b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491358; x=1797096158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=GnDUD/c20l3Jr1ozxyuCjb8Z8aMWqSI0xzx3DxUGlFohHoPRTw7XVVZaJQ6+gS4NL1
         7pbj2G6a9nZ0t52GYpocqAyo2rA27vcu0raP+dpmZyrLXyABzERjl+CZE8BMPUAvJe+I
         r319TFnwGbksFZl9s+e8T94OMhw01DM77Mho6I5zsOE1jaMJqJ4+B5wkFMtcZL/5b+6g
         iNAYYWGvn25rE2ODyxb8z5U+HmZ+yE17kHXn+7Gmq10wgPDpWJV1ayer1riZ8CJq6gNg
         6paF611pM1dgzBWIHu5CECTchuvk/dUnP+MgKz3vn1C4GQsHF6UEPRJQCoI/mJekHHVN
         B+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491358; x=1797096158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cf0EggvPvuas3MhDk7ychANpYolebQ16TLXEe7u0cR8=;
        b=Vaa0iSSSRd/GsaN9OM2jiS4AfwTyW/h0G+dGlSMitR/qiQYumXsW1yabYHRF9oGXJ9
         lmxcATBXr+AnVcId4eV5Ndmum23ULB3sug8mHVxiWV6bw8n3zzabaXcbiXH/spqx6zXN
         RNt1lFMOpC3tRkWRJCLTciXBnq7kJKi0NiFCYIibttr07nVaS0CJDlZOp080MDhpklH3
         zR/DAqeJlLNZ0C9kQJiFFgpV2Lj9+iliYNn72gfR3aKMt/LCnbpc0SvD+dqfOzWmWeKU
         QZl5nofh7DLjHYVQ/jyjdmHQm55/y7cX+VVQJ0+w5yedgvh62fPuczeYddkDFQnqj4xR
         kfCg==
X-Forwarded-Encrypted: i=1; AL+hErGaLvsjIdmLzwOs4piMVHqUpPJiX9qlnaR80nkY/gobx2JlaA0wn3UP4BznHawj2nC7LacdUXXLn8mPZhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaNa2UwTDSWvrERX/0rqbtFNTn1bgOE1x7/VjrSE/RDb3cxWPQ
	o1Pqb+IfgdPGOWJhf8kzIHAn1aD4bBp4U8Juf7mGrnvGeH9Bx0OyseEC
X-Gm-Gg: AZFdTZdVA71dS4PztQ4tBTAchuNZgjVh5/NRT9KZ6Tsrg/Yq2IPR09YXS4dnyCh8JSQ
	C21i2C6BLO5CwlKDRI1kIs8tJfArM4Pm/vI+CDslSpJuAwV+uxdXQilb6UIv/xERwotrmoKNPTW
	FmAFkNqADjPLvuG5nPVTN7WYVQaKTFi64bg87B/bKyaZ4VLjgoPYXR1KgYt7qLypGxlIGskg1UV
	V/7RQRy0YddU8DNlZSXCOby2S/27Qm98LXyt5Sms0chk9kRfkLiCOkt4ebSg76I3wYQsVAIO/rU
	4yqEHpmu8IWYFOy6KLWfmQnt14KLtNN/I9TFiGscE54+X/Rq0N/kdsdZf/L4zvrZUlMYt+9qlRu
	fMCj/70jZYEQPgGmSgRMBSkq7CQOGV/AqPprGJFZJgb0PCIX73SbDUx9cVMxsy6j0/KSUUovtX3
	ay0tRcN6ml2O7Sna+84GUo1pxWShQe/JsacNhB3df2o3aGt/rbjkxuKUi6/P5VB+2R0zGMWPTWz
	RGvCd+bbtMmDH3ZXYleyfNMmCSMV+f5tbNfhx03ySgVusExs6AubSOQmzWefpuGAxQEuNtZhPKD
	rUF6Bf+brpe7Y2gFKlHX9XhmzuMZYIhLkVPIksgDqsLaEFzv4p9ayMDN+LA1ujyx5M/3z2LhKgg
	VpUtvO2pltxrJiTOp6u0NKC8ePATBNaFn13CUQvp2CCo/
X-Received: by 2002:a17:90b:53ce:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5e05490a2mr3716826a91.4.1796491358097;
        Sat, 05 Dec 2026 09:22:38 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:37 -0800 (PST)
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
Subject: [PATCH net-next 04/13] net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
Date: Sun,  6 Dec 2026 01:21:43 +0800
Message-ID: <20261205172152.3142989-5-hjf3108@gmail.com>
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

Prepare for RT3883, which has two MACs. mtk_poll_tx_pdma() completes
every skb on MAC 0, which is only right on MT7628, as it has a single
MAC.

Use the MAC id stored in the TX buffer, as the QDMA path does.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index a52f6a57ee..4099d7c426 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2541,7 +2541,8 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 
 		if (tx_buf->data != (void *)MTK_DMA_DUMMY_DESC) {
 			if (tx_buf->type == MTK_TYPE_SKB)
-				mtk_poll_tx_done(eth, state, 0, tx_buf->data);
+				mtk_poll_tx_done(eth, state, tx_buf->mac_id,
+						 tx_buf->data);
 			budget--;
 		}
 		mtk_tx_unmap(eth, tx_buf, &bq, true);
-- 
2.53.0

