Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909243;
	b=sX8cxU5tTvaN38nJwzlfq/88KtzjnhJcx2w7nNRObj41MtUsdlJgey6H6ZM+sIkme6ZO
	 9Es4V3gumjepWjG42bf19CnINqd8Lk88cy2mkl+iHegmiFnd0i3ZhF44wfGx5XhsM7CQr
	 aZM0eFiDoXcDm6QMSO9bk+x0s5NYgoZN/TYsNYvme/Y0EIfue0Da9naNp3DUHwTMmwR5Z
	 YwT3qQHk9cOZysHG042kF6y3SdKvUhIvvAZEFPlOz0bAhRsVjKPsLDi3nFXbO6JZA+sP9
	 elqt3KVudjOHFCwzS/4JPPpF5+Klmxqv6/tTeAIEfS9azSGbHdxkwq6fYrHK0C13fww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
	b=bO9hAH8AN7foQi7JAC5h8cYjjnPOUarL62zqnF6i2hcRUjRYSEn8pty/OvFx//Q9g9EY
	 rnu0u1sDZuj9Bq8UcZsAh23FgZr/hhmE/pRwi8vNspRxidNfE4sQHpX7iq1B13sp5p53H
	 ndtqeiVTR0KkhNDwIx5lGhiswlUmzTtmlZLqJ4Ab/tT/OvMjpJiUOYKnBRulFoEL0xKdx
	 01JuZ8RAmcG5tU3N2U7TnywKumGP3vKSiwuFnFH8nmG6D8B2LnHXY7FKws1L0FMoQIJLu
	 E2W2JLO/tSazvoVPWRCFROXl3iWikcDdECg1jHVWWyriUFv18NR7uXE3OWRI2dDiqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JFvtKya1;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD7A606A6A4
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD7A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JFvtKya1
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5126505cb3so1219779966b.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909242; x=1796514042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
        b=JFvtKya1rEF8Sg192+dqVdatdIZi2iaV4pPq5MQkZHsME17swJAWCt8FpHf3570s1V
         B8je8fopjoCjI8WGVTOhtID/61lHW7JxIqtNDKwXrEd/h8rYGYtn3go8BUHRnKOqYjfP
         MbJvqEyILYJim1IRFPEgJ88KO+zF0I/k6DJ09+S/E3Bp+9Px/mA0/ftonXUhq3rbbNTC
         kjJ9is/fBTT6oEd2Xxcz9pbFLwgOqT7iAMAG5Gh5t8VDmraJaHcVqhPiIv0zQEOOl8YP
         qJsxopAz3c3pjOYFcj9izTVIclU5RlPYQNt3FQZRMHM5qmQdvwrM+wuGQkg9ga/zAtw9
         atcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909242; x=1796514042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0uz6Hf36q8V5AK6BSJTuwcIkl4YmEPLjfh0fpS0BB8U=;
        b=nCkaH3qyHiBq2Tm4cF8jWlybeK6YLasqAxFGkm366zBKQg6SXthDsdGq3rkY5yCdkb
         fJjOf5lFf1mqXDfkLptZFtSbP6Zm5iDXATFwT/tNFxwidvgJzSO+zvvPllyb9GA95V/x
         pywT5C08D++M8Ydj6CHox7+6uJS6UGp9Rmit2iEns9lL/N4DveWxM4nzDtgdD26km/zT
         sO4+6Fc8qfvYz/+oKwdAndLPA4aIT1fmluGJqpVizSHwx/jyJOppirJYckzx7xeeS4kR
         1v4OaDw/NYghBXi6FjswK6Cn45extqNWt1viB90njUBHhEUIBGkOSqMzxW1ikajWUO2S
         lwqw==
X-Forwarded-Encrypted: i=1; AL+hErGzNamBcQoCTRcBsL9OWC0LCRA76v1dNK6/eUVxeoLAs7B/w5fz9lIqZqbe5xdTqvPbeh8bQDh/+jxIHcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MWRufkjlwe8iOmQId+c1Mle87tkXef/N7VbGh7bAb5fX4EzVN
	XcbbZaIQ+jfZcfx4+rf22RR1lFa78ptp/5VdgHtO7/OvwBAg5ShEo8OQkJcyrpgoHA==
