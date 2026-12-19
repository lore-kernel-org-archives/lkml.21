Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660030;
	b=hjnqXyTpL7OxC3OBOJBZ5DJyodw0lqqAk7aBlXIxKglYSZN4YWUcRKMRtoU0p9ilw7bO
	 LnGY4teaLDpinwXmbypqK2nzUOtM0+MWgezA+drOizFa7Vt44ZbvZwQAbA86bwG1d5owL
	 EU88T0E0QuxkT9ZPD6YgSbUNCsC6is1jNUsTn08GF0o7oSKr6xtxKKZL+5gr/pbb33weY
	 b7rdJzqZqe7RT/OkQsGFiNpx5cYgKz699Jf/bbZONNe7yXyQ2XOmMXoe+xYnl94Uondoq
	 l2CmcYWsOKkMurPMMVHIdiiop7VgcolcCdVHWIQnVCuSd7GBG0WpvEQCUBzSMVps1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dRiRO3REpAC/ApMML7+pHu2iIYiljC2k8jfoVVL5wvw=;
	b=4ejASEjSyMT/arXc7sHsdHrxE2TxFWNHoi9uPqtgMmHwMiyWE0G9sV1jwEo2f41Kg+Sn
	 oVI7lgsjiqcX/EHYgMxdm7xCCKUVr+vudgRbPzLDZUSDDfwD/h4qj5EiTm3/z0/5rN+3D
	 xZ33I3WY4TFg2xYrBInVSy2SMrL7uDQVMeaQ7+0iPa7cNF83TQQHBTXgJ2Zh/UScjsZVp
	 gxBL1xfxlpzTWLaV7rvMYhYKUJefjMbdtHQrKQKJXNQr0ViZc8ZCAEZIFodn7uZud5cDZ
	 dvoMhj6FKBJ4wTBnHggzOOxVnlAE3F/NeWwmUJXa/4+VfsD2EzsbrVsjJavux1QJYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="euQbku/f";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90015606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90015606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=euQbku/f
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso466185566b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660028; x=1798264828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRiRO3REpAC/ApMML7+pHu2iIYiljC2k8jfoVVL5wvw=;
        b=euQbku/f/Baf6izmDaX0IaI2+jwcTgMyFAiGhHWiUlAfosG84cFSZ/SeodXe+HyXUb
         9ILDmJj23Uut0NG8Wz4W1q/+j4wSFJKztpnC7Bbmb1cRJBGxtgpO6bWd+HtxbFDOCocb
         cEU2Beh+vSpxCL88EjuXAJSzUznnWVxB9w5k2asNAfeAD40eJXfiBsFvDmGt1W0GqnRv
         dxYZRtTpAb1aXKF+bv+1K6rNLvq9gZVZLm8HnAYLXThoiyJvU0++kMx2Ftf3OIwpANvF
         W4StJIUHNOPw7YbJ/eiP2nVmQ9FGvcB3f/aB2syzaWuV7f0LzPm8svq2nxlTa/4UK7Tk
         9NuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660028; x=1798264828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dRiRO3REpAC/ApMML7+pHu2iIYiljC2k8jfoVVL5wvw=;
        b=XSSkfKI+3s/Vgy2eMYpY2NafihFgq7IomAOIVcZfzzr3o9+AwKP5bsTOmtXESWOrDw
         +Te+D64WfwJDLqWgoWa3wFPLfR2jpKYmV6h1wwkz09E7aB4YC8BRYfhrzDhxLi9lGYhn
         GLS8XKBMyO0fNVLX2V5R3/ezaXZivJqZifYfgRVrJkxpbyzDwWUPuC/6fzH8keQn70wY
         MFagVkcwb7Gw3rGAmqLdyd47lBMAkQlrkPIO8/8ALAI522Ll8cSOHAnDnBf3zI85w5Bl
         c/vnhRHM4mI44S59nmoFE2XedQyYNQ8ITra3MzzArfzOT9y0nEBuRgcgrwDSlLNhbfE2
         kNWQ==
X-Forwarded-Encrypted: i=1; AL+hErGDQEpVNPyyC1OvrsvYOh9/86tOJd1DGCf+eF8iplW/3iRiwMdtHgMtAzbEZGWUNpdJ8HnTXdyyT9Fzf9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT5lylMMyBEFEjmfaLPcgxxc6QA2MiCrZ73ZCi5/TjY0i+z0Dh
	Vk3ICF/SCFjT/RkQgtlbS+s++k0qKPCi7eyu7I08bdhZsLis+ioE7YJBmGNHVVCn4A==
