Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463738;
	b=3XQ6RTvyBbG2LySzgUfOR1gaPhcSRDroznFr4x73Y3fzJJ3DuH/sHkX8rsLogxVLvhVL
	 KvwcbuBH/+u71bPpOvc9I5zQ0w8UMU41SzCwMcg/iiL7u1Zf61ntLMy64xTzrGTIBsKc4
	 laqbKnYiqJSshZa5D9Z4Ux6v7TaD0bURTM6KQfyzlCaD2La3oLGTwHUVDhOBmu6UUA85L
	 jahQFg9LtR+exZ59SUrHScLPa0EgIa63hB2dhmmJvsPtK/oCPix8pRk08uRajUyYEyAb/
	 7rn8C3zchmAQCW7SgEGmdIkztLAxeOOU2F2JXXPv3l5RnU3Fo5KWf/z/p20XOswHEVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
	b=VXpSdI+uAJm4f7qZHpuducc3kyN0Mjr3HpgbJVE2aFVMGoIbNMFlj0C0jWaDMcY1Ol+F
	 O1Lgq51+6d8bD5KoDYi/mH3ToXgVcuHeR4jp7D7QTmtVA3JalKPb17ARylcvhSgIloJ6t
	 xx/r9ADRqbGhXmKd4AHuMNyeExB29AJGLh3BpOcg9WxU+LC/URWNJM9ZFVY/OG3yYsEvN
	 Jgbb5b8Ed+CNl6d8G80k0HI3kwfBLXlzlyYIdLZvZTNQOhGW1YwfHPiejc5AqiZ3PfN3E
	 zosn5TAGcj0n438Us/iwGtvfCKRF1NEgS8V8J7+cO4UqO/zffjkvBMshIJo/CHW85MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lX2bm7gy;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA90606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA90606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lX2bm7gy
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5678b92ac1so638910366b.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463737; x=1799068537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=lX2bm7gyAnIitjkt+BRXvW7EvGI/CIZGISrydJOAgM6wlgCTOi1JkbFeiRa1Enrbmf
         0+a6R2Q/vr+0wQjcmOvziVVhF67wS/sI6Tr1sTMD1NozegJqdCaGYcXNY4wJPHPXl49D
         P9VBGeqoooE0tBILEYhq826RcAWY2Wt9UbdNNVbkpYZO9slS7j/3IsUjsi9VzYFvVRo7
         W+PDFQcCeBOqoWC1GgVDIRBru8Cjaj90E4aSbXPSJ4uuflw6riDSLRDo3P8JJqGLqoQ7
         Wg8QtbqqEVa6kc3Lg7S4QoBet+Z9XNX53ysW9bN+OLj55jnIS5mXV1GGr0qxS+J6qjM1
         Sagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463737; x=1799068537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=eed2nTK2sdxP4XoNKGIfpB3os96hTFlZdZqM9v9G4O1RWH4MgNJVGJI0OuxUbWm8Ky
         iy42yuVghB4An87ts+IKz75T1nlElgciVXJTM60Pl3EnvBolrcAYVO9sraBao0rVC/eV
         SOnDc9VvQxf96PGKXcV0tjtH1s398B20wLLqcpfpKChxIb5s3pr0Rd5OcpzJdFWhrdJH
         Ci3j3gcDrfsOvqoRJfzXtz95p2LY5oFCXovd8CGhg7XLbXu1JzvYVNSe1H2iXkBjXEnK
         7oNUEs+/ijMJpTv66F87gmffQ3iVFDhAx/XvMrh3mQ4426X6u8RiBIc799qjALbNvNAW
         KuqQ==
X-Forwarded-Encrypted: i=1; AL+hErEBWfXBdj9a/ACEBjln3XqWH1mXBV0uQLF9tkSzaDdSZvEV1bhxLVNGoc6wK8J0/1oo9IfYTeqTHRrJIaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyOionNLT4C6rwCjrr8gjKGZRDyy3fZ0d9BsFhuzLZCseMhVi1
	mgTdfNi36eMsd646LAOcIvcwofKY5cXAdK059wtkY1eHBmvpZ3oW3G3YOf4lWtkztw==
