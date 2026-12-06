Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598299;
	b=rypegD/1FiBp9dRXUiBPxp+mtMazePT9k9uvfQPmGnWRFVNSRS74fUoaFUiHH3Zq1dkE
	 KRz3WxnaB/rya7AFSYjA7CRmM+feyocwf3kHG5Dlkd2YLqzAWO95N6xqOETldyuKo703e
	 JRNOP/3ppN8sQZqGo6WjXkCVwc/GPCUT3mEeFRhVkTGaga1c6rwmEmKb8IM2d2I585tQK
	 +QMMZ9Xy5uwXrTqy6aYnc+qkudMBBuKR3MnHiKpzQYlARSUrOYqZiAqUZzOIMf9NVFIoT
	 U4loJYGjpoVkpw6K2KoroXdMAqXIUDLU+E0vuDafDUiRkxnVt6/YpAD1R+yFPvRrnQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
	b=Mi2u4YHSF2XApSml6qYBIyWRor9TZldKyLaF3wlBUC1BvbaIaquifxB8feZGXvjpML10
	 z6MopSyTfGIvIC1AWtdAjysv3Vdv+l5ZVTtXWp92GUfza971FKXpTs/WzNL5ZCkMhHy0I
	 xem174sjsXsnIQS8TJqtCulxrtLISsUs5PRfzqXE+KRZJkWainK6XACGWAO1URiG2h44j
	 VizTMIDzZIuz6xDUwhIrcFPeAY+DMU5h1fICAp4HSE8p7N+IpZfZgI3/8+EkCbE2twm/L
	 WhJd+I5LjZCRq9Lnaah+9NLVfliaXSCnxnCI2RU4CKdOCSEIecaLbH1/OUpQYg1121w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QEqtjbx5;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B010E60A260A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B010E60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QEqtjbx5
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3801893a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598297; x=1797203097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=QEqtjbx5WgvAH9CC06p2q9Prr9aZ63HbH0NKsbb5Ra6b0WjwQB7Di2aG8tPtUwj4Hg
         BNgbx90xE2M83IKBwgFObEqIbG6cGnVRPPuQxEU9oKQi2iOqKcNxa0EYoMT7BBw86CPT
         3H4WfsXMzzGaG72eKJshAJlc5gFNbxZT25hPQX/eK4YJvHlfjOc8ptO87ScY2s6bHMAQ
         TT6MOXpUyJ+sfcg1hPvriNaTrDR+8jw4M7JQhNlm4SnEXxCDYNL4xByoZOuL7RvYFZaE
         hVGxRO/XJpGhQ4BCOlZSLwPi2R06MmuRfxBkRp9GTtdaJzfcMxioWADChjRlvc5WmBR2
         leGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598297; x=1797203097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=wUFJZ2F2qEi6ZE5F2cAHEz95C2gdmOpf48GYyLNDXVtnbxafAZUtG1hM5eGCg4PFat
         PoYMEH18D6QRKs927dP5V2lNmehl6koGH/XycoWobBgM51Nk+kxlH/EaLy51ruLBuX1Q
         hykgjsKIgzKWKgkBnnUapWXBuWvGqmMT3tRMVFU/j/l2PZBoB/EGw8HCGvd/ioW8a1+u
         LgCLkTFR4IlL8p1xtpi0c1SH838qUpU9pvf4Ub9yx/roLtIVxc3Ph3YgOWUvprOx9ZyS
         qjNNnOTP9HdT90/7uo318tzQPZ/5X8fxW3dPxQdP67Fd6VlUtaaQ92Zd7IPN5FivwRSt
         pZDg==
X-Forwarded-Encrypted: i=1; AL+hErGP/bSdeC5pvSW1RhUX4yApw/51yHSALB5BVvqzFlUJG674misRXoiOKWf510mNra/zCrKP47xm/eVGzbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2j8tA6BHFCqavwW00VuccHxRO18kc6jadYZKjImprFyPNAhDg
	KeB9bStK3ZeMvK8c2lrs/0NpQsSvPXLxrqW9IwkxEplWuJ+wvSXZiGRz308R3STTuQ==