X-Gm-Gg: AZFdTZcyNNiNhuEyIiHyuiFUzij05dFDBbL1/vZEeYeX6vN9kke+A/9qBal455XJEsN
	1uBjI1Sf8tqqCWje0VasUnB8ITa6dFjyumOWT4yB6tshvGsVpPnVtY9TMCKuSeY/Lu/E89IcN6d
	IRy7NsYlc3QiVRcrC4XHUrJCllE6JWUid1sPspKLRVvSbaOTctSS3HnkvX2UpQAyZEpgzAc6xOe
	yF2Te0aenjWb0WDqRvSgUlKsZvPKb67OWdiEXsn8y97Y2OSYHHgB3ZyH/cyQkGSK1FSWlH63PEd
	dHaz3zp62J7ttPj+1xKcc5H6Ley05a0I6x7ZpygXa72RI6a6yeZIxzFwVwV65gr3hTr1HrGmkAB
	BNr/zdmpF1A3hLv/Zx+ATBMt339eJHCToJDLeD3XV2tW4GaOQsGj+UJ9oe3Jse6veikFLjBi9BJ
	iVMB1459D6o1kKaru/FGXdnwmOFmnVBzPxjb+WauNCzvlyIo3dECC9remDYphSYmivbh0L2eVwM
	jkIuhqXKUh8DDmbtUgmoPnCrX+yETH4iVoVVmTXdWCNwmbUpO6F3mUjU21yyZSOkOAIqsRgBVPm
	6hdoaAgnNwZI6TaHOEaomCHknL01m1VgwOn/5r57uQvb5xpqq0P97yDlwCKlWysvPnw/b3U5mCe
	w6Oii7GyNMGakoK7Co6GIW6HyiY0NspM0QFer9GOcvfOUhKMYub/ZwkCs/Uapls5j+Z+RChCJ8q
	rFMwfH5HYuGFnbFywVxL60b+zHJ1FiK08l9a62jOek/wqnvrywavEc8lljTQdImzG4/Y06Q8O95
	jMiQ7dPAWMZIC+aYZoNKa4NdF2dQPl968xYuMr/WuIwr4J7k+cXiHDsSf1iU3QC3/d0OTu5qHWu
	Iuzxmkk3nxKGGLBcqcYdDpki/Kv65FZxBHeVbjRPr5fOj/0DrlSrf2g=
X-Received: by 2002:a17:907:c642:20b0:c59:9d34:64ac with SMTP id a640c23a62f3a-c599d3467edmr12395166b.33.1797660027842;
        Fri, 18 Dec 2026 22:00:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:26 -0800 (PST)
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
Subject: [PATCH ath-next v2 13/15] wifi: ath12k: do not skip the reset for a crash during a restart
Date: Sat, 19 Dec 2026 06:59:54 +0100
Message-ID: <20261219055956.3803827-14-julius@bairaktaris.de>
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

A crash reported after the firmware of the previous reset is back is a
new crash. ath12k_core_restart() records that the firmware is back in
ATH12K_FLAG_RESET_FW_READY. A reset that finds the flag set ends the
previous reset in its place, counted as a failed recovery so that the
limits on consecutive failures still apply; reconfig_complete() ends the
reset only if it clears the flag itself, so exactly one of them ends it.
A restart during which the firmware crashed leaves its hw on, as a hw
that runs when the firmware crashes, without reporting it recovered or
ending the reset. A reset that waited skips itself only if the previous
reset ended without failing, with its firmware back, and that firmware
has not crashed again since.

