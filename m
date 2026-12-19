Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660025;
	b=AceCJhGY5rcAlr2GeWYXlDnPgo9gk/CdbUCibqUais+tKijehsemsDBxsTba6FlZJyRU
	 g/oYSf+qzKnQhk+EQ+COND6zUYXKxassU5QDwx3XMXuHKh9BmPsYSUuFAVcpfOEDJ30L0
	 /lPpTQRh5BTj6lRc25b80NANrKojdvxxNBxXCoM+1C75UMJ4T1Xx1H6iDaLdFway8quyN
	 YkAF07roTjRk5XPRYgptZjUzH9N0Zv+uLExNuWxMGSrgjv5aYTJrakpeKygE8RQ4hihF8
	 yzfLjNlF+Du/Wiyo99gekuDkJJmHxCtlSDB6F+4C/oEBjl8kIEUnPZ6IcYWUGc6uN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
	b=R7L7V8xTk3FpEuEkik4MbCyWoyZwob1Wi4KHmWLK1lwUcPm2r7/ZIJBhaF3a9q80pfGM
	 3N8OBvkqdE4oG5qosmomWI6Fw4+LPl+1iwGkP9yiUJ7LBsedYDToDFh4gFwuBFB+dW2We
	 1ncEy7Oa4kk1ERhWF0SkFeSAEqCHzTHLAwJthFFOm9ZDSyNoTWBfHlW3wKmBzIS2aaZA6
	 JbmI6WlggC1DNr5f+Vg9nop7deRSRAbMeUPE5RjuFWaSjaVrAU2YJaRRaGQns2apeprhp
	 O04dudGtMnrHoj5oUUG5kxpRGK3fCTFR70Olas8lDLuTj50+HZuueUjoQwsf5UMb4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WdJae9og;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47827606A691
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47827606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WdJae9og
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ca0025c1so457158866b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660023; x=1798264823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
        b=WdJae9ogfKD+BXYW1us3wSVc0hYGuVNEvLIy7+aGX+xc46/fji8tI2VbtCj9V+qacK
         4QmGG+8NxeRpC0iqk/RteYdVAH2l/wMXWa+qIn1XLDlBpqW2mEjtpSlt4iEzKchlSu13
         ICM9I0QLKFlUymW/XMwKGBAfPOVsykeF5XQmIK2bJvOb+gbfhn/ZnvVAls2w1sUeS38w
         9IwwfZtYn07QijSFB3iRx06xU2hBtRe1uHC0f3u7csO8l9CdcjzRh5Ndhes6L/FQ4IUF
         u9DgnjHJhqMRIh7GGGyCwZIm02JpvufFQ0LTRn4RzqSgvGBo+v44sA1a5mFnHeo/ngGS
         CNeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660023; x=1798264823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
        b=fyOAk/uM8252OkKnibP6kGKMIyEraGOdYMq/YFZLl1u2YyqDgHt44RB0Bwgi05HEB6
         fNO6EzZ0oEMST8wnVq+bLFpjfS3f4jZDLbXiJ6e0ratspR8ms6iGE9Y/DOr7UNfDMo8S
         pR/mtDB9Ef6t69W56tvip8o85/P1qLqeo79tdxOFfe3dxoP+H8wcIxGcrIWAhXiDzscf
         spbi28WrvlP770cUC1f/P9s5CAubNfxECLszZfnjwucJqBN9608JL48J4jS1pVgWoPsW
         vdR8TpH6MCRoPSQ/cGpiyWG7Wh4ENUwF4e5CimDrFt6v/8GzHZLJ/G/ZdsMyyHLUufbZ
         oBqw==
X-Forwarded-Encrypted: i=1; AL+hErFsX+sBdOzmr2NZSQSh6zSF5+ZullB3CGyOVkMkVgwayuYxbSY1tx6g3eEYD+16gc6THO/army1e+PnVgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEnN78Nr7mBPPXfsmJEMzC833IjwWWV1wM69rYB3Bx/FOoVEIJ
	PyhVjeXfjXDVx6PZi9aWxsJioZCCSixEuF6VugmBQ7WqsaiByfbqazTyUY2FE4dBYQ==
