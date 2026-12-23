Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028488;
	b=EZWQ4XT/m+hO/mRNBHb4jRmNlAH/oK4TQkxO0flxwBF4jiivvLTKmfZDqThBMxNnFm89
	 waz83bpy/uR7H7dGqiEUa0TBdCd0HOKDS3ChkaBz6psectkHnMVBvf2IV+EIZ+04pE6EF
	 wTDhoiycooLw7U+HEPSEdPbE8AG2HQEawU2zKG64on9L1KbjbBWf06PIx+Opb8B8HVEj9
	 YNF2KSfO0jF4MnWPvBbtorG4c/Uw5+1jEtTmg8i5xosuJ4V/n23qz5QOpL3+6zwg4mzr0
	 DTklxTC5J4PsJn4nf0BLrqdjlKYOq6hrEr4Fd3sjn0mVkkyBXN1DdoQbOfwLivKrXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
	b=vT2rj7Xl1MIclTgamh2ylGMWAFMbL/9Ji/N7ihzcU4efn5/ykU/vNvsg3x/VdgWkOGPP
	 F0YsDU19zg2P9+R4y1ztoJkLSwnaiybZIJFXChM7TLHtRty+5SMDIPUSYqXO9hbBChZME
	 23P+i5baPmcKqoqNdHv/4tUQFNIqZraT9ZDPuuveCKq2fUgCZ4dclmKrsoGZcqCEypdel
	 R2JeOc31dlN+1OBrjHiUZ92b5Upfgu5cFzAq9285/O46YrmLgL7cil7n38d0h6UkTiaB4
	 NS+1nzvOlyprE584gxw02CnqUyb00GGi+3pi43eFwa4tpPEehbYWS6T/Qw79KLSCSvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MMacdFgm;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B185C60A2617
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B185C60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MMacdFgm
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c646b924so273645266b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028486; x=1798633286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
        b=MMacdFgm7St/dj0t3kgz/VHRS86Tvyko4K678ChlH4eQ3xRNrEDGxRA39ROip37vZj
         8keJZmzSkOD/puXh1ng9E6lTwj3zoLCpFuoV+6uU4K2Pp7ZSSidwsYd639VmBcxF31yC
         5Fh1UmqGNPsWCu2ws6CrIZoyC9zQfxV8bkZ2+C8E12GayEghusSG7+f3+Rn4krdyV+3l
         4cBabnGPfBGE5cf1RN+xqNDBlLKMDzA0VpFKTBtxcANXwQMCRajbr5gCjg0p6YpPajh9
         Vw7p54ePVNVlc3ez78ACaLAMiQ/+9/9htkBXXl/go1lsB/McvNTvRwixl1kED8lyqNmB
         BL8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028486; x=1798633286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
        b=w0d/g2tOBf/IO9V7hZOMOsInr5wwSQ639m9SsZmwjp+mRcP2ekPKZVs93QRP4lvTjq
         y5QEX2yfW9jaWYeZCVhNLUK8aF8Kz09/dLpF/i7WlLUH5HBT8o4gpseLdCNyKGmJUtRh
         /dSuU0l+XDTXlxEPM5MT3eEN143v1CbFEqkBGsRh0gqZGgmxONz6+OzZOY6H+4EipJVv
         eqAomaDzLfXm4+MpnAICRIdYxu6vIR8fGQQUxWRCQMQpIlLubvdvW4AKUiQshvx3vEgF
         qNmHSb0x7Do4N2nelWIqjBbEyFhR2a9ABu2+bI/sOUm80zzWpP+CaUHbfe0Uq2zqpwyx
         UT/w==
X-Forwarded-Encrypted: i=1; AL+hErHqObfCajQypfQsjZsrJ/9pR+6RtAsBG5IVY2amnWkRrkrSuWYHXyMZJI59Ly9eg85VNU2RBwvGGiIat54=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6ZAHnw+Mg85FaH/AKbZ2hwTgex8kOAx1LuA3gk/A4ZCRFKwnv
	bIXlXp0finfhwR514SJ5jjukCaARnlV4RwW/9Uo0BlCQ4qTKYb8+umgxEOuTTAD0KQ==
