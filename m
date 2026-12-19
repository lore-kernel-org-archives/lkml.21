Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660032;
	b=A70N1Ub22VthP3XJzV+4jI3jWfhaHPTHIwj9YqZlmcwK1D5zWscbx09WXkEud3ip4zX+
	 kSSVAhYE946yjwbOUsJvYNk+JRbz2AZLStntHy5Lgg576Fzy66ZKuCX5rYvWBaxghQvuB
	 0jkBbSxTkRtZFHtRGcS3VIwYIkPXiksg45AHbEjKGCH7K3HSlhZaRA/2p+ZUjdWRlg8KL
	 TTE+FhTIzbOGX797ZxG0G5PGFTU920lbZT7IJxtBHgtheDWRgu27qKDaI/h0de+Km6lH3
	 /PKmbu5D9my4GP1SfG9WM16j/c0BPUdVw9ovdAf8BcHbjXljBJ7SYXD5C0FVlMQrFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdUaW9jnyGNFxXj/4v2ZaozmC399s4Kkjbwgg7BeICo=;
	b=HORJXQ7aMeEDIR8pNRyi5WVM6txcdWdtjKBJAoAVQY3q7oOLkXvG4uIlD0wZ1cOEe5A6
	 q8dLyKinwdY/vIxiAXYz83pCaIRf3IosFgZn2X+2XLwMRI+8Ir/UVDnFXlcve9phX2Lgz
	 9HIlxRgdWGY4sd9bj7+pC+KuGd+VZn58Nl0+uUUPXIdoyGFb7k9QAkgTtVt7L+kbw1bLZ
	 KiydbxxDLfE0vqvubO5xmuS908etOD4/v4hKYAw1q8ynFztqtOruIYVRM+XjtxzMw96Nl
	 8q+iq6j1dewG3ot8FcK5g7o2/3IqoBESg/ePh5YC6VatyV4gfd9cAae1laoJAYHCt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=z3uor42n;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F044606A686
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F044606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=z3uor42n
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so375490066b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660030; x=1798264830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdUaW9jnyGNFxXj/4v2ZaozmC399s4Kkjbwgg7BeICo=;
        b=z3uor42nBx7/e2F6ZYPFM2oS6s5JXBoxTSt7B1Tka/9KK9oSncUAFqWnEdOWTizVks
         OSK+f3AmHP0X/WCushzkImN4hSPK3C/ANnpq5JIYsMu7sG25ReALVx3f93M5r/ktar7o
         Pgeo5pC535vCUCzp52E29YDgwpzDRHrTMucVDq0Ahi9Zh1TXcbVvp4Sd/opwwvAOb5DB
         ZT0WWqHZ80kiUknqWqsPgenxOpMn+Z823ZOL80f7NzJk96vxjBAiye7SocSOc0s3Bfms
         BpY85YIYF1gi1DJngJw1bGLsk+DO8oCrPTYldI2NK5Rvga2Y9RuBGW/Ep2QKWAnqRAsp
         64vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660030; x=1798264830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdUaW9jnyGNFxXj/4v2ZaozmC399s4Kkjbwgg7BeICo=;
        b=ORURsyrZClMZVzl5J8k7gd5d//VH59FcKQrVg9O5QrHDSIvVl7IptAlQ7ENHCFjLxN
         w0nrdYMdO73geMYO9b/KsDKHWI/d+AKFi9Imnx1zHUCQeODXMiB4eFBDS5xwxVC4DT+t
         VhZx6Gl7pMBJLy4U198DcuumYcnDdLi37gNJ66QP/sOgRGvrQ2BeFZnFQIsFvpLUOqiz
         6TaqUfsvDY/Hv+PlZBF2DDzXT5EoYj2FNKgMgxRgoq2EN9yEQQ10PMLg5C1FN/BPjkK6
         PPVKZ54JQWOwy0OcUnXj5g27TGre6D6LQuxTkFwGWesrbRsiegDpI/YaQb6XAGD0n/kp
         gpGQ==
X-Forwarded-Encrypted: i=1; AL+hErEYmfqxl9BrKUV8ndjC8jQcsIZzBPGnS/gOMkKigesMGdpRQQyimtLNX2vMsCoLoffFnrXUh+Gso8/tBpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG0e/GRDFsV0ZuY4ZXMR2I8+hp9uQqH+vsc6A6UKwVqlYF5vqH
	Inq/lnrXmcjetjUh/fblRCslSjqL3UE6X3DXkjQof15Gjc8U+uGg613i4q4WSUgRaA==
