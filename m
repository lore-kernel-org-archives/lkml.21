Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598300;
	b=nEd7RY2Y9+2yKyVjGeacRBVOG4c2aEzdBv60FIcAtVSH1ftsM1QEovBH2YV7z6vTX8u7
	 xd9ec3OxozCIj+e33mJPoZwircNdm6cTqfTxsn4cE9YUz4EswBC6Y9kKuDnuayhE7xEiR
	 GBOUW6XYoAkOZcgg7jGW8sfvPSKM2zVwf+3ujowGhwl3O7JUSushGHOzf+h1IUS8RajsJ
	 fQU+QpAVf72wvAR76+xGhvP+g6Yi190KA4O4i+KS1dE6tADmTZF68OzIkuxRy58LPf9H9
	 qZfzA5PleuZoQKjm3/Mk/OkgLD7ePa2p+qmTkXMhYfKHkX3O+lgtiwkFTR5/YT0YN8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
	b=njn1NTrkDKSosMfE+Ue8OGD+Ajt/qQyxik30op57fX24tp/e1oChu4Y1xLzAR275vhvi
	 TQwt9nkWHfpH9Tn5+CA7gX+v3NeycBjeUrwCQRii+U3DZEPYZD+/FvzypHOsR52NXwWTt
	 XqQFcKeWwXZk43irVL+PXH3txSHqWoLQ+aYfp1ELgjeC4mPBceIjEUpt92748WSmfI+Bi
	 Ev8P3L9S2akPMQtevIGwE/kNygLgePNTL0igxggHANpFGPFM8khqt6xRd3vmzvFripH8g
	 M1wPs1mAEI8UsKmvvG4T9GUloBSQELJ7I2iX//1Kjk258gjfTFuontAzRRWtIm2oW7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OzegokZZ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A944960A260C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A944960A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OzegokZZ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a574bffso426507766b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598298; x=1797203098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
        b=OzegokZZOezUY464lPdO9WDUiLAOCU8jQrD3HK6ac2Hr9a3twUo3cLy9rirxmJU23d
         dGOgj4s28+kgi+l3RD6Rz8JnhQPWORQZUnXKV8WUNunXB9FzOVQU8Hmc9o98zJ8tJ6If
         e6VA5CIZF4zTF+uTLu7L524g29iYVEtXkwFzyuRLyYzpwToSU35ue3aNEWm0SIR5LT/+
         eDlHVyDuMvaIaiQRroe9G+hSLLKkNFKcEmV3vAhYoRsq2zl8mfELkLAzlhw3LFabta1U
         7eFACuj2dY2NTCPqzV2Yz0atwTO5AfCnsoojGyXTyWoVVXfhTjelJcAk01XCIrzvMfWN
         hW7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598298; x=1797203098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+QmDNYO/WW1bOoArnuv6wwynqtHF1RDZGCLYuh1WE4=;
        b=EES5HmboJfjBFcDokB3WPjksIJuestIPJrjRJjxReDs3fST6DAdsYTGbSj1VgYBciw
         TrEt+ygm9vVabgYxUxwGzD4ccEhGozZZWP5eWzZQ0IH6MbSurDURiE44d27whG/1Pqxp
         Lwrr+GuEzgmmEdgeRe4fhma9ftBVKpnn99aJ1QMn9UwinnK/0U2efwoFhyIirZsQIQLO
         MRHsKO2GlKrF5REsRkhbc/INouUE60a+h+YRdYlDRAwUKbr6soGELrrkz5tZr1iX7tEO
         T4KU7TvuMnyBEsg8S9keR75WkrpeR0dJBIU9OdvR3sUEEwuDc+9FEkXynJowPSqvMDUC
         SFbA==
X-Forwarded-Encrypted: i=1; AL+hErF9cZCW79FSglPqo/J/fu5nwKQe2VwIdMtmomyQbcEgXc//cxjuXU5TYy2pvJDQlmQcL0h1aAntb6XQ0FU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eNDNPUrE53e95vhxZ8R+NjteTJQOBiKNNghNYeBy+4YMMf0ed
	PJofVcFyfm6rQoSzCmniNfvxrgOmATggyW34hpJUtkDKfuMbPjCXSuUo0YVLWA0HlA==
