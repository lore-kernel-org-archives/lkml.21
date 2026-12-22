Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970271;
	b=FUDM6hKfljMKIa8kgDcNgKEzF2ezhiZr2t0i7NcTN/WWk1idDqRbhrxXnhNL4+Th+9Ga
	 E9uhYBAXHoUV2rvra9SNzh+lNLZ+HvC0qgvlQ2k5nzVAtd6xRHPdYz35DH3XJ9yFdjKh/
	 pshOADY1toY9+xwoHgMh51cXkZVjFh/3UKa6W8gy5EB9ABDiHtKhFR2jzCvfmdlOKNi8l
	 IOx+1m6JaCh24/4PDGh+e5bQv4o1sP1en73DLhlF+7kGS/lw6pNRN9uePPLTnmz68OGZc
	 E5+4l7QJvwUdutmUaXCmcjYshFlHN0XtpqfuFyG5Oo6ZYeAsi4aBtzNST0R4JmdY+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
	b=LgNNCRQzrcM4jKWhL6hI0nJDRbWyU3Gu1QDv9XGKr7M0/DzyeSt2nKFJcaHZK8+XUE6n
	 EiAsGp12OEPOJvh8tuZKaAXLxGBL5gmg19nAHup4SLvMc1v7+5+mXlPxigz6Hpo7wMGex
	 QXPTUQQ6mrFK4u4oAOR9pEn8gA6d74YQ+xkJiynlfRe9uWv6ccYewnp/Sts2UrQq1p9l+
	 gqzrPPDDNSBV3yd2i51b+1RmGRFVfqOEJoTrPd93KYX4XbB4AQczEgUNb1OayubXdXfOT
	 uSk+jo1c3UkmeOJIUGF8B8L67zcwDyZSSHUcpsujzEee4WRl66+EFBkJX0FAaoY3yjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ha9Dq3T6;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7BC606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ha9Dq3T6
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59a3761303so193843166b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797970269; x=1798575069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
        b=Ha9Dq3T6JzXHpEy1Z9YuixUK3QaG1uL/0e3sVz6xXRDWhQwLT0aYqYBPwfLYI47+4V
         0fAlmA5GT9U39JgGR8cfJy10FsW8HKkho0UK+AADzWi6ZvvHciNLDfkfGPGBql6mMtK6
         ZQzCO3z50WlSNNucGYdzuzwywB/+Wmg4Kcyk0xN82qFucjbPX5Xs+t4qezhEaz5JnNHO
         xK2UU0gSnOWgIhHPrfaSbv/nGoOeh6xNXjq4HG1oKLKajnByGhSiTSRKF14KL24G1WhJ
         T/f3agQfsZohw+E/K14ZTG0MGTBJ5SaWiLGhnUw5llj+4k9ltqZp5nhwJp7r6bgiSgex
         WYHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970269; x=1798575069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvNDXsxT4IqmTRP0jZ3RDeILaVyunsfF/hv4cjD5qF0=;
        b=yjkfQetYDAFKXXyEWjAgUgH5N9MrErpYzk2H4ON3jt77+abln+7GDpeXp0CvxudRO2
         qpHzFOm5zo6u6vHhoPt6kHWtIvXC7SRACSXpUEr1Jy7H+Fhz4R0o2riBMnaEap9lCBYf
         2+NiPDDQKvoJz2ytQlfrNMtpCUQ5jaxeOc6E19V/N3M2ZXABbW+tSqiCvRCqaRFFQm2H
         qe2ceU8mqUxBIgFBBtAQdCY5f+QqnJDhkBRMvI9tdIDzZYUuxfKK8f3fJrsMuOLj9aI2
         idF5/RM7qj1hnP29I9IQrKDf61gVn4H6TBdz3lak5ycO54wemDAeHxlmEE1SyDRQJzEg
         2JZA==
X-Forwarded-Encrypted: i=1; AL+hErG5TUv0ceFK9T20RCZQXDYH3TFd3lOD+4EVu0Uj6gQraPkw2CuSqU2gKixdW8XI3E7bvxxxOZm/MNVwLyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIsVSYnzWmb2NHlGONYYBsz59cBCrM4rvh0yom7QBnrlvkgN7d
	Zs2O6BuS2Vw80EP2r3H0LldPrQkRcrAWQuGbU1f9Yu2tW8TAyqRvRoCpHO+hqDTsLg==