Before a reset sets is_reset, it lets a restart work already queued for
the previous reset finish and clears the flag, so that neither that work
nor a late reconfig_complete() acts on the new reset. A previous reset
that has not ended by then, also one that did not end in time, failed:
the new reset ends it, which counts the failure and drops its
reset_count. Every end of a reset is under base_lock, where the end from
reconfig_complete() also clears the flag, so a reset ends once. A
reset raises reset_count under base_lock as well, after it
reinitialises reset_complete: one that finds the count down finds
is_reset clear, which replaces the barrier of "wifi: ath12k: clear
is_reset before a reset ends", and one that waits is woken by the end
it waits for. A reset also ends as failed when the restart work cannot
set up the firmware that came back, and so does the reset of each other
device of the group, which does not start without it. It then waits
until each mac80211 restart that the work requested has reached
ath12k_mac_op_start(), or ath12k_mac_op_stop() for a hw stopped first.
ieee80211_restart_hw() only queues the restart: without the wait, the
reset can halt the hw and power the device down before the restart runs,
and the restart then starts the hw during the reset, against firmware
that is down or still being set up, or ahead of the restart that the
reset requests itself, which then finds the hw on. From op_start() on,
mac80211 holds the wiphy lock until the restart is over, and the reset
takes it before it halts the radios, so the reset halts the hw after
that restart and has it restarted like any running hw; a restart that
started against the crashed firmware fails and leaves the hw off. The
wait has no timeout: the restart is requested only for a hw that is
open, so mac80211 either starts it or stops it. A reset zeroes
recovery_count only once ath12k_core_post_reconfigure_recovery() has
taken the wiphy lock of each hw, so a reconfig_complete() of the restart
it replaces, still running, does not count toward it.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: wait for each requested mac80211 restart and flush the restart work
    in every case (Sashiko); locked end as in 7/15; fail the group's
    resets on a failed firmware setup; rewrapped to 80 columns.

 drivers/net/wireless/ath/ath12k/core.c | 180 +++++++++++++++++++++----
 drivers/net/wireless/ath/ath12k/core.h |  11 +-
 drivers/net/wireless/ath/ath12k/mac.c  |  22 ++-
 3 files changed, 185 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index c016fd6590c1a..199ec283bc6c4 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1742,28 +1742,82 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 	complete(&ab->driver_recovery);
 }
 
+/*
+ * Ends a reset started by ath12k_core_reset(), under base_lock. A reset
+ * raises reset_count under base_lock too: one that finds the count down
+ * finds is_reset clear, and one that does not is woken by the end.
+ */
+static void ath12k_core_reset_done(struct ath12k_base *ab, bool ok)
+{
+	lockdep_assert_held(&ab->base_lock);
+
+	ab->is_reset = false;
+	if (ok) {
+		atomic_set(&ab->fail_cont_count, 0);
+	} else {
+		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
+		atomic_inc(&ab->fail_cont_count);
+	}
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset %s\n",
+		   ok ? "success" : "failed");
+}
+
 /**
- * ath12k_core_reset_done() - end a reset started by ath12k_core_reset()
+ * ath12k_core_reset_end() - end a reset whose radios are back
  * @ab: device
  *
- * Called once every radio of @ab that the reset restarted has reported
- * its mac80211 restart complete, or by the restart work when the device
- * is not registered.
+ * Called once every radio of @ab that the reset restarted has reported its
+ * mac80211 restart complete. Ends the reset if its firmware is back and no
+ * reset that started since has ended it as failed: a reset ends under
+ * base_lock, by whoever clears ATH12K_FLAG_RESET_FW_READY or, for a reset
+ * that a new one replaces, by the new one.
  */
-void ath12k_core_reset_done(struct ath12k_base *ab)
+void ath12k_core_reset_end(struct ath12k_base *ab)
 {
-	ab->is_reset = false;
-	atomic_set(&ab->fail_cont_count, 0);
+	spin_lock_bh(&ab->base_lock);
+	if (test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags))
+		ath12k_core_reset_done(ab, true);
+	spin_unlock_bh(&ab->base_lock);
+}
 
-	/*
-	 * A reset that starts once reset_count is down sets is_reset; order
-	 * the stores above before it. Pairs with the atomic_inc_return() in
-	 * ath12k_core_reset().
-	 */
-	smp_mb__before_atomic();
-	atomic_dec(&ab->reset_count);
-	complete(&ab->reset_complete);
-	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
+/*
+ * Ends the reset in progress, if any, as failed. Neither its radios nor its
+ * restart work end it afterwards.
+ */
+static void ath12k_core_reset_fail(struct ath12k_base *ab)
+{
+	lockdep_assert_held(&ab->base_lock);
+
+	if (!ab->is_reset)
+		return;
+
+	clear_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
+	ath12k_core_reset_done(ab, false);
+}
+
+/*
+ * The group does not start without a device whose firmware cannot be set
+ * up again: the reset of each device of the group failed, also of one that
+ * waits for that device.
+ */
+static void ath12k_core_hw_group_reset_fail(struct ath12k_hw_group *ag)
+{
+	struct ath12k_base *ab;
+	int i;
+
+	lockdep_assert_held(&ag->mutex);
+
+	for (i = 0; i < ag->num_devices; i++) {
+		ab = ag->ab[i];
+		if (!ab)
+			continue;
+
+		spin_lock_bh(&ab->base_lock);
+		ath12k_core_reset_fail(ab);
+		spin_unlock_bh(&ab->base_lock);
+	}
 }
 
 static void ath12k_core_restart(struct work_struct *work)