X-Gm-Gg: AZFdTZfw9UxjfGgg6jRxHab5n8kPcu7v4R5hp11YEn9ErTDXma0BDphn9TFZMIx0FPs
	uMJkh2isaOdGfQCvieteWcOwQmDoVRLdWFmkRH7HDYIGsoZjJSxHGDHQCBnhoCL64UryudLtA1V
	aCebl33bVUFi0zV3i+CHgKgenUR+BtDhV3tg7c/baFb9gZhqp06QhOnIg3W1lSJXebDFhK4+B67
	gPHnVrMPo5GX6iofrwUAg5DVqa8xaG5PmgBEOZSeSfRw/99LdXFTPP2qmre+JcYTI9/6fnkxEOW
	iqhEb917SbnP4EL9Y0nR3RRqRASifdTgzl3L2oKg0SYYB3917TNxAzcV7jODD54epQ36ZLMyGHS
	h7HpbnnkwXS8jLTaTNZBfzFwnjgwTaXEHNDIaiGc8pPRzQZWij4kEcJxtEYIGzcVXGAF5DIZssC
	7tGo3QoRDBVjz0gPnZEA93vCq/M6TJyr44Er/mWxbS2JLEAk8Do3ae9U3I15chpqVYreJ2DuNg3
	JRSu5fJYSk2nVsrSAmwtMZe0tkzjmIvUYOrgNapL0Uv0TNtW2OaD4nhsdEoPc/tTb12zRb+KzYz
	aC7SaCCkgB++g8oC8jO/A0z3GnpT3G2W2giM1nFoE7ePIUWCvJPd1MwMm9+WykQLU1wIp3wiHUq
	4YSOtkv2UbJ1f0L3xJdkHw+UJUpvFGqDfHPO8ySsHDz3ygT5rlRiuQQtU27yKGOAXLGB6NkrOk1
	Ppy1z3f9McbamRFRRIaPiuzwSMxzlYzAcvM80beYztVFuehObvur58VbUEm7ob6tdzwyRp/uASx
	TbrCKJcEFT97bb9RbFeAIz8KkjijOQ3FG3xru5j3LcwKQYFqWNYpUgZbKHEw/cY/ax6DJGU+sQC
	ek5T8wrwe8KTVgAu+ggHZgpW3CJE/NMAO6XLLmqiLxU=
X-Received: by 2002:a17:907:3f0a:b0:c42:3a77:80e5 with SMTP id a640c23a62f3a-c526246ad25mr537399266b.29.1796598298107;
        Sun, 06 Dec 2026 15:04:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:57 -0800 (PST)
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
Subject: [PATCH ath-next 12/13] wifi: ath12k: do not skip the reset for a crash during a restart
Date: Mon,  7 Dec 2026 00:04:35 +0100
Message-ID: <20261206230436.620621-13-julius@bairaktaris.de>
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

ath12k recovers from a firmware crash in ath12k_core_reset(): it halts
the radios, power cycles the device and, once the firmware is back,
ath12k_core_restart() asks mac80211 to restart every hw. The reset ends
in ath12k_mac_op_reconfig_complete(), which marks the hw on, reports
its radios recovered and, after the last one, decrements reset_count
and completes reset_complete.

If the firmware crashes again while mac80211 reconfigures the hw,
the new reset finds reset_count above one and waits up to 20 s for
reset_complete, as for a second report of the crash already being
handled. The running reconfiguration goes on against the crashed
firmware, with WMI commands failing under ATH12K_FLAG_CRASH_FLUSH,
and ends in reconfig_complete(), which reports the radios recovered
and completes reset_complete. The new reset then skips itself: the
firmware stays crashed and nothing recovers it. If the reconfiguration
fails instead, the new reset runs only after the 20 s timeout, and
reset_count stays one too high from then on, so every later reset
waits 20 s as well.