X-Gm-Gg: AZFdTZdR5ifbHUbr9rmNvBmjtSAp1naaNsu7XN7RZJ08soSEaDs/yoLbhTf7StrGevv
	msiiBAMywj9Z0TnFSrVk2hnR8jveRID0RKF22RQyOiSe/+/JI4FRN8GW4EmqYsl0bn9Anojh0oR
	Aj9b/He/cPaH4vujt8Lpx3dPqMUT0N7bpFrEyHXgrWSFhHDQTPWT1MoXaD7UPV34xdyqIqu66G8
	mjwZJMlF9tJtZVX3VhUSlAkFuxvTxRl5Gpolfxy6idAfBVERwk+IPT7ezCo8ynRuS5S8QaXJnHU
	z0xO5ETOem3rY7/0BML+eHhpo4Bs8svvZxFE8Pot/3W/mXZVEYewXVIGMbOF3M982AkJQ9ls545
	0jflv2nMAkokmZDNxz20olHMx1OxFtzuclc+QixnKlQPJ1wNCUIUuGkq4fkQ28Qzox0MQ9s/+V+
	5QMTsTIzezqGE3Kb7Q7MzuEGCfBrT1GTr188dwHGVoWoOoAe0KTI75g1JqZFBvdZWYKnyh6jRCx
	cl4eG1XEMW8+X0NQ9T+zq7lqCDRKPP92OWxnsBYSEEPl6FaEqfu12Wj+hqlDjfTsRfp9AQs5QrD
	hJ30tSNPK0XCDNU01xpcPGNsgHGESRBbf87MshLDkgsvNtfgYjJHLBibN92D+t/wSiD86UvznMM
	aDZDy4Jm4tXaZlc5E8iUQqU3S2R8FQdfFR/yO5Su2LgxRaR+J4CyMDA/RjUdTAr60CuRwTzJwIR
	m9u80Ki733fWb8xcI5BQwmmj1MawpbRDkw0ok0z5Ae3VpCsGaLgg/KLXfA/hth9BLHHnFA/QXex
	i/EOuPPfT92kRCe/NOHb2lgHy30XZ8jAEtI9DH5HDlIXNlPnkiD0ncNExHak09fqT6cVD3aCzzr
	iaLu7I9AOupp2XKnZu9T2rbxPsFL6IVUBA==
X-Received: by 2002:a17:906:c106:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c599c693c50mr29082266b.17.1797660030460;
        Fri, 18 Dec 2026 22:00:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:29 -0800 (PST)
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
Subject: [PATCH ath-next v2 14/15] wifi: ath12k: end a reset when the radios it restarted are back
Date: Sat, 19 Dec 2026 06:59:55 +0100
Message-ID: <20261219055956.3803827-15-julius@bairaktaris.de>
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

ath12k_mac_op_reconfig_complete() ends a reset started by
ath12k_core_reset() once recovery_count reaches ab->num_radios. But
ath12k_core_post_reconfigure_recovery() halts only the hw that are
started, and mac80211 does not call ->reconfig_complete() for a hw
that is not open: the radios of a hw that is down never report a
restart, so the reset never ends. That is the case for every reset of a
device whose radios are each in a hw of their own, without MLO, while
one of those hw is down, and for any device whose hw are all down.
is_reset then stays set and ATH12K_FLAG_RESET_FW_READY stays set.
Every later crash is taken for a crash during that reset's restart and
counts as a failed recovery, and after ATH12K_RESET_MAX_FAIL_COUNT_FINAL
of them no reset runs at all until the driver is reloaded.

Count the radios of the device in the hw whose mac80211 restart reports
back, those that ath12k_core_post_reconfigure_recovery() halts or finds
restarting, and end the reset when that many have completed. When there
are none, end the reset from the restart work once the firmware is
back, as for a device that is not registered.

With several devices in a group, the restart work of each device marked
its reset before it checked that the group had started, and each one
that found the group started restarted the hw. A device whose firmware
crashed again before the group started then took the path for a crash
during a restart instead of waiting for the reset in progress, and its
reset cleared the MLO memory and powered up every device of the group
while a partner was still booting; a restart requested by a partner
before the device marked its reset left that reset without an end. Mark
the reset of a device, and request the restart of the hw, only under
ag->mutex in the restart work of the last device of the group in a reset
to get its firmware back, once for all of them. A reset that starts
takes the device out of that under the same mutex, and so does a
restart work that cannot set up its firmware again for each device of
the group, whose reset then ends as failed.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: request the restart once per group under ag->mutex (Sashiko).

 drivers/net/wireless/ath/ath12k/core.c | 95 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath12k/core.h |  4 ++
 drivers/net/wireless/ath/ath12k/mac.c  |  2 +-
 3 files changed, 83 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 199ec283bc6c4..bdd95150c1585 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1690,12 +1690,13 @@ static void ath12k_update_11d(struct work_struct *work)
 	}
 }
 
-static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
+/* Returns the number of radios of @ab whose mac80211 restart reports back */
+static int ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 {
 	struct ath12k_hw_group *ag = ab->ag;
 	struct ath12k_hw *ah;
 	struct ath12k *ar;
-	int i, j;
+	int i, j, restarting = 0;
 
 	for (i = 0; i < ag->num_hw; i++) {
 		ah = ath12k_ag_to_ah(ag, i);
@@ -1735,11 +1736,20 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 			break;
 		}
 
+		if (ah->state == ATH12K_HW_STATE_RESTARTING) {
+			for_each_ar(ah, ar, j) {
+				if (ar->ab == ab)
+					restarting++;
+			}
+		}
+
 		mutex_unlock(&ah->hw_mutex);
 		wiphy_unlock(ah->hw->wiphy);
 	}
 
 	complete(&ab->driver_recovery);
