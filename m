Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167262;
	b=JL7rEyNFdDvQUpn4QPOXliVPORwYMpuCsttUXSc1lAsUx7HMc8VzO3IpCPNPnJhQ7dmD
	 PoL8mGd3OfYZRx4ad0O25nKQ6VMrsh+L09ocTL+QxAdnyXI8uf7AtqTY6vOmIiqtT4OIn
	 TBDYYAnCc5eCv0XekJgQ1/5J3qURXURvdORBmSP5s3oK3qucJUNqtlhFY6PMMLB1OG0cB
	 QMLqoxLRmmZFhgcI2EZFHgB9KjmxMJMg1Rr0LMImTQci7gW8SvguCdXFY7LRImfvXAvhG
	 sjywdzdcOGr5a0UJNh3Qizi/FUd44FE5BpC7LRiZYRXJWHEL0TurVp11cfkzOHFzbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
	b=vIDIbyF2a7G8nnq6dmUtkcU4yoa8q6P8JXwtbzMMAfJWqdDnuOnqV/t2wmh/wt6Kp+e2
	 ixi4He2NCxqSsNH+FcqME1s0yPwGTFN5R0iNzUy+ZCMgMJ2XbKziGPboxblNVw6ok+C/L
	 cNOx13JIynjnUv4ai5jXzxqL+yYuqJClJ3ZggQymkBgBqcIhUd9oOra79YXDJJDaBWxus
	 za9PeDfB41Y/GVPbWZ2go9f2hK7tMK9ZLpPnmaebUVgmDM3uUqLqkrpCQvxDGKpdhjiMl
	 sxjXnn4WJm6MN1X5TafcnpevKEt7zGpl/4eUiky/gnwJueO1+M1XXm+0VUAZ4DiuZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z099ExWo;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33D0606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33D0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z099ExWo
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso152116105e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167260; x=1796772060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
        b=Z099ExWo3hRlTZKutyCf0U71/fXXPJZhXkuG2dZmtW7Qv5fx8nRjl4IrLtiMX2UfS2
         3PFaDBZk4n6DRgauHJSLlxHpTQdZeOFdlGIFX/AYor9KCUUWNB7SY5v1hgsptw31o5gl
         78lPxZ66dLlfWQMbS+NK1YhmjIy+xxHAk2lfZQjGy87ikV54wRRNbt+tR1nUOEX2c889
         Kqb2z2mP88PNgCs8SqH8HwzChOV+I06+mjN4UCa/hq/VVkBeT5cYc3RFeg1A6jg0+v8R
         hXzmfo5hezMI9OCwSS0Jvnk2mu9R1GWa5tnLDoLNbG0kzirbeVq2ZPJlqsO0yFRl65qO
         49SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167260; x=1796772060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
        b=1w5wjHmVSJBpDG+lEW9FII2GLk0yuPW4mqugzFm8tX5m8DGbdaEA/LZRPcTTV9g/Eu
         Ll7FNx7bOg51Qp6qxFpoDK8HJfdXzn0mKFaXMuCKVpqAbIDNDkh75RCl1tCR6DNFmNyB
         8Q04XliU/3LNrSs/ewjwahZQXnOwRy3MKV+8sQeeHwopnr7o9mq7b1zdPw7uwa7D1+Fd
         hgvukJ3eU49iJzlTyho6Q/iBcQCZyvo6a0Awdzy5pR5hq+y5RqznBUBxnT6zfRGSMwC8
         pEEgd5zm+68JairFZH/5vPmp++XVxAt+pJevpk9Og2BGTqoqlyNZBEnSVab5Xg0fwnHN
         UzjQ==
X-Forwarded-Encrypted: i=1; AL+hErGc0FnwlQK/MyykcXopZUjUMSaRL0QdrRMIaZZfkCq67s0/AbSQxsQLhhvDA58QBetgqPCdednPRo7uRMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z81ycX6+xmQZYbP95wXlE42X9bJFbJ61NMNxB3fKAbH/SWhaork
	mHZJIBPe9uU5cyTl5Ww7HjHZHlJ7166jsuriVQ+AcoK/eLt8K+hYcYT6
X-Gm-Gg: AZFdTZe7ThIlwow9KOvOpXD/3Pzk0ysUglgtYNcEnD3yds+hpzrDF7BCjUFXII9gxkf
	O8jHHairy51O5ZqoWVXeAVKZADvi2QlUJRsli2fkbprbedNO3U/TQOfiM1wfMntj4chSQ4Z8718
	3gMZ/JFr7YwlAm0wMl79De1hi5zz86HgpEUP/IafKrTqklFzbjCBIs6t7zaCChuo+wd3U0wZpkD
	ZipWIzrWhxCcezqNxWGQQPoV3kgqJ6ci4mhlaan7R/jwSP5TbjYV5pPTdBq5Gp0FjMv0DmY7MdH
	0PevLUUhK3QXwJUh7m4Thy6J44q679Yhqi3mPXkr1BbgheWPcoRdWkd7S5dJcK10mYR6W2hCsSo
	zHJGPHMId1uZv7s1XlGXKA0gwc7bzbJf6IyIQi2ExtSeD7Y7XOlyD9WWtJn2PFA8PU5Cm+rZD62
	fhdqXT5LbBSoYor8Ml9BFkfxM7KJwgIFeNgEQjkmNsrgpbzoKeH/p1eGgMZbscHl8v6k9xmA786
	TmPrK1g/eLvVIktj5I3lyMwgffsH6ukttJJaMLZqmqfG6XscRew7oLza0Z5rcW+KVJ2qi79IbbM
	xvoGn2agA1csQ8U2DrYGZC0z4hzmwjzCpQN3btkW1TA/bjt+qpvH6j1qdYKz4j0hfG4rfqBOgCM
	=
