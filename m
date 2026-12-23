Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043460;
	b=D2AgIx0KCuoSQhjnnyKlCuGnuEUK+XDitybV/3ZY6HlmLPdH4/3XkJ03ZM3aNr1hKCJJ
	 vkdYCiibn2/+iCqSH/maJ7nhFhQBEHYsUbuPiVvlz5V3YKj8jge5bQpeD5w2W9nSEHbwe
	 TSRNHMqCKH31OLlVeZ4W0vwZHkzc3xn9Q1ck3ovc56tSpSxRXlKDhqk/I0LMuIv6WXx/v
	 p7iQJqV3iyqWkoSE+3e+lZHvXDY8mfyqiChfzTMVgM//9neMmLbUthJVgsCVJdCoh9P4d
	 KOqO/nb/UtK3Uc36GiP/bgeFVF6dzc/mruOOuZ2dKw1S68QyQ2YRqxvj7cl8LHC5T9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
	b=ZpM9CAxdodWKYd81YSOqXqte1pMvdQ64Ojev5+ExcBaCHuV75pv6MP7hxQNOBp9N588L
	 EeTFXIFtXlzrQqTIOtIGDpUVWAY0DghItAT3H8OWAKNIyLq/pvmqkL00EZMhOSSJbQfR/
	 KO6AzHuqyV9iLsripjosRX+ZcSGwc5Uc4gBXhHLBaMcz/R/nlMCqSYKqUyGiKxMYe1q3j
	 Imhb1ufGXkHRYykXTN9nTU866VWAumiqfnbLUyVqB0Qg3KvmsNb93vSF1YJo6T9jSEXgN
	 +rmQCwMy5gYBhtJiOHCuZ/zj2/7m3/Q0THp4c5iVwXVmM5ZBlRUgL6dnvmJld0FeOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvXtr8sP;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C8B606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C8B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvXtr8sP
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-702fd86d674so1996204eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043459; x=1798648259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=XvXtr8sPEWPQw4KBduBn0ooM+/WqLgBflaiV8og9r4g8eoiaARhxRmbJfymZvNfOxp
         IHx/VKeaIAd7ym7JbSq64sY6lyPKAP8iv73rUUNAC+Tz2NVpWoYF04cI2iEkzFAqTQ6q
         /9IcIi5BgcvAByRngVLCuiyjt3ZaZtt8vPi3bEkD+aiBz1IeW9WWHonkKs1vjHTFANKq
         zGLHG8tNQx2GqpSDJ77EBvklnZwWHbztlScf6KXSkr6WxMogirQNE2JOuRThAXvo7g7p
         S/byVE99SmEVVRbcYzpFH62wlcFVbdA1XHCqLkRo6zbfMB7cXMf2j6TN+Zzig/CIefzd
         jERw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043459; x=1798648259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=pMNLyX1hXHUEAfp5Z/IeOd0zz04mG7olely7LkyNCr1jgSpCv1y8F0pa7KZQCSy4gl
         eAKjK0OavxoMY1SAMXsCl9qzW/BCmar4NtufngtMpCwKL4kB0E/gqmszv2IgCqPt1EaH
         0GvcLDyz9HojzXrZxdrCbp6vcHHYbLdTmiqAXD0rl2Qaau7DH3YPrsVL2xmc8IrK1gcB
         gH5y85FUoA8AUynvK6QTmHomJvXpoxfmJB/kLry3od5W70E4QcdDINylnPeNjEIoe6UT
         8rGg/wKXd6GivPstf+o25hoCblvNAqLlSIt5o2ykl6rEMOEz4h2yPSW/qCPNYFvhng2t
         7qCA==
X-Forwarded-Encrypted: i=1; AL+hErGL7lBgOcyzr9nP8HMgZWVu6QxpNUVpYrXzyUN3kUWIVVgPXx/zP1iR9Qcu3zms8y+Dzq7TzD5Jvc1Tazg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj/NCW+SC673xCO03pQtn/M2p8dSCYodx3ftqwFxlGxZZ0m51B
	GCWVma+2nvwlsxnNYE/B9AP0EzQqitQdDQ86E6XJdguGgtYYKUT/C3QK
