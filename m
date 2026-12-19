Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660034;
	b=H0ipnGkJV5b23qKeeZ+O6iq3Hy7EVSps/3OgN+WiKH0L91hbmi5UfxZtankbdmr0CvSU
	 mTRXbfebCWaporUmymeDffD6rul2rAnltiqHZ1LfW9+HSa3vaw3ZQUXZlDl7OJxsPS0ai
	 4xCMi1hGQE9P0eYaYjro3lSQymOmUkzhUCHjotdrgNojsw+Scq+jvQpGffT/c7BuuvbzJ
	 kNUesNTeRU0zZb7XTD6b9voME/B9sjCPp0cEr1UbwJZT3vizWLJqBVKdr7gqInast/TMH
	 LGBicxfgsE0+dpX3fxlyG8LiY5ECRakJHojlhiYlUQLlznbDpd2Rs5cykjYszE+O++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
	b=Mww7aE/VEwyTLLbcD/BZZH9RJD/zWWeNdB4QPRXK8VuGgF+CZTxKZyLT91NCkg82FAuF
	 zAx8NTu3lNuUuqo6c9RaUadjvvRZ8Yq2pMHihjJn0kqPIXhFLYT2/EzJvq+ECxlRwI0Am
	 UHbmpw17hJwQRVCQ0q7jjdBToVgmdLwy9wom73qnpyjBBtigya5q6TYqeOEgi4wcUs+8i
	 NjkiE48hk7gu38YSIBj2Iecn5R4ujMmxmfLeBukpCLv7bU4TwLu+bmTG31mw9tMz64pBd
	 A+JI/UNZLJNzOPEYWi2MD+yZ15O0ziLusurxeZbne/swZC7QVREdXCpZFEIky/oq1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cktSUAhd;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C76606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C76606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cktSUAhd
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so388720066b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660032; x=1798264832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=cktSUAhdxIypqpLBwSOEBX0YHhJBPSni1cX3o/Ab3DbTQHHfus9XnqXbcQpnDCba4V
         epb1SiHbS/sDmmVfqQajfh05b+FFq6rjILgvnzog8tlV9ZDDnn/pgLrR01AZAMjz0k6n
         ZvPPloaqp9OeriWDUam4MZ9ziZY6AqKKnZ94BWVjliKqFklw7fmQQoE1IxxKcFLBXGUK
         eKw2rbMXjzx95eqh4U6sAnJyWY73RebKlDL5D0e3B6h1Nic35ZBXy5Z045BQPduzvZnb
         ZVQQ3yDMRSNYQ244mw7lGgIvJcIQze4J/Ail/d87vfk3/zFudf2cQXrjD+pWHVI0UOOe
         RwCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660032; x=1798264832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=XxBWSNWBA8QtT10owv4qsMlLqhd4yM2cIOuAIGOmT9XG3WsyLrxoMYUjMe2hcJIL1+
         fqKgED81KNq6W9zqeg8m/Oy1uJ7NO3fyCAfJXzjniokf8BZQQEGG5BKF5FYfFKMvEjZi
         FcKKmTrhj+AlAyvo3rFtauK3Oy1ykkf3PpHMEVJ1R8CRtbnANhZuIzuJQQNCRH9ooeZA
         eWMnG+a4lrQJarycN1vY+AE38ZoFfE+eLXt0yOteVKyJ/jK7MI86m594tPvArjfclwOO
         wIIWdlGEWLOth6ZCQVI/CJfompLhfmHv/o7uDoV0BFUC1y+ydf8gG1kT+++clyWdTTqQ
         OyXA==
X-Forwarded-Encrypted: i=1; AL+hErFY1PceSglYF0mvREt/1B6Dx663WUnFIUCQJHGtVspU8Jdcyn1cJbXnLwLNNehmLRDtsH9z70wyM70MxDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeR91YpaxAVsF5SjqRT+agkAPZI5czhGG1EE2+Gr0jhIRyXwmU
	hL7aj2fBP60pj4CdLXhZjpJIH5Kf1K7TJHAlkc3eSZJiJXyR3+jDLcBWqm8f5HwZ9w==
