Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598297;
	b=f10PqyrwJ5WQKG26ifGPYBCQMC+hSUtneH8HF1RIhSNNm8x0dHnFND705kc3cnas9xOC
	 RBHZ24eB3vytQnCN9URGOgdrssBt0WNxNymQOkIxTsyYkZN2QwL3Lq9e4FvxEmGd4s87o
	 WWhQDg6lM2uvU5JT3nIVzywc4LTWakodpjYqU19l3vc6FV1zz4bqap4FsXQpCZq4tRY3C
	 MTvNXh9mpVfN0Yctnp2BKxNrkuVt8xZJcrP6lNKPwzUvBeVEm8diFAWBXwfUzou1syrFp
	 qeO3uSgjXo/XKKiHAMf5KQNXl9IhKMc4pkh+0aqFoIaEr+WbgBfr+yjz9rEVF9NWiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
	b=TMH8slkxHvs4+7Ztpp9W7m/OFT3H2r9H0c4d29mgw8f/fcyYFE+KgqtK1BkEBpl/iKf4
	 m+bd3uIQpDkxTT+c7QnNlFJvJTZF9emO/ez+NEk/cSv4jzdMYD26BYvuAVBtpnd43/UPZ
	 bXzEBJ5opigzoNhE3sGBFckc2UPrEYQDP+wJqLI0VeLFh20FRMKbFumzpVEt2SqzglMQ8
	 aIrUjRCGREQhONCnwFeXTVArGML4JT1Nkn9iE4mH9RaZBFW5htZd7x57sKZh4x/WkL2RJ
	 x9JpUwgmFoor0NFaD+Ui8ilM7mNKbOKYrmJb3XfpQYFDq5t3Sv/p+E/TSGmKO2TMa5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w2Qjgs3i;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4E0606A337
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4E0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w2Qjgs3i
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552e47aaaso65668866b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598296; x=1797203096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
        b=w2Qjgs3i8cAKr+a9m1mf0655qZ8WNPndRi5T8F5qUwuF72R448BRqX4kFbhUxE9Iox
         gCerRsBo7YlB3adMwOBtSbLbXt49CC3O8LeuLUVVljfuYCJraNQ0kUKpfBSFfIvuBGey
         Xp7exxlH04flnnTcX/5e5KK16/j+BAtUFfbylV2w4d5KIuwmJ5u1uLdgRSQeEVDV+mvc
         98AadbvyHiSZnPfT6oXOqI1Pul2sOhCjhhGWv6w3e8nRnzfyh2coHdTjRbMeUcSoQLz8
         aVunlJXbYjae2Krwvt1sBJArhl4oDG0hrrZ62NZ8SKUKWfXGV4z+mjhmhTooGRaXb2y3
         QNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598296; x=1797203096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
        b=APyxOOc8M9suF0TMUg6o+CcjzNVl16IcYvDTK+70ZeVJWvxXfJ/E4PdK5gP5GFBjrX
         qGi7Oiv6Tqdlm5BkU1I9YnniVcH8tHG9EqNecJHutpN5zvBlwj3NWGbwD+QI3+0DCbzU
         d+jmGt/nSn5BMM9cQEKyd2zCuzbl1L5Ut6kxh/grRrgnLlXxo1BUDiAYhxSDZmDBoE6a
         2gS1vl12gHDmN3caL5Ro0MplnEEbFieY84aB1HVZ5FiLPIFLgAWR2SlVB/m3xo51NICE
         cP/FpLpaVvQnxemZzmjHu6BPd4f+kSV0MKMtvrV4t2rFjOUmfGapTeV5+WCBgsH2/+S3
         gZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErGBzW8mdrgYbPgS/RBRxTEvBgD5RlTMCJWJ5kSps6Mh58Y8TDY3FRwl3Ow+cAIjTUq6XaXJLeqa/b9Notk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PaVsbdth5TrSeZ/uT7RqI3OUbwq0jdyYxo9AMgnbgELb/kzEU
	UL7jdNEkfWe4F/7xIJI2PPH6IaouI1v6oBK71QJe26y69zl8+rAOKi0tbccuHwshrA==
