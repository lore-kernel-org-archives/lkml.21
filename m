Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660015;
	b=RigAmhdL6tHoOWQsgIc6ZhPJ+w9YPZoE0SrRJomJAD/l5lDSQLUi0H77kQF7nXa6LTBR
	 8zsKfc2wPTZ3Pot/JLaDHCavtLhdKZU3ALvYtRpdjsBZ8GZwDQXHDJRQ99xskLQLhOetx
	 WQQ/mrXmHARhJl8W1TlilFRCo02qa72zO/sJp+j8K6JkW0KEt+xq1pKS34J86RYJ8M2tV
	 GfNaNcucYiZIQu7jT7euhEuVQCsLCBF39q1pf7y8QeX4gFXW04tk4i01VI245+PT7SFGB
	 IybDEbiHe3EYFF4+JWaYN6btPcB80yhZBt+vrM+FKxyd7Bi54BlXbGPVXsTwa54Idgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BuPK5yQTp/5639majG6kqk6MYjkhoMSLoNbpBWM09XE=;
	b=wYCHXcBoXrYZsUNTUg07AZQEZcVmw26d899z7AvgaqLCG8g9nFT1cYr61420UYviuOf+
	 fMVjyAujUbIa0l2rz/Th+R1z3ujjsO3is0KiAM4i3YdVEK0ywxurOkWm2T66c3Z2qTnl5
	 OLXqVpbMD87pnHOu08TqJgMGS/uw+8U5LGxJGPP/d/PGlgG7NohPtZ4Y3/ct0+wZ/pSjA
	 NuBB8gGAGVJCKpYRvY163TQ1zTs1vPSkFDQ1yI+1MtVpCnO4qloaaenJiOy5Xe+zd0f8n
	 Y83oJh4HV9Z+YlY2g3hE/z7rTwE9HfmIAe2nlglBHqGaV5VdhmzRC4FBfUHp12q5aCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="xtLf/WlC";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775EA606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775EA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xtLf/WlC
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56bf0629c1so214380866b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660013; x=1798264813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuPK5yQTp/5639majG6kqk6MYjkhoMSLoNbpBWM09XE=;
        b=xtLf/WlCWUQCQCtQuFN6zTJKKJk/v180siYYn03P1ROsW6mh5mXmAiwSTn2EXaRhlE
         t99V9IWTSv+RegJvYzvsZGZUukOJVsDBZJJ+AR+TPq0swv6GG9h43em9xWl1ok7qbgmh
         rNuHpnTyHmnWvT1zLJMAhFqtpo6wlf+cJMd3Oh5IIumgSvs5XZlJsENpcWIBrhhwdnhK
         pigDDYuBmnp8bSwjcCyojpWa75dn25kAwi3IN5rTayO08c8PZrgTSDj++4M3KO6J6i9I
         m3etnKT26eApyzKNFxk3jmV2F3UO4R6O+NqqgwYf1+6tBPoKOZAzJ7GxjhW027btxOrn
         H/4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660013; x=1798264813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BuPK5yQTp/5639majG6kqk6MYjkhoMSLoNbpBWM09XE=;
        b=cYuzaufBY91kuat7bfkcsyRb5VgYdESW8aIdx4EOixPRmqHfZmkpf5KdtZ3HXNIify
         el3YVILX1U/V/ovRMjaDAPfBlRcrM2vS94xOngr8AN+JpTV0r3VHC5HRB3+w3AjN1Kax
         sIx22bk3eocgJXvh/BpG3S8y5tjNwZv8aRKG98am8Mu9mbz0K2KYZD+/lLY6z9Zfa5hH
         fNJBDalQyfWZrv7afiuVe9eq7n2HL0hcLWkfCXanvcS8DNfyy6xWBhg6I7Ml7/fuHxMG
         rx97b+4HI9qTpiLH4XA9CtguNN6N6JSl8V19uoYUlp3LMBkiaR4meeG1Pgw9L8CQ3F+c
         FGxg==
X-Forwarded-Encrypted: i=1; AL+hErEvGd5P13QHxvK+eAQ3xCoyJ3RYHi79JFDcCpxLfsMgqteCLbda3Tx7lbBjyr2D7b+zNIISe5jpQeppAQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwSf4Mfhz4HKtVZtMgvw4kFNSiC1PN5RRkn/wfcQ9IhatXENmi
	8cRvGUOVW5aFfJRa4b2gu+5GxmZOMPWPHb9zcexCUv2UvPWCf/3HafHx5MRtqi9KiQ==
