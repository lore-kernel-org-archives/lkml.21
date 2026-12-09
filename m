Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829622;
	b=XKQ84G2Jqh4489UQs8/1Z45vZostFGPwrQnZXLR/jy3Tix9CzX/adSJvN4HOVz22JYQ0
	 bHQ3hJRcYnYCfIMvmI5pWI8P/l2NR8CBB2cLZFdB/l199hM3cIoBIKdPqbnvEyRL/TPjj
	 e9EtSxSBeuKXtGK3qVcciK7rCkShb8dB4nDz93W6SjVRrpJwgVrtcAA3UYvlTEFCHDhHq
	 ChV9Om749d88gtL6eeNbihgg37+EJdcRhO19X5JfZnuWvL1zD725AuGqCl+I9dIt4TDfD
	 rbg4d9Wj98+J+PUndJk7t7eHzKURHhHfxDup8IMASvXBRGHQsnnGm97Ksg1Y+pFrs2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n140hIqIuSgdnkSh1q0mCyOhQG+178rMNqwwMoeM2xI=;
	b=dWfiWpriiSEPuV9G+CaJVeSiHAdeLYhLLl1yJ0bJ3ypUnu532Et3+7X/0zbU8DjR2Ep6
	 tKiDkWjIrk7pf9aWZtiVoW0zDeWoxoh25xWv4SJh7S9F7l+PJy/PUIhVlQrFTW+/2hs3B
	 +FR2CV1b0VrDCTjC4L5XHOqOiMJEv2WvEnPWaZlUCXYiYNvq9TtmNVLiJXV8GdY4qkEtI
	 ASNKAYgl8HYIezSB91IeSKLd1Z9uDU0XM2WPqm1vZseYFJdP48wraP5ikpFviRDuB7rmj
	 lZ7+7KaBSeIIE9gW0ifFSaswD+yCct3J/xshwddXSCxU6Q+0zoIMiRKSHzUIa1Wsn8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGHg47Lc;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8B6606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8B6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGHg47Lc
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so139537266b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829620; x=1797434420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n140hIqIuSgdnkSh1q0mCyOhQG+178rMNqwwMoeM2xI=;
        b=OGHg47LcR20wuG0BjhfVTZ2P5yQUiG6x7JUNAwAiB77latO+Dt2E5TnLpdgdfVm+Ov
         vdtpdaF4xAFitJwDN9L3gepNsHMpmA/ayg8svKEbzMPcNNATPFRHW2YfQWvIgB1l6M5j
         GCXM8u138TAh/RqxT+c3NI/GQC2Fm9xKV2lxJzo1OwwdppX44mRKIDPxboeNHKb28LNV
         j5uGUAPcPIS4hGlmTtHKpchiAeAexe0EK4YweikCEwf5BOc2vOS+Pu/Oxzlnqq1S3lvp
         S1jUEyI0ae3z3lzhgabPh2R1PRaZ8jrqqcr66OWRXBfHo6YY2Xem7FhLV4q/e5jBnnb1
         e8sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829620; x=1797434420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n140hIqIuSgdnkSh1q0mCyOhQG+178rMNqwwMoeM2xI=;
        b=D8v1caLoxfHmytj32s/CC/LbjdWXegg+IM3HmjNDUXzbosYNVwkaiOAU3uwWk9f9Vt
         Pct2blm6p1SF42ssJT54NckzunufooYb09U5PK9XCmX3Y5axPde2Fd/ZpKcqsIyGMhgr
         2QcNRBjiCSUnj/fDwuH53L1EvNFH9j9lurlhHyVslBfqtM2rGQYPM93SarhOo5jHwpBW
         UynI5OemXR68lPApYqbrnsv6E48bEhFy+oJjttItuyhiErCktrc2uCv5H327OJWAbJtw
         W0pwz1NNgFKb8cbYMei6zaNdkOGsa34Ep3/d+XLr/Q74Uw3ry5lmRIG0lgDZscD+5L85
         2mbg==
X-Forwarded-Encrypted: i=1; AL+hErGRcQeaCcm1LXPK508bVuMeQ6tn4/vAZfESZ9XE0y+9hsQ0R5ykrfKWBhPPeg8psQcXkJd7xpCrpClffcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeptXkcHUhy81LEVECzMKDT9HpYD09H4uuqP3KUUx5urNdPXiI
	+KmcbMYs+AvH9uM2lpFq0XjafIT2Vh1c0BKU27RLTcpDjRLSBJR4HomX65EZtEBr
X-Gm-Gg: AZFdTZeFBcXgyD4Tq0IB9IWOHdF21GhlegyfJw+8oT4UWSHEb7Lnc+H2q7SG8S7CimV
	Q6OhXAXLfAR+foHrLMQrlWyjvMTKDYcMOO5kuirRjHz3I62iUQAxbb3MF9fsnQhWN50qXMSVjNf
	aWeSREPOHPAPoOIhbDqR42U17mZJU2p9/QU4MkchcHfvAJgh5ibsFvUJ2r5SCudUHY/1SsDyJkb
	Hxp83maNIOipJiclo0YwOPwLbulLJ2AJh93FLMFWSCYm6/855gk1ByIKxQ6+ATeg70Ppg6AOyyW
	VC3XdjfbHd39xUEGP6vvxx8TS/B9Kqs5v95EtV7HumZtJo4TJUZa+YGyysi2Qp3FlaHEjrsww8o
	4h/RMWdFSHBqKNcLtR87sE0wiEgSr4JavhBjqC8EPlmuGnPXa7VgR9H0drGE9H/D49p24wfrT95
	jNMpYZRIa/QP0n0KLLQiwES9OsVzTO1CNqWfWka7SifI0PwFoU93GALCfhfBZMj+DqfvQoMCH17
	dlxkG0ScL107bODlQ+3I9y7obcKjjDbXjniRm/2e+tz3ZzwdXN3e9rA698+b5KEpNIpaay/MskP
	pioFWXwxD9nFOPh+zquCuEbzGwdGOh4TYz0f2xCB
X-Received: by 2002:a17:907:1b02:b0:c55:913c:f80b with SMTP id a640c23a62f3a-c5596459af3mr244271366b.22.1796829620103;
        Wed, 09 Dec 2026 07:20:20 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm91119366b.87.2026.12.09.07.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:20:19 -0800 (PST)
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
Subject: [PATCH net-next 1/2] net: bcm4908_enet: fail open() when the RX ring cannot be filled
Date: Wed,  9 Dec 2026 16:20:15 +0100
Message-ID: <20261209152016.3293927-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152016.3293927-1-kudzo51@gmail.com>
References: <20261209152016.3293927-1-kudzo51@gmail.com>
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