+
+	return restarting;
 }
 
 /*
@@ -1814,12 +1824,55 @@ static void ath12k_core_hw_group_reset_fail(struct ath12k_hw_group *ag)
 		if (!ab)
 			continue;
 
+		ab->reset_fw_back = false;
 		spin_lock_bh(&ab->base_lock);
 		ath12k_core_reset_fail(ab);
 		spin_unlock_bh(&ab->base_lock);
 	}
 }
 
+/*
+ * Whether each device of @ag in a reset has its firmware back, and none
+ * waits to have its hw restarted.
+ */
+static bool ath12k_core_hw_group_reset_fw_back(struct ath12k_hw_group *ag)
+{
+	struct ath12k_base *ab;
+	int i;
+
+	lockdep_assert_held(&ag->mutex);
+
+	for (i = 0; i < ag->num_devices; i++) {
+		ab = ag->ab[i];
+		if (ab && READ_ONCE(ab->is_reset) && !ab->reset_fw_back)
+			return false;
+	}
+
+	return true;
+}
+
+/* Marks the reset of @ab, if its firmware is back, before the hw restart */
+static void ath12k_core_reset_restart_hw(struct ath12k_base *ab)
+{
+	lockdep_assert_held(&ab->ag->mutex);
+
+	if (!ab->reset_fw_back)
+		return;
+
+	ab->reset_fw_back = false;
+
+	/* No radio reports back to end a reset that restarted none */
+	spin_lock_bh(&ab->base_lock);
+	if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags) ||
+	    !ab->reset_radios) {
+		ath12k_core_reset_done(ab, true);
+	} else {
+		/* the reset ends once mac80211 restarted the radios */
+		set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1837,22 +1890,24 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		spin_lock_bh(&ab->base_lock);
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			ath12k_core_reset_done(ab, true);
-		} else {
-			/* the reset ends once mac80211 restarted the radios */
-			set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
-		}
-		spin_unlock_bh(&ab->base_lock);
-
 		mutex_lock(&ag->mutex);
 
-		if (!ath12k_core_hw_group_start_ready(ag)) {
+		ab->reset_fw_back = true;
+		if (!ath12k_core_hw_group_start_ready(ag) ||
+		    !ath12k_core_hw_group_reset_fw_back(ag)) {
 			mutex_unlock(&ag->mutex);
 			goto exit_restart;
 		}
 
+		/*
+		 * The last device of the group to come back restarts the hw
+		 * of all, once, and marks the reset of each before that.
+		 */
+		for (i = 0; i < ag->num_devices; i++) {
+			if (ag->ab[i])
+				ath12k_core_reset_restart_hw(ag->ab[i]);
+		}
+
 		for (i = 0; i < ag->num_hw; i++) {
 			ah = ath12k_ag_to_ah(ag, i);
 
@@ -1962,6 +2017,13 @@ static void ath12k_core_reset(struct work_struct *work)
 	 */
 	flush_work(&ab->restart_work);
 
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset starting\n");
+
+	/*
+	 * Under ag->mutex: the restart work of another device of the group
+	 * may mark the reset of this one, or restart the hw.
+	 */
+	mutex_lock(&ag->mutex);
 	/*
 	 * A previous reset that has not ended by now failed. It is ended here,
 	 * which counts the failure and drops its reset_count.
@@ -1969,17 +2031,16 @@ static void ath12k_core_reset(struct work_struct *work)
 	spin_lock_bh(&ab->base_lock);
 	ath12k_core_reset_fail(ab);
 	spin_unlock_bh(&ab->base_lock);
+	ab->reset_fw_back = false;
+	ab->is_reset = true;
+	mutex_unlock(&ag->mutex);
 
 	ath12k_core_wait_restart_started(ag);
 
-	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset starting\n");
-
-	ab->is_reset = true;
-
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
-	ath12k_core_post_reconfigure_recovery(ab);
+	ab->reset_radios = ath12k_core_post_reconfigure_recovery(ab);
 	/*
 	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
 	 * hw, so a hw still finishing the restart of a replaced reset has
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 47148a954e9bd..23840e4fbe9a5 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1097,6 +1097,10 @@ struct ath12k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
+	/* radios of this device restarted by the current ath12k_core_reset() */
+	int reset_radios;
+	/* firmware back from a reset, hw not restarted yet; under ag->mutex */
+	bool reset_fw_back;
 	bool is_reset;
 	struct completion reset_complete;
 	/* continuous recovery fail count */
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 0f211128da8a0..ea8c939bdfe15 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13833,7 +13833,7 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios)
+			if (recovery_count == ab->reset_radios)
 				ath12k_core_reset_end(ab);
 		}
 
-- 
2.53.0