X-Gm-Gg: AZFdTZfUxRGfovnsuCtp/fNbkelfBevA5otn4Za7U9mEML7J5nf0i5iJoW4TNfWpPRF
	6FJoLFIy7jteNfAs+WQXci6ypUPc0U+8BsEVCEGD+rTGQJjx5PYkcKEFcyyOHrc5LUcI2spkQlQ
	NT+fWpSsTKzzh5SR77qTHpHH7CiTxVLj6GJot5IgD0LSr/y7xBBSJS2EcMaqAY6btLduliLQfkS
	LPuneq8DSpjgiP9OOPbnqnJ6n2nlH4XhBgcAvuDVG4ETmIroNgnvTkFUyePRHGqGTiDGECya9oR
	iFtJ8IIPCDqkIyw2lmMkfC2UJmOUsG05+S5uWJED4e3Fbt0tYe3cepvgMb6MOuulnFD7sAGvtQA
	UeUuPLO+W1fkaWYGf41qx01H1/z5RHHOv1sbbNRcbq0EYD/+rYpnQ7oCh9zl68QiUI31Ldj0gkk
	YUgNh5sjALjyb1NxIN/YC0CoQZOaH6LfJvyVyU2VX/IQ0ph/oPn5CoCBxAf9qUuILUOLuI3Ci3N
	J8y7bQG2c1jg4LMt0pMzb20JEpJj4uu/PFmQC/lWU1/1OokX8eAuXTQkm/lIEeMN9QCbHvmgl/2
	rnA19bBRmrBjt1eFpoXLl07EdNJDoNbi5gTNRp/zX/Eh0dfwfystzO3MIGkQqZu1qYWT4jBhoDP
	qboPonwPM8UFJ0Z1nvjWadu83oen83JOhyQKdZzFnDk3nHVtBEzSFs7S7UygUpD5nggbzuk/D4G
	7Pmus+cPm7Gx4FCZCCgP+nmrnxIDA0twGAYXcYRxXVzyiOhr8tDpjawE/4sgv0m/vP19/sOoaua
	4gEhTMYmUsViy3VJYPcKtiRv8ZTWEC8wtZKueYaGYVPilkcQ4VxtqXsbBdiSFwFyybyAc6zCx2G
	u2+8+O9zoz9juO2QlxHF6rZYR9r7dbVhkw==
X-Received: by 2002:a17:906:bfea:b0:c55:5121:cc31 with SMTP id a640c23a62f3a-c59913fce2dmr115766366b.13.1797660012800;
        Fri, 18 Dec 2026 22:00:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:11 -0800 (PST)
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
Subject: [PATCH ath-next v2 07/15] wifi: ath11k: end a reset when the radios it restarted are back
Date: Sat, 19 Dec 2026 06:59:48 +0100
Message-ID: <20261219055956.3803827-8-julius@bairaktaris.de>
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

ath11k_mac_op_reconfig_complete() ends a reset started by
ath11k_core_reset() (reset_count back down, reset_complete, is_reset
cleared) once recovery_count reaches ab->num_radios. But
ath11k_core_post_reconfigure_recovery() restarts only the radios that
are started: a radio in ATH11K_STATE_OFF, FTM or WEDGED never reports a
restart, so with one radio down the reset never ends. Nor does a radio
that the reset restarts but whose mac80211 restart does not complete:
ath11k_mac_op_start() fails and leaves it off, or mac80211 stops it
through ath11k_mac_op_stop(), as when its last interface goes down
before the restart runs, and ieee80211_reconfig() then skips the restart
and reconfig_complete(). is_reset then stays set, the next QMI
SERVER_EXIT skips ath11k_core_pre_reconfigure_recovery(), the restart
work no longer restarts the radios after a crash, and every later reset
finds reset_count above 1, waits ATH11K_RESET_TIMEOUT_HZ for
reset_complete and counts as a failed recovery. With no radio started at
all, the reset also waits ATH11K_RECOVER_START_TIMEOUT_HZ for a radio to
reach ath11k_mac_op_start() before it powers the device down.

Count the radios that ath11k_core_post_reconfigure_recovery() restarts
or finds restarting, and mark each under its conf_mutex. A marked radio
reports to the reset once, from reconfig_complete(), from the failure
path of op_start() or from op_stop(). The reset ends once every counted
radio has reported and its firmware is back. The restart work sets
ATH11K_FLAG_RESET_FW_READY when the firmware is back and then checks
whether every counted radio has reported, or none was counted; the last
radio to report checks the flag. Whichever of the two clears the flag
ends the reset. When no radio is counted, the reset does not wait for
one before the power cycle.

