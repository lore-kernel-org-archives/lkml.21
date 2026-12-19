Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663715;
	b=dAEMJ/RFr8aUt+fkTPCqi9jTAhym7t3xVt5ZIvTm0GJHkmG2leBYOVbGtZNdbcL4UaHV
	 q0vHxLIZKo90GWU+J7Dql+hqikDYlDxlAnf28qmAVxv3KXbip6S8E8JC1MVvsVYl9mdcO
	 yHHKc9tjgYk8pmAcxrdNDfpnZzPVH5HTcZghJc6LM0gDv4MMlte6ypCUEWieQ9jewTnAp
	 BI4jpdDHzJtUaXnkc2gxPvdu+re851WCyClGa5zWUIt4VVXGxilfFJdtTDn2HHMhEtI0k
	 JrPCo7ezSbzE+CCaXRdOagYcMUsx0qTChIJqps5/Uv1OKsj0/QEcVDIWKmGZ93ehY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
	b=2/dT+him8ppap2dPqK0PO6miHgLMifS+wlsa70YMdvoe+VIAp9LxzlzKAGLU/YlU8hKy
	 sHWj2IvDgnrlnQoJmcdlJiYluFY/DrfGGVGIVQZ0a3Nk5eY682o1YgnoUiV56tIY3zaD+
	 6oabvgskJgGV8vwPrHK44VLYgYNMvRuQKLmZ+oOZtQZYfnYmKHqLtgoZL56wWXySt7hj/
	 jrLs9XRmZl02V08EHznkluDCGzpqyba5qNErBIyF2JGEGCF2K+FdOJm+9Sdenv3zMxC7P
	 AqgOeX+BHq6xQ9oVIXoAQRD4j64SRMUKtEOFxy8W7D8rSE7MAdDvQucBJd7rgDTxQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MUEEmwVX;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958A160A262F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958A160A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MUEEmwVX
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f045b921caso15233835ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663715; x=1798268515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=MUEEmwVXkVY7BSQSMGzkapbeXCMcPCtyGBWFGsFrv45xqyQ40J85O3ueQXhaFXFZYY
         JAwyLRHJbDnhpyTtdwlvg6w04K3RjEUTx83sKEvK2KG6RJYaMrJ/kZsj4RayBb9iPAOw
         Oy5y/n4d97zkC0AJomJEpxAK76upLgjRq9N7Q6oHbn7Uf6k0hIwvKTBfGzRymN4sNgZO
         rvp5zkkl6/nQpQzBab+chDKAAejj7iEu4Y3OVGK2r/GM7oouI9CiDm/z5f8lsNFcHv/t
         WJBezmlnWGtNeTp2dc2/SCLsEwZ4vjPbIwaiNg1RspxaLPaM7VFKJZqs+mPa/25k9m2d
         GHrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663715; x=1798268515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=at5raxnTABAYP22X4Czdq0O51cPIghIjHacBfilblTiLklZVUapiwijKvcAA7lo7O4
         eNHPqySxkSYA+dFnanLNQlVQIIuKPC2IH2XXg0T5CPaGDLNDUrrl2PUrhXaA+gDKFqpf
         lpK5Bm8hTq3E6iIdQjaK3Obi2oBuTqNBxzKm1Q0ZqkJtZQrcpHtql/5iiGldG9GEesW4
         sMTI4/dRjRdOQx+yVvVCKP9HRbaOT6xr4AutASaViNsKIw/FjSXy+OM/ud4R7Jjo1CBU
         7EoVANnRwlY9lVdADGjRcPkLlEpO9RFXQu4jBWxQRtnbjoReaVABAO1IteLBkclcaSdC
         K+cA==
X-Forwarded-Encrypted: i=1; AL+hErGcDblntg5nttIe7q/i91Urii41ExNicnqOEIlzWhxASUYqwJwicEuH4/BPhC2vN3ioNf436SfKBAZgSxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiUOfeTYavkS5bwd0gl2cSEbvdFJoPk5ksEBcwNPSVeOr+53vr
	FxNWh8k2QN4LF1pkHv9v7biIzSAwtBHkQxSx/X4ZY/wmgHXP8Wl/ITqQcxtOkx9RWaE=
X-Gm-Gg: AZFdTZfn8gbvOy7drG5sSwaLzalag0z/LGgp2T83zfrz5G0DwCwilP8mirEqjLA4ZJc
	ltB19oI6XR/P3LFsiMuzOpJXIBB5ER1M4KwdZ1fzlyzI+aaa5noEUHiklLiscBBPEiQeV1Zf4Fu
	NSeSBmX+TipDx8dGPETwrWBH/4lyVoP7WzKsmR7a9iBNrmG8YlVKxWB1zDvzQCVe3CQPJwgGP5d
	nyQ+V258YJeaqy7g94Ew1JaDxQvDtxO6Wp2d2SA9NsvmS5HnEl1dRvH4TAsQNzN3GZRCG2BGeNm
	YM7DpiuE4U0x+rrzqUSpBMN1TNHdBpaazdjrMygNHI6nSHYkhrs5NHpFV5L/p+y6XASLrl6JWzo
	gQ6B9AreYwqQfff8yCUY5b0QgPhuu0VpptkqZ4yS6foSm/A7bB7meUIC/aw/6Efbm9/Axw1uiGb
	sSUZw5SyvTxWD9NqyDmOVTI0pJO7EG/5JCzhLNOfh8LRN6LehyDdas5umMzHRZxMQIhvIxNDWBp
	3hu8T0AI1E0o3vPLUA6mUEADR4vmQ5QQoMiDUE1VtIWwARAhkiYLImWYnskd6iS7BBYAsyjYTQt
	OS6EzVR2/feGUhKKmam0TpO7PxxcBXrB46xvwjPak2P0EXfZdBujgxK3Smm1ksoVQrRkxVcjowB
	wJ/3oF18SiPXJv0EXJqB2tC4cc4Wr35Dn/5k6
X-Received: by 2002:a17:902:ec8d:b0:2f5:3a4b:e051 with SMTP id d9443c01a7336-2f58cca1a85mr8493155ad.11.1797663714938;
        Fri, 18 Dec 2026 23:01:54 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:54 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 06/13] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Sat, 19 Dec 2026 07:01:40 +0000
Message-ID: <20261219070147.2228631-7-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_tx_complete_packet() incremented netdev->stats.tx_packets
and added the full skb->len to tx_bytes for every TX descriptor
completed, overcounting packets and bytes by (1 + nr_frags) on
scatter-gather transmissions.

Only update tx_packets and tx_bytes when completing the last segment
(FTGMAC100_TXDES0_LTS).

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 4619678dac1d5..dde3ebe055627 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -694,8 +694,10 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	netdev->stats.tx_packets++;
-	netdev->stats.tx_bytes += skb->len;
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		netdev->stats.tx_packets++;
+		netdev->stats.tx_bytes += skb->len;
+	}
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

