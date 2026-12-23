Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028485;
	b=Z+K6rUfc47jjSL9BO8Lc3M0MJmM/Te8/ecXFbR1ll8K6wJzeU2AW7d77RU9nNzYdD9zy
	 /40NgTpjjxztqU8qCzMS2WAu7BXKgxXQQvdm6ILRU0EO1g1dwXu/PIVRO1Sm5WQVOkzs1
	 8FDjATPicwcXJW1WbVFxzEJ9BreybCTkC4GZsWaKpfniVwLwbO6MyfF8mjsJ7j7yA8KcK
	 2LD5W9KHeUqBLp20LZvAW0j5jcc6rXTBRNAZip+k34r3iYxgGUODe4cSpjePaXmTX5qqZ
	 FvxM103WzEiBtDo6fnN9pmfUbEOu3pZqT7Htt84E/RsmkXusWnGw3C7AJu74Jqt0urQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
	b=cVuKnAaukLCVLgr1Py4aTMFXpjzNh9ma3Ztrye88RdFoeICDqQ0W+Ff/X6c6jppKJwUB
	 qH7/zjfiDFSs+seAPELpYcgvh2gSGNLGqaDkw7d/HubJMcq/FqPdUEaQ3vRETiEOevPlK
	 7TbUiVdy7gX/+4jNPy9X7JgNNeZigOR9brcKnQIbxWjy3i2V140oqZg4jWnsItMNPNfid
	 KUzUgsLfeOrFlVG3u7dCiEO1LyjpoJrKnMr6ucO0sYZf+pz2oEjCV4+iNNnleTX/i4kdX
	 gokva9g+4FsCEpfbcSHm/LVEsgWPrlhegnxuitzSCnBPRMg3CFn22cfNj2/nPuSROPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXEg1+RK;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F17606A698
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F17606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXEg1+RK
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598e3634b5so342245466b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028484; x=1798633284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
        b=qXEg1+RKC5mUty3TmSa5z9CDqGB2BLHPhAG4ofWQUySPH26uL7IBcVjPoM59pzOPj6
         ybq6cruxrQulnahVi7bfVlpVs3ZeAM66lkGgPpZfOJsDs5zLyRhXuWcQ4QB5JnWsLx0h
         CeRjvBaXg+TC5GQVMiMq32KSnm+4O+tZUjjYMGOZOs/JyzafOVLLk2Mt9nT6Cxs1wDtY
         jPwNNgeN9Pqb5Lu/INudS/mNcs3a2iWe8ceygi91my26mL8BdYHvxTgwUGsKF5pYtmPb
         NsjjUiIYwf+FZ87i49/uKo55CwJdTYKvS/gPzt5c8/oFpWVHH3xS1VlkjGqo5mselznR
         N0Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028484; x=1798633284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
        b=2ienJpYXl3AEy6QhNEIigCuNAbHTih0EYHx07nGT0f6610vyTHqpBshU4R7l3kEphi
         Y7XE8OYzTEGL4+TbItZDqCfjDI/HudGhdsmTG98wKtF2zok674dOC5FhmU+lsxSusW6P
         C4/hFCKSzJ7I/e+NJn0lwNscmCVG+kQgQ4vItFfROvqnF/cWXXnGeR2XetxhX+oq/7A3
         wAnf8P1rS8152TT32/Jeg9HYbA11T/mtthSySDtpdnRIlmPr3gg+YVdSySWlTNAS2vxE
         2eAmofID92+redIoXtpjoPNNfYq/W1fdXP6+W4vsD4hd9T/+dPt0Zr6cQtowC/whU+lM
         N3Gg==
X-Forwarded-Encrypted: i=1; AL+hErEToCgJ6GkLn/HFuDA/2lMQ9sO3akDrRF4ywJh8hHonO3FpiMA6NaFqIWTlvBmK1wxg0akXs6NiASL3oz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFStqS1Y6mmlz6Wgyihx3BXlfgW9KrMaAk2zo0x2H6ZfxvRlpZU
	hdfHPnc2gmC6tPrFDFLaJ6tiReO9LcKI0R2SRxLCpstzjUlwM7CrTIkD+4CpAew4ow==
