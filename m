Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755885;
	b=qJbDPE/l8GEVtZxsLccCEM0biEVLFvelCC2bDl7xas8nI8RiTcutIr89t0heDRU9SHs9
	 ZNBEJsz+OyeSaNN5zErCt2GDPkoR0HuYAuJEgzZTbT94OxEJJ5UEkwD2Kw84IK3Cxjhft
	 gTotJFFBceSNHFNRdBic3r7H2AczXfcT5oWRO/wgUMbIVKl+DbL223Lerz1vLXf6Oy+s5
	 h9PhDAP6SQSFj1fD2yf+5JvZBIe4Jq8DV3n8GBc4+SRbRBmTslkP0crwRidF0zcxpcaHi
	 tlSvINI2ziQ9LgoK+Y5njtzuUtpt6rFHagtihXcX2jdv03GhtzM67/xQsSiqo+iKRHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
	b=5BY4qRtVjM62SRUB3SyjNpkYUecOZYPww0NkXw3kkUzPbWxD4IRWc9cMTcbjQE5XoXf7
	 J/3gg2d64rY7R8WiPfdFkkcYo4n42k15HzsDQMGZ1cN1sVy8sY5pyij2SJGxKeFO3vR1f
	 /eK0hSkv0tFH5SvY/AAwcoT8kna6KGMk51tdN22aGwiwqq4WnvvT+5CEAoCW8HHWVpnh0
	 KMWae3wizt7rRXsCEEVtmjY0KevNViCZpXnriI/PVwmuLO5swKL95npHuIw6Nro/Lb9dk
	 R7flFZ6kHGPrPzookMijjUwbM1T9hqR3JKM1Jh6m1wkZTvAwywDRpZjLhaIBrujKIfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q4YYyES4;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD76606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD76606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q4YYyES4
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2274974b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
        b=Q4YYyES4+FGTIDsF6KzJ0Nlzyi6qhrP85IOCjnCZktHdSF9a/4Ri4p/MmZOodKo8Ft
         y/HuYDGV4uZ4yXFLoaCG7/C2Rlpz3xjygHfH4YXlt0lfKALUON7Rwo75U33Npz8MuZRi
         KaPtqLgG1gEh1VriJgh0jM//UobltWusSsp/QbD+AGNrZBerGvKaQaS6GnnxRME6NfxW
         HAaDCITMnkZAHAVoMu0Orm+CMy6wvZcQ0xPa/UwZpW3pI+NFh3z4y4ee7Ra8v+5vlk29
         VYs5jzm6BKEguxjX2oXL3ShZcXMPqEz6tTBfuTUV6/JhUqqnw7dRAqhXQq5BTBipB7PM
         Ayng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cS5AHwIzLofx17McHvM3EZhHWkQQAMgzvf8h+fOvNJc=;
        b=Lx9c0PWq8BfdJM8f22rZqTxhd7xM0KEx0KhjG+L0nWXXGdLFfPqAar47LBe0DeFE2m
         l0On9hgAkVr7CyBcjnpSSd4r9/pcNAQn9V5WKQEb7tgYYhru9lTangRuenUryhzabA8O
         2u8An5P/7qtz2IB3YWdvCtnrmXh+8+8nGvMPBK1xHPjChzIUoSHLPmleue2q+UlVHujW
         ve1cnACiCMZw+6Cns/rAvwfNTcSRRi5i8/OnqQrphz2Ddc8IC+PN6gH/KvBp4usVJeSw
         tsuDdfCvfmGDFw3Jq5872IW3CoSMDzt3GTjS+YF9pwXCqvIwgQJMOJiYaWcwkmXxTJql
         F7HA==
X-Forwarded-Encrypted: i=1; AL+hErFMVJcCt1xmklSygkmmcjzjEZ+prqdgJq13FFxxw8dz/x7CzW0/faKZbvbFDcWm/QB041FSEFLxnHx6HcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT6T+dPS9wZ8gSPOrYsJxVZtP4cX9Q+rPF/f5ds/CzWIhYYdW+
	5xTe4XtvB88JAM59raW3eVViITRkSdGBYTwciBmez2Ichy78QZzGl8DEoNlRfWwFueI=
