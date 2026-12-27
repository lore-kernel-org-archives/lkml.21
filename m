Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798349567;
	b=jwDMuLdPBSg+TdzBE/r10OSXx+fns4W2rrid7//grfPETwD5RIk8MLUBzCjBTBA8Iqlq
	 jGr+cuKEgrfiIX/0P3erHW83GcLnKzYdfKg3N6/BPq6rFOK4cGJAP8XaD9H4+93S2jEhr
	 6rD3sCVWFLgXX62A9yBfQC4DbGnrOhbtS/lDmu4ee4SbyJMCeDVCISXF1qhBqCMaGKig0
	 Bxo6lMo2dFIY2qgA5JT4rNEPSPSf5FDrAjEnNDrW1OC163NjFDZm18nNeD/E0LMnr7GkY
	 Sd7QgzIkhx5e8Y7eXajcATju1UVaSoLWUa9XYiS92lKVnIsw6G5Clz9+8CenAjTNCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798349567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jNW1Oj1WhX2kY74vncuB9yke9+CQTE+w/7l/4beM4EE=;
	b=grzQkMR+T5C8wUeIutvnISH6iP4XmGASWLabLnNv2Td9hUKVcHK4WaZjTFlTZBQaBvln
	 /c+KQI8InsCFB/M9U/b2SUzSazuUL7NAZZlla9MHdm1Ei943KJgxrro+uozI5uF2x6OVN
	 0BpBNBy+b/RipNG7GVNgBRzF1roUSQMz1iqe1dnjU3P+d6C23AdYHgQoJ4Gc+oJmLSONk
	 GEpMAZMI0lovthkKast4s+nPL7MfzCcoiK9tQTJlpBnofoKSIeHC7kPhGi7xYytKKk5t3
	 WrGnh7qy0/yIjMOrgLO/bHaXgQVjcohY3V0lha9LLJ05mr8tH8v2J7AGTEkiyy2kqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNAoiOBi;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3231606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3231606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNAoiOBi
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so6667653eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798349566; x=1798954366; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNW1Oj1WhX2kY74vncuB9yke9+CQTE+w/7l/4beM4EE=;
        b=WNAoiOBiKblX0DZszrobKIA175+f5uwQvTg7nPV8o4uO6DsfcOaKpYAG5r8YtsCaWZ
         qcYfArbzmlvilEVq9wYweOd1TpckSYRVLscyzoC1tDCHZbFg7rbTToodG8rDwx92rCQn
         IRzhSHQok3mFTCG5rBVKXNCpEpDa/8kLi99VKgOPAllZ6wypmmjxbq66QWCbvsRKCbhz
         VajpxH14bIcI7jqMMaBU4wla1b2hAkzGmqCp1GYL9qJoqJ7siCGJv338IGbRCNp/0jjB
         zYiRyKXzndhbE9wVhnJzBvgfjtdOkpw8EEPTsJPF2ZX821GSchAF4hVAQ0vS/T8G/SB9
         3Gkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798349566; x=1798954366;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jNW1Oj1WhX2kY74vncuB9yke9+CQTE+w/7l/4beM4EE=;
        b=pmivcp6seij04FDA5uYY3+tfLQXyMHt3CF1KsxYJt+xyAHEnFn3XOYUC2di3TINwaw
         VIGME4D5Oz/jVUJoPHcnM+Uh8T0J8AseA+eDqkOjk/6h9aJdZrni0Dd2sti948Ttsa7V
         F1exrPzMsnjNHSqF8P3YeTrraApcJTnlz9l3Jre35kJZnqMPbn7wXsAR97OlBSNKa53k
         jBRZNdkjWVYd41ouzOStaPbVBOe5fmszf9fV8IeI0HmJlz2F60NUqBb0Rd42pwL08IQc
         GGdTM0U1xkExNxQovjLlW4RpnYfs2ZEXfGJt4pUzccw7Xlhi0Kb5d0bbcAfoehoIA52m
         Ogvw==
X-Forwarded-Encrypted: i=1; AL+hErF4f+tNMAPBdKnzG8y/y0L3ZZRLj4ki5GB0G3oaO4WyqzbJMU/lCoLsh5a0bgbB031rJvgclTdaNj21JbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVMLSevIRALyB905UZJOYDugOtfSKKDYrmwtSI4OHAN8LzRrrc
	Bkl8cNNMegJyfG5wld3hgC9WTmHN4LJcvu0ftnvwKIxdta3Q4ZMi6uWzs3/GXetjc+lMdw==