X-Gm-Gg: AZFdTZd9o7bu5MtGs7l8BvvMEBQ+Zuxz5kBvEXz3YE6FDVWY2LtGbsXEUTVPDei0ong
	XO5CGHgM2rjBqbwC0PDHn/mGm0XdMBXK4M2xi1YRuvelWcCjKKjPqQFajPpPNoun65ATzeHgMbW
	zFshJjjfB+t0U5rv3ZUjWMJh6JlRvQwj3EoH+3qNvroPn++DRj3wRtBwALAlkoXmHEF8FOQCg8N
	hkFwtbZbx896PG1KXxNVXH+xkQQ2t+pZ8VujnU7+e5EoNlEE6IyySiAj/rkQPNFQIxDbxDps0y3
	I2qSILbQDorXAQjBSVsoDyyM9jGBQbg39EOXW36NWRdIvy+n0geZIS5VWKNOSFfnE81Zfh9XE6c
	pyYaF4JqHTgZn3itGuO1jS80RM3oerWRfhU7/NxdSo4YjLvJB+Z18T7yxOC/Zp4UKW0VKoQbUHk
	IFbrkMxyHMI+kIboGfIWjzCCzY0X/kHTfDSL88At5QdeO4F0D+SEyJwHQY0YPu8lvIsQUTB8RWW
	WThoWW97w71AzQzbHmh2hKqKEkMVGUavMgrAWPgwJ6gcOKRApZuNn/Yj/yJdgSMgS7jIfh+eIcO
	1PliyMB9o1TqeaT0HYnzy0Y+MlNQSjBZl73RHrdyazko2HaLz2ynhGueJp5vGCn+QtCjklzwyWO
	3BZNltJAoVV6y3wb3dBgjEdqijv3wEd97fo0v3R3Hh3J4wilmbBmxYbGspRmVFYGGbkohZgSRsz
	ddFV8DkhNCwM9wVtX85mF25qCYSjjnlmgKrdBd5b3qnlqMessdQjnZDpj7jOP4VKgzsMEQ9iGMO
	iITIldKYdtK/BFPM37FzJ3YT9xMT+gADNpoP9p9VLB4aPfg8UpaWSZFnkmsPDVyHUPUhUnvwBfO
	0UBg3MkW84iHZQAuCD53ApVdN6g7b0cFlg==
X-Received: by 2002:a17:907:1611:b0:c59:90be:189d with SMTP id a640c23a62f3a-c59ea80eeb1mr379055266b.27.1798028483825;
        Wed, 23 Dec 2026 04:21:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:23 -0800 (PST)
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
Subject: [PATCH ath-next 5/7] wifi: ath11k: do not send the old beacon on the new channel after a CSA
Date: Wed, 23 Dec 2026 13:21:13 +0100
Message-ID: <f26408fb792186a41796787055489ed87ef95106.1798010044.git.julius@bairaktaris.de>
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

When the countdown of a channel switch ends, mac80211 calls
switch_vif_chanctx() and sets the beacon for the new channel afterwards,
in a work of its own for each AP. ath11k restarts the vdev in the callback,
installs the beacon again and brings the vdev up. That beacon is still the
one of the countdown. It names the old channel and announces a switch with
the full count.

The vdev sends it on the new channel until the work has run. The work waits
for the wiphy mutex, which is held until the vdevs of all APs of the radio
are restarted, one after the other.

Leave the vdev of an AP down after the restart and bring it up when
mac80211 has set the new beacon. A non-transmitting BSS is announced in the
beacon of its transmitting BSS, so bring it up after that one. ath12k waits
for the new beacon in the same way since
commit 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize
to avoid stale beacon").

mac80211 can also change the width of the channel context during the
countdown, with change_chanctx(). The countdown goes on after that, so keep
bringing the vdev up at once there.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  2 +
 drivers/net/wireless/ath/ath11k/mac.c  | 76 ++++++++++++++++++++++----
 2 files changed, 66 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 52326c9db6aac..9a808716db508 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,6 +395,8 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	/* restarted for a channel switch, waits for the new beacon */
+	bool csa_up_pending;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 524dcbbddd7a9..cd37d07a98cf9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1707,6 +1707,48 @@ void ath11k_mac_bcn_tx_event(struct ath11k_vif *arvif)
 	ath11k_mac_setup_bcn_tmpl(arvif);
 }
 
