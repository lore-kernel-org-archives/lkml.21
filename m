Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976528;
	b=hNC9BBaeEE5+ADrvEjzQdpsdo6ACHooIoPQam2F88xb0NMCn2g2oYOOm9eM/rZyI1F8N
	 UHpijde4Kb040eigNK/IoskbZHElrag+J1jc+xKpNFWG9mGQgG5pczlsZWHQ3RIUMwTIk
	 pG1FFJmIWhccWY6l9cWtwlcSAKIoA7b0j2WjG3cYyAoJx5PeYjx7TLEGI0K1ROS/kOHaa
	 P1szGsgbfWmK8HAF3iMs+EyZKCNNnfbYFx7FHVnmhJ0sa0NBmszs3xgq2VWxVS7AsH8t9
	 aVDhXKaqio00a3SWliAJrIiK6M2I0S6HytNoGHchiEyG/OXSN1uw4IfYNtmCzVgyRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
	b=1exDL/6E0U3QNE61WQ4F0usm7zbzHoTWXAgjslitnb11HTDxzt4f6GSIaalWxMVzZ3PG
	 3kogb3OztNuHJe7aiSRs6mPXthb4yZfISnezDjMCriqG+AqRVxqeAUD/xnfMkqMQsNwRT
	 dXAW3oTL4wu8PiPs/EFZIv2bnci5vxXKCE9D6mbHU5pLYGzYkn1zLFLuvx/eZ2M2QdZLu
	 lVjVGsSjW7nMpgWiCeKB4KOYGM4dJwng1d1rQZO+sSmpa/S+djPSO1HDzIe+wos0ChEQV
	 rVOT3iM0+rwLab/kRVGNsyeBey8ZfwP5GpRdf+ZKUFarUfIBxFHZNAMCG6zBBy8pO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZIf2DaRF;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744FA606A6B1
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744FA606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZIf2DaRF
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so1613567a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976527; x=1798581327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
        b=ZIf2DaRFVRFxTl/fQG7XZ6CPBVF1BnZdttXtdTqTW+yTh3uIHsfnC+oZRPHtyCP++7
         SeL+pbuXgkZVpe/qB2Axq06WtBEa2mkqCEDEEko8No7vIJz2EhFp7QLsODkesNL+f8MO
         iKNIu4KX/h4sTtoN6Zb/RaJcI8OBzfJRkE1oGcjsk4U/kcbbZUTNuphP6ARc5xSlzMGB
         Y3mGZYgu41lpg3oBvhZpCZ7CderNQH4NbKE8mI9X++mAEjbjHouhapY+k8sCwkRTXXFA
         GNaSei4yLmCrn7mDGMcW175b/SBl+d6gnHKBr8wmiMRNzidjLcBnHnMrlmHdZe1qsTyU
         SlwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976527; x=1798581327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
        b=f+1VR818LcQlWhWgHqZ5UlenUzioD8MIg3Dd9QrCIZV9GaC+pnK7VHUu0qmuZAc8Uu
         8Le9ctqdF0CoAhFmoSG0771knGYhtTUqnHCBx2NMnqvgXp4q4351QC7DqpSkl3b/crQc
         yBA2G6/yyHhB4Rhm5tOdcNoAeIu0WsnlwEpo/+JkGu8gDNVAOTVe2Elv1VZx2/PLyMSi
         t0aj/wnm6KF9wd4xcc0gxhDz0b7hXpQ5rflFZJIuGcV1wzGIk7yzBPS2P0A1n1esi6HG
         MBWtVQd+8+9J63LraA2cQ9X7rysLWgp9HsDky5+S140cqbNRPY62tcsqoMYUvu79D1/n
         YUOA==
X-Forwarded-Encrypted: i=1; AL+hErEWFsCmeqZ1IxeiDYmK6LrHu7akuzFj1i4tPGvFhdd5ZblakQ7xQGrILeeRXvevK5N5uqJu2HkQaTGSmHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPXbKP3NNmIrDhLlWQwEqjzdnXY0OoCCD3/seE3pbtLnAZp4Bm
	4GrZn7735KRYbxFft1stViSxEBTkMzPm8MV/Frm2OKKTJbbVRgd9vAIFJQ+y2sP22g==