X-Gm-Gg: AZFdTZeHTPpvy4rof8+HKPhY7XptihKfl0okwu021V+n7VgnbPiYHNittwEvDZaQyPP
	HOwRfMyfeiBu3iiStLurA23TUDSymyhsTpr/I7fkBbpsSIzKwelKeFX/kWbuqmLcAVu/Rp4z2Bw
	azIH5xMe25VCZ/1godVdo4oK/s0hEYmS9tsgSV9y8FP5GGKsJiCN495pQ/eZPc2ZiqZE3R1F1w6
	hFRhy7PMgycpVXxrG2bbwh0Ou978SevZ71f2WbVkfGX9cIb9dJ+man2ik5qeHOBfTZL6ju0KnKc
	gJg5ZreBH43tGMTEJ/L1mOXiEgfmI21g8iW5t3pBdgmE7C6HROKxjjzNAX8CEsxLBfyPtAGzJE8
	apuffocdsLh6VXBAAlRhXg0Nb2k0+OOfafMtXoMq99ihplkCjPgRd5DCM38A3n0X8Dts8DmQT4C
	EzyvvrAFLYKxgfvcBev9BzgLDhh3LpH4Z/Gnum89imwsaIeFNOpcVShLlkyQSIHlKgCTckCF9X/
	c3FTCQNsG2n9M2zrxrEFnpZ1XreVs6I88UePI6ue5QQcaShBe8OKnlvxH2KF7b78X+CTZL/+/L5
	IrKMxEwunZiqLZ3J6Mt/tA9Kw9tbrq1mYClRMEjI9KSnoo5zS1gx6Vg643fyJri/UvXj1qoaMsn
	hpb0=
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr24898717eec.20.1798349565696;
        Sat, 26 Dec 2026 21:32:45 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm54641792eec.15.2026.12.26.21.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:32:45 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com
Subject: [PATCH] wifi: mac80211: check rate mask when starting AP, mesh, IBSS,
 or OCB
Date: Sun, 27 Dec 2026 13:32:31 +0800
Message-ID: <179834955123.31160.1372524242764139745@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit e8e4f5280ddd ("mac80211: reject/clear user rate mask if not
usable") added ieee80211_check_rate_mask() to reset an unusable user
bitrate mask when associating as a station or updating basic rates via
NL80211_CMD_SET_BSS, and validated active interfaces in
ieee80211_set_bitrate_mask().

However, an interface that is UP before starting operation (without a
chanctx yet) accepts NL80211_CMD_SET_TX_BITRATE_MASK with an empty
legacy rate mask (for example when HT/VHT/HE/EHT are supported). When
the interface subsequently starts beaconing or operating as AP, mesh,
IBSS, or OCB, ieee80211_check_rate_mask() is never called. For AP
beacons, ieee80211_beacon_get_finish() falls back to
sdata->rc_rateidx_mask[band] == 0 and triggers WARN_ONCE() in
__rate_control_send_low() ("no supported rates ... in rate_mask 0x0").

Moreover, AP (before SET_BSS), mesh (without basic rates), and OCB
can enter operation with link->conf->basic_rates == 0, where
ieee80211_check_rate_mask() previously warned and returned early
without clearing the unusable mask.

Update ieee80211_check_rate_mask() to fall back to all supported legacy
rates on the operating band when basic_rates is zero (preserving the
existing basic_rates overlap check whenever basic_rates is non-zero),
and call it from ieee80211_start_ap(), ieee80211_join_mesh(),
__ieee80211_sta_join_ibss(), and ieee80211_ocb_join() once the channel
context is configured.

Fixes: e8e4f5280ddd ("mac80211: reject/clear user rate mask if not usable")
Reported-by: syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2c25dc.17e21be8.380889.0512.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the warning in QEMU x86_64 with mac80211_hwsim using the
syzbot C reproducer, writing the fix and changelog, and verifying the
patch before and after the change.

 net/mac80211/cfg.c  |  4 ++++
 net/mac80211/ibss.c |  1 +
 net/mac80211/ocb.c  |  2 ++
 net/mac80211/rate.c | 16 ++++++++++------
 4 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9d7c03b6a..f07f79ba0 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2037,6 +2037,8 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 			goto error;
 	}
 
