Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936308;
	b=oWjre7toV3jeU+qQ0LsUgwbeerf1yKADBxy/jttDNRByGcYhBd+QSPxm4LvmRAPWKAHo
	 1h2dw3cvIiDX76VQWonW0RiMfNyVjP/SFcCSmV0JPQDqWd21VZ3PxKVNcB3jL8e3WDMUO
	 A0twOZfcXMtgH68KsN7QKk4HczYsLsG9Wzzr+6J5YO3YscTqsmxAtBXFYsc+Sfl5BSNuD
	 zD4gRHtpPRG5kLFaNRfGQBYNng2eoY/zCzGMlTNsjuTDkTrwflBGJQz81GLK/F7U9iXZb
	 LNKJTayK+2QVo3lS1QmNKFkAxJhEtPg8B4aZB9q8aAsSORb9N6HEyV8QJBWibmckAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjxSJqAOkIVhsbxkJFHAkZhDdrMZzSbXs9SMBi/QNd0=;
	b=MextZDsinJRgOKpApZinHGBrhuFG6gY1T51pxbOTvY3j3g7m+zuf70ij6cxB/bxARv+P
	 qTnglR/xytiBmhlyS+/6R795K83ka9QHwvzlcKWU7RJF0KBtscoi4dUmzheLhhQG6YIUI
	 fodNOcGyVedaoBz1R3XMU0uLkLlIw69f721Vycg3mLBbIcZ1PkbOnBmpTWnvOzVJr+5oX
	 12FSNqgi2nV0lfVhgUYf+lGsUkZm+rFLuU6poth4s/APQJjzq6NLYMYDCVuhqW9QKhNKS
	 zjqE24tVW2nJMXSoGd8btKeTC+8WpP21QSygyjONAogazxh2WHyZnU0HhojQSN/MoSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFt4pD6;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4F3606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4F3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFt4pD6
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55abbe80d3so39400266b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936306; x=1797541106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjxSJqAOkIVhsbxkJFHAkZhDdrMZzSbXs9SMBi/QNd0=;
        b=sRFt4pD6YuR9nPqN6hl2n7ZFb584O6Tdp0Jotnua+f8J2FcNoKPaU8SyduiESUsM8k
         AZz/EYgIwwEzXIqYngvkw6yf3TH7lsRlz1uoLlbwwDkPuQblpJjkmMrGYvi8b0W4QSDX
         cKgG6qQqaWd6uWgrdXc6l51t7OECmmQ2WqfA2D9Foabv8bUUUhFO9jbkUrLoWEt+OgUE
         BRVuBZEdNXXixyQB4UPregG40U7uEEFHmV9+Iu1y0zc8WACeeG+B2RAOsh572NTbeJ4R
         W0tzsY+992lh+Prm1TFvPaaNen04/lWEcITljYLi08Ez677dgYOaRkv7zyY3SMhcujdB
         J+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936306; x=1797541106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjxSJqAOkIVhsbxkJFHAkZhDdrMZzSbXs9SMBi/QNd0=;
        b=TVU56hy1+qLbRQemhPdBVVLpDT+UubtFGoNtFzkVPENbnmhaP5yKYyNquX8wlQ5i69
         je5TBW2837AxhkHeVhBFuwxniDDTHTP5C6N/Hm2eoyrL4Y9LZGrthexEJ6f0cSgwMuhP
         EttTJmSXNUX2sWjfOUq7AMvGyMsu8Pb86HogabKlw8KUhjTqN0hUKXjG4FTHHYgRMmzt
         oBO3LqZE3DmG+kSQXo8uQ7P1BI5Se0ZGhBqikjU+JQRbcB8Uqy2ufbWspB4QW+J/mbzO
         3h0Zb+FwXDpYtJBXuJWZ3EXwibW+mkxH0xW9zq9Br7icIlCFIWzNDn3hDXkF/4yBwvex
         ilAg==
