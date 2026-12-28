Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463740;
	b=HkNbghtO7vhBZKCjn5XT2GvfVfBNP/BIZpksU0F+0kF2hDQdzfPUe1oxkHy3qvVdl9xX
	 r65NXO9GlOw1fHOql2ZPJcrqtN038X6vD9k6di7ngvllb25BpqLbsyU1YMu8fdQxkTg1N
	 9XIFx4eofKJmeQVDftdIcFxxrnlAm6A5hRpoK0EMTqBimkiuKNPi9MfCyV2tcnaEOFrTy
	 e0DJPLLQ6FB3EaNNUT9doFo+M8jYlAUt5dbyHJNAzDQ+AoyUTPxH4iMEcz9FtN9zWKCLJ
	 LgKMxOsoyXBYgORF1k1Y4PIEVYXjzUmH8TKHmD+P1qDhwOdSqeFRW7Cjx04ZsC1ozAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
	b=b00PaxmoCMN2gIr22S17F3Mik2EDmtOXdggV6wuZImZfnuuIdjKFSzy3zDCXr3IEJj8v
	 uHvyY/rIwoES6NyPDwzLKolAmbrV6p2C+GNUm/2hG5CGuABmQa/R4YPqglzdbe9c7HRp5
	 DwC5/PpN6RnvFuC0Xj70wYemm1vQD9SwEx0zqSTb2KHSkbESc6VigF7A4ARTHySsTbbE1
	 Y+PQvUz6Oo5t0hI+FmXzkSM5AEUhyYaK+XLq2C37BjRPGDXY6WCHgrCDM1gn8oWOkAnUc
	 2hVSgPvY2hKJKN3+mXpF82VxcF71Sww76x9WBUrGDSFxqvjjHV+EuRE9U7U5cxBNpXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WQLA9I8l;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6070606A6BC
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6070606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WQLA9I8l
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59a3761303so806680466b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463738; x=1799068538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
        b=WQLA9I8l/tjUZTh+a9OsTv48WdGSiIIRd4hlxxx4WgpO2mdL7ScYvTK+gobBc7iJEO
         ovteq4RqdfUdIiHDOYMQyTwHDr42l6uYuQun5J45PrU7CNbUZLNiZyd/hStuZDSlnWNi
         oorJGrV+BwPRcqveWOFhrRYgXx0t9soMtGE5+pe1OpLcOfElKV+6utCUL0sJWnAoHHYd
         CqRwlLuXwgQgRLyn7zbLEKsYguSKY1bgncc1tO4pG8M2TESlnrFvDAgwXz18frCrdw/I
         IrBEqXxjHH/EAXuAH3cokOpDOUyDI+n2zwqDiNYUG8m7fRJ4MSbZ3t3Tm1J1GJGtLFZD
         McgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463738; x=1799068538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=avMNmcCLddlKG3vg1btkNPQ2H168nXpjEsTJipevFd0=;
        b=VZqA51ySogB9M8IlBs95g7DBXY8IqUG4BUB2UchAsQmyZHS3dujY4qIaGK32vwtWAa
         bbXyZDOJKxFfVXOMPC9opc2tqQfPzBE/i4R1nUJYQsSn9NemxHMWRG2+9qzUwKbe7hlY
         ou+Z3Pe2zQmGloL+hVK6CrbT0G9rryTEerDW+qtERR70eWyzGTfGkhKmGnwq2XNrkvvD
         C4djoOlOM5n4Ytk9E75xIv9PQIgi27afD4tWmZjtYh4yc/zesdOHzGgB6RKgu9H7I1F0
         rCTSq4dI0ENXIjD03xna5pHlAibdrm7OYL9fPGaJx2DgXwIPruY325FSC2ZjtjD5jqx2
         3+xw==
X-Forwarded-Encrypted: i=1; AL+hErGK0YFcziOo9cNMjUAa2UBSGGGuOqMdaPpfuC015LxhymR0xhbqnVJwJygj+knfYxEyExTb1ezkC8jUjXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg76hxkXt1tKZY15p/q1Srg2bTe+PoLp06JGFh08lVrHE97510
	pvERaDcW48cMRCnZsB5mu+gk3qNlQk+7mCVt31uRL9KOv4rP+0jL7q9htI0+TxUMPA==
