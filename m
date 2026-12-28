Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463742;
	b=AbtjYM6vClb4z32zHW3yKLkvnVfFvBOFEXnLbS+K+mP0IUQYglGy6ki3gK9Kzu1O0lKO
	 se+iO3SQ3lXA6z/J/iTm/zOQgua8clH9KaHvxqrOGpADf6SHjFbhAD9VkpFVj4I4CiQAZ
	 ISwBoT5Dkm7y7ZHLJbwc0icck1s4FkaaDUnbg6qHm6u2ks4jNd2Tw2/my6Ge1wdBZyDK2
	 //qtzi0PWaApIfjrCR+DvZ3yEzCgC7WO4HatjFgSmwc2zum3f2IioCexflArOrboWILB3
	 xYu34hFvPo5bASsVC7l+xpGyyoMdhRu9470Q/J6lxu5Z7Zfn5uh/7P4CSAVEW3o7exg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
	b=NneCVpvmsx6JxGCf5IcAZBENrptBVLluQEVfpAG3h6ApEc7l7pMpouBPzuKrgIxNZasd
	 lQl1xnWsQQ9KtFQn4IsCl+SZM05It6UXk6ck1FGS6NSs3HH64PXzm7RdvKO/GOsTtOzX3
	 on5ChevXQ7TBg1wHEqOrbj1Ff9ypdAZM7ozqaw8HWVnt1cGtfAoUJizPZpq6X+RFKLuqb
	 59fzOo9DtLdlqhM+pWsVYqAi/nnHQFE7xHXc7wXfUMiyIzzBwFOaQdJ1EMIDc5/zBXlxM
	 Ij8uuKEiCoV0dMUe6f9VZr3OZahf9ozVs5EoC9M1zLsVcDo9rPMbYiVhmDYLv6dvwag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Sc7zvGkR;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF2660A262D
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF2660A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Sc7zvGkR
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59f95a796eso615972566b.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463740; x=1799068540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=Sc7zvGkRfVRyRhlV1s25B0GSKxZXHpw9HKFlshhQYK3YvdXOjosx9n1ppcVr/3g4qe
         ooydBdNhbq5pvAeg/Lvr3NNl7gE4OvpLhzIrmhfLp5ZhNbqWItcAwu8uhY1sw9P+F1Nk
         ppyPT61NQUuiLMNTuGMJdxP/PWFWGD4f10COoJKKxD7VtmDi8Dz1zCKXy4pn9khHWmi/
         y4mZLvLTi0QtYJjCNoFNHokazYJKGD4bhYT8IlhWzIbw9yTJKNoMrMmmAq2y3jyLtFxM
         7M98n7b3+zsKdyGSTAT9e/aq7Epr2W7M289xz+7HtcINUNEFJ0bdFq9buqBactpdepwQ
         E8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463740; x=1799068540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=GAjoBRfKjWIyegkyOLshgc2aWsSd+dibVl64AfX5zfYZPZc4/MZZVQSaXfXOp2hHsY
         n5xoNIKK2Ud6MavYnpH1jDENqyiVe2I4yhjv4BIR28qgwsP+0wi2nMSdmg1M0oY3WGk0
         b0qx8fYJXxESKsbNhoMEOorqMVoHpKIBWJUMaTO2o8xWUBay0pnShyUo8wFccAjQD6HO
         3iRrjRWSDrjBfHh84pnjXMqYCXIAZjCTdd0j3Xd3feV1Giz3dKYbHCh3eueJ1EZHZx72
         ESEqao61A72zgW74efFo7Bx0UIVeGKSWkxA402PAkGpq0oBXzck6Mak7dA3BSVzwwsKZ
         PBWA==
X-Forwarded-Encrypted: i=1; AL+hErGINrQzHCVo0gDp3NJ4TjYJ6MupN59sjCC6xh89J343A30ovvbmyl/eyGeZR91n5/V3Ngk61bT24hr4DlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx3ZvXuuKOrG94fhNNZSZT8K2Z31Fgm78uOEro4Q2N9A1cMSeG
	9O5SJAWz/aLI4PZeDVGM0/mj10ZO2HIqa2ZaiwgDACL8hMXgDZh91LQDqaGtbNmGrQ==