X-Gm-Gg: AZFdTZc92X2ShW9pMRUjQf05y/1YnMslpbTEU8CzuQS41obmsR5ADEr0FuM6T1C6Joc
	/rJ76jaczHQjpHsoFFPkrb51qwgI25GyfvbfE17zEtBam/Ji3WGUvDDN5F8CVCMAxyKeoDGDsoI
	jmLA5BCy2yUinVu318LP5LoMThcWaQ6mN78obgQYBxz6RvDjh1J7Y9AWZ0y0n4Q2IamZ5CzjdSQ
	y9xzL2ztI85ahT5Br0xHrFMLNlVCUjYP5zK1fi2VDmmPPe8cUvCHPs2VOZe3YpjGb+370f7Yeu3
	iMzk9ne8j29M2EQhsZ2OWaraHIk8P81086Lj4ITTY3WNZbX8CT0vPIqtZBw2wNMEo2BgFSNgnml
	TTqMpRl5oTJgEEY0c3wArrvZ6N+8ooytTqSIfqB0/LTbK+7VIxYOVLVXJKBbjt9Vm5kliMo9kJD
	6TbcazGBB5mJ5JXRM6cZqFMYqOpSUNmtOvwesWjrLDhafXROy6vq8DrdOAFdM+IMZOxJh0Kzuhl
	iV2M5R6VjMlR3CG6hOYAYJMYyxrOz1FUdXBSM0WugsNqNv5reiQOO6nlX7rkfbuVr7JaKJuJW3U
	jpb6JOg+alDe5JSj7XmslT4vskrrPb+rrsR48Y48QxL8GamBN+MGZe5gd/dhpUsNWJSLkBOMH5j
	wDHFnBMJvQiwReE9PqZlcrbUzLQG2jteADr5Nskc=
X-Received: by 2002:a4a:ee0a:0:b0:71c:8173:62a2 with SMTP id 006d021491bc7-73abcd629camr4284977eaf.1.1798043458807;
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm7801851eaf.8.2026.12.23.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Javier Tia <floss@jetm.me>,
	Leon Yen <leon.yen@mediatek.com>,
	Hao Zhang <hao.zhang@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Nelson Yu <nelson.yu@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Rong Yan <rong.yan@mediatek.com>,
	Quan Zhou <quan.zhou@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [RFC PATCH mt76] wifi: mt76: mt7925: add max MPDU len to the EHT capabilities
Date: Wed, 23 Dec 2026 16:30:29 +0000
Message-ID: <20261223163029.3460773-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mt7925_init_eht_caps() does not fill the Maximum MPDU Length subfield of
the EHT MAC capabilities, so the device advertises the default of 3895
bytes there, while it advertises 11454 bytes in its VHT and HE 6 GHz
capabilities. On 2.4 GHz, where the EHT subfield is the one that counts,
a mac80211 peer then limits the A-MSDUs it sends to this device to 3895
bytes.

Advertise 11454 in the EHT MAC capabilities as well. mt7996 has done so
since commit 1816ad9381e0 ("wifi: mt76: mt7996: add max mpdu len
capability").

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Not tested on hardware: this assumes that the device can receive MPDUs
of that size on 2.4 GHz as it does on 5 GHz and 6 GHz. In QEMU, a
mac80211_hwsim AP that is given these capabilities for a new station
limits A-MSDUs to it to 3895 bytes without this patch and to 11454
bytes with it.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

RFC because I have no mt7925 to test with. Can someone who has one
confirm that it receives MPDUs of 11454 bytes on 2.4 GHz?

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 8d591f265260..29ea538c07ef 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -177,7 +177,9 @@ mt7925_init_eht_caps(struct mt792x_phy *phy, enum nl80211_band band,
 
 	eht_cap_elem->mac_cap_info[0] =
 		IEEE80211_EHT_MAC_CAP0_EPCS_PRIO_ACCESS |
-		IEEE80211_EHT_MAC_CAP0_OM_CONTROL;
+		IEEE80211_EHT_MAC_CAP0_OM_CONTROL |
+		u8_encode_bits(IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_11454,
+			       IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_MASK);
 
 	eht_cap_elem->phy_cap_info[0] =
 		IEEE80211_EHT_PHY_CAP0_NDP_4_EHT_LFT_32_GI |

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