X-Received: by 2002:a05:600c:5395:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bb8880ca2fmr751959065e9.20.1796167260328;
        Tue, 01 Dec 2026 15:21:00 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1171897045e9.10.2026.12.01.15.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:20:59 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next v2 2/3] wifi: wcn36xx: track WoWLAN GTK offload validity and skip with MFP
Date: Wed,  2 Dec 2026 02:20:53 +0300
Message-ID: <20261201232054.412368-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201232054.412368-1-vlwwwwww@gmail.com>
References: <20261201232054.412368-1-vlwwwwww@gmail.com>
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

wcn36xx_set_rekey_data() sets vif_priv->rekey_data.valid = true, but
the flag is never cleared on disconnect or checked in wcn36xx_suspend()
and wcn36xx_resume(). As a result, firmware GTK offload is enabled even
on open networks or with stale KEK/KCK data from a previous association.

Check vif_priv->rekey_data.valid before enabling/disabling GTK offload
during suspend/resume, and clear it on disassociation/BSSID teardown.
Additionally, skip enabling firmware GTK offload when MFP is active
(sta->mfp), as BIP/IGTK is handled in software by mac80211 and older
WCNSS firmware cannot safely offload SAE or IGTK rekeying; waking the
host on group rekey frames lets wpa_supplicant and mac80211 update both
GTK and IGTK consistently.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 35 +++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index ad8a4bd91..f7e0a4aa8 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -835,6 +835,7 @@ static void wcn36xx_bss_info_changed(struct ieee80211_hw *hw,
 					       bss_conf->bssid, false);
 		} else {
 			vif_priv->is_joining = false;
+			vif_priv->rekey_data.valid = false;
 			wcn36xx_smd_delete_bss(wcn, vif);
 			wcn36xx_smd_set_link_st(wcn, bss_conf->bssid, vif->addr,
 						WCN36XX_HAL_LINK_IDLE_STATE);
@@ -906,6 +907,7 @@ static void wcn36xx_bss_info_changed(struct ieee80211_hw *hw,
 				    vif->addr,
 				    vif->cfg.aid);
 			vif_priv->sta_assoc = false;
+			vif_priv->rekey_data.valid = false;
 			wcn36xx_smd_set_link_st(wcn,
 						bss_conf->bssid,
 						vif->addr,
@@ -1102,15 +1104,19 @@ static int wcn36xx_suspend(struct ieee80211_hw *hw, struct cfg80211_wowlan *wow)
 
 	vif = wcn36xx_get_first_assoc_vif(wcn);
 	if (vif) {
+		struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+
 		ret = wcn36xx_smd_arp_offload(wcn, vif, true);
 		if (ret)
 			goto out;
 		ret = wcn36xx_smd_ipv6_ns_offload(wcn, vif, true);
 		if (ret)
 			goto out;
-		ret = wcn36xx_smd_gtk_offload(wcn, vif, true);
-		if (ret)
-			goto out;
+		if (vif_priv->rekey_data.valid) {
+			ret = wcn36xx_smd_gtk_offload(wcn, vif, true);
+			if (ret)
+				goto out;
+		}
 		ret = wcn36xx_smd_set_power_params(wcn, true);
 		if (ret)
 			goto out;
@@ -1138,10 +1144,14 @@ static int wcn36xx_resume(struct ieee80211_hw *hw)
 	mutex_lock(&wcn->conf_mutex);
 	vif = wcn36xx_get_first_assoc_vif(wcn);
 	if (vif) {
+		struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+
 		wcn36xx_smd_host_resume(wcn);
 		wcn36xx_smd_set_power_params(wcn, false);
-		wcn36xx_smd_gtk_offload_get_info(wcn, vif);
-		wcn36xx_smd_gtk_offload(wcn, vif, false);
+		if (vif_priv->rekey_data.valid) {
+			wcn36xx_smd_gtk_offload_get_info(wcn, vif);
+			wcn36xx_smd_gtk_offload(wcn, vif, false);
+		}
 		wcn36xx_smd_ipv6_ns_offload(wcn, vif, false);
 		wcn36xx_smd_arp_offload(wcn, vif, false);
 	}
@@ -1160,15 +1170,30 @@ static void wcn36xx_set_rekey_data(struct ieee80211_hw *hw,
 {
 	struct wcn36xx *wcn = hw->priv;
 	struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+	struct ieee80211_sta *sta;
 
 	mutex_lock(&wcn->conf_mutex);
 
+	/*
+	 * With MFP active, BIP/IGTK is handled in software by mac80211 and
+	 * firmware GTK offload cannot safely handle SAE/IGTK rekeying.
+	 */
+	rcu_read_lock();
+	sta = ieee80211_find_sta(vif, vif->bss_conf.bssid);
+	if (sta && sta->mfp) {
+		rcu_read_unlock();
+		vif_priv->rekey_data.valid = false;
+		goto out;
+	}
+	rcu_read_unlock();
+
 	memcpy(vif_priv->rekey_data.kek, data->kek, NL80211_KEK_LEN);
 	memcpy(vif_priv->rekey_data.kck, data->kck, NL80211_KCK_LEN);
 	vif_priv->rekey_data.replay_ctr =
 		cpu_to_le64(be64_to_cpup((__be64 *)data->replay_ctr));
 	vif_priv->rekey_data.valid = true;
 
+out:
 	mutex_unlock(&wcn->conf_mutex);
 }
 
-- 
2.43.0