X-Gm-Gg: AZFdTZcx06KIUXsqoCY7LQzSkTBKaqSrtBPQ0wuWYWMUFedCsfJzGOfGdzQhdSchnS+
	Y7Mxx06sQm+m+SHQLMWUEisr7wmCAdp5AAOi8zDqOTU1VltL7Z/zgHbqHMSNEmk13dTy9mgX7Zv
	CJxiQC85dgzplXJbuk/stVGSb3X1lydO3fJ/b+s9bXe5TFwwVJIKaF+fGDuWn3U9jM5/GnGFAtV
	MDJH3FtPnQwZZBNfUBiYehwgdYirFa1hcVTU6cwLaR8tfBXuFav74MXphuK/Qa6CMThql1EhWu0
	DF9/x0ztWlTd5F68VWpTjqMw9oCNPblzMUaaiAHqdtwP3++cszb7A7pcuHvco93mCA+aR1j7yib
	f0HbVOyiIKNJusf2+VnBLMQWiWCyMUTs+GYSjAb5GkXqhNbgPASv4dH8iig84PlXohZYQ2mPwpN
	bLbxTfVtJwF4P/tJz2eYYc2HikuxuGRXNmC8JoXytwXGPGBQLJ7119FU1jsOzSkPfnRF2TIHzrJ
	kBumbZJIZRezLGGHP9fnT3Ts5fKeT5OJ3we+zb+ChKj9LinonoIKJhKUDYSNX0BJ9p9rdPc+NYj
	hl1kh6XB6PL7modWYwBfk4z3llJoTOjxhc46dPiMgl6qCECGzfzbm2p/uBR1bFnQ11LwLlhgLki
	pQrmrQprupPFztNJHCRsBFAG+fIuIIjhnqG3Ad8Z+nwZn3AnZKFQCf6i/U0ND6lE8KW9Q4ZCJYn
	iAJkwDWv7HpWulPDyBu/xrYFM1NlgZdn4R+wU3M9ffT1xpMvg8TjXMGUDm7DyBBM0iH/wH9fhrP
	svCmtvIXosOk5Y0VVIi500RF7rke5n28F6BhD+gEGOyASiUvE0tDHYssrhWdrZaoobfPV+3pgWP
	iwlD68E0AVKVwaS6c/Ru8kSHR0/Ytwzx6w==
X-Received: by 2002:a17:907:2d86:b0:c52:1547:76ae with SMTP id a640c23a62f3a-c59ea82a18fmr365411266b.33.1798028486082;
        Wed, 23 Dec 2026 04:21:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 7/7] wifi: ath12k: keep the vdev up when the width changes during a CSA
Date: Wed, 23 Dec 2026 13:21:15 +0100
Message-ID: <e1c748643c8dc0b10cebeb3b1910e955ba588be7.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

ath12k_mac_update_vif_chan() restarts a vdev and leaves it down while a
channel switch is announced, because the beacon for the new channel comes
later. It runs for switch_vif_chanctx(), which ends the countdown, and for
change_chanctx(), which mac80211 also calls when the width of the current
channel context changes, for example for another interface on it.

If that happens during the countdown the vdev is restarted on the old
channel and stays down. The firmware counts down in the beacons, so the
countdown stops and the new beacon that would bring the vdev up again never
comes. The AP is silent until it is started again.

Leave the vdev down only when mac80211 switches the context, or when the
vdev is down for that reason already.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 8fb5f740271b6..bed0a3df00ce7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11883,7 +11883,7 @@ static int ath12k_mac_update_peer_puncturing_width(struct ath12k *ar,
 static void
 ath12k_mac_update_vif_chan(struct ath12k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
-			   int n_vifs)
+			   int n_vifs, bool ctx_switch)
 {
 	struct ath12k_incumbent_signal_interference *incumbent;
 	struct ath12k_wmi_vdev_up_params params = {};
@@ -11968,10 +11968,12 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 		 * beacon templates. The beacon content is updated only
 		 * after CSA finalize, so we mark CSA in progress and skip
 		 * VDEV_UP for now. It will be handled later in
-		 * bss_info_changed().
+		 * bss_info_changed(). A change of the current context does
+		 * not end the CSA.
 		 */
-		if (link_conf->csa_active &&
-		    arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP) {
+		if (arvif->is_csa_in_progress ||
+		    (ctx_switch && link_conf->csa_active &&
+		     arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP)) {
 			arvif->is_csa_in_progress = true;
 			continue;
 		}
@@ -12066,7 +12068,7 @@ ath12k_mac_update_active_vif_chan(struct ath12k *ar,
 						   ath12k_mac_change_chanctx_fill_iter,
 						   &arg);
 
-	ath12k_mac_update_vif_chan(ar, arg.vifs, arg.n_vifs);
+	ath12k_mac_update_vif_chan(ar, arg.vifs, arg.n_vifs, false);
 
 	kfree(arg.vifs);
 }
@@ -12868,7 +12870,7 @@ ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 
 		group_ar->prev_chandef = group_vifs[0].old_ctx->def;
 
-		ath12k_mac_update_vif_chan(group_ar, group_vifs, count);
+		ath12k_mac_update_vif_chan(group_ar, group_vifs, count, true);
 
 		/* A hit on the old channel is reported before the answer to
 		 * the restart, so none can follow.
-- 
2.53.0