X-Gm-Gg: AZFdTZewOO8QG/mXQJ0Kv/W/fFuD90ogdGwkHeXtIGuTSF65l1SRuqlUKO1iAWZBZhc
	cEXYx0DJsZNnaywbI+sq6k0zm8a5AThtXkmvYBS38USoKniS/V33s839F5Zc+9UghzTtyDZWuJ6
	VOVFC774aeNgmoDAtyFJf/5u4+WTaCARgy/9gZXSjRmO2Le+LaCjGLc33RsAuOSitMa3+ZJC8+q
	U+rJ9D98NqIGNkYoyN+qEfIca2sLFC+bNBJRuAVJYKyLwzw6CldWmDQoAb144TM3m0BJSJ6Cz4q
	S5HrFQ35Hg6rtOCMa4Ncf2pktqDFefEhZ81g+Mc1njQZ4VHX54wSc6bbaaQ0Ocky6rNrzbIzijF
	mT2jDwd1IlFQN4hiD7zx8VeRiz8NZhzWSfIQt5U8ohz6+oiiCC0UkktwJoNAEvZd6YcH63TzMDw
	BMDIalWwNTItEcJM6Kg5/Ye9sv/BUTKZWykPZw+gT7HzV/oyIS1I9Uj+sWyPBjyGWXdI4DdVRB1
	3Mybs94u/x5hed2UgtZZfIhs8a9RH4AmDUszmopCyGYYOxZlTP828WpyQJcUz9u4MKAX6csLgGv
	bB5wGuUouLBwN6Cp+5wNL4MN+0eT3t4wuGV2opaUaJ8zBJkK3LLldikGG12HyyV0qsUqACwEGD6
	6WOutl7MBypjcCwUiUFgdeGK3kbr7Ux92yq49H6+f96BMBwMlacT+OwsT0qwtbhsCfKeqYDekmb
	phZSv3oi379RrpPy+F2Fu87JiwJdfR4VW2kgySUT3ViLgnU6tyoh7MPIxkqV+ee0RlHEMKH0M6G
	GdzZgOJsUufjUq4KeetW9j81LBa51GgfaIxKLEWfqd/QWwK/cnIAH68i6tgZOXetVvEK/8ztJc2
	CTbN9tDONgvkjTLI/yJfnCS3YmIWuO4JxQ==
X-Received: by 2002:a17:906:c14f:b0:c46:d493:501a with SMTP id a640c23a62f3a-c599c67a6b5mr29943766b.22.1797660022554;
        Fri, 18 Dec 2026 22:00:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:21 -0800 (PST)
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
Subject: [PATCH ath-next v2 11/15] wifi: ath11k: do not skip the reset for a crash during a restart
Date: Sat, 19 Dec 2026 06:59:52 +0100
Message-ID: <20261219055956.3803827-12-julius@bairaktaris.de>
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
  the firmware is back, as before. Before the flag, it requests another
  mac80211 restart for a radio still being restarted, as the SERVER_EXIT
  handler does since "wifi: ath11k: restart a radio whose firmware
  crashes during its restart", so that the calls that fail on the flag
  find that restart pending.
- A reset that finds ATH11K_FLAG_RESET_FW_READY set, so the firmware of
  the previous reset is back while not all of its radios have reported,
  ends that reset in its place: clearing the flag keeps its radios from
  ending it. It counts as a failed recovery so that the limits on
  consecutive failures still apply, and the new reset runs as soon as
  the restart work that set the flag has finished.
- A reset requests that restart as well, also for a reset through
  debugfs, so that ath11k_core_post_reconfigure_recovery() does not
  mark the radio wedged.
- ath11k_mac_op_start() waits for a reset as for the recovery after
  SERVER_EXIT: until the reset has set up the radios, then for its
  firmware, both outside conf_mutex, which the reset takes to count the
  radio. A restart requested by the reset would otherwise reach the
  firmware before the reset set it up, or hold conf_mutex while the
  reset waits for it. reconfigure_complete is reinitialised before the
  reset requests a restart.
- A restart during which the firmware crashed and that no other restart
  supersedes leaves its radio on with its queues stopped, as for a
  radio that runs when the firmware crashes, without reporting it
  recovered or ending the reset; the recovery of the crash restarts it
  and wakes them.
