Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028503;
	b=LSSpkRe3bRlM2lIoFbSwVdOWcdWhGmxW7zgjCfKFtEbNfvvnutId+4wgPRYbSJkx5ruF
	 atw527q1MCjBFzO6tNvxxkQquIWF+Auio+5uBGSi3kxnqIjEcJIcuBAGRJoRQtyqciAD8
	 uRfK/aw1YEzbLYnSKaC/B3tzebK3YDoGq+bvQsWDVYNutahf6cs8WdiTPAWFiAsvWpe7o
	 4IPrPXv3kb99t8YcqlxdE05Zj3BK1nVbRoHmETLCexuYpfs7PM17R6utKYpshQwwuO6k7
	 ZQYeKFTbTl9AVAc4W1PAbdl5lBMdEgMiTqk4k5mTdh3Z6cwx1hrLVplH4xxze5wjL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
	b=yoAuktURlMr6G2Gd3HfCf6xd9d6+myr+UEvmSMqrgbHmlGYDDnL4oil2GojtZVqmzw3w
	 ytzn1xKx+AxoIW8LU3GUctkWYAFzTBdSSBb59Im9Eav48aYwJKfv3nvNXG8/nvL18GaOH
	 H+4mJwVIaKV//Qsh9GRFOj28eGMDMhzDaE7/vrB7dZOgarEnI08A22uTMYsF/lC03SxCq
	 zew72NFgA7NPtP0xWxrUE2qrnF2nRQgwtzHva7rhlqOJVZenFQVyj4LJ+kMgrrfFQVJY4
	 yxwCEYcKkwy1c99EdBoboTcPVSg1hH+d35Suv0ZRr/KXM0cQQZfK68dST5yyqtB9yiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s1GVm66A;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976FE60A6F71
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976FE60A6F71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s1GVm66A
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2232366a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028501; x=1798633301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=s1GVm66AxZg78GtOitpiExwOkCdRlYbJGPRv3ToW9QtGXh83ZGxu3w9ON4tR1IWUmR
         KwSEGuXewBhl8jLTwYj4ObuA+MGdiMaijdKdh9BlY3mqorAfycH5QqPDiyv4f5NgYHXM
         9XfNMrMmYGDS5SV+cLvQdY5UlxgTiPpLp/gMK14/KuzaFnZ3cvMbeg5tHI+mV0cf58Cf
         dJi2uC13IFiudujJCaT7By6imuM5bp4DEsyRY24YSbQUIi5eyBy411ttGTuE7gn1L0Eg
         qk5YWwGxHQdYCriyAJD3pXr4FPENaZi+PKSXvMxoX4zlXod+/Xtlgav+Vw/mcqSOcyCf
         75EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028501; x=1798633301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=tfSC9bSKm+oGmltglGD760bFgPpAH+DZB6MhErt+4b+52g1NhkceD7rxvgSt/n7z2z
         7jd8ZzbuYMtWiLdTl3Lw6E3ha4YDpKHf7SWq+R/7wDRFmwzZs8U3miTbWsmtYw3QR5zC
         MN2J3n8SuTq9obNJJ0fwIz1VopoYLheAJ1UQi0OnHL5eAhVZ+aKlbhIrZb2vs5usyHsI
         DwjvC6jj6/VdjAx8bawMfngMUdWfAn+mTBqOLuV0ZxGJbr9CBL87UInjvZoX1+nmuHul
         t8H8heAgUFnD5A8rArRwGx2Ti5AwV6JbwENlPqWEp55+Sk3n9GYWi393PHYkB7OhVzEO
         B4RA==
X-Forwarded-Encrypted: i=1; AL+hErFoWuSAiNE/6hhvGjq7WUAy1EFaN6ULYY/Gb36eI0mYBjW5SNzK7V2MZD30zVSB4WyoxVt1e76iXwja4sE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpkQ4dQPsa+J7HGwhO8PzBzVoXVQzNN8Lc6Xr3FXiRff4mRpen
	JktmhZlbs67tP07PNRc2oXzqtYL88PKK3qOaX7hJf8LFVMHoO2yFOvHLVcnkeXBmeg==
X-Gm-Gg: AZFdTZe98Gw3YG4p+xaP7rVDNmN7EtAQVugrXsxs3Cleu6k5ccgadHoKJn0tDdjD8o7
	gfOnzaeKJBhDX+3DYgaNHveqyVKIT3+IyEra0dGr0IkXJ6y5TdJi9T2wGbEBO66CoD8Y4sYmZdK
	9+FLtvFmf5S8JCPABWqbDN9t9Tbq5exb6mK/QcPy60qwApOGieIK1Ir7L73QpVy8rAEH4PKnLnd
	K2udb2Xb7By+x31MwzOJPHmdz1ZO2giuNFVID/efQLboirAY2AVth7mg/f1rGtMexTpQ+wRqxnM
	KO/DVQToW1cQY8czKIteOhn0uU3ThmB0c+bqLjJHPbKkBFgKxgw6zAosQ3w6hQ7V0CxFHKXUznX
	tCbMxOmSD1dPpovopdH4YAXCnUaQyDGEPQjVopdJ0ShcjBbEuAgrAsgHmsByFCfSr3w9TbVd3KX
	kkM+3XyWf5s4Ynklzn0dcT9rRSywjv4N+aWfiKTLl5zrJ95dZwE/a6khHQsaUhVN0Z+YSSM2i96
	UABpPT5x9B908b6ItbIwRCfGRXD++ChVh+IZhLbL2L2T3Aa3avzs3P7P/NkisgG6AY1RG23lXqD
	drXsNL33jhjv68Uom4pDv3oQi+eJWclyyGmR8961XrHtaBZBfeweMYv3IndHISdx925MIN9uSF7
	AxK/ox79wK/LM0aFLgIfO0/DF54h8NI8nCRANSn8g0185bgZ+srIrgZZtK1uaTigrYIRipnVrV2
	JvMcYRiNBEnWuimCGV1oRAkZsF0MgWjW1Px+nz6wRLUjUp20Ntk7v/vMVU0PGLUKyXkfP3OQFEC
	niFhZrD0Z1qeWbPXFY7TnepSoyXogVfy+01eplhpo8pdCfJ3c62oPnXD0yftmGBc4UoGFwcsZLu
	WrA3h5/cUoaE8a4vReZRfVm32W0E6/CZGQ==
X-Received: by 2002:a05:6402:450c:b0:6ba:7bee:e0b0 with SMTP id 4fb4d7f45d1cf-6d2ff4f0375mr3428542a12.8.1798028501039;
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 1/6] wifi: ath11k: shift the receive chain mask by its own offset
Date: Wed, 23 Dec 2026 13:21:33 +0100
Message-ID: <481cac2a4af720f2fa47824c4b9876c9aa28ee8c.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

The HE receive MCS map takes the mask of the receive chains, but shifts it
by the position of the first transmit chain. The two are reported apart by
the firmware. If they differ, the map has the wrong number of spatial
streams.

Fixes: ebf82988f844 ("wifi: ath11k: generate rx and tx mcs maps for supported HE mcs")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..3ce0dcf90543b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5953,7 +5953,7 @@ static void ath11k_mac_set_hemcsmap(struct ath11k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0