X-Gm-Gg: AZFdTZfM5Mfv9YYmiB0+gctxaIoKBHJ9DyprbH+LbfGwxGzXLAXaKixNNr4zqJ6Jpzs
	PGWXaCPaY+p/JmB3ZB7aR3LYgA4X29FTsft0tvAIJiZvsJ5V/5F+oM+dCVPNO9a1lZMdJlzNd8+
	pHVsRwf7viPokSy6ZBpmbWTUKBN283GvYojb8Vjs6/ho8tksV4IbhwYnQ9QcvP5+8BhpIHt8cdq
	y9OPGcevv1ZhA6NsZN2UC3PGxAMx1WPqvc9LeMCQ3/vbs2zDicdzRA/nZfBt1wWm6kVYQ4dBlOF
	VYxlWDTyE/aIK7coeMUJehRfhMbexqOCX9WiUUyOKZ8KHWv8Jm6jrId/PyneGKDY1vwjdRqMG/+
	NABrK2OWF3JhLCULs1SUIH/TXMUrQ5eo7nM+HM/mikBNqL3yvwFVNGLE7fLVGs5o35lc+3H4yD3
	y1QurodXwrAeXwJK5mPvKxnlwXkcyR4C5k6q9WVufsFn5hwGaQ6xQ5DmH1sv0f0HNn3N91KNrb+
	KENsMDGFvfZO/PcFM+ORQ9OUndYqh0PnevWYFKe9nkHpuVTZARlUznEVZ5HDOxqRnN1nX5RBC/t
	okTZmK7DWyPVjoEUvkvJDBOGHZVe/mkoIkAWn7FEAFjI0Up9UfT+tPdWj2nZ5iOia3hPYHG2ZFl
	0syW13+ONRe45PE1Pw0LTnoKgS6IqIvmc8/RihWt8ISEUDGsa1hFjj5v3l0S3CKLwUlAYorFzFZ
	i1v3bs1/09zU1Cz3aAdlADdY4gWeTWSvaJZjuxjr+4+z75UQaG74RXQZtBfBhx5/GJKG7Kck9MY
	zsOFoJ0wGENZB35XJvKMB84a3OuaHVnTEg0sS08e1ZXUmo0vUnhBDPIKcEjJZS7TLIobOkGbCar
	5NRTWNqccOfCL2cRQobCdwpgGpS/SrcAKchNJu48pS8ZzqLOjQ53A1MJmqyAZX05oukB1sD15ru
	KGfJKuyma
X-Received: by 2002:a17:907:859c:b0:c56:9465:ea0d with SMTP id a640c23a62f3a-c59ea5fd6f6mr1101504466b.4.1798463736757;
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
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
Subject: [PATCH ath-next 03/12] wifi: ath11k: keep the TX power limit of a station over a restart
Date: Mon, 28 Dec 2026 14:15:23 +0100
Message-ID: <c24d5ac8418c977f32ea08de5c751b61ed827555.1798033252.git.julius@bairaktaris.de>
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
is set, and ath11k sends it to the firmware as a parameter of the peer.
After a firmware restart mac80211 adds the station again, but does not
repeat the limit. The new peer is served without it.

The limit is still in the station data of mac80211. Send it again when the
station associates.

Fixes: 64f1d7e94daa ("ath11k: add support for controlling tx power to a station")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 60 +++++++++++++++++----------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e2948463cd595..013647eb41cde 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3105,6 +3105,32 @@ static bool ath11k_mac_vif_recalc_sta_he_txbf(struct ath11k *ar,
 	return true;
 }
 
+static int ath11k_mac_set_sta_txpwr(struct ath11k *ar, struct ath11k_vif *arvif,
+				    struct ieee80211_sta *sta)
+{
+	s16 txpwr = 0;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC) {
+		txpwr = sta->deflink.txpwr.power;
+		if (!txpwr)
+			return -EINVAL;
+	}
+
+	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
+		return -EINVAL;
+
+	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
+					WMI_PEER_USE_FIXED_PWR, txpwr);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
+			    ret);
+
+	return ret;
+}
+
 static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 			     struct ieee80211_vif *vif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -3161,6 +3187,10 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 		return;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (ap_sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, ap_sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &ap_sta->deflink.ht_cap,
 				     le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa));
@@ -4938,6 +4968,10 @@ static int ath11k_station_assoc(struct ath11k *ar,
 	if (reassoc)
 		return 0;
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, sta->addr,
 				     &sta->deflink.ht_cap,
 				     le16_to_cpu(sta->deflink.he_6ghz_capa.capa));
@@ -5279,32 +5313,12 @@ static int ath11k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 {
 	struct ath11k *ar = hw->priv;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	int ret = 0;
-	s16 txpwr;
-
-	if (sta->deflink.txpwr.type == NL80211_TX_POWER_AUTOMATIC) {
-		txpwr = 0;
-	} else {
-		txpwr = sta->deflink.txpwr.power;
-		if (!txpwr)
-			return -EINVAL;
-	}
-
-	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
-		return -EINVAL;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
-
-	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
-					WMI_PEER_USE_FIXED_PWR, txpwr);
-	if (ret) {
-		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
-			    ret);
-		goto out;
-	}
-
-out:
+	ret = ath11k_mac_set_sta_txpwr(ar, arvif, sta);
 	mutex_unlock(&ar->conf_mutex);
+
 	return ret;
 }
 
-- 
2.53.0