X-Gm-Gg: AZFdTZeEDxR+NqioHZWSdmqXGtkOnOv9Mw9o6BLBquSBFFXgIXXl9tp5sqpQk5FzGmr
	cPSTYvcliv4om+T+iEmVjirslR6tuN10dA6VXCAgAxccHLcR89vYc/Jjt9UA+WmvB84sPXFtqnv
	Un0MQfzN2XZpiGAZV9n6H2IaeQQ9oRbtgwjSTS3zeDVrMVHG1l6vVbbnM6vrwMEv2k+OXnQMZV9
	dhi11XJPmiaJ9dHpgPViAJo9aQpf3DrSKdeDwaOBPKQ1R6zFaezqr8f2QbEwEkN6IMToUg3yJcW
	BLzBmi38GYiHzm8uIngt1K3uOpurjvXAFLnK1kmBEgu1lSyXH50P456OBe+oNZVF+6cOn7SS/pn
	FYAGuBpFbcqE/a6GzkC1Ug/WjkHfYxTZfir4SuwMRbKGOU3rpdwX5aMWCtW52dQL3hEfSAruAyz
	JfOnbJCqFjFMMETg1GCj64J+S+6MetUcJkVFb0JL752nxt5ZL6++ALeBsq73JaTPFqDqCmTmpqJ
	sxSGGY98Y9+zzuLZXf0wqQ36Mjf5pWjCgyE5CN0/CBeVxDP8ztAkm3PhvZvSk3vcBqytU4TCsPK
	e7Uu1maETB5zo98jJlHXnZ+0iXYOmTNEKVaGaOM/DtBaEpfWzP53d6q3CFIJ7aZfwm9aA/fLTbA
	PLJtMIeNUDCTJ0lgKKTJpW4v02x9F2L6w5erL7SJwZyvsjlnJe+TtriV018PYkvob1DjDK7ZBiI
	0gyiFudCcKsMrGCp2hOrqsDIpVQpy0CShhLcRKDorFukGEDiitgaWHWWN1br56pEsj0FFmu2bPd
	Ghv2sVg88L54/jE5WgJVXxRg5PxmzbICeLWl5W/PuyZswS+iS0n/VRJqAFIrLctDx1KNUNSi0AK
	9dq50hQuhSq1iWiQnd2bVCt4Lwy0gYQsMw==
X-Received: by 2002:a17:907:3d8f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c599c710bcamr27913066b.42.1797660032254;
        Fri, 18 Dec 2026 22:00:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 15/15] wifi: ath12k: remove a station even when one of its links fails
Date: Sat, 19 Dec 2026 06:59:56 +0100
Message-ID: <20261219055956.3803827-16-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

mac80211 moves a station down its states whatever the driver returns,
and frees it once drv_sta_state() for NONE to NOTEXIST has returned;
a failure only triggers a warning. ath12k_mac_op_sta_state() returns at
the first link whose ath12k_mac_handle_link_sta_state() fails, so for
NONE to NOTEXIST it skips the remaining links,
ath12k_mac_ml_station_remove() and ath12k_dp_peer_delete().

For an MLO station on a station vdev, ath12k_mac_station_remove()
returns the error of the vdev stop, for example -ESHUTDOWN while the
firmware is being recovered, before any peer is removed. The dp_peer
and its link peers then stay in dp_peers[] with ->sta pointing at the
station that mac80211 frees. The RX path and the TX completion path
pass that pointer to ieee80211_rx_napi() and ieee80211_tx_status_ext(),
and ath12k_mac_dp_peer_cleanup() writes to it through
ath12k_peer_ml_free() at the next hardware restart. For a non-MLO
station whose peer delete fails, the dp_peer stays in the peer hash
with the stale ->sta, and ath12k_dp_peer_create() refuses a later MLO
station with the same address with -EEXIST.

For a change down the list, log a link that fails and go on with the
other links and the removal of the station, and return 0, as ath11k
does. The warnings still say what the firmware failed.

Fixes: 8e6f8bc28603 ("wifi: ath12k: Add MLO station state change handling")
Fixes: ee16dcf573d5 ("wifi: ath12k: Define ath12k_dp_peer structure & APIs for create & delete")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new in v2.

 drivers/net/wireless/ath/ath12k/mac.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ea8c939bdfe15..129b07537e7a6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8100,6 +8100,15 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			ath12k_hw_warn(ah, "unable to move link sta %d of sta %pM from state %d to %d",
 				       link_id, arsta->addr, old_state, new_state);
 
+			/*
+			 * mac80211 moves the station down whatever is
+			 * returned, and frees it after NONE -> NOTEXIST.
+			 * Go on with the other links and the removal of
+			 * the station below; the warning says what failed.
+			 */
+			if (new_state < old_state)
+				continue;
+
 			if (old_state == IEEE80211_STA_NOTEXIST &&
 			    new_state == IEEE80211_STA_NONE)
 				goto free_unassign_link;
-- 
2.53.0

