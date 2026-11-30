Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023756;
	b=eZenjMUX20MH98agygheoJWpOfW1GRK+MMOsEysecE4dzDf5fsLTkl33dzBOb3pcH5EN
	 NkFG1gH73IfdYkFDumctC6mTPkPcSFACANIzynOC+kazuv0xIQfGPOVSK31OBrg97Y3Wu
	 CHdFpYe87GAi4pK3URWy1UlwNDvVpwyGGYRtA0mhHzneUwK9c/HnfeP+vWwuuOM0Av/QV
	 fb34sZWRmjGq90GRuDJ8CBnme47cKSGmd2bycm/xXfc5udZ657JYa5YRQz4YJJzsf60jT
	 Fccw192fq2nUr+grrMAWyz8rC4os6+dOkkvzUKWfjp+X5WfJRw1bnCmcbwionjB/WMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
	b=VIuXr9Ua5X11wRZoV9e3rC3ecKj0hI4WcQPXSI2aoPklcdPwoH4xmxiQwwqVgDHHYnK+
	 fISRJnRxtTuzIzId9IFGUEtMHIhbOBVPTw6qKynNzNQ+lo85SBdwm1rTVPy1gEhH58NJZ
	 g5zpwo7IbToyMZBUlKZanfX1oZvFsSK97Oh9hMyoa7s8IGK3Lg9iM5xPEBkn3zWevO4A4
	 zvveqIwbxh6l56SRtF8sbeb4BhGd6bt029YDdBes/ddO9XygLX9lhet1DkbL+pmfEoO2/
	 58ZuQCZAnAdb0bRwWpWdxRnVjdWNgLIu5frymIzhkAxoZSWbRKVPJh6tNhy7UdIMS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=m1o82adc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B824606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B824606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=m1o82adc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so58871915e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796023754; x=1796628554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
        b=m1o82adcf05tz23B6PYBFGGi1eSt/jCHPepL5DaKRO7hetvSBCI3gAzAN90dVCvI90
         PkCYpIXbs2nnZKJ9NPr2aJ/JRE0Uk2qDwqaVfwaffdTPmQlBQnSH2z6qLWF3C1oU4l6C
         2J5ax75RuXBlDyB5dTinbdU9uY0nplzHCftcgEdGZ7cvj8WXEgkufqpazxySQCEg6hRD
         7B6zTeUNVKw/o0AM34ihKWNY0W152maHVm+PR+ocQ+0IAAaes/qZAg1/PwZtNPBhSZNH
         iigXQ/wXJm9PhVlqk1lDQFeKTs3mlNnzlC+AE+mgweM+LpccAaVrdmapik54xo4FbF3j
         Sd3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023754; x=1796628554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mqAf1uucjDmr19WUFxaYI5NY7zV1WmyUhgTNLN5kQuc=;
        b=No32resTAdsVj1gL9dNKJtFCvW+xKHObjHZqwTRqfzW8ca/qQjWKuUM0h8flgdDOKS
         JbRpAGC1hz8C/dOGBLxf5bRMZ8Q3ROB5E724wbcwmL5Q3xne3LnYPKeFBQ/VNnZEazj8
         tHV4xoXI7RP6KONoKUc3mVS9n5ppRjXh5AmYlAenzAEXIVKQVTlY8JnKcVlaNJv90rtb
         kRQynx2Mx5ECcPFG07+qOQIfZlCwr+yMy8RnylUvd3ZSiGUyU/CtmGwjpa4rA3CJUkLm
         RcdDxk7HuILKiYZHkZb5fByPp8VKov0wCU0to2AHm4d5phZb6Pb4j/+ZQvZLCSxWTcIs
         /fyw==
X-Gm-Message-State: APuU4Z8HzIdPTD+FZwMpBLhtlJsRrIcGjH8nts+yjsxwZVI730TRSDal
	2UJbT1mBzQZ17fx82mJsVAEKEs7rJ5xOdaGmd6tZ+uIG7QjUyuqobraHR7hmszoZlqo=