X-Forwarded-Encrypted: i=1; AL+hErHuOFywJSkuSXTm4qHsfqTr9LWtMnOVd3ZGHlz1rU2KyKWlEsyiE524Za92Fj0usiqHN6X8NyM8modGl4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsrkg5vQVG39iFlP7c0vRp4VHz/hzBsg+CnDhStrsiTprCNX4b
	VofdCESIWvW5lP+2+xQaDDeKiYS8xmMrwt4jLD+AWmK/WEMMzz8ywwQX
X-Gm-Gg: AZFdTZdSgybC5UhZwBoLS4k9NWwzDg/k3N3Y05mkTvxxtrzWS+gq55iWMbZxQHK2fmG
	vFDMVBhTzL9en5bZAjr8Yp8y+RB1Rg1uXRKih9e9CqG9nu4WL+Y5EkLeNr8VhJxXnDkA7UDvd6o
	QhKJtrbAooaOcKIa/evvVXJ5bm/98F3HenKnIufJUveB63ecM53TAAk/oMyGS+1bagFlGmIw+pK
	Qac05rgRebmJSXsoh9I2tZBneVVEbSrgC6Bg2fBpC8CAuw36CKJ2MyFlDWqLd3ESuWoeajxJ5xP
	m+2REuxHjj7jIiy8N1j997hiFv7+6uPGzW8zTa4lN95A2Z6k8OpSC1GVfY9a9TfGyz2DAH1Ersz
	I5lmNjoRHlEUplBdhRiQBlWEWFDTZ3W1ECBsABIMK1hmWwGqyzgzEsrPjNpZHv7kaOaUH5q6vP+
	CefgXSKVAxsANDlyyvNOpW0nKpJ8DJFGqokLKc/uLmgAyJlaYjPXZXB1zuWTcyuKY1/t2DHvvNV
	jsrSO2THmLmGjt59P1Af2OIAnA6TGe7N8aMs4Scu95VFVUcwswWU811R3z6nNnxPEdmAk+6X00/
	e4y7ErObLGOtHkgjQV2Eo03otovgDcrgzliRrcQB/0cTRFqVQG5LPESYLyxk4w==
X-Received: by 2002:a17:906:7306:b0:c52:4e38:5a8 with SMTP id a640c23a62f3a-c55d11984dfmr26657766b.26.1796936305925;
        Thu, 10 Dec 2026 12:58:25 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c60c::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm12933166b.18.2026.12.10.12.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:58:25 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 1/2] net: bcm4908_enet: fail open() when the RX ring cannot be filled
Date: Thu, 10 Dec 2026 21:58:21 +0100
Message-ID: <20261210205822.701768-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210205822.701768-1-kudzo51@gmail.com>
References: <20261210205822.701768-1-kudzo51@gmail.com>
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

bcm4908_enet_open() ignores the return value of bcm4908_enet_dma_init().
When an RX buffer cannot be allocated or mapped, bcm4908_enet_dma_init()
unmaps and frees the buffers it has already put in the ring and returns
before bcm4908_enet_dma_ring_init(), but open() goes on. It enables the
DMA and the RX channel with the descriptor base that
bcm4908_enet_dma_reset() has just set to 0. The descriptors armed before
the failure still hold the bus addresses of the freed buffers, and every
slot of the ring is left without a buffer, so NAPI would pass NULL to
build_skb() or skb_free_frag() for any descriptor it finds completed.

Free the IRQs and return the error instead.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index f42ad45a47ea..21b228c197b1 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -528,7 +528,13 @@ static int bcm4908_enet_open(struct net_device *netdev)
 
 	bcm4908_enet_gmac_init(enet);
 	bcm4908_enet_dma_reset(enet);
-	bcm4908_enet_dma_init(enet);
+	err = bcm4908_enet_dma_init(enet);
+	if (err) {
+		if (enet->irq_tx > 0)
+			free_irq(enet->irq_tx, enet);
+		free_irq(netdev->irq, enet);
+		return err;
+	}
 
 	enet_umac_set(enet, UMAC_CMD, CMD_TX_EN | CMD_RX_EN);
 
-- 
2.56.1