X-Gm-Gg: AZFdTZfckTYMmaUwRrVvtiDT9xJnAdUnxBWVDHm6WbK/FlyiDd9xo6eWTR4VoH/zAky
	KB81G/cG2iqbn8x02K+yY2wXDFeBgDD2xH5Y1heLegBxpABKStUM3q+DMQMwNkwaVHTlw9V2i32
	teBDIV2ZzrlynrEeJUkv0v8tPoP7LgwZY7HdzNLv9RdsWO7HoSn0dBktb/ouvJore2TeKM9EN/3
	qHrYyWVo9w8hz+p4T+Xo53fBpkY237f5cBwa3bqgJCoi5xUTLC1H/LgDYStyUgbmJgJH5VbARqN
	rtMGmXIMvsSmAnIJh96vdCog+DB579mxAXwqTsPhjYpK/7jhRp7j8qMDbw4J4rvYVRQd/q1Bp2y
	vNrlsGyJA/wQpnndZEFC2rfqDCYYqbIOuaGEwIOVV2fmWv5v57Jmw6mxFCO0YkTgPRJ+CveFqwX
	mHvR9Eko4QKX6zeDZvBIVMd4z3Ys2Gg4bfMlY004tzP4CgG0UiUzyPyUb+Wp6fonK00iO6ErXui
	dP3emDSSKm2zcyOFijxh3duf4FJYt//SQ817oSmpj6Qa0yqxQ3c2zfADnZtNiCPg2tz3+LOjhYB
	LRw6CHrl0+XJkxa1guBBxBeGoGtIftlqTj1/YA/b3WMCJJT1LDxZszl6k3iQf2cCLd9fHD3b4Vt
	OxfF9wT6YVTLk5lkyzohnof8Ea4ZyoWxDpTyS3Ec+1GdS3jF5TbbBS0H1mtLfbpeetrcNq5ZwHX
	8J/meXFGQiAXrhr8kmcf1uTMzHriDev4Lxkkge/OiqAOBV3+bdRAMm/xvlUwy6+/gU3kaPwdrtY
	fAnfHdjmpUxqWS+2QPsEEctu5ZS9XWaMnS0nfbctcYRgajuXtpOOkfh0R+cxe+83Ig61A53GkTf
	x/BYjcSc4gxgfByYZx3dCpU72TJ2Q8ma5vcnLuIOPSAMj2jmVZdJc8Ptee7SJ7o=
X-Received: by 2002:a17:907:180a:b0:c51:f6:216a with SMTP id a640c23a62f3a-c59ea81c3camr1134425466b.37.1798463737611;
        Mon, 28 Dec 2026 05:15:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 04/12] wifi: ath12k: keep the TX power limit of a station over a restart
Date: Mon, 28 Dec 2026 14:15:24 +0100
Message-ID: <583ffac84287569a251475d4e737bb217ad7a3fb.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

User space can limit the TX power towards a station ("iw dev <dev> station
set <mac> txpwr limit <dBm>"). mac80211 passes the limit on once, when it
is set, and ath12k sends it to the firmware as a parameter of the peer.
After a firmware restart mac80211 adds the station again, but does not
repeat the limit. The new peer is served without it.

The limit is still in the station data of mac80211. Send it again when the
station associates.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 67 +++++++++++++++------------
 1 file changed, 37 insertions(+), 30 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 1186379ee09a8..e74f8437e36a7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4056,6 +4056,33 @@ static int ath12k_mac_peer_assoc(struct ath12k *ar,
 	return 0;
 }
 
+static int ath12k_mac_set_sta_txpwr(struct ath12k *ar, struct ath12k_link_vif *arvif,
+				    struct ath12k_link_sta *arsta,
+				    const struct ieee80211_sta_txpwr *limit)
+{
+	s16 txpwr = 0;
+	int ret;
+
+	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+
+	if (limit->type != NL80211_TX_POWER_AUTOMATIC) {
+		txpwr = limit->power;
+		if (!txpwr)
+			return -EINVAL;
+	}
+
+	if (txpwr > ATH12K_TX_POWER_MAX_VAL || txpwr < ATH12K_TX_POWER_MIN_VAL)
+		return -EINVAL;
+
+	ret = ath12k_wmi_set_peer_param(ar, arsta->addr, arvif->vdev_id,
+					WMI_PEER_USE_FIXED_PWR, txpwr);
+	if (ret)
+		ath12k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
+			    ret);
+
+	return ret;
+}
+
 static void ath12k_bss_assoc(struct ath12k *ar,
 			     struct ath12k_link_vif *arvif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -4152,6 +4179,10 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		return;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (link_sta->txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath12k_mac_set_sta_txpwr(ar, arvif, arsta, &link_sta->txpwr);
+
 	ret = ath12k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -6806,6 +6837,10 @@ static int ath12k_mac_station_assoc(struct ath12k *ar,
 		return ret;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (link_sta->txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath12k_mac_set_sta_txpwr(ar, arvif, arsta, &link_sta->txpwr);
+
 	ret = ath12k_setup_peer_smps(ar, arvif, arsta->addr,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -8161,13 +8196,10 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 				struct ieee80211_sta *sta)
 {
 	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
-	struct ath12k *ar;
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
 	struct ath12k_link_vif *arvif;
 	struct ath12k_link_sta *arsta;
 	u8 link_id;
-	int ret;
-	s16 txpwr;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
@@ -8177,33 +8209,8 @@ int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 	arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
 	arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
 
-	if (sta->deflink.txpwr.type == NL80211_TX_POWER_AUTOMATIC) {
-		txpwr = 0;
-	} else {
-		txpwr = sta->deflink.txpwr.power;
-		if (!txpwr) {
-			ret = -EINVAL;
-			goto out;
-		}
-	}
-
-	if (txpwr > ATH12K_TX_POWER_MAX_VAL || txpwr < ATH12K_TX_POWER_MIN_VAL) {
-		ret = -EINVAL;
-		goto out;
-	}
-
-	ar = arvif->ar;
-
-	ret = ath12k_wmi_set_peer_param(ar, arsta->addr, arvif->vdev_id,
-					WMI_PEER_USE_FIXED_PWR, txpwr);
-	if (ret) {
-		ath12k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
-			    ret);
-		goto out;
-	}
-
-out:
-	return ret;
+	return ath12k_mac_set_sta_txpwr(arvif->ar, arvif, arsta,
+					&sta->deflink.txpwr);
 }
 EXPORT_SYMBOL(ath12k_mac_op_sta_set_txpwr);
 
-- 
2.53.0

