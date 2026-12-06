Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598294;
	b=lsqbH6Jx9xus2EQRAAXMktCNAvreztf9sbIk9PQz72ZtgDzQtScFOLbFzGg4L4GfpgQD
	 YWaa5U9RQ1Y6XnCP3eCWEv4c+jqPZxZKTa2B/D046B7LrZv4jcucu6n0CP+EAIgyZBpTl
	 2BYIfuIQVfbl/SG8L3/dddltJaagX/VpGm1S1RrkBWfMdP2tde/I6gir00EOvgZwxhjy0
	 zvnCpN2eDmi5ttmgSaWDOuoUWkVVXwbtE3ok+jI0GeMvyWu54izq5AIsalO7vgtLj8r24
	 W3gWrWulLpanKb6P2GudwPn+Py2rciZka2BnkzggZfQGniAr9+QJ+kKmq0R7xU6ulnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/kWK7Lm6dQ4+EYP/3vCTclabsf8GzlPUbeJAM7j5W0=;
	b=qTAUy9LsvkW/rAny3yuxR5UIS/+AoYUm3lyQaeizC2qN0zscKKTa8nEon9wwKQ549a9s
	 /8R2naOZ8CqinrdCrkBu8nyfQc1jLWbhqNiBLOLHzYNwYmMaYGr0humgrfs5wbkVWXKRe
	 yWM83K+l6cnWIcdlPt+2rwjyFKytyYg+MoJ5+CqBuDXWLkvctiV9Txz0HPOylpQGm6E+v
	 jYZnaRSkMxyKkKBnIOm/jJYlW77gGx7ZWmIUDcyUmxzkaYaxiFgukU4BNcpHS3zz9MWDq
	 741aA1JYIRkSkFxfeHWB/rnCtSYyAB/BqBM8ypphZbiPadI6K6dc1QhmdeqOezA9vSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gMmdOMgq;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF630606A680
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF630606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gMmdOMgq
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5273da69b9so307613366b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598292; x=1797203092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/kWK7Lm6dQ4+EYP/3vCTclabsf8GzlPUbeJAM7j5W0=;
        b=gMmdOMgqvdT4T3iFygTyE/u+HHdt0ROYhN6I/lVnXMxCNMyMC8YDG1RDxlKMtdIA7x
         1+TwS+sFn5mJOFPbdQgTJnPWGe4amLYtQnbuCpDVDB/AuniK6BZ82eAi7BraUUlruBZd
         uWzlo7LWEX3ElUCQ1rZ3nObJVmg8BQNJim3f4uQdqNIIFA9sdIub8AvW3XeWVQD49OMR
         ZoRBHlOE5BzmDASxMAI/BX0JWho6N2bFow9646NBmlBelGsr2Yxznp82omMxr4kENqY+
         et1h/4gCadrfB5kJKVp+HAi724WcKaA6mlfc2YHapcn5Lhokm+oTFcKmlY1gAD85eyjL
         5wgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598292; x=1797203092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/kWK7Lm6dQ4+EYP/3vCTclabsf8GzlPUbeJAM7j5W0=;
        b=fkU5GDrOXkEo3utAFCLetX/JhHFdrvb2h7HQ5bktHl59Q4hUN+kvsPRDuAI3+Qg7ue
         IFQE7Lu5KGk7bli3C0PMEnszwIWh9MV+aNjFePo/XlD79Ex6suhB7fLPBYxJzQlrE0Ww
         twvCKe8JsErqIxC5mCuQW/brtAujx+NZ4sLR+WmbdUD04emzW6L4yfPRwJb4T/eLxsdi
         VySUOKarCPQT26p/AVNVjgKhdKmbD35NDqScMH5s4W4rGwDJ3Dg6WCtzQKuMKk8Hi1/R
         jscmuDHOxAzNn+zbOK/N80R59qiNg4wiQVR6AgskkxMdXNuu4IXjl5V++TnrNbPWW5gr
         R+4A==
X-Forwarded-Encrypted: i=1; AL+hErE8Zbdid+S/MfzA6BP0vMktN2RsAIj8sODYqRIe3Xm0XjHw3CEB82V0g0sJC6NvFY1a20ppQKRHlJ0WGy4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TojY8N8W2kN0v4gLB3ktuEL6DCbmkf76fmDcgQjTSG+N7Lbqx
	Sb+hL/xBpvU3hmtprGfchLgx7eSu7bpT+FMvVCgGvtb2k39TTnQgfTToeMseiHV+eQ==