X-Gm-Gg: AZFdTZfj1SzE89zGFhG9rNGuF/idtij+rcf3kzJGtnXjls2VbgrDTiD02YTJlqAkaZW
	VP5yIXKrgkfyCkC0XgbSv/PFPuBaKvr11vxgc8gFv0gYUVGA7ZiyD/us4Fu4j8ImuQzVQfXvWgn
	l3tvbK33KnFEfeF21VERgxTLZu4EWPYnWuaU7TB0QMaswkzjRBrkRg0cxomyanPHrqW8qQH4iNU
	xEjyrzJcKotLSWIlc8zKC4UDltJaV7zzCb260Yd50rlFScSvnWmGXuTaT32YtEEcSpAmBh23erk
	W7mFvoahMU9qbwP3bVR+aAi8rqxMu8pDDHjOGjYjvcZW9VJXwvhw1KUWY/Wpchu3Me1smVPm9mZ
	FXnL+gd5Qxt/He2dCNPh0bChA/0NsmcA51D+1ULGfxMFFZ/uc3dM2NjeCpW1PLVtpYifllcNavz
	znM349SJ2SqmOa8ehdgJKxWiqTSUJJrM5cOEIs0IdIlTuSNOlwahvfHkc7XdT6cxeKx81xXfS4q
	uVIAV8+G0n4sbwvQVW19Jw5nnHbEW8KM2hHk3p5BoQmeyfZPJeMJ6gjUHNqkHECSg+y/97J1+pD
	ivKoHMZgktPBkCBP9K5Kv2VO3PjMjcP7bILSN0tJU+agvI9VdqNuM9v2b++QkLpJiDVT5zogdC8
	+CeAHF62xmzQCmBnOspYhIL2nbNBQdR8t6h0GO2CjbdMrN1ugbbdp08HK1IWHuHfyWqDdvGFU0M
	ssX+MihsqpYo21CT2tho7X84juCgfJsJfjXVYfGUgcv89bChfm0mctCwqCccWLuZQ6rC4v1/T/k
	IPzy7f/QJIDRWVHC15S7o+jRTrxAsIpUne1Tr+V7icHE3CDY9xKp6xC/mjg0YMjH975+IuDMKQV
	tzEHzfj3uru9Ogoxyj20ccLqf42FrfokbqomsTRux4qczx2fYd2nithTKBUkIPw=
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr1136361666b.22.1798463740209;
        Mon, 28 Dec 2026 05:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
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
Subject: [PATCH ath-next 07/12] wifi: ath12k: keep the 4-address mode of a station over a restart
Date: Mon, 28 Dec 2026 14:15:27 +0100
Message-ID: <ee76e58887ba085b44af4390d25858b596c8a53b.1798033252.git.julius@bairaktaris.de>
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

mac80211 tells the driver once that a station uses the 4-address format,
when the station joins a 4-address AP VLAN or when our own 4-address
interface associates. After a firmware restart it adds the station again
without repeating this, and ath12k clears its copy when the station is
added. The new peer is left in 3-address mode.

Keep the setting when the station is added again and send it for the new
peer. The private data of a new station is zeroed by mac80211, so the
setting survives only for a station that had it.

Fixes: 2f57f737dbf3 ("wifi: ath12k: Add support for 4-address mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h | 5 +++--
 drivers/net/wireless/ath/ath12k/mac.c  | 8 +++++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index cdb464b91dc86..9de271a55f279 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -538,6 +538,9 @@ struct ath12k_link_sta {
 };
 
 struct ath12k_sta {
+	/* mac80211 does not repeat it after a restart, must be first */
+	bool enable_4addr;
+
 	struct ath12k_vif *ahvif;
 	enum hal_pn_type pn_type;
 	struct ath12k_link_sta deflink;
@@ -551,8 +554,6 @@ struct ath12k_sta {
 
 	enum ieee80211_sta_state state;
 
-	bool enable_4addr;
-
 	bool is_authorized;
 };
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 5f5b77f07d997..74dba647661e7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8010,7 +8010,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	 */
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
-		memset(ahsta, 0, sizeof(*ahsta));
+		memset_after(ahsta, 0, enable_4addr);
 		ahsta->free_logical_link_idx_map = U16_MAX;
 
 		arsta = &ahsta->deflink;
@@ -8159,6 +8159,12 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			prev_ab = ab;
 		}
 	}
+
+	/* The station had it before a restart, mac80211 does not repeat it */
+	if (old_state == IEEE80211_STA_AUTH &&
+	    new_state == IEEE80211_STA_ASSOC && ahsta->enable_4addr)
+		ath12k_mac_sta_set_4addr(hw->wiphy, ahsta);
+
 	/* IEEE80211_STA_NONE -> IEEE80211_STA_NOTEXIST:
 	 * Remove the station from driver (handle ML sta here since that
 	 * needs special handling. Normal sta will be handled in generic
-- 
2.53.0