X-Gm-Gg: AZFdTZe1Lxdv0zLWHwYnZAyuvedc2UmiPcNEZ2O2evRJVhKBKd1MXLbBYfA1FMJIWJ7
	IxZWo1v/CtDKjZLNnXpTPgSHhnxXHo+UoC2XjVxeCzUKmOzt2nB+3vf6usOUetC5T0W7DFT8ULY
	tE7CiqmHhsREyLoMUSrO3NzZ6xJjRP+8HQp/k4j5AJax9QWbFgjknP/Iw9BP8o/ev0g8d0o+/pD
	MtL1hTHwtmhL00WTcXZJrmyvxbYweRg//vWX1swxDp8vpiqiy+BXB5LFo//zM1PqSz7tVwRzyI7
	VqThrqSWozThdtjXUMW7B9QjyX7Xeu2e4dgAKsV0pQb/jUwnpNI930F5X3Z7jQhU9sEzzpHrPBZ
	XRm1mekCrV0Y+907OOXN2uEW6nOgcotkeNwytqBvUAGnG+vTKKEePBYpk3Y1nUtdD0wBxeDpTSh
	iVG2yNS8r8CwTTxrJID4mJOoZTqZZOzN0og3KtaYgQUodpUC9jAewuJwcwDEG9zobRohwA4U/vq
	dYqUAyafNHiHc8a/mFzVBpB4vYijThd74aC4Wn6TLpCZm0O9AKDBy33gV/qUZkq+KOGAuPg4B9g
	WFilOuxlhraA1W7n6gs5o0xsZlVlLcq6NdQRldH4Fy5hNu3WXnLicGgtpdto1tXHoQRQQckko2C
	98JcC09vvNqXHmX9aWo1bkVKmSqRMjys6MAcB1CvI+8gBMuuCzpjaOy26lvfsp84Az8+pJPUWB1
	G8tTNf3RiT2z+dahW6MB3Dy4QCXTC09BjnVpmEdKPFl60jjZnOAL4Uv5mWWL9D6b5lOpJ31g8pU
	7vor3ZVMbIHJ37YN5Gu3EB2HlcPIkdjT5WlfAuyhAjOQc9LFIglF1f2iFN/djljYVyBubiRB4tt
	8p+4XCZK70FAFxkSrBHmqhdSZQS4FpCydJ8dkEt6lu0=
X-Received: by 2002:a17:907:9348:b0:c46:cf73:bdf9 with SMTP id a640c23a62f3a-c526220a2f7mr540880366b.21.1796598295952;
        Sun, 06 Dec 2026 15:04:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:54 -0800 (PST)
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
Subject: [PATCH ath-next 10/13] wifi: ath11k: do not skip the reset for a crash during a restart
Date: Mon,  7 Dec 2026 00:04:33 +0100
Message-ID: <20261206230436.620621-11-julius@bairaktaris.de>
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

On PCI devices ath11k recovers from a firmware crash in
ath11k_core_reset(), queued by the MHI RDDM callback: it halts the
radios, power cycles the device and, once the firmware is back,
ath11k_core_restart() lets the mac80211 restart of the radios go on.
The reset ends in ath11k_mac_op_reconfig_complete(), which marks the
radio on, reports it recovered and, after the last radio, calls
ath11k_core_reset_done().

If the firmware crashes again while mac80211 reconfigures a radio, the
new reset finds reset_count above one and waits up to 20 s for
reset_complete, as for a second report of the crash already being
handled. Nothing tells the running reconfiguration: the RDDM callback
does not set ATH11K_FLAG_CRASH_FLUSH, and the QMI SERVER_EXIT handler
leaves the radios alone while is_reset is set. The reconfiguration goes
on against the crashed firmware and ends in reconfig_complete(), which
reports the radio recovered and ends the reset. The new reset then
skips itself: the firmware stays crashed and nothing recovers it.

A crash reported after the firmware of the previous reset is back is a
new crash. Handle it as ath12k does:

- The RDDM callback sets ATH11K_FLAG_CRASH_FLUSH before it queues the
  reset, so WMI calls fail at once and a restart can tell that the
  firmware is gone. ath11k_core_reconfigure_on_crash() clears it when
  the firmware is back, as before.
- ath11k_core_restart() records that the firmware is back in
  ATH11K_FLAG_RESET_FW_READY. A reset that finds the flag set ends the
  previous reset in its place, counted as a failed recovery so that the
  limits on consecutive failures still apply, and runs as soon as the
  restart work that set the flag has finished. reconfig_complete()
  ends the reset only if it clears the flag itself, so exactly one of
  them ends it.
- A reset requests another mac80211 restart for a radio still being
  restarted, as the SERVER_EXIT handler does since "wifi: ath11k:
  restart a radio whose firmware crashes during its restart", so that
  ath11k_core_post_reconfigure_recovery() does not mark it wedged.
- A restart during which the firmware crashed and that no other restart
  supersedes leaves its radio on, as a radio that runs when the firmware
  crashes, without reporting it recovered or ending the reset; the reset
  for the crash restarts it.
- A reset that waited skips itself only if the firmware has not crashed
  again since the previous reset brought it back.