X-Gm-Gg: AZFdTZcEIiIqdWKUS11tI9ylLrvQQ5Fir+uxZo/g7W3mdem2+6KKsRjaTPSf0H8m3+z
	QVm3WzFny/qZhr0r7rRd6bCOcg/5UIczncjm9SmvDVozsVp4yIXKjwHORYqENCK7cRAy8FA3ZMn
	g9MkSxHjvDo16w9pE7j3UJBdFA323R/HIu4pE6gLBU1pxoMPDGly0yA39Sw74VHLkv4/J7cYLHb
	5gUQEo0HXVeEgACvZ+WAFSXZuh15cdnWypcZ8tTRTud1ym5WvLaQOZ/0jtYGUhazWCTPIaXgsQr
	H3s0TJRNUiZT0NxofaD2rFg2JqhuSyei2We+q9R1H0I1dPtQqgW05pbaL1Tpi9BVkyrx3XkNWU/
	RVpeLT9EWp+wZCF7qaRfgwbzdrSvz86TtTaeu+stvA4IFJT0sNSuC+WcR3Ot4y+xpYpgM0UWiFy
	Q7C1hZ5nFqwNygSW1B1sRMCQ+9O/zQIZ3FnxU3QIXTY85pQ1lYfRBXpat8ym2b/yy8VdH/sqO+D
	TUh4PTLxBMhvBarRztvAYlyGGjsusiy2uUUHIC3m5B82HrbEywMgOAG62xUgtylapH2ZqiamfqH
	LrctNnmPdt7rtRD09KQlL0R6JQjEZPNOYfaG+9uC+eFF/+/pcP0KmgTWFk33YZHMzXYmDKSdT4B
	tnoHSXGACAZMWjomea5AnwScy+DOmnzmXEAmTMHUVB8DyW4WaGukfq2A4p4ai1ALGyMcY9P8u7P
	KqUEd6aX9EpMoNLEpLE2za3ULWvsRzTulVVBDvlBvI5IGi2EVkRJtugb6yy+zY4p8/4w5aqhvKe
	GBfBWZtO5iDmS2g1/IT7DHiNuQo1IgIuAiBDpIWdvTtS2v/DXUKLui/nkNUaK6UqtjTkP4mXj1H
	yBXzt3Vq0HW4yw8NZ2IJXkbLX662vWs=
X-Received: by 2002:a05:6402:548b:b0:6d1:920:8144 with SMTP id 4fb4d7f45d1cf-6d2ffda2e79mr1905029a12.30.1797976526968;
        Tue, 22 Dec 2026 13:55:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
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
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 14/15] wifi: ath11k: send the throttle state when a radio starts
Date: Tue, 22 Dec 2026 22:54:56 +0100
Message-ID: <20261222215457.2646267-15-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_thermal_set_cur_throttle_state() stores the throttle state the
cooling device asks for, but ath11k_thermal_set_throttling() sends it
to the firmware only while the radio is in ATH11K_STATE_ON and returns
0 otherwise, so a state set while the radio is off is stored and never
sent. After a firmware crash the restarted firmware starts without the
thermal mitigation parameters, and nothing sends the stored state again
either. In both cases get_cur_state() reports a throttle the firmware
does not apply, and the thermal framework sees no reason to set it
again.

Send the stored state from ath11k_mac_op_start(), which runs when the
radio comes up and again when mac80211 restarts the hardware after a
firmware crash, as ath10k_start() does. A state of 0 is sent too, so
that a throttle cleared while the radio was off is cleared in the
firmware. Let ath11k_thermal_set_throttling() send in
ATH11K_STATE_RESTARTED too, the state ath11k_mac_op_start() sets on
that restart.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 2a63bbca06b2 ("ath11k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c     | 5 +++++
 drivers/net/wireless/ath/ath11k/thermal.c | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..8b448f1a50ebb 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6744,6 +6744,11 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		}
 	}
 
+	/* A firmware that was restarted, or a throttle state set while the
+	 * radio was off, does not have the current throttle state yet.
+	 */
+	ath11k_thermal_set_throttling(ar, ar->thermal.throttle_state);
+
 	mutex_unlock(&ar->conf_mutex);
 
 	rcu_assign_pointer(ab->pdevs_active[ar->pdev_idx],
diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..15ecc037a0657 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -132,7 +132,9 @@ int ath11k_thermal_set_throttling(struct ath11k *ar, u32 throttle_state)
 
 	lockdep_assert_held(&ar->conf_mutex);
 
-	if (ar->state != ATH11K_STATE_ON)
+	/* ath11k_mac_op_start() sends the state when the radio starts */
+	if (ar->state != ATH11K_STATE_ON &&
+	    ar->state != ATH11K_STATE_RESTARTED)
 		return 0;
 
 	memset(&param, 0, sizeof(param));
-- 
2.53.0