@@ -1776,12 +1830,21 @@ static void ath12k_core_restart(struct work_struct *work)
 	ret = ath12k_core_reconfigure_on_crash(ab);
 	if (ret) {
 		ath12k_err(ab, "failed to reconfigure driver on crash recovery\n");
+		mutex_lock(&ag->mutex);
+		ath12k_core_hw_group_reset_fail(ag);
+		mutex_unlock(&ag->mutex);
 		return;
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
-			ath12k_core_reset_done(ab);
+		spin_lock_bh(&ab->base_lock);
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
+			ath12k_core_reset_done(ab, true);
+		} else {
+			/* the reset ends once mac80211 restarted the radios */
+			set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
+		}
+		spin_unlock_bh(&ab->base_lock);
 
 		mutex_lock(&ag->mutex);
 
@@ -1792,7 +1855,13 @@ static void ath12k_core_restart(struct work_struct *work)
 
 		for (i = 0; i < ag->num_hw; i++) {
 			ah = ath12k_ag_to_ah(ag, i);
+
+			/* see ath12k_core_wait_restart_started() */
+			mutex_lock(&ah->hw_mutex);
+			if (ah->state == ATH12K_HW_STATE_RESTARTING)
+				reinit_completion(&ah->restart_started);
 			ieee80211_restart_hw(ah->hw);
+			mutex_unlock(&ah->hw_mutex);
 		}
 
 		mutex_unlock(&ag->mutex);
@@ -1802,6 +1871,25 @@ static void ath12k_core_restart(struct work_struct *work)
 	complete(&ab->restart_completed);
 }
 
+/*
+ * A mac80211 restart that ath12k_core_restart() requested runs from a work
+ * of its own. Wait until each has reached the driver: from there mac80211
+ * holds the wiphy lock until the restart is over, and the reset, which takes
+ * it, halts the hw only after that. Each such hw is open, so mac80211 either
+ * starts it or stops it.
+ */
+static void ath12k_core_wait_restart_started(struct ath12k_hw_group *ag)
+{
+	struct ath12k_hw *ah;
+	int i;
+
+	for (i = 0; i < ag->num_hw; i++) {
+		ah = ath12k_ag_to_ah(ag, i);
+		if (ah)
+			wait_for_completion(&ah->restart_started);
+	}
+}
+
 static void ath12k_core_reset(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, reset_work);
@@ -1826,38 +1914,78 @@ static void ath12k_core_reset(struct work_struct *work)
 	    time_before(jiffies, ab->reset_fail_timeout))
 		return;
 
+	/* under base_lock, as a reset ends, see ath12k_core_reset_done() */
+	spin_lock_bh(&ab->base_lock);
+	reinit_completion(&ab->reset_complete);
 	reset_count = atomic_inc_return(&ab->reset_count);
+	spin_unlock_bh(&ab->base_lock);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed
+		 * while mac80211 restarted the radios. That reset is over and
+		 * failed; this one ends it below and replaces it once the
+		 * restart work that brought the firmware back has finished.
+		 * Clearing the flag keeps its radios from ending it first.
+		 */
+		ath12k_err(ab, "firmware crashed again during recovery\n");
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
 		 */
 		ath12k_warn(ab, "already resetting count %d\n", reset_count);
 