X-Gm-Gg: AZFdTZdwIs9/PrMxsXJDIomQWzzjqI1fJsoTYwoZUg90NPv/dm4jHxpfvoqKIofdrtb
	mV2QPvP1nU6WnsvCP3RzsmvqQ6Y7nx4Oi2nubOB3VKoF2hyTF1USQwzRCPv5VVf22A7rEPc+vt2
	bzqlRh53ib5gxXnagulYnSzhhkhHSaM00Diy3Mv5YHqPy8j2gjpbA7zewBKbk3Au6wYcryjGVFa
	CU6l+Ekd4wtLryryIwZcJcedPjYQ7j7YDb1j9lozAIe0dz2AVAVgj3Fkm4j7V8uovrFTDCXrVqc
	8Pyxrxi/d7IF7Q6QX49Iu/rpi99Nq500iD6eRQbMsqyLOxIq+ic4NuFtgi+x8DVFjTLCxOQX8fC
	o7WleZNi05U6ch1a+JWj1nZfqEWfl3JO/GvZjf1ab+cTDP3NucHqQ+hpstkGLiY1HB5oogMBToc
	kr/+vwK4wXi0MAgnIf2swq/VelGDyPk40GYFZS1ZNZzweNAYmRQix3iSR3r5ElPOTC8QEUYw/w1
	zlyyekqSmJhUcc5yUAnGMX6rS0tn6hjyKxGLOyTWd8FsLxB6+XRLrC3SjDXCbo2FZ5/XB24meot
	PI9TXqI61RImO0pDjLtgFTLJR5esYXbWhj4LP5GJUbpEc4ry7m+gtJY2MhTisHm1wtxp9kBszQY
	M2vzvXtGOj5gCx9/x1EbI5KfhbLvxVbWr3pehmA1gD2RFqnsrlL/ali3FBLBHkOe0Nhjg6/BcFZ
	ajYhSxDe+5dD7aHwIebkNXbmAQ8WiE6TdaL8aDQUrPGCsYlVo90SgpkBd6XCaRCzeHzNu3vyzTf
	xG6+vmq61rQWj+UkqjfOVyYtW4VspwFcjFWcvK+uAYDp/+6SaCt7XQGDAxgk8Pcea/W1rNsc4Z7
	aPH/fEVsFyaSJNmmtImKHbhzAunUgO8=
X-Received: by 2002:a17:907:9485:b0:c50:576f:b3a8 with SMTP id a640c23a62f3a-c59ea948d30mr239643266b.48.1797970268596;
        Tue, 22 Dec 2026 12:11:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm277323966b.73.2026.12.22.12.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:11:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Tamizh Raja <tamizh.raja@oss.qualcomm.com>,
	Nicolas Escande <nico.escande@gmail.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>
Subject: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
Date: Tue, 22 Dec 2026 21:11:06 +0100
Message-ID: <20261222201106.1923711-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

ath11k does not fill NL80211_STA_INFO_TX_RETRIES, and mac80211's TX
status accounting leaves it at zero because the driver reports no
per-rate try counts. The HTT PPDU statistics carry the MPDUs tried and
acknowledged per user. Report the unacknowledged MPDUs per station as TX
retries and leave TX failures to mac80211. Over 6 runs of 30 s the
station's TX retries track the firmware's pdev mpdu_requeued counter to
within 57 MPDUs.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Tamizh Raja replied "Change LGTM" to v1.

v2:
- rebased onto ath-next 6c17058df513; since commit 3b39391ba07d ("wifi:
  ath11k: read a station's TX rate and durations under base_lock")
  sta_statistics reads the TX statistics under base_lock, so the counter
  is now read there too; dp_rx.c updates it under the same lock
- dropped the Assisted-by trailer

Built with W=1 for x86_64 and arm64.

I used Claude (Anthropic) to help write these patches.

v1: https://lore.kernel.org/all/20261018171803.1545946-1-julius@bairaktaris.de/

 drivers/net/wireless/ath/ath11k/core.h  | 1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +++++
 drivers/net/wireless/ath/ath11k/mac.c   | 2 ++
 3 files changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..f7ba888b617af 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -556,6 +556,7 @@ struct ath11k_sta {
 	struct rate_info last_txrate;
 	u64 rx_duration;
 	u64 tx_duration;
+	u32 tx_retries;
 	u8 rssi_comb;
 	struct ewma_avg_rssi avg_rssi;
 	s8 rssi_beacon;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..726a9fc807a0c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1454,6 +1454,11 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	sta = peer->sta;
 	arsta = ath11k_sta_to_arsta(sta);
 
+	if (usr_stats->cmpltn_cmn.mpdu_tried >
+	    usr_stats->cmpltn_cmn.mpdu_success)
+		arsta->tx_retries += usr_stats->cmpltn_cmn.mpdu_tried -
+				     usr_stats->cmpltn_cmn.mpdu_success;
+
 	memset(&arsta->txrate, 0, sizeof(arsta->txrate));
 
 	switch (flags) {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..f9559c9045efd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9438,11 +9438,13 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 	spin_lock_bh(&ar->ab->base_lock);
 	sinfo->rx_duration = arsta->rx_duration;
 	sinfo->tx_duration = arsta->tx_duration;
+	sinfo->tx_retries = arsta->tx_retries;
 	txrate = arsta->txrate;
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_RX_DURATION);
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_DURATION);
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
 
 	if (txrate.legacy || txrate.nss) {
 		if (txrate.legacy) {

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