X-Gm-Gg: AZFdTZfjgsCuwkf2MzQ2hpg6giQynd12sB8DH6tIUTRc7QpTpaY9CPGWZDLKxXpqV0N
	tT/MAzHhJ0O/YcMUjr/zmI/BaZ74JuvtcTB+xpif3sLdwHC5bLNnquYbwnolbnDdT6WqyVM10MW
	YK7CSzoZOWXV2TNk/CRgl/N1vOt2YxIea+DLpENwUe7rDRn/QqC5iTyXejYAnqHvsPIQPH2cACC
	a1eLxLHTBlHQCf2vxBEAdJcZ3y6KqukaPugt3cF37WKW9GK7lhSGTrb83yFOTHuC+dNsb9gKR2s
	+4UtWLZ36BYAUMSTBywUNG4FB2gBJ2L4js9nWfujhKvgk0svC03Q6wQSfUBh3DgJaPc67id4wRI
	D3d0jLSkoRRfgr5iS2jJJdr70SHIoccmIz8PpeebfzQgvfUyRtfhhKWFRv6jOue3lvmQnAv04if
	HpXbiVeMRmM6QNtAnwuHhc2u2oykluNIYuk5/leCne47hDrLRYuegJW+fPCqqhhU1JtIp6CRliB
	0YnkUsVS6evSf/ecGhqYu5QruqObgWM6EkOeMnnTRyA3OgPWAbjDNl9BWr1AWSCXzBvXIL/1RBB
	VchTbcCPy9NuIDZQcGXubi12rm5ymK5kK79TX5eiA5ga8p+eRKrnKAa08jSB5kkPbC63teueEeJ
	MSlwGLG8/xl26DIFsDvwWBj4+KHFIzaEIvycmN45B/g4cAIEfbaOqW7IheCZr5tPAltwGJuNG7W
	ZO08sy1iHm7ZJo6ty7olb9CBrrKQH9Xj4fc9UIb/2rrvOTzWnzeLc+d2ZbILl6qcf66f2HdbSPf
	p3qJRF4nsfBfPqNhJJCgWz7lN39EjD33y9UPmRDRh8r4vQ97lLYtI0v64ERNZ3Kuy0OI6aROgGK
	DJ9TmtAz3/CA2Xt12CuHWC2mK+7sNKaK4Q4MIUImyRg=
X-Received: by 2002:a17:907:1b06:b0:c50:5275:fb97 with SMTP id a640c23a62f3a-c5262521247mr540395566b.47.1796598291852;
        Sun, 06 Dec 2026 15:04:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:50 -0800 (PST)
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
Subject: [PATCH ath-next 08/13] wifi: ath11k: restart a radio whose firmware crashes during its restart
Date: Mon,  7 Dec 2026 00:04:31 +0100
Message-ID: <20261206230436.620621-9-julius@bairaktaris.de>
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

ath11k restarts mac80211 for a firmware crash once the firmware is back:
ath11k_core_post_reconfigure_recovery() moves each radio that is on to
ATH11K_STATE_RESTARTING and calls ieee80211_restart_hw(), and
ath11k_mac_op_start() moves it on to ATH11K_STATE_RESTARTED. If the
firmware crashes again while mac80211 reconfigures the radio, the QMI
SERVER_EXIT handler only sets ATH11K_FLAG_CRASH_FLUSH, and mac80211 is
not told. Its reconfiguration goes on against the dead firmware:
station state changes fail and ieee80211_reconfig_stations() warns, a
failing ->start() or ->add_interface() makes mac80211 shut all
interfaces down, and ath11k_mac_op_reconfig_complete() reports the
radio recovered and wakes its queues. When the firmware is back,
post_reconfigure_recovery() restarts the radio only if that
reconfiguration has ended by then; a radio still in
ATH11K_STATE_RESTARTED is marked wedged and never restarted.

Request another restart for a radio in ATH11K_STATE_RESTARTED when the
firmware goes down, before CRASH_FLUSH makes its calls fail. mac80211
runs it once the running reconfiguration has ended; that the running one
ends without the warnings and without shutting the interfaces down on a
failing ->start() or ->add_interface() takes the mac80211 patch "wifi:
mac80211: let a restart supersede a running reconfig". The new restart
may start while the firmware is still down, so ath11k_mac_op_start()
waits for post_reconfigure_recovery(), which now completes
driver_recovery for all waiters, and halts the radio that the
superseded restart may have set up again. driver_recovery starts out
completed, so a restart that no crash precedes, such as the one after a
failed WoW resume, does not wait. A restart whose firmware
crashes during ath11k_mac_op_start() requests the next one itself. The
superseded restart ends with the radio in ATH11K_STATE_RESTARTING, not
on, and post_reconfigure_recovery() no longer marks such a radio
wedged. ar->restart_again records the request; it and the changes of
state to and from ATH11K_STATE_RESTARTED are under data_lock, which
orders them against the SERVER_EXIT handler, as it does not take
conf_mutex. reconfig_complete() reads ar->restart_again and moves the
radio on or back to restarting in one data_lock section, so a crash
either finds the radio on or has its restart request seen there.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 57 ++++++++++++++++-
 drivers/net/wireless/ath/ath11k/core.h |  7 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 88 ++++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/qmi.c  |  4 ++
 4 files changed, 150 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 4db58d0db62fa..03ac3cb098301 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2415,6 +2415,45 @@ static void ath11k_update_11d(struct work_struct *work)
 	}
 }
 