+static void ath11k_mac_vdev_up_after_switch(struct ath11k_vif *arvif)
+{
+	struct ath11k_vif *tx_arvif = ath11k_mac_get_tx_arvif(arvif);
+	struct ath11k *ar = arvif->ar;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	arvif->csa_up_pending = false;
+
+	ret = ath11k_wmi_vdev_up(ar, arvif->vdev_id, arvif->aid, arvif->bssid,
+				 tx_arvif ? tx_arvif->bssid : NULL,
+				 arvif->vif->bss_conf.bssid_index,
+				 1 << arvif->vif->bss_conf.bssid_indicator);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to bring vdev up %d: %d\n",
+			    arvif->vdev_id, ret);
+}
+
+/* mac80211 has set the beacon for the channel that the AP switched to */
+static void ath11k_mac_csa_beacon_set(struct ath11k_vif *arvif)
+{
+	struct ath11k_vif *tx_arvif = ath11k_mac_get_tx_arvif(arvif);
+	struct ath11k_vif *iter;
+
+	if (!arvif->csa_up_pending)
+		return;
+
+	/* The beacon of a non-transmitting BSS is part of the beacon of its
+	 * transmitting BSS, which has to be up first.
+	 */
+	if (tx_arvif && tx_arvif != arvif && tx_arvif->csa_up_pending)
+		return;
+
+	ath11k_mac_vdev_up_after_switch(arvif);
+
+	list_for_each_entry(iter, &arvif->ar->arvifs, list)
+		if (iter->csa_up_pending &&
+		    ath11k_mac_get_tx_arvif(iter) == arvif)
+			ath11k_mac_vdev_up_after_switch(iter);
+}
+
 static void ath11k_control_beaconing(struct ath11k_vif *arvif,
 				     struct ieee80211_bss_conf *info)
 {
@@ -3584,6 +3626,8 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					    ret);
 		}
 
+		ath11k_mac_csa_beacon_set(arvif);
+
 		if (arvif->bcca_zero_sent)
 			arvif->do_not_send_tmpl = true;
 		else
@@ -7738,6 +7782,8 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 static int ath11k_mac_vdev_start(struct ath11k_vif *arvif,
 				 struct ieee80211_chanctx_conf *ctx)
 {
+	arvif->csa_up_pending = false;
+
 	return ath11k_mac_vdev_start_restart(arvif, ctx, false);
 }
 
@@ -7862,7 +7908,7 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   int n_vifs)
 {
 	struct ath11k_base *ab = ar->ab;
-	struct ath11k_vif *arvif, *tx_arvif;
+	struct ath11k_vif *arvif;
 	int ret;
 	int i;
 	bool monitor_vif = false;
@@ -7893,6 +7939,7 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			if (ret) {
 				ath11k_warn(ab, "failed to restart vdev %d: %d\n",
 					    arvif->vdev_id, ret);
+				arvif->csa_up_pending = false;
 				continue;
 			}
 		} else {
@@ -7911,22 +7958,15 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			continue;
 		}
 
+		if (arvif->csa_up_pending)
+			continue;
+
 		ret = ath11k_mac_setup_bcn_tmpl(arvif);
 		if (ret)
 			ath11k_warn(ab, "failed to update bcn tmpl during csa: %d\n",
 				    ret);
 
-		tx_arvif = ath11k_mac_get_tx_arvif(arvif);
-		ret = ath11k_wmi_vdev_up(arvif->ar, arvif->vdev_id, arvif->aid,
-					 arvif->bssid,
-					 tx_arvif ? tx_arvif->bssid : NULL,
-					 arvif->vif->bss_conf.bssid_index,
-					 1 << arvif->vif->bss_conf.bssid_indicator);
-		if (ret) {
-			ath11k_warn(ab, "failed to bring vdev up %d: %d\n",
-				    arvif->vdev_id, ret);
-			continue;
-		}
+		ath11k_mac_vdev_up_after_switch(arvif);
 	}
 
 	/* Restart the internal monitor vdev on new channel */
@@ -8635,6 +8675,8 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 enum ieee80211_chanctx_switch_mode mode)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_vif *arvif;
+	int i;
 
 	mutex_lock(&ar->conf_mutex);
 
@@ -8644,6 +8686,16 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 	if (n_vifs)
 		ar->prev_chandef = vifs[0].old_ctx->def;
 
+	/* The beacon of an AP is the one for the old channel until mac80211
+	 * sets the new one with BSS_CHANGED_BEACON.
+	 */
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (vifs[i].vif->type == NL80211_IFTYPE_AP &&
+		    vifs[i].vif->bss_conf.csa_active && arvif->is_up)
+			arvif->csa_up_pending = true;
+	}
+
 	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
 	/* A hit on the old channel is reported before the answer to the
-- 
2.53.0