X-Gm-Gg: AZFdTZcB3g79gpynhIJrJu6tJtiSzTKRmYgyU62JpxJYhbp0Hhhs4NgZ2hRk4lkThig
	FAAF5B41qh1Emo/RbmtIv2Pvx4lkOzYtrJ0peAmsJL1rCytrAl7NSbue5UCOja8Nt6iWEONWEgv
	yA5aJpRyD8oU63bdDHeRlIz0TIBzV0klGY4Q7JiXi7cIE5bxDrVGMhD4TXNRSMFtXlCfuZGjuCV
	LYyMfcvCYRXIyIULx1WuO4M+TUkY1mqbNUUjZngKbdn9tbkRvwy60ZFZw0CyhstRXhPuv0oSEvD
	ttD/jGQiJxiBELXwdG+aeP+T2n59LvsTWjDA8NbpsvqCywNCafElTTWz1gXOniNVzOYnrlTLmJP
	3sy3BXnY9OkV1dJ3UpgKrEh4PVRGmscmquXJl0lQDXcSFVOhW79FPrU79O/+/qtJFjAGyuq2ddi
	cvOZ+3+5HulDtylcy64/fFTYfeZQwzlTPKly2XmiYfn2kIITXwit3DeJz3C/KSQ6WhDC4707RA8
	jSZtYLePdM55cClYqgr5bsMZsSRkAv+g+UDN1JimWtYPb6q6LTIq+J0RfJXHp5Ja03w7oaEbA8o
	jxO9XJULQyJOVWzAx14yQzJkDpsBAzMWvW98tT1Mxz2WK1syFVO8jTOmQQX1irgk3oUhNpgWdC8
	r8RnzyRyo8hbP4wGioCwm6iTXDUmBNeEKSpPGr7SkS+lAmNActlmXrxZ6v3ln6HNhnv19J5y3mA
	BjKz/yuue4uZc/LplCnrrunaNA6H05nyRZHctBK025Qra7GeQG/LIfY+tZxhJMiR82hQhEuOvDr
	MDr6aphSh+QsR8cDjU3BF6ePJU6kyJ2ZgqKy2K9dDySLOKu2au2AR63SxzaC5QV10WnfqE2MxY2
	YqR7c2D7kbTZcmVqNt6L9xJQdFmbJcwrkAIVck4T6pI=
X-Received: by 2002:a05:6402:c743:b0:6bc:9f1e:9f38 with SMTP id 4fb4d7f45d1cf-6bcc1c0e469mr4478905a12.43.1796598297146;
        Sun, 06 Dec 2026 15:04:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:56 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 11/13] wifi: ath12k: clear is_reset before a reset ends
Date: Mon,  7 Dec 2026 00:04:34 +0100
Message-ID: <20261206230436.620621-12-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath12k ends a reset, in ath12k_mac_op_reconfig_complete() or in
ath12k_core_restart() for a device that is not registered, by
decrementing reset_count and completing reset_complete, and only then
clears is_reset. A firmware crash reported in between queues a reset
that finds reset_count back at zero, does not wait, and sets is_reset;
the late store of the ending reset then clears it again. The new reset
runs with is_reset clear, and its ath12k_core_restart() does not
restart the hardware.

Move the two copies of the end of a reset into ath12k_core_reset_done(),
which clears is_reset and fail_cont_count first and orders those stores
before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath12k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 6e0bb1fecc09e..f29935b2253a1 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1679,6 +1679,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 	complete(&ab->driver_recovery);
 }
 
+/**
+ * ath12k_core_reset_done() - end a reset started by ath12k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio of @ab that the reset restarted has reported
+ * its mac80211 restart complete, or by the restart work when the device
+ * is not registered.
+ */
+void ath12k_core_reset_done(struct ath12k_base *ab)
+{
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath12k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1693,13 +1717,8 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			atomic_dec(&ab->reset_count);
-			complete(&ab->reset_complete);
-			ab->is_reset = false;
-			atomic_set(&ab->fail_cont_count, 0);
-			ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-		}
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+			ath12k_core_reset_done(ab);
 
 		mutex_lock(&ag->mutex);
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 56b509841126f..f52f50edbeb2a 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1297,6 +1297,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf0..cbd9a770a335f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13650,13 +13650,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->num_radios)
+				ath12k_core_reset_done(ab);
 		}
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0