+/**
+ * ath11k_core_restart_reconfiguring() - restart the radios that mac80211 is
+ * restarting when the firmware goes down
+ * @ab: device
+ *
+ * Called on a firmware crash before anything fails because of it. A radio in
+ * ATH11K_STATE_RESTARTED is being reconfigured by mac80211 for an earlier
+ * crash, against the firmware that is now gone. Request another restart for
+ * it, which supersedes the running one and starts once the firmware is back.
+ */
+void ath11k_core_restart_reconfiguring(struct ath11k_base *ab)
+{
+	struct ath11k *ar;
+	bool restart;
+	int i;
+
+	/* ath11k_mac_op_start() tests it after it moved to RESTARTED */
+	reinit_completion(&ab->driver_recovery);
+
+	for (i = 0; i < ab->num_radios; i++) {
+		ar = ab->pdevs[i].ar;
+		if (!ar)
+			continue;
+
+		spin_lock_bh(&ar->data_lock);
+		restart = ar->state == ATH11K_STATE_RESTARTED &&
+			  !ar->restart_again;
+		if (restart)
+			ar->restart_again = true;
+		spin_unlock_bh(&ar->data_lock);
+
+		if (restart) {
+			ath11k_warn(ab, "firmware crashed while radio %d was restarting\n",
+				    i);
+			ieee80211_restart_hw(ar->hw);
+		}
+	}
+}
+
 void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 {
 	struct ath11k *ar;
@@ -2494,7 +2533,18 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 			restarting++;
 			break;
 		case ATH11K_STATE_RESTARTED:
-			ar->state = ATH11K_STATE_WEDGED;
+			/*
+			 * A restart superseded by another one has not ended
+			 * yet; the next one restarts the radio.
+			 */
+			spin_lock_bh(&ar->data_lock);
+			if (!ar->restart_again)
+				ar->state = ATH11K_STATE_WEDGED;
+			spin_unlock_bh(&ar->data_lock);
+			if (ar->state == ATH11K_STATE_RESTARTED) {
+				restarting++;
+				break;
+			}
 			fallthrough;
 		case ATH11K_STATE_WEDGED:
 			ath11k_warn(ab,
@@ -2508,7 +2558,8 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 
 		mutex_unlock(&ar->conf_mutex);
 	}
-	complete(&ab->driver_recovery);
+	/* every radio waiting in ath11k_mac_op_start() goes on */
+	complete_all(&ab->driver_recovery);
 
 	return restarting;
 }
@@ -2779,6 +2830,8 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 		return NULL;
 
 	init_completion(&ab->driver_recovery);