The restart work reads is_reset once: the radio that its complete_all()
wakes can end the reset before a second read, which would then restart
that radio a second time. A reset flushes the restart work before it
sets is_reset: a restart work still running, or one that woke the last
radio and was preempted, would take the state of the reset being set up
for its own and end that reset before the power cycle. It then clears
the mark of each radio. A reset that has not ended by then failed: the
next one ends it, which counts the failure and drops its reset_count,
and a radio it counted neither ends the new reset nor counts toward it.
The waiting reset counted the failure but left reset_count raised for
good, so that every later reset waited ATH11K_RESET_TIMEOUT_HZ and
counted as failed. A reset also ends as failed when the restart work
cannot set up the firmware that came back. Every end of a reset is
under base_lock, under which the restart work sets the flag only while
is_reset is set, so a reset ends once. A reset raises reset_count under
base_lock as well, after it reinitialises reset_complete: one that finds
the count down finds is_reset clear, which replaces the barrier of
"wifi: ath11k: clear is_reset before a reset ends", and one that waits
is woken by the end it waits for, whatever order the CPU gives the
decrement and the completion. A waiting reset skips itself only if the
previous reset ended without failing.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: flush the restart work before is_reset is set (Sashiko); radios
    report from op_start() failure and op_stop() too; every end of a
    reset is under base_lock, a starting reset fails an unended one.

 drivers/net/wireless/ath/ath11k/core.c | 193 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/core.h |  14 +-
 drivers/net/wireless/ath/ath11k/mac.c  |  33 +----
 3 files changed, 196 insertions(+), 44 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index ec9fa8a8188ff..28bd112c24ac8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2464,11 +2464,16 @@ void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 	reinit_completion(&ab->driver_recovery);
 }
 
-static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
+/*
+ * Returns the number of radios whose mac80211 restart reports back. In a
+ * reset, each of them reports to it, see ath11k_core_reset_radio_done().
+ */
+static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab,
+						 bool reset)
 {
 	struct ath11k *ar;
 	struct ath11k_pdev *pdev;
-	int i;
+	int i, restarting = 0;
 
 	for (i = 0; i < ab->num_radios; i++) {
 		pdev = &ab->pdevs[i];
@@ -2504,27 +2509,163 @@ static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 			break;
 		}
 
+		if (ar->state == ATH11K_STATE_RESTARTING ||
+		    ar->state == ATH11K_STATE_RESTARTED) {
+			restarting++;
+			if (reset) {
+				ar->reset_counted = true;
+				atomic_inc(&ab->reset_radios);
+			}
+		}
+
 		mutex_unlock(&ar->conf_mutex);
 	}
 	complete(&ab->driver_recovery);