+	ieee80211_check_rate_mask(link);
+
 	err = drv_start_ap(sdata->local, sdata, link_conf);
 	if (err) {
 		ap_tmpl_replace(link, link->u.ap.beacon, NULL);
@@ -3648,6 +3650,8 @@ static int ieee80211_join_mesh(struct wiphy *wiphy, struct net_device *dev,
 	if (err)
 		return err;
 
+	ieee80211_check_rate_mask(&sdata->deflink);
+
 	err = ieee80211_start_mesh(sdata);
 	if (err)
 		ieee80211_link_release_channel(&sdata->deflink);
diff --git a/net/mac80211/ibss.c b/net/mac80211/ibss.c
index 69c462c71..ec105088a 100644
--- a/net/mac80211/ibss.c
+++ b/net/mac80211/ibss.c
@@ -312,6 +312,7 @@ static void __ieee80211_sta_join_ibss(struct ieee80211_sub_if_data *sdata,
 	sdata->vif.bss_conf.enable_beacon = true;
 	sdata->vif.bss_conf.beacon_int = beacon_int;
 	sdata->vif.bss_conf.basic_rates = basic_rates;
+	ieee80211_check_rate_mask(&sdata->deflink);
 	sdata->vif.cfg.ssid_len = ifibss->ssid_len;
 	memcpy(sdata->vif.cfg.ssid, ifibss->ssid, ifibss->ssid_len);
 	bss_change = BSS_CHANGED_BEACON_INT;
diff --git a/net/mac80211/ocb.c b/net/mac80211/ocb.c
index 90c43eec6..e57bd7e8e 100644
--- a/net/mac80211/ocb.c
+++ b/net/mac80211/ocb.c
@@ -208,6 +208,8 @@ int ieee80211_ocb_join(struct ieee80211_sub_if_data *sdata,
 	if (err)
 		return err;
 
+	ieee80211_check_rate_mask(&sdata->deflink);
+
 	ieee80211_bss_info_change_notify(sdata, changed);
 
 	ifocb->joined = true;
diff --git a/net/mac80211/rate.c b/net/mac80211/rate.c
index 10e6ad537..6d4c8476b 100644
--- a/net/mac80211/rate.c
+++ b/net/mac80211/rate.c
@@ -296,6 +296,7 @@ void ieee80211_check_rate_mask(struct ieee80211_link_data *link)
 	struct ieee80211_local *local = sdata->local;
 	struct ieee80211_supported_band *sband;
 	u32 user_mask, basic_rates = link->conf->basic_rates;
+	u32 all_rates, req_rates;
 	enum nl80211_band band;
 
 	if (WARN_ON(!link->conf->chanreq.oper.chan))
@@ -307,19 +308,22 @@ void ieee80211_check_rate_mask(struct ieee80211_link_data *link)
 		return;
 	}
 
-	if (WARN_ON_ONCE(!basic_rates))
+	sband = local->hw.wiphy->bands[band];
+	if (WARN_ON_ONCE(!sband || !sband->n_bitrates))
 		return;
 
+	all_rates = (1 << sband->n_bitrates) - 1;
+	req_rates = basic_rates ?: all_rates;
 	user_mask = sdata->rc_rateidx_mask[band];
-	sband = local->hw.wiphy->bands[band];
 
-	if (user_mask & basic_rates)
+	if (user_mask & req_rates)
 		return;
 
 	sdata_dbg(sdata,
-		  "no overlap between basic rates (0x%x) and user mask (0x%x on band %d) - clearing the latter",
-		  basic_rates, user_mask, band);
-	sdata->rc_rateidx_mask[band] = (1 << sband->n_bitrates) - 1;
+		  "no overlap between %s rates (0x%x) and user mask (0x%x on band %d) - clearing the latter",
+		  basic_rates ? "basic" : "supported",
+		  req_rates, user_mask, band);
+	sdata->rc_rateidx_mask[band] = all_rates;
 }
 
 static bool rc_no_data_or_no_ack_use_min(struct ieee80211_tx_rate_control *txrc)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