+	/* no firmware recovery is pending until the first SERVER_EXIT */
+	complete_all(&ab->driver_recovery);
 
 	ab->workqueue = create_singlethread_workqueue("ath11k_wq");
 	if (!ab->workqueue)
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index e90458c78a32a..369b01a3dc876 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -668,6 +668,12 @@ struct ath11k {
 	u8 mac_addr[ETH_ALEN];
 	struct ath11k_he ar_he;
 	enum ath11k_state state;
+	/*
+	 * The firmware crashed during the mac80211 restart of this radio and
+	 * another restart was requested; protected by data_lock with the
+	 * changes of state to and from ATH11K_STATE_RESTARTED.
+	 */
+	bool restart_again;
 	bool supports_6ghz;
 	struct {
 		struct completion started;
@@ -1284,6 +1290,7 @@ void ath11k_core_free_bdf(struct ath11k_base *ab, struct ath11k_board_data *bd);
 int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
+void ath11k_core_restart_reconfiguring(struct ath11k_base *ab);
 void ath11k_core_reset_done(struct ath11k_base *ab);
 int ath11k_core_resume_early(struct ath11k_base *ab);
 int ath11k_core_resume(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e68389552e7e2..676962fa978c3 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6622,11 +6622,32 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+/*
+ * A crash recovery restarts mac80211 once the firmware is back, but a radio
+ * whose restart was superseded by a crash is restarted while the firmware is
+ * still down. Wait for ath11k_core_post_reconfigure_recovery() before this
+ * restart talks to the firmware. Returns false if it does not come.
+ */
+static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar)
+{
+	struct ath11k_base *ab = ar->ab;
+	enum ath11k_state state = READ_ONCE(ar->state);
+
+	if (ab->is_reset ||
+	    (state != ATH11K_STATE_RESTARTING &&
+	     state != ATH11K_STATE_RESTARTED))
+		return true;
+
+	return wait_for_completion_timeout(&ab->driver_recovery,
+					   ATH11K_RECONFIGURE_TIMEOUT_HZ);
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_pdev *pdev = ar->pdev;
+	bool fw_back, restart = false;
 	int ret;
 
 	if (ath11k_ftm_mode) {
@@ -6635,17 +6656,43 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	}
 
 	ath11k_mac_drain_tx(ar);
+	fw_back = ath11k_mac_wait_fw_recovery(ar);
 	mutex_lock(&ar->conf_mutex);
 
 	switch (ar->state) {
 	case ATH11K_STATE_OFF:
 		ar->state = ATH11K_STATE_ON;
+		ar->restart_again = false;
 		break;
+	case ATH11K_STATE_RESTARTED:
+		/* ended by the restart that superseded it */
+		if (WARN_ON(!ar->restart_again)) {
+			ret = -EINVAL;
+			goto err;
+		}
+		fallthrough;
 	case ATH11K_STATE_RESTARTING:
+		/* the superseded restart may have set up the radio again */
+		if (ar->restart_again)
+			ath11k_core_halt(ar);
+
+		spin_lock_bh(&ar->data_lock);
+		ar->restart_again = false;
 		ar->state = ATH11K_STATE_RESTARTED;
+		spin_unlock_bh(&ar->data_lock);
+
 		ath11k_mac_wait_reconfigure(ab);
+
+		/*
+		 * A crash after the wait that found the radio RESTARTING has
+		 * not requested a restart for it.
+		 */
+		restart = fw_back && !ab->is_reset;
+		if (restart && !completion_done(&ab->driver_recovery)) {
+			ret = -ESHUTDOWN;
+			goto err;
+		}
 		break;
-	case ATH11K_STATE_RESTARTED:
 	case ATH11K_STATE_WEDGED:
 	case ATH11K_STATE_ON:
 	case ATH11K_STATE_FTM:
@@ -6750,9 +6797,27 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return 0;
 
 err:
-	ar->state = ATH11K_STATE_OFF;
+	/*
+	 * A restart that fails because the firmware crashed again restarts
+	 * once more, superseding this one.
+	 */
+	restart = restart && !completion_done(&ab->driver_recovery);
+
+	spin_lock_bh(&ar->data_lock);
+	if (restart) {
+		restart = !ar->restart_again;
+		ar->restart_again = true;
+		ar->state = ATH11K_STATE_RESTARTING;
+	} else {
+		ar->state = ATH11K_STATE_OFF;
+	}
+	spin_unlock_bh(&ar->data_lock);
+
 	mutex_unlock(&ar->conf_mutex);
 
+	if (restart)
+		ieee80211_restart_hw(hw);
+
 	return ret;
 }
 
@@ -6772,7 +6837,9 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 			   ret);
 
 	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	spin_lock_bh(&ar->data_lock);
 	ar->state = ATH11K_STATE_OFF;
+	spin_unlock_bh(&ar->data_lock);
 	mutex_unlock(&ar->conf_mutex);
 
 	cancel_delayed_work_sync(&ar->scan.timeout);
@@ -9262,16 +9329,29 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	struct ath11k_base *ab = ar->ab;
 	int recovery_count;
 	struct ath11k_vif *arvif;
+	bool recovered;
 
 	if (reconfig_type != IEEE80211_RECONFIG_TYPE_RESTART)
 		return;
 
 	mutex_lock(&ar->conf_mutex);
 
-	if (ar->state == ATH11K_STATE_RESTARTED) {
+	/*
+	 * If the firmware crashed during this restart and the restart that
+	 * supersedes it has been requested, the radio is not back yet.
+	 * Decided in one section with the move to on, so that a crash cannot
+	 * request that restart for a radio this sets on.
+	 */
+	spin_lock_bh(&ar->data_lock);
+	recovered = ar->state == ATH11K_STATE_RESTARTED && !ar->restart_again;
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		ar->state = recovered ? ATH11K_STATE_ON :
+					ATH11K_STATE_RESTARTING;
+	spin_unlock_bh(&ar->data_lock);
+
+	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
-		ar->state = ATH11K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
 
 		if (ar->ab->hw_params.current_cc_support &&
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..602fc867c11ca 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3231,6 +3231,10 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 				set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
 			break;
 		case ATH11K_QMI_EVENT_SERVER_EXIT:
+			/* before the driver calls of a restart fail on it */
+			if (!ab->is_reset)
+				ath11k_core_restart_reconfiguring(ab);
+
 			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			set_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 
-- 
2.53.0