+
+	return restarting;
+}
+
+/*
+ * Ends a reset started by ath11k_core_reset(). A reset ends under base_lock,
+ * and the restart work sets ATH11K_FLAG_RESET_FW_READY under it only while a
+ * reset is in progress, so each reset ends once. A reset raises reset_count
+ * under base_lock too: one that finds the count down finds is_reset clear,
+ * and one that does not is woken by the end.
+ */
+static void ath11k_core_reset_done(struct ath11k_base *ab, bool ok)
+{
+	lockdep_assert_held(&ab->base_lock);
+
+	ab->is_reset = false;
+	if (ok) {
+		atomic_set(&ab->fail_cont_count, 0);
+	} else {
+		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
+		atomic_inc(&ab->fail_cont_count);
+	}
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset %s\n",
+		   ok ? "success" : "failed");
+}
+
+/*
+ * A reset ends once each radio that it counted has reported back and its
+ * firmware is back. The last radio to report and the restart work that
+ * brings the firmware back both get here; the one that clears the flag
+ * ends the reset.
+ */
+static void ath11k_core_reset_end(struct ath11k_base *ab)
+{
+	spin_lock_bh(&ab->base_lock);
+	if (test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags))
+		ath11k_core_reset_done(ab, true);
+	spin_unlock_bh(&ab->base_lock);
+}
+
+/*
+ * Ends the reset in progress, if any, as failed. Neither its radios nor its
+ * restart work end it afterwards.
+ */
+static void ath11k_core_reset_fail(struct ath11k_base *ab)
+{
+	lockdep_assert_held(&ab->base_lock);
+
+	if (!ab->is_reset)
+		return;
+
+	clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags);
+	ath11k_core_reset_done(ab, false);
+}
+
+/**
+ * ath11k_core_reset_radio_done() - report a radio to the reset that counted it
+ * @ar: radio
+ *
+ * Called under conf_mutex when the mac80211 restart of the radio is over:
+ * it completed, it failed and left the radio off, or mac80211 stopped the
+ * radio. Does nothing for a radio that no reset in progress counted.
+ */
+void ath11k_core_reset_radio_done(struct ath11k *ar)
+{
+	struct ath11k_base *ab = ar->ab;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (!ar->reset_counted)
+		return;
+
+	ar->reset_counted = false;
+	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset radio %d done\n", ar->pdev_idx);
+
+	/*
+	 * Before the flag is tested under base_lock, under which the restart
+	 * work sets it before it reads the count: one of the two sees the
+	 * other.
+	 */
+	if (atomic_dec_and_test(&ab->reset_radios))
+		ath11k_core_reset_end(ab);
+}
+
+/*
+ * A radio that an earlier reset counted no longer reports to it once this
+ * returns: its report would count toward the reset that starts.
+ */
+static void ath11k_core_reset_uncount(struct ath11k_base *ab)
+{
+	struct ath11k *ar;
+	int i;
+
+	for (i = 0; i < ab->num_radios; i++) {
+		ar = ab->pdevs[i].ar;
+		if (!ar)
+			continue;
+
+		mutex_lock(&ar->conf_mutex);
+		ar->reset_counted = false;
+		mutex_unlock(&ar->conf_mutex);
+	}
 }
 
 static void ath11k_core_restart(struct work_struct *work)
 {
 	struct ath11k_base *ab = container_of(work, struct ath11k_base, restart_work);
+	bool is_reset;
 	int ret;
 
 	ret = ath11k_core_reconfigure_on_crash(ab);
 	if (ret) {
 		ath11k_err(ab, "failed to reconfigure driver on crash recovery\n");
+		/* the firmware of a reset is not back: the reset failed */
+		spin_lock_bh(&ab->base_lock);
+		ath11k_core_reset_fail(ab);
+		spin_unlock_bh(&ab->base_lock);
 		return;
 	}
 
-	if (ab->is_reset)
+	/*
+	 * The radio that reconfigure_complete wakes can end the reset and
+	 * clear is_reset before a second read. A reset that has ended does
+	 * not get the flag.
+	 */
+	spin_lock_bh(&ab->base_lock);
+	is_reset = ab->is_reset;
+	if (is_reset)
+		set_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags);
+	spin_unlock_bh(&ab->base_lock);
+
+	if (is_reset) {
 		complete_all(&ab->reconfigure_complete);
 
-	if (!ab->is_reset)
-		ath11k_core_post_reconfigure_recovery(ab);
+		/*
+		 * Every radio that the reset counted has reported back before
+		 * the firmware was, or it counted none.
+		 */
+		if (!atomic_read(&ab->reset_radios))
+			ath11k_core_reset_end(ab);
+	} else {
+		ath11k_core_post_reconfigure_recovery(ab, false);
+	}
 
 	complete(&ab->restart_completed);
 }
@@ -2532,7 +2673,7 @@ static void ath11k_core_restart(struct work_struct *work)
 static void ath11k_core_reset(struct work_struct *work)
 {
 	struct ath11k_base *ab = container_of(work, struct ath11k_base, reset_work);
-	int reset_count, fail_cont_count;
+	int reset_count, fail_cont_count, radios;
 	long time_left;
 
 	if (!(test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))) {
@@ -2552,7 +2693,11 @@ static void ath11k_core_reset(struct work_struct *work)
 	    time_before(jiffies, ab->reset_fail_timeout))
 		return;
 
+	/* under base_lock, as a reset ends, see ath11k_core_reset_done() */
+	spin_lock_bh(&ab->base_lock);
+	reinit_completion(&ab->reset_complete);
 	reset_count = atomic_inc_return(&ab->reset_count);
+	spin_unlock_bh(&ab->base_lock);
 
 	if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
@@ -2561,37 +2706,49 @@ static void ath11k_core_reset(struct work_struct *work)
 		 */
 		ath11k_warn(ab, "already resetting count %d\n", reset_count);
 
-		reinit_completion(&ab->reset_complete);
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH11K_RESET_TIMEOUT_HZ);
 