- On AHB nothing queues a reset for a crash. The QMI SERVER_EXIT
  handler ends a reset whose firmware is back in the same way, and then
  handles the crash as one outside a reset: it requests the restart
  that supersedes the running one, and the restart work restarts the
  radios that are on. It skipped both while is_reset was set, and the
  restart work took the path of the reset, so that a radio whose restart
  the crash cut short stayed on with its queues stopped.
- A reset that waited skips itself only if the firmware has not crashed
  again since the previous reset brought it back.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: request the restart before CRASH_FLUSH, wait outside conf_mutex,
    no queue wake on CRASH_FLUSH (Sashiko); SERVER_EXIT ends a reset
    whose firmware is back, for AHB; rewrapped to 80 columns.

 drivers/net/wireless/ath/ath11k/core.c | 57 +++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/core.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c  | 29 ++++++++++---
 drivers/net/wireless/ath/ath11k/mhi.c  |  9 +++-
 drivers/net/wireless/ath/ath11k/qmi.c  |  6 +++
 5 files changed, 90 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 63bb684b9b4d8..b7f1b85f75fa8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2467,6 +2467,7 @@ void ath11k_core_restart_reconfiguring(struct ath11k_base *ab)
 				   i);
 	}
 }
+EXPORT_SYMBOL(ath11k_core_restart_reconfiguring);
 
 /**
  * ath11k_core_recovery_start() - note that the firmware is back for a recovery
@@ -2753,6 +2754,26 @@ static void ath11k_core_reset_fail(struct ath11k_base *ab)
 	ath11k_core_reset_done(ab, false);
 }
 
+/**
+ * ath11k_core_reset_fw_down() - end a reset whose firmware went down
+ * @ab: device
+ *
+ * Called when the firmware goes down. If it is the firmware that the reset
+ * in progress brought back, while mac80211 restarts the radios, the reset
+ * failed: end it, so that the crash is recovered as one outside a reset.
+ * The reset powers down the firmware that it replaces before that firmware
+ * is back, so its own power cycle does not end it.
+ */
+void ath11k_core_reset_fw_down(struct ath11k_base *ab)
+{
+	spin_lock_bh(&ab->base_lock);
+	if (test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		ath11k_err(ab, "firmware crashed again during recovery\n");
+		ath11k_core_reset_fail(ab);
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 /**
  * ath11k_core_reset_radio_done() - report a radio to the reset that counted it
  * @ar: radio
@@ -2884,7 +2905,21 @@ static void ath11k_core_reset(struct work_struct *work)
 	reset_count = atomic_inc_return(&ab->reset_count);
 	spin_unlock_bh(&ab->base_lock);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed,
+		 * or a reset was requested through debugfs, while mac80211
+		 * restarted the radios. That reset is over and failed; this
+		 * one ends it below and replaces it once the restart work that
+		 * brought the firmware back has finished. Clearing the flag
+		 * keeps its radios from ending it first.
+		 */
+		if (test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
+			ath11k_err(ab, "firmware crashed again during recovery\n");
+		else
+			ath11k_info(ab, "reset requested during recovery\n");
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -2894,8 +2929,13 @@ static void ath11k_core_reset(struct work_struct *work)
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH11K_RESET_TIMEOUT_HZ);
 
-		/* the previous reset ended and brought the firmware back */
-		if (time_left && !atomic_read(&ab->fail_cont_count)) {
+		/*
+		 * The previous reset ended and brought the firmware back. It
+		 * covered this crash unless that firmware has crashed again
+		 * since.
+		 */
+		if (time_left && !atomic_read(&ab->fail_cont_count) &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath11k_dbg(ab, ATH11K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
@@ -2922,15 +2962,22 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->reset_radios, 0);
 	reinit_completion(&ab->recovery_start);
+	/* before a restart requested below can wait for it */
+	reinit_completion(&ab->reconfigure_complete);
 
 	ath11k_coredump_collect(ab);
+	/* a radio that mac80211 is still restarting is restarted again */
+	ath11k_core_restart_reconfiguring(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
 
-	reinit_completion(&ab->reconfigure_complete);
-	/* the radios do not wait for the firmware in a reset */
+	/*
+	 * The radios wait for the firmware on reconfigure_complete in a
+	 * reset; the recovery ended below lets them go on to that wait.
+	 */
 	down = ath11k_core_recovery_start(ab);
 	radios = ath11k_core_post_reconfigure_recovery(ab, true);
 
+	/* once each radio is counted and its conf_mutex is free again */
 	ath11k_core_recovery_end(ab, down, true);
 
 	if (radios) {
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 63f52f1ab3180..7975a6f3e889a 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1318,6 +1318,7 @@ int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
 void ath11k_core_restart_reconfiguring(struct ath11k_base *ab);
+void ath11k_core_reset_fw_down(struct ath11k_base *ab);
 u32 ath11k_core_recovery_start(struct ath11k_base *ab);
 u32 ath11k_core_fw_down_count(struct ath11k_base *ab);
 bool ath11k_core_fw_recovered(struct ath11k_base *ab, u32 *down, bool *back);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 371f16510b533..22720f10a5907 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6625,7 +6625,10 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
  * whose restart was superseded by a crash is restarted while the firmware is
  * still down. Wait for the recovery of the last firmware stop before this
  * restart talks to the firmware, and set @down to the count of stops it
- * ended. Returns false if the firmware does not come back.
+ * ended. In a reset, that recovery ends before the power cycle; wait for the
+ * firmware then too. Both waits are outside conf_mutex, which the recovery
+ * takes to count this radio. Returns false if the firmware does not come
+ * back.
  */
 static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 {
@@ -6633,9 +6636,8 @@ static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 	enum ath11k_state state = READ_ONCE(ar->state);
 	bool back;
 
-	if (ab->is_reset ||
-	    (state != ATH11K_STATE_RESTARTING &&
-	     state != ATH11K_STATE_RESTARTED)) {
+	if (state != ATH11K_STATE_RESTARTING &&
+	    state != ATH11K_STATE_RESTARTED) {
 		*down = ath11k_core_fw_down_count(ab);
 		return true;
 	}
@@ -6645,6 +6647,9 @@ static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 				ATH11K_RECONFIGURE_TIMEOUT_HZ))
 		return false;
 
+	if (back)
+		ath11k_mac_wait_reconfigure(ab);
+
 	return back;
 }
 
@@ -6699,8 +6704,6 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		spin_unlock_bh(&ar->data_lock);
 		restarting = true;
 
-		ath11k_mac_wait_reconfigure(ab);
-
 		/*
 		 * A crash after the wait that found the radio RESTARTING has
 		 * not requested a restart for it.
@@ -9409,6 +9412,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 				enum ieee80211_reconfig_type reconfig_type)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif;
 	bool recovered;
 
@@ -9430,6 +9434,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 					ATH11K_STATE_RESTARTING;
 	spin_unlock_bh(&ar->data_lock);
 
+	/*
+	 * The firmware crashed again after the move to on above, so no restart
+	 * that supersedes this one was requested. The radio is on like one
+	 * running when the firmware crashed: its queues stay stopped until the
+	 * recovery of the crash restarts it.
+	 */
+	if (recovered && test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
+		ath11k_err(ab, "firmware crashed while pdev %d was restarting\n",
+			   ar->pdev->pdev_id);
+		goto out;
+	}
+
 	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
@@ -9448,6 +9464,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		}
 	}
 
+out:
 	mutex_unlock(&ar->conf_mutex);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68f..611e461f61616 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -282,9 +282,16 @@ static void ath11k_mhi_op_status_cb(struct mhi_controller *mhi_cntrl,
 			break;
 		}
 
+		/* before the driver calls of a restart fail on it */
+		if (!test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))
+			ath11k_core_restart_reconfiguring(ab);
+
 		spin_lock_bh(&ab->base_lock);
-		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)))
+		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))) {
+			/* a running restart must not count as a recovery */
+			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			queue_work(ab->workqueue_aux, &ab->reset_work);
+		}
 		spin_unlock_bh(&ab->base_lock);
 
 		break;
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 570a86779fd7e..643745a1a46df 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3231,6 +3231,12 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 				set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
 			break;
 		case ATH11K_QMI_EVENT_SERVER_EXIT:
+			/*
+			 * On AHB this is the only report of a crash, also of
+			 * one during the mac80211 restart of a reset.
+			 */
+			ath11k_core_reset_fw_down(ab);
+
 			/* before the driver calls of a restart fail on it */
 			if (!ab->is_reset)
 				ath11k_core_restart_reconfiguring(ab);
-- 
2.53.0

