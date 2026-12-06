Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592878;
	b=wE5+f2dT8tVIqqY9gvYNF0+Z8UG+amK4U+gfYfkFqoZma0m3Sn3GmN1sB6pakLJMXbGd
	 XQTdkYE1hbNpWKGlfbGb9sD7UdevpFr5Ca2tvXj5syqwihBjcEqNNmPjoZITH0dfG8kWA
	 pFqCDNhJ3RnEIX5QVHESuCRu36YRM/9PFAG9Q5RHdhA4nMy5rwkzYCWPMh7INX/SMoyZ+
	 HD71attJSDpRKjmdDDheQrNUO0Ybs9SzN1SutW20L51+xDEH365W/cHG6L2+lCXTissJ5
	 RSJF22P2Euvu1wVuL24RERiMuROvOatuI3vW9SnvVEck9bmrJu5bNzQImLw5ZEwkOpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
	b=BTwAXjKguTw4j2iL24fXq8MCPTVZmo+n5p4IWA39sB8SwhFQT1upaK5ymtL/n9cUHh7p
	 mtnFqfHBigkyA2n3kwUj8yvh7iXQmHYieanllzFS4ENErm5VdnC6CdBZtHz6Df5vMoLx8
	 TG7jp2ZkacEHI8ILN1wcjHIoFHlyzd/JKwmYfCbCflradkOhXkkWA9M8i6Svg4HnoPxLR
	 x8b5mW0LEmhWs03VTYzquMUqVa2uOTmgZC5XLfQpIe8J+axr0p36gOQet2apQ6Jpd9z15
	 jclo19gqsizGYVRADzZxb+IhfeK4C6Nznt7R8qfGZF+jta1GtPxc5zuO+NvFUrOREWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="xUIaneg/";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC38606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC38606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xUIaneg/
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3807988a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592876; x=1797197676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=xUIaneg/HQ0ShUiVrU76ArzC0/P8lt268OBpzDBpKp8fUSZHelSOZ8erbaz1V1z2yE
         wOZ78cBK2LV5ZRUVxSHyTBy+g2G1Ti+jbcT2PXYjkhyM6BLZR8MPzD3Fq0fswmZ7BKQs
         TsN2j4IhXu0Vc0G3HZX07fnZhWkIkn08Xsss30lYa856g15Z1mpmjrgKjSNy+cbIwlWM
         L0TNpuDSPhHHfH3V6+C1/lUimg1rA+R43e14PPXsmdfTZVj+thLMcqTL5uhF+BLK71Ch
         0+jgidxnlDYEI+YA3nnR1FAJmoHoK0YVkfbZcjxTHekcpSIbafO4HQqHWcnNxTNhCXoN
         qQxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592876; x=1797197676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=S6wE9FVo1l9bK0a+0T/bwsowwKYuMC76Ky3NHe2Ak4QybBg9M73VmW93K4D+hacWix
         EPSVj0g69FWXkG8YGbLUrZsE09qEfcP6FDSuyoviL8X98dm1EMzIvQ+Y4a12JvVa4i18
         CJq5Vrk++GUeT5TEUfIgZlIPDwEbCfQ7IetkkphFZ2xUqN6GLoZdP7sisSodBDefQion
         K5O2qMe0lNyFMIE1Gv7etGKh/ExQOOq+u8SQnTTl9+5mWnn/xZrexD6Pb+Z1kuwkwRoI
         CTmMhys9+r95ZOvEvRNYsyUrvmSyR2jtyinLiVbBJSaawWTvYXMmG4aYqlKwErRC5Gds
         AxIg==
X-Forwarded-Encrypted: i=1; AL+hErFWTER4tc7sLskvrEHE2Eh0fWX3PaUWs+KoLQLN2lJ8U9vyvPV9GQl1Kx9Z4oBwfAJ12Iu0pHE/0KkL3Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGARQh9tV5NLDKFaixrqmJTuc/bQvA8Hi2XrjfinMKgAQ2GzVRq
	0pGj6lCZduEdpDiRG0RAW25zoxpjQVYLEV/LNuVaTt1B2Ib73/R7APP+I+7EG9yRJw==
X-Gm-Gg: AZFdTZc64Vu59FHlKWDN6H2nMEG6MpO9ojeg3qApAGxEvNIOCdGa4+E2wyJQsxZOwxd
	gP9fyV3JkUb0zWuE//OwlsuDy+simbuydGW2KE6tm0U72GgfSix3zN1Qd6O9Qy1Ntx7tXVdvdh7
	fH2Up1rCli134COWkn3EUJyta/s2PkQ/E+5pC2bl9usNjvroaLDsRchcx53ho3hF/Bn1mJDfhvy
	RunBAtU7oaKuS1p5ZDBujpjAzryE+/dcFmkt5pnnVw25DMwibeHe/IhZ0rnn/RyEre9w9PaOoRm
	B4KRrwPfq07Ni2gba23nLXxm0cDqc5repHsSkroYRhbRModG/wENSp+EHStqcGruc4hUnJUZMy1
	lKYK0hHKeUkIyQqI6tXZIkdoeA4chEhf+nHBYgFcx/VKez0NI1upviKWKNcwF+AB3qqsbanDxaS
	hyJ9nNZEPaI+eAjuyFUTauGdTJm8oE9lUV9fkiq5FjkXTMcui8TLRQRkIi20cqKGDOtp6VXgDqq
	6nW/aJx7PIc+EwJePJQ7oLc631jHeaFi+hlN1M3yc+urGu9uEXwOb36vNhZMmt1Z/8aTEvLZI0G
	Be7/i1SBQlbshGgsgUClWbQmPNI04Zy378l7ZyyVtPkhYPZVFUWeu3pCQRI5LB6To7k+4p+jp20
	QCGb7XaodYl6M+gReyRqjZ/RQzNwcsHwInMpImThK/GYqtGEaRtiK07ViJweDJmBuS0wSfo1BrW
	sly7Mqfgb2BEcg0snhW0e1vBd3sn4f6MOEvYYagvQFci5tFUKOIJet1lEymx5JVBmRWfUGqVzvq
	ENItCNr0Naf2/FIGi19oOvwcLDzbZm/QIdN0gMZAvFjuBSFmInCVrKk9hrnLFIpl3y1VVwuVSLF
	ZIVawFjLCPi3raiNO3v46J68GAXKeYdga4h1HCm0JWY=
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6bc9c465f10mr5163807a12.3.1796592876245;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 1/8] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Sun,  6 Dec 2026 22:34:26 +0100
Message-ID: <20261206213433.2093409-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends at a low rate is charged a fraction of its airtime.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Found by the hosted Sashiko review of v1.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New. The GSO estimate of v1 1/4 wrapped here.

 net/mac80211/airtime.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index ee5dc524347ce..55bc451d4a9de 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -616,9 +616,7 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 	if (!duration)
 		return 0;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
-	duration /= 1024;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE * 1024);
 
 	return duration + overhead;
 }
@@ -813,8 +811,7 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 	else
 		agg_shift = 6;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE);
 	duration += (overhead * 1024 >> agg_shift);
 
 	return duration;
-- 
2.53.0