-		if (time_left) {
+		/* the previous reset ended and brought the firmware back */
+		if (time_left && !atomic_read(&ab->fail_cont_count)) {
 			ath11k_dbg(ab, ATH11K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
-
-		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		atomic_inc(&ab->fail_cont_count);
 	}
 
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset starting\n");
+	/*
+	 * A restart work still running reads the reset state that this reset
+	 * sets up: let it finish with the state of the reset it belongs to,
+	 * or of none.
+	 */
+	flush_work(&ab->restart_work);
+	/*
+	 * An earlier reset that has not ended by now failed. It is ended here,
+	 * which counts the failure and drops its reset_count, and its radios
+	 * do not report to this one.
+	 */
+	spin_lock_bh(&ab->base_lock);
+	ath11k_core_reset_fail(ab);
+	spin_unlock_bh(&ab->base_lock);
+	ath11k_core_reset_uncount(ab);
 
 	ab->is_reset = true;
-	atomic_set(&ab->recovery_count, 0);
+	atomic_set(&ab->reset_radios, 0);
 	reinit_completion(&ab->recovery_start);
 
 	ath11k_coredump_collect(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
 
 	reinit_completion(&ab->reconfigure_complete);
-	ath11k_core_post_reconfigure_recovery(ab);
+	radios = ath11k_core_post_reconfigure_recovery(ab, true);
 
-	ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
-
-	time_left = wait_for_completion_timeout(&ab->recovery_start,
-						ATH11K_RECOVER_START_TIMEOUT_HZ);
+	if (radios) {
+		ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
+		wait_for_completion_timeout(&ab->recovery_start,
+					    ATH11K_RECOVER_START_TIMEOUT_HZ);
+	}
 
 	ath11k_hif_power_down(ab, false);
 	ath11k_hif_power_up(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 075880b907780..2f7fd664346e5 100644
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
@@ -699,6 +701,11 @@ struct ath11k {
 	u32 chan_tx_pwr;
 	u32 num_stations;
 	u32 max_num_stations;
+	/*
+	 * Counted by the ath11k_core_reset() in progress, which waits for this
+	 * radio to report back; under conf_mutex.
+	 */
+	bool reset_counted;
 	/* To synchronize concurrent synchronous mac80211 callback operations,
 	 * concurrent debugfs configuration and concurrent FW statistics events.
 	 */
@@ -1022,7 +1029,11 @@ struct ath11k_base {
 	struct workqueue_struct *workqueue_aux;
 	struct work_struct reset_work;
 	atomic_t reset_count;
-	atomic_t recovery_count;
+	/*
+	 * radios restarted by the current ath11k_core_reset() that have not
+	 * reported back
+	 */
+	atomic_t reset_radios;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
@@ -1282,6 +1293,7 @@ void ath11k_core_free_bdf(struct ath11k_base *ab, struct ath11k_board_data *bd);
 int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
+void ath11k_core_reset_radio_done(struct ath11k *ar);
 int ath11k_core_resume_early(struct ath11k_base *ab);
 int ath11k_core_resume(struct ath11k_base *ab);
 int ath11k_core_suspend(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 8f721aceb18f8..4b19d6b0a24f2 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6750,6 +6750,8 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 
 err:
 	ar->state = ATH11K_STATE_OFF;
+	/* a restart that failed leaves the radio off */
+	ath11k_core_reset_radio_done(ar);
 	mutex_unlock(&ar->conf_mutex);
 
 	return ret;
@@ -6771,6 +6773,11 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 			   ret);
 
 	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	/*
+	 * A radio that mac80211 stops before the restart of a reset is over
+	 * does not report from ath11k_mac_op_reconfig_complete().
+	 */
+	ath11k_core_reset_radio_done(ar);
 	ar->state = ATH11K_STATE_OFF;
 	mutex_unlock(&ar->conf_mutex);
 
@@ -9258,8 +9265,6 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 				enum ieee80211_reconfig_type reconfig_type)
 {
 	struct ath11k *ar = hw->priv;
-	struct ath11k_base *ab = ar->ab;
-	int recovery_count;
 	struct ath11k_vif *arvif;
 
 	if (reconfig_type != IEEE80211_RECONFIG_TYPE_RESTART)
@@ -9277,29 +9282,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		    ar->alpha2[0] != 0 && ar->alpha2[1] != 0)
 			ath11k_reg_set_cc(ar);
 
-		if (ab->is_reset) {
-			recovery_count = atomic_inc_return(&ab->recovery_count);
-			ath11k_dbg(ab, ATH11K_DBG_BOOT,
-				   "recovery count %d\n", recovery_count);
-			/* When there are multiple radios in an SOC,
-			 * the recovery has to be done for each radio
-			 */
-			if (recovery_count == ab->num_radios) {
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-
-				/*
-				 * A reset that starts once reset_count is
-				 * down sets is_reset; order the stores above
-				 * before it. Pairs with the
-				 * atomic_inc_return() in ath11k_core_reset().
-				 */
-				smp_mb__before_atomic();
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
-			}
-		}
+		ath11k_core_reset_radio_done(ar);
 		if (ar->ab->hw_params.support_fw_mac_sequence) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {
 				if (arvif->is_up && arvif->vdev_type == WMI_VDEV_TYPE_STA)
-- 
2.53.0

