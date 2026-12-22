Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977743;
	b=HqM6VtwPdnC0CP5giJdodFj628PNZz+UW96cY/j1VUgOQ/kXoRWVGyIvD949WMKZ+IEK
	 8LOI3fF8fpI+q1oFMCPnvOQiIVQejPIwN65mYMsZTJ22AQcJZvpowvkCfwMrYKwhR8Q1P
	 CrCo5sJsDFoeb3rrLESBrVYrdHVR02+Xr8K/VCsI9aV1aQRqkBHAT28qAMqLuC2ahr5Qk
	 /nrujR/96fjKVl1/CtmiF0f19ZyfWXbjdtt8u6uWcl8trdy9SMk+dN/UyLPJlSCgWutWI
	 JzGSHxA6T8geHg0JfuA7E4mYm0k4xlN1pj+ol+0KuPSCm/cQ+29rYNGzeAF0sYrvolA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
	b=nu6Knv4qC238eWv2o3+XfGDhYgBKDtermSMq02UBnUwbDdWyZ39LiDeb1EMJ+pAoyMb/
	 0gD3E11nP8uyaQfVyy06jAn/Q0tAACXljrlEHVp4s7yfIDHAbzvJTHxL2o5Ag9JVUciYE
	 Oknom/LmA0UlYGJwz4QL/1wAFwEfpVckYNKEJZ1+NlxFwI7vAB7HyL3cLMvu1Xe1Jemhp
	 c50++/LVq/+8gTHslQHEZ8LmpMzm6aIc0jpFaw1SPVCgba3+rqAqEJyUkvUIMGY5J8qTm
	 9bAHtvW5oV5nAJHD0zMCP97RQLeokSkbVug8jfNe/FjIxOW85vYEODljujieJRuXWKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lRX49s2z;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B358606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B358606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lRX49s2z
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559930c761so161192066b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977741; x=1798582541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=lRX49s2z3hKSpbFVmyb+vVqmhFJzckn+i6uBCX22rGFt7oPGS4LTiN6ifEOZBGzwVB
         RlgroqHHN+x0RfQuBpibKQYz/sDir4uRdqXB2NEDVtqVQwN6ERkKNJ3769+VbtmIfx29
         fAwUNWWECeshCxIFmAe4l48OWiJq/aE30tAdT0aqfbffLfyUJ++w3MMYbQYdM7KwFGjE
         83tYvUkFB8oue1pydXibwnQJFBHiGo4l0zOnc8zxj4fqVsvOu01VgeuHO+46kVV7MZZI
         mMR5PfuROF/+h4Ud2WzXA+3J1eq6pRpnQi9HHpmm4LbuHnyRPCnHJ2eiYTVN0TDVsd1S
         WBtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977741; x=1798582541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=CSncsT89sjai1C8NGQnJA2u4OiXrmMhO8W5yD5Rg5ztsbt9r+l26O94L+Ye0e8s/Tc
         gJYfkVMxSRGYmhniO1dhoeQ+J45fZUuHtEBwYWPRYacyFWgY9dbq4RJ/wpfEMNCa3hL7
         y8Wv5XWlcHdgJMsL1bmqRij9WiL2vXPhi4EclUaRIRiuyIIdpJXQci1Pk3u8U3xYZ7WD
         9mjUu3uhp2sdp5qP0KfWo4CesfqunC9BsJDlF6tijSG/pXqBSU5Q16HK8pmE8Qyj+uXu
         YSgqGjn1kKomZ0ER+pVXjhrnVmxA4K++v45pYCuM6n7tHoqC0nKqHhuk4Qg6HlKR6x78
         54XA==
X-Forwarded-Encrypted: i=1; AL+hErHdfn7icThlDJCKs0IDY62itjr0OONZu4WJlGpL/t1Ldk4yU+UDeWZdFdjKScUEyNW1Yq+63pC8gT6TXbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZoX2y+NKqLgse4FbEjiOY6NuxLbZAA9fUOl7ZEK1tzAO96YCB
	3ueUFz+NZA7EOs6fHz9HqfO3DIlenb8OH+89FCMCKoz7bycvM+2TAJB2P+owVTNn+Q==
X-Gm-Gg: AZFdTZdJhOMuGjwutgKbvb//aMAhcVSqpW40Dr62pSCg1Dw0YnGX4UUda+IoOSasI1/
	/B86fKBlMrWxhcUQB39Ta3C+r3HHNyU/XY4HfREdwmd3P4waKAh23X9UqFP6fDGwEXPRgAXFi5L
	ZxnncNHRbg9QS3SXKdImfX6enNJMd6d+XBTzKaJbqJ1jZsYloqVo09D4+AHVW0ix40wscgkuX5m
	NSts8ZdBGX35Q85zNJIXV2+GxGp+iYGCcXM7MXYJKw17dObZMuHTQ4JLKjhY16+2IRNQLCy9Oi0
	kp1m1Yku/nQJ5VZAPY7oOuPXOSzc0WgoNcnGmPTK/x8aubfVUVBtjTd4jm0i6qB9arSx1lzUw0d
	P7/5CKXRCslw69zfKSyKQ6V4ZL/5kMuJ7GaSkDR9Gegl+0m1VeEStxqhEDql6uSYaRLgP+vowO2
	9thV9u0yMKNc1GajNUM0PnWzYen30klYRYwcFPC3+31XazPd76a4n2gdS+Ul0eFwZRIopzv0yg0
	41o4SdObyDyILt4uval22pa2VLzeKMDTjwzOp0TW8DuOy1HHxxFJDkjJ2FB9AogRTRuut4VakVf
	Fw439AsQVvKKVJbSLe7VwtJLqQsqGHTAkWgm7oYViKZ+SY0XCwKwzjE8FIxkwBuwJIRNOVo5eyJ
	PrWMTkt2P80E3ev6fV7eJokyxNjWmjZ45v5x7tTr7wVKE35R0tTV3pvC5HdCMgisHB51DAygIp1
	Og1xd3MyOINrvneuVFZIFQOaN5CQpJ7mVag8PkudUGnQNZb2b+q4gxRoUhouLgXXNyaTLbwRO3j
	2/mDui0YsIn3ktST1hPgoyQEFUGxxN+DLcQgjFoTtO+HZTtSs8ZOSI+IT7ecu4JwU+nmzbn38qg
	KvN60Jd4EomFdeHw7qFL5KLglfVdk8Y=