X-Gm-Gg: AZFdTZeMnx3R40Eq7oPaXm/ysxp/zR0/3fmHmrsD+YIrvlN1+hCbzaqvNfDuSbrtiyl
	jNntsOpkON2UxvTcJIDJHSVo5O4eetcPixLWhi0LD1P3Dcl834bQ0Jut8hJhAilJ5SxRZ3rbSSb
	MhTvmb/8QZum4Y5xV2vUFAmHA7jVSRvIHMMkHWKr/iT3b+vF2bQaCTAREMP04SNvsV4d+kl8wL6
	0bgrqiD6d16n6/6NpOTscR6N5Hi8FkfngW2ACf3uriPz3TwkseJkUyHf0nnTq9HLeK7/HH2e42a
	Fv/F+2RcFL0oUUWWzamGyAC2a+jDfnvBWB8tPym7HfyyxNNsB09hG8DabMWkAT2XrKn/lvxpaS2
	SxJVxn5VrGQAkGSbqyZ9ctv2+Y+Ac2xzhk1vBRDBmdC/xPH/ozJh1TokkBIwjs9pV2QCeoZjpmM
	GFXX94XMrP+6nwm4Kh/vN/cNLS9obljI6/K3wvibC1g2S5E1WEF8XORw12CBtRFglX0YZUrMaW9
	X9FN7k4BUE2IFyr0R3s59FWhVJsTuFNiR8qhvnTsMlFCIkwwiQBLlgDpzPNx/9HWdclNTcmzCo1
	O2FHEb2mk0ufIj7FoAwLYjoSbHslRmgMULbUMF0nIcf7KaaMKuDY8HjKEGw2ZCqoDHzl
X-Received: by 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bb8893014dmr653756435e9.23.1796023753753;
        Sun, 29 Nov 2026 23:29:13 -0800 (PST)
Received: from localtoast.corp.sigma-star.at ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm931224215e9.8.2026.11.29.23.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:29:13 -0800 (PST)
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
To: paul@pbarker.dev,
	niklas.soderlund@ragnatech.se,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	upstream+netdev@sigma-star.at,
	David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Subject: [PATCH] net: ravb: Honor the promsicuous mode state on device re-init
Date: Mon, 30 Nov 2026 08:28:55 +0100
Message-ID: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
X-Mailer: git-send-email 2.56.0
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

When the device is initialized via ravb_emac_init, called from
the ndo_open implementation, the ECMR register is initialized
with a configuration that has the promiscuous mode bit cleared.

While this may be desireable for the default case, this device
(re-)initialization is also performed e.g. when changing the MTU
on a running device. An interface that has been set into
promiscuous mode (e.g because it has previously been attached to a
bridge), now silently drops out of promiscuous mode, but with the
IFF_PROMISC flag still set (leaving the bridge to no longer forward
frames correctly).

Make sure we honor the state of the IFF_PROMISC flag from the netdev
when initializing the ECMR.

Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
---
 drivers/net/ethernet/renesas/ravb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 641ad4054df4..d57230492e04 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -533,6 +533,7 @@ static void ravb_emac_init_gbeth(struct net_device *ndev)
 
 	/* EMAC Mode: PAUSE prohibition; Duplex; TX; RX; CRC Pass Through */
 	ravb_write(ndev, ECMR_ZPF | ((priv->duplex > 0) ? ECMR_DM : 0) |
+			 (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
 			 ECMR_TE | ECMR_RE | ECMR_RCPT |
 			 ECMR_TXF | ECMR_RXF, ECMR);
 
@@ -569,6 +570,7 @@ static void ravb_emac_init_rcar(struct net_device *ndev)
 	/* EMAC Mode: PAUSE prohibition; Duplex; RX Checksum; TX; RX */
 	ravb_write(ndev, ECMR_ZPF | ECMR_DM |
 		   (ndev->features & NETIF_F_RXCSUM ? ECMR_RCSC : 0) |
+		   (ndev->flags & IFF_PROMISC ? ECMR_PRM : 0) |
 		   ECMR_TE | ECMR_RE, ECMR);
 
 	ravb_set_rate_rcar(ndev);
-- 
2.51.0