X-Gm-Gg: AZFdTZenAM+ZA6kvs9x0ztuYLFRxzWaRC7QASfchBK3XfR545hUD5mjwj+Q7StTgjtx
	lV3HbW5bJKt5LH5NbJ0bwHL5a95tAkQsaYIC3WwCS8YPc99JV+H5KCVGjgHC7rM4hh90i+Ygi+d
	uQDTm+/pTKNTEyok2VUIm5dIcJb1qsOTQeYKgGQKbWYUqu9KQh0vBd/iFICSja7MNRNPE3hkDi/
	gEcE9I55Z06T3RNDiMKwynInksHuJjIDQ7D9MjUM6Q49U9eAKxI9Fo3aYaY6RUfG4ffVWTvcqYS
	ojBy9rZqx+RKj2PE4E99wAlKcftdqLMhPm/4a2aVa2GnF90AN/Qu6ErjZYee5DrXIy+6g3X16EC
	OZZH0+zHsdSjEn7gOesSysyGzFSpw8xXZLNNdpx/hrsAfaEaDXMnqxhFB2oLjlnzwIrEPsqrwJH
	c4SkIkOLEEA4tU/H0/JTjG2mnPHKZKuf3cjBjtFnxORNNzgu5GECLuLDSzmLA28PRMpGPh4G3Wn
	bB+q9H+C6XzE05Mjg/tm0M58eqKhI6RQmEbujHWawMWexGYvaQ5BPLlxvLxR28QYhIozVvGx6Mn
	9FAubERolEKKst9fpIfqUdVAaj4DUstsZmI/MuQzVfvDXBzj1tibEtAis7tlK9Y9IxzZOAThOSS
	PtfaYQ5aS+9ttfm+XTPgSd106j9S4pn3xTM0BciP/OOMZ9ru4709DjkOMWPD0ujqlweCdH4sUed
	aFmS3hSc6G+sNAaQfe+Ncp2AtP3g4/ai61TXqcTNiIM9DdIUpQ84KwgyoXSj5j6MNqJj0gf51eG
	mLq0864Jx6snpZ9WQcGNaEEUBxUclSxQuSnTwIwV4emNaae1rTLssQn3HM8ybIJhJ59rUEfn5Rf
	3iLJ20+o2JG7UQ==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id a640c23a62f3a-c513ac99405mr2485050466b.44.1795909241845;
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 03/10] wifi: ath11k: enable airtime queue limits
Date: Sun, 29 Nov 2026 00:40:32 +0100
Message-ID: <20261128234039.2255455-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

Without NL80211_EXT_FEATURE_AQL, mac80211 applies no airtime queue limit,
and a saturated download moves every queued frame into the hardware TX
rings. Set the bit. mac80211 estimates each frame's airtime from the
rate ath11k reports through ieee80211_tx_status_ext(), and charges its
4 us floor while that rate is unset. Only the PPDU stats set it, so
single pdev chips, which take the rate from the tx completion instead,
would stay at the floor; set it there as well.

With the series and the AP pinned to VHT MCS 0, a TCP download to one
1x1 VHT80 station keeps 22 Mbit/s while the sender's mean RTT falls from
526-587 ms to 42-44 ms (three interleaved runs per arm, default limits).

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: report the tx completion rate on single pdev chips, which stayed at
the 4 us airtime floor

 drivers/net/wireless/ath/ath11k/dp_tx.c | 6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c   | 1 +
 2 files changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 25a91681a2192..d4c98a2459ff0 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -650,6 +650,12 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 			ath11k_mac_he_ru_tones_to_nl80211_he_ru_alloc(ru_tones);
 	}
 
+	/* Single pdev chips have no other source for the rate reported to
+	 * mac80211, which estimates airtime from it.
+	 */
+	if (ab->hw_params.single_pdev_only)
+		arsta->last_txrate = arsta->txrate;
+
 	if (ath11k_debugfs_is_extd_tx_stats_enabled(ar))
 		ath11k_debugfs_sta_add_tx_stats(arsta, peer_stats, rate_idx);
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index ec92c825f809c..bf39005fb0ae4 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10655,6 +10655,7 @@ static int __ath11k_mac_register(struct ath11k *ar)
 	ar->hw->sta_data_size = sizeof(struct ath11k_sta);
 
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
+	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_AQL);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_STA_TX_PWR);
 	if (test_bit(WMI_TLV_SERVICE_BSS_COLOR_OFFLOAD,
 		     ar->ab->wmi_ab.svc_map)) {
-- 
2.53.0