-		reinit_completion(&ab->reset_complete);
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH12K_RESET_TIMEOUT_HZ);
-		if (time_left) {
+		/*
+		 * The previous reset ended and brought the firmware back. It
+		 * covered this crash unless that firmware has crashed again
+		 * since.
+		 */
+		if (time_left && !atomic_read(&ab->fail_cont_count) &&
+		    !test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath12k_dbg(ab, ATH12K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
-
-		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);
 	}
 
+	/*
+	 * A restart work already queued for the previous reset can still run:
+	 * the firmware crashed again while it ran, the reset did not end in
+	 * time, or it ended the reset itself. Let it finish before this reset
+	 * sets its state. The flag cleared below no longer belongs to a reset
+	 * in progress, so a late reconfig_complete() of the previous reset
+	 * cannot end this one.
+	 */
+	flush_work(&ab->restart_work);
+
+	/*
+	 * A previous reset that has not ended by now failed. It is ended here,
+	 * which counts the failure and drops its reset_count.
+	 */
+	spin_lock_bh(&ab->base_lock);
+	ath12k_core_reset_fail(ab);
+	spin_unlock_bh(&ab->base_lock);
+
+	ath12k_core_wait_restart_started(ag);
+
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
index e0fcecfef9888..47148a954e9bd 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -288,6 +288,8 @@ enum ath12k_dev_flags {
 	ATH12K_FLAG_FTM_SEGMENTED,
 	ATH12K_FLAG_FIXED_MEM_REGION,
 	ATH12K_FLAG_MULTI_MSI_VECTORS,
+	/* the firmware of the reset in progress is back */
+	ATH12K_FLAG_RESET_FW_READY,
 };
 
 struct ath12k_tx_conf {
@@ -816,6 +818,13 @@ struct ath12k_hw {
 	struct mutex hw_mutex;
 	enum ath12k_hw_state state;
 
+	/*
+	 * Done once the mac80211 restart that ath12k_core_restart() requested
+	 * for this hw has reached ath12k_mac_op_start() or
+	 * ath12k_mac_op_stop(). Under hw_mutex.
+	 */
+	struct completion restart_started;
+
 	/* protects survey[] shared across radios of this hw. */
 	spinlock_t survey_lock;
 	struct survey_info survey[ATH12K_NUM_CHANS];
@@ -1309,7 +1318,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
-void ath12k_core_reset_done(struct ath12k_base *ab);
+void ath12k_core_reset_end(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 657d06e309c6d..0f211128da8a0 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -10104,6 +10104,9 @@ int ath12k_mac_op_start(struct ieee80211_hw *hw)
 
 	guard(mutex)(&ah->hw_mutex);
 
+	/* a reset waits for a requested restart to get here */
+	complete_all(&ah->restart_started);
+
 	switch (ah->state) {
 	case ATH12K_HW_STATE_OFF:
 		ah->state = ATH12K_HW_STATE_ON;
@@ -10267,6 +10270,9 @@ void ath12k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 
 	mutex_lock(&ah->hw_mutex);
 
+	/* a requested restart of a hw closed meanwhile ends here */
+	complete_all(&ah->restart_started);
+
 	ah->state = ATH12K_HW_STATE_OFF;
 
 	for_each_ar(ah, ar, i)
@@ -13791,6 +13797,18 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	ah->state = ATH12K_HW_STATE_ON;
 	ieee80211_wake_queues(hw);
 
+	/*
+	 * The firmware crashed again during this restart. The hardware is up
+	 * like a running one, and the reset queued for the crash restarts it.
+	 */
+	for_each_ar(ah, ar, i) {
+		if (test_bit(ATH12K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)) {
+			ath12k_err(ar->ab, "firmware crashed while pdev %d was restarting\n",
+				   ar->pdev->pdev_id);
+			return;
+		}
+	}
+
 	for_each_ar(ah, ar, i) {
 		ab = ar->ab;
 
@@ -13816,7 +13834,7 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			 * the recovery has to be done for each radio
 			 */
 			if (recovery_count == ab->num_radios)
-				ath12k_core_reset_done(ab);
+				ath12k_core_reset_end(ab);
 		}
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
@@ -15699,6 +15717,8 @@ static struct ath12k_hw *ath12k_mac_hw_allocate(struct ath12k_hw_group *ag,
 	ah->num_radio = num_pdev_map;
 
 	mutex_init(&ah->hw_mutex);
+	init_completion(&ah->restart_started);
+	complete_all(&ah->restart_started);
 	init_completion(&ah->peer_ml_id_done);
 
 	spin_lock_init(&ah->survey_lock);
-- 
2.53.0