A crash reported after the firmware of the previous reset is back is
a new crash. ath12k_core_restart() records that the firmware is back
in ATH12K_FLAG_RESET_FW_READY. A reset that finds the flag set ends
the previous reset in its place, counted as a failed recovery so that
the limits on consecutive failures still apply, and runs as soon as
the restart work that set the flag has finished; reconfig_complete()
ends the reset only if it clears the flag itself, so exactly one of
them ends it. A restart during which the firmware crashed leaves its
hw on, as a hw that runs when the firmware crashes, without reporting
it recovered or ending the reset. mac80211 holds the wiphy lock across
the reconfiguration and the reset takes it before it halts the radios,
so the reset then halts the hw and has it restarted like any running
hw. A reset that waited skips itself only if the firmware has not
crashed again since the previous reset brought it back. A reset zeroes
recovery_count only once ath12k_core_post_reconfigure_recovery() has
taken the wiphy lock of each hw, so a reconfig_complete() of the
restart it replaces, still running, does not count toward it.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 44 ++++++++++++++++++++++----
 drivers/net/wireless/ath/ath12k/core.h |  2 ++
 drivers/net/wireless/ath/ath12k/mac.c  | 16 +++++++++-
 3 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index f29935b2253a1..0a7abd8d97cc9 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1717,8 +1717,12 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
 			ath12k_core_reset_done(ab);
+		} else {
+			/* the reset ends once mac80211 has restarted the radios */
+			set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
+		}
 
 		mutex_lock(&ag->mutex);
 
@@ -1765,7 +1769,21 @@ static void ath12k_core_reset(struct work_struct *work)
 
 	reset_count = atomic_inc_return(&ab->reset_count);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed
+		 * while mac80211 restarted the radios. That reset is over and
+		 * failed; this one replaces it once the restart work that
+		 * brought the firmware back has finished.
+		 */
+		ath12k_warn(ab, "firmware crashed again during recovery\n");
+		flush_work(&ab->restart_work);
+		atomic_dec(&ab->reset_count);
+
+		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
+		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -1775,26 +1793,38 @@ static void ath12k_core_reset(struct work_struct *work)
 		reinit_completion(&ab->reset_complete);
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH12K_RESET_TIMEOUT_HZ);
-		if (time_left) {
+		/*
+		 * The previous reset ended. It covered this crash unless the
+		 * firmware it brought back has crashed again since.
+		 */
+		if (time_left &&
+		    !test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath12k_dbg(ab, ATH12K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
 
-		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+		if (!time_left) {
+			ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
+			/* Record the continuous recovery fail count when recovery failed*/
+			fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
+		}
 	}
 
 	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset starting\n");
 
 	ab->is_reset = true;
-	atomic_set(&ab->recovery_count, 0);
 
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
 	ath12k_core_post_reconfigure_recovery(ab);
+	/*
+	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
+	 * hw, so a hw still finishing the restart of a replaced reset has
+	 * counted already.
+	 */
+	atomic_set(&ab->recovery_count, 0);
 
 	ath12k_dbg(ab, ATH12K_DBG_BOOT, "waiting recovery start...\n");
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index f52f50edbeb2a..5a996636f4d9f 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -289,6 +289,8 @@ enum ath12k_dev_flags {
 	ATH12K_FLAG_FTM_SEGMENTED,
 	ATH12K_FLAG_FIXED_MEM_REGION,
 	ATH12K_FLAG_MULTI_MSI_VECTORS,
+	/* the firmware of the reset in progress is back */
+	ATH12K_FLAG_RESET_FW_READY,
 };
 
 struct ath12k_tx_conf {
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index cbd9a770a335f..e804f60187af8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13626,6 +13626,18 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	ah->state = ATH12K_HW_STATE_ON;
 	ieee80211_wake_queues(hw);
 
+	/*
+	 * The firmware crashed again during this restart. The hardware is up
+	 * like a running one, and the reset queued for the crash restarts it.
+	 */
+	for_each_ar(ah, ar, i) {
+		if (test_bit(ATH12K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)) {
+			ath12k_warn(ar->ab, "firmware crashed while pdev %d was restarting\n",
+				    ar->pdev->pdev_id);
+			return;
+		}
+	}
+
 	for_each_ar(ah, ar, i) {
 		ab = ar->ab;
 
@@ -13650,7 +13662,9 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios)
+			if (recovery_count == ab->num_radios &&
+			    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY,
+					       &ab->dev_flags))
 				ath12k_core_reset_done(ab);
 		}
 
-- 
2.53.0