X-Received: by 2002:a17:907:a287:b0:c59:9a7b:58e6 with SMTP id a640c23a62f3a-c59ea7fe1fbmr237107166b.9.1797977741540;
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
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
Subject: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Tue, 22 Dec 2026 23:15:32 +0100
Message-ID: <20261222221535.3685834-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

ieee80211_calc_expected_tx_airtime() takes the band from the channel
context of vif->bss_conf. An MLD vif has none there, and band 0
(2.4 GHz) is used instead. ieee80211_fill_rate_info() then rejects every
rate when the wiphy has no 2.4 GHz sband, although only a legacy rate is
looked up in the bitrate table of the band, and AQL charges each frame
4 us.

mt7996 and mt7925 support AQL and MLO and report the rate as rate_info.
They take their bands from the EEPROM and from the firmware, so a card
without 2.4 GHz is affected.

Check the band only for a legacy rate. Pass NUM_NL80211_BANDS when the
vif has no channel context, and look a legacy bitrate up in each band
then: its duration depends only on the bitrate and on whether it is CCK,
and cfg80211 marks a bitrate as CCK in every band that has it. A legacy
last_rate index means nothing without its band, so that fallback gives
no estimate then.

Fixes: 8ed37e791960 ("mac80211: use rate provided via status->rate on ieee80211_tx_status_ext for AQL")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 4. Name the affected drivers in the message, and shorten
  the message and the comments.

v4:
- No change.

v3:
- New.

 net/mac80211/airtime.c | 47 ++++++++++++++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index d3b911fb711af..88ebe296d2c83 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -622,15 +622,34 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL_GPL(ieee80211_calc_rx_airtime);
 
-static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
-				     struct ieee80211_rx_status *stat, u8 band,
-				     struct rate_info *ri)
+static bool ieee80211_fill_legacy_rate(struct ieee80211_hw *hw,
+				       struct ieee80211_rx_status *stat,
+				       u8 band, u16 bitrate)
 {
 	struct ieee80211_supported_band *sband = hw->wiphy->bands[band];
 	int i;
 
-	if (!ri || !sband)
-	    return false;
+	if (!sband)
+		return false;
+
+	for (i = 0; i < sband->n_bitrates; i++) {
+		if (bitrate != sband->bitrates[i].bitrate)
+			continue;
+
+		stat->band = band;
+		stat->rate_idx = i;
+		return true;
+	}
+
+	return false;
+}
+
+static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
+				     struct ieee80211_rx_status *stat, u8 band,
+				     struct rate_info *ri)
+{
+	if (!ri)
+		return false;
 
 	/*
 	 * ieee80211_get_rate_duration() only handles these widths. Drivers
@@ -678,13 +697,16 @@ static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
 	if (stat->encoding != RX_ENC_LEGACY)
 		return true;
 
-	stat->rate_idx = 0;
-	for (i = 0; i < sband->n_bitrates; i++) {
-		if (ri->legacy != sband->bitrates[i].bitrate)
+	if (band < NUM_NL80211_BANDS)
+		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
+
+	/* every band that has the bitrate gives the same duration */
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (band == NL80211_BAND_60GHZ || band == NL80211_BAND_S1GHZ)
 			continue;
 
-		stat->rate_idx = i;
-		return true;
+		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
+			return true;
 	}
 
 	return false;
@@ -727,6 +749,8 @@ static int ieee80211_fill_rx_status(struct ieee80211_rx_status *stat,
 	} else if (rate->flags & IEEE80211_TX_RC_MCS) {
 		stat->encoding = RX_ENC_HT;
 	} else {
+		if (band >= NUM_NL80211_BANDS)
+			return -1;
 		stat->encoding = RX_ENC_LEGACY;
 	}
 
@@ -827,11 +851,12 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 	int rateidx;
 	bool cck, short_pream;
 	u32 basic_rates;
-	u8 band = 0;
+	u8 band = NUM_NL80211_BANDS;
 	u16 rate;
 
 	len += 38; /* Ethernet header length */
 
+	/* NULL for an MLD vif */
 	conf = rcu_dereference(vif->bss_conf.chanctx_conf);
 	if (conf)
 		band = conf->def.chan->band;
-- 
2.53.0

