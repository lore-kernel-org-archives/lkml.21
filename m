Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639558;
	b=F6FCAZs/qxjRx0d86lm4Oj9xJ6hJZwQS3bALWmnUDe8UmSHOKW38cuNPrs5n4fAWVuCf
	 iFHB8KOmYZZO1hHjuLaxl3BuXXQuinrH1NyLm55mVcGX1Z2lAaCwc7UmYI2ZKZPN0Dm1/
	 qD6apqjkC+eXO96/KZkZJXzgTYgjMopviMm4dYweTVInu9cnm+504udSbxlOkAliw52of
	 CXXsVZZmgWNZatOjYDa81BH3EiAK5dLPi83N+yV/2mPLy5qmEV0ngHwpOGFQ7kLlYZJ6S
	 KAhdWI2ctmcZ1ofVeuq3kdMQTlvbcwSsqofX/WZwzU43wFoCJ5uQNSBWgYXX/IFW6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
	b=A5EIDb0kJthLvuKIEbeV+IRjAuFIdJrn374J1MqDLFKA8XT7Zx4z0/t0p+AFvoIsDlc2
	 PgP3dQ67+SQI/Rpj1J/CNoW+pLKnyMwQnyYcZsq395ArKa9DfcC2JPojCTQ9RnXPEW/JI
	 09i0A3uqEypy9kuQmh1bY7tBL18Ljzm5K3TEC4KYgPi6ooVCX8hOCWIF8owXXkPcwJB+6
	 YK2kVMg3NmQ7pWEcPuw0VgO53oP/nnht0XXHpJQdEMj01LWqFXzuEvkKe5GVOqv6Kmr/V
	 n53L0/Y8UUzZZu3VsOYjtwWJtRXAYaKOflf389mVLhXUYJjLMrFElD2b/O46XBxUjwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZaT0TiKj;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C85E606A33A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C85E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZaT0TiKj
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2615644a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639557; x=1798244357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=ZaT0TiKjh0oAALOK5e4TNHAcrVGhmmkvCNyfpkkAoW5QLGyeiyTd4NmqDGZM0N/WCY
         eXsbXHIoLbf2ulD9+Z1ix07bNy/Q8yMfdalPjQhkhS1sFf0uqegKFT/sqIKH0F94byIa
         NHuB2BWihyMWo2Mm9381qhu/B7jSrkZxaWzsBFGv4yZ3Wiq8Gk9FXCthiCx1v1hYcMAa
         yh/qzgToM3JIDlPDicetFMyRcANuWah2sHVvUAvdfY3DfaBm/9fYzVAt0elWKjyjjGDA
         +/lBoarlR+69noCRP251WKw995rD5U6zSBUklAlB+MHyT5M37Py4oyqYcdw6fRyXraap
         tjwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639557; x=1798244357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=toxikDmtvStl/XZkxIjvDDyIDYpC9oaRpCtvifRsikTCwBlFc2Wml4+XxJFnJ3b7Ks
         tJdKWRGOm8nm064lEiY2R2WKvlbUdcZ3Dyb8ln07OFDifzlaXljj0fitIzl2qBIoctDQ
         rBWSFjGZ+FcevbHYjCSP0BJL5HShg3rlRYpFr7snLEkey8Rok5QCTflAHDQj40nJMpUx
         7fFzBmpE9+0ffSSiUY73cbt3sG6myq63q14kEJ+HUwJaoODqj0VM7pBH3ob6xTSyj0mY
         7BJ7QP5lYi0Sn/0p6CjH3XWJaAfT1kUdFSNqLv8MFFuYXDczTcmsxqafz6DTQ+Fv+uqx
         0ndw==
X-Forwarded-Encrypted: i=1; AL+hErFjoHQhTHIKV7Lcrwd55rnAXaZIOpY5pLo5nxbjgI1gjA1KcTfj00dvXV1uBYDxi/0dy6SwGmEhTN5yT24=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+rjfIPWmImTanssMVDMQGSx1riHaqv60hQjaf8MCZ+mqmLjDF
	eCUW6o/A8gBAw5QJzfrWMgeJv8vhaJsY7QfiqQUjDvXlcC4Gv56xd7uq6EYUa5CyrA==
X-Gm-Gg: AZFdTZfbLZCiO32+VYVVt+C232w/W5bmsLbOum/tAugX/qso1ItDPMl2zULKMLVKB+d
	T7rSxVffCY/SILVm3EQMbi2dQjUmqM/OH2IP43Wih30Fwu466aW1OAmp0Lr3GO5mZ66GPUntQXt
	qpAs9aO6VtvUJn7wqTqSf8WZ67Z2byKhheX2LJ2t4JHkwSpVDfjp01O2q/MKef9NKeEWGkBpunP
	xg70bdeIJOB8NR8mX5QY2OmSWln/Rxgg4bx5yAcJuLmzxRYazEvusNcs0DG/5cP0C9x1Yjn9twW
	wJGaufX8lQJmpcpI/q7r1NLpK+ICuYd7OWVjYkTalvrrVnWALHUfZ2zszteG4QxC44+01Hd7Io8
	7VyO6R7GZshzUj9b6ZXdrpJ3MChADnpJ6I9s69bw7+08Z24ZQaNzFke776E7B29+KNWBat3DZBz
	be6rPsL9/Qd4YgVsao7tWbjePdcETMYijORoHzxYAfQJ44M/QM3fcHKHLaOJzhpYSBlafLaNEPO
	OFPanuw0ffSctRBngTgkg4QC718N70gqzOPsTMh29l6rqRCRCI6L/ygnP+qv/RNaoDCDe/TxD6t
	kfLYSamHO/YRuoN/wRBe7u+Kxf1w4FEgx4TVty6rGQad8EVCAxhk1c709Z/6D+adPB0x2c5lvcv
	Ct/Nus9upOY2p0uNG21VkgsDGpMcgNw13nR2eWRhX2xEvyZ+yGZfxyjePUPMQXslftNXszkmXv8
	8GVLujpGB8cPVYX3EexHRoHSIN0/inffMAYtYPJJBJKf0IQICHT5NHLbXzq4Uw7CVIaJh0+OcY+
	GZkeERD4+vxBbwfmkHB0gxz/naGmjzkZhMZrRrRA1I5eMKXKo/QBp1y+HNUM4dh1vPcu4ncYWsd
	6Chp7FPdBp6NqOlgcUIb3tKD0sBjf2JSsQ==
X-Received: by 2002:a05:6402:1954:b0:6bb:bf76:37a0 with SMTP id 4fb4d7f45d1cf-6cb3634b328mr4187557a12.32.1797639556852;
        Fri, 18 Dec 2026 16:19:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:15 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sat, 19 Dec 2026 01:19:05 +0100
Message-ID: <20261219001911.4120896-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which AQL is then charged as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Found by an LLM review (Claude) of the airtime code.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0