X-Gm-Gg: AZFdTZeAvCmCc9MGXA3TOGhqx2uNWuiyFerHlQqurB1HgqRMW899Dysox9VZi/1QBZt
	r5XbEUFXu76KOEYm8U1fZeWb/bU6qQOkBjbXMqglDvdH6D3wH0TWBwNnbXSH8LRpWHKuYihbFh+
	47vVPhQGxPYaupcdgnXSii3DorHOykCdnziXfuOOLuFfF4geqMqoNx8pWZ/zWe+VsTyOPWflb7m
	YFaV9P8Fn9uh/xyWTJtbd9gpm9a80nwx1aRlfEICSm37XhoH9tsxQZDSJF6rylril4dg3783hlz
	5oZxw3capN5QHe60OkFWXcZOyXDT6zKp7Ju97E90aSbe/H4LRh9GELZVL3U0G/Kg+igl24MeifD
	WTEapb7dk9ro6H1rxgsX0qbOsLvS5vLQi5s0N8YSZu2mUAUNmgUFtgnEhhDnYCxAVe+8/tcV1C3
	9ffJ5uuTfZcDQt1AaDyfu0R/Q3zGn6cMvxw4Nb4AHxQHgpDSP3Y8OZ4WC3WB+cOgVZpYwMLMVfS
	HtJ8VH3AV95h00Od9wFWUbkeC0d2WLRrj/U7wGkzMASWchMSA68uPgeRVTuAfwtIY7Xpm6qlGtc
	e1FFGW3iFp6DXRZPQH8mVQUBMR5ZRPaZCoD7zsVR+ntIfBF/EcUlhn9NgKswzn8GX9tEQn2ct3C
	gaE4Aeh0Wh3/muOgrNhtkqG4BSesM12RwlRw=
X-Received: by 2002:a17:90b:5887:b0:3b9:b9e2:2c84 with SMTP id 98e67ed59e1d1-3b9b9e22cd9mr2415502a91.18.1797755884113;
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 01/11] net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
Date: Sun, 20 Dec 2026 08:37:52 +0000
Message-ID: <20261220083800.1-2-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_probe() writes FTGMAC100_TM_DEFAULT to FTGMAC100_OFFSET_TM
(MAC58) on AST2600 to configure hardware arbitration per the AST2600
datasheet (recommended value 0x18000000). When
ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
reverts to 0.

Move the FTGMAC100_TM_DEFAULT write from ftgmac100_probe() into
ftgmac100_init_hw() alongside the other MAC configuration registers so
it is programmed once on open and reliably restored after every external or
MAC reset.

Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 6d2fe5c2f3903..3bda9eac81530 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -349,6 +349,11 @@ static void ftgmac100_init_hw(struct ftgmac100 *priv)
 	reg |= (tfifo_sz << 27);
 	reg |= (rfifo_sz << 24);
 	iowrite32(reg, priv->base + FTGMAC100_OFFSET_TPAFCR);
+
+	/* Disable ast2600 problematic HW arbitration */
+	if (priv->mac_id == FTGMAC100_AST2600)
+		iowrite32(FTGMAC100_TM_DEFAULT,
+			  priv->base + FTGMAC100_OFFSET_TM);
 }
 
 static void ftgmac100_start_hw(struct ftgmac100 *priv)
@@ -2052,11 +2057,6 @@ static int ftgmac100_probe(struct platform_device *pdev)
 			goto err;
 	}
 
-	/* Disable ast2600 problematic HW arbitration */
-	if (priv->mac_id == FTGMAC100_AST2600)
-		iowrite32(FTGMAC100_TM_DEFAULT,
-			  priv->base + FTGMAC100_OFFSET_TM);
-
 	/* Default ring sizes */
 	priv->rx_q_entries = priv->new_rx_q_entries = DEF_RX_QUEUE_ENTRIES;
 	priv->tx_q_entries = priv->new_tx_q_entries = DEF_TX_QUEUE_ENTRIES;
-- 
2.98.0.rc2.307.g244b56dba8-goog