- A reset zeroes recovery_count only once post_reconfigure_recovery()
  has taken conf_mutex of each radio, so a reconfig_complete() of the
  restart it replaces, still running, does not count toward it and
  leave the count above reset_radios.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 46 ++++++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 17 +++++++++-
 drivers/net/wireless/ath/ath11k/mhi.c  |  5 ++-
 4 files changed, 61 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index ed6763a0fe432..a9cc1035abc8c 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2604,8 +2604,12 @@ static void ath11k_core_restart(struct work_struct *work)
 	 * clear is_reset before a second read.
 	 */
 	is_reset = READ_ONCE(ab->is_reset);
-	if (is_reset)
+	if (is_reset) {
+		/* set before a restarted radio can report back */
+		if (ab->reset_radios)
+			set_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags);
 		complete_all(&ab->reconfigure_complete);
+	}
 
 	/* No radio reports back to end a reset that restarted none */
 	if (is_reset && !ab->reset_radios)
@@ -2641,7 +2645,21 @@ static void ath11k_core_reset(struct work_struct *work)
 
 	reset_count = atomic_inc_return(&ab->reset_count);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed
+		 * while mac80211 restarted the radios. That reset is over and
+		 * failed; this one replaces it once the restart work that
+		 * brought the firmware back has finished.
+		 */
+		ath11k_warn(ab, "firmware crashed again during recovery\n");
+		flush_work(&ab->restart_work);
+		atomic_dec(&ab->reset_count);
+
+		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
+		atomic_inc(&ab->fail_cont_count);
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -2652,28 +2670,42 @@ static void ath11k_core_reset(struct work_struct *work)
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH11K_RESET_TIMEOUT_HZ);
 
-		if (time_left) {
+		/*
+		 * The previous reset ended. It covered this crash unless the
+		 * firmware it brought back has crashed again since.
+		 */
+		if (time_left &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath11k_dbg(ab, ATH11K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
 
-		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		atomic_inc(&ab->fail_cont_count);
+		if (!time_left) {
+			ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
+			/* Record the continuous recovery fail count when recovery failed*/
+			atomic_inc(&ab->fail_cont_count);
+		}
 	}
 
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset starting\n");
 
 	ab->is_reset = true;
-	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
 
 	ath11k_coredump_collect(ab);
+	/* a radio that mac80211 is still restarting is restarted again */
+	ath11k_core_restart_reconfiguring(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
 
 	reinit_completion(&ab->reconfigure_complete);
 	ab->reset_radios = ath11k_core_post_reconfigure_recovery(ab);
+	/*
+	 * Only now: post_reconfigure_recovery() took the conf_mutex of each
+	 * radio, so a radio still finishing the restart of a replaced reset
+	 * has counted already.
+	 */
+	atomic_set(&ab->recovery_count, 0);
 
 	if (ab->reset_radios) {
 		ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 369b01a3dc876..8b28b20be0285 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -288,6 +288,8 @@ enum ath11k_dev_flags {
 	ATH11K_FLAG_DEVICE_INIT_DONE,
 	ATH11K_FLAG_MULTI_MSI_VECTORS,
 	ATH11K_FLAG_FTM_SEGMENTED,
+	/* the firmware of the reset in progress is back */
+	ATH11K_FLAG_RESET_FW_READY,
 };
 
 enum ath11k_monitor_flags {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 676962fa978c3..fde51912f8406 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9349,6 +9349,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 					ATH11K_STATE_RESTARTING;
 	spin_unlock_bh(&ar->data_lock);
 
+	/*
+	 * The firmware crashed again during this restart, and no restart
+	 * that supersedes it has been requested yet. The radio is up like a
+	 * running one, and the recovery of the crash restarts it.
+	 */
+	if (recovered && test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
+		ath11k_warn(ab, "firmware crashed while pdev %d was restarting\n",
+			    ar->pdev->pdev_id);
+		ieee80211_wake_queues(ar->hw);
+		goto out;
+	}
+
 	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
@@ -9365,7 +9377,9 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->reset_radios)
+			if (recovery_count == ab->reset_radios &&
+			    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY,
+					       &ab->dev_flags))
 				ath11k_core_reset_done(ab);
 		}
 		if (ar->ab->hw_params.support_fw_mac_sequence) {
@@ -9376,6 +9390,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		}
 	}
 
+out:
 	mutex_unlock(&ar->conf_mutex);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68f..6ddfdf33ca459 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -283,8 +283,11 @@ static void ath11k_mhi_op_status_cb(struct mhi_controller *mhi_cntrl,
 		}
 
 		spin_lock_bh(&ab->base_lock);
-		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)))
+		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))) {
+			/* a restart in progress must not take it for recovered */
+			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			queue_work(ab->workqueue_aux, &ab->reset_work);
+		}
 		spin_unlock_bh(&ab->base_lock);
 
 		break;
-- 
2.53.0

