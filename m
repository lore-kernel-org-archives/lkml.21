Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598302;
	b=gUTpaOSGA1s+VG2Ckzdc2Aw+ZxnaOlb4VGu4pxelTnto6lKo6GLdVXyhP1CRvAxO1Yht
	 /JQIAgWPn91Bf3lMDxrc7cKUUu0z6t5nJYt/3gtp3Z6DpvH7tBWayNApGzziV75Psrzlo
	 K496Ttls31pAQFVAlKHIiLvAvgzQSckAMWPLsYDLlvV/SLOG6eakRIrx55Gdru43uhHxr
	 /Ac/93mqbRSdy89S6GebEEoJzMLQrrq/WJEOS4v6x4/Ae3AZocO4Er8DKfHVzRgkvW96S
	 XhZvFgi2IdA6ghxloMtV6rEIT48dnP3oEdbEcA8VGPGmINqi5j5CapWaWZkkuqpDwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
	b=WYyIxF3V1//Jgv5TUlTQdiGxNptq55CXDn6/AfHyk/AmbjJE4mvFSlyXTX89UzsGt6VX
	 uq5m4eIa51kxIiCC+GFDW4sEXJA7laITLXw7WXxtkhJXyZrVuwp9KlJC7WSb/d9QlmVyo
	 AcmqIWXC3/CJbf6mEPZNTgt6X73PMc8d1Zl/u7NUpjogLXYtccdpf7Xr6ffwmOsAGKjlG
	 7j9DKcufJd4VjEVKInsbu73o8qN6rS7+w8YR9GsRYkXb6YbKZ9bY3uglBrpnEgBhNmTp+
	 dGiltMyIYRtxdi+aQ4dENWdKlMdtjsFWVDEOueGSr1XzDR/Y5VS0edJkHhGt4QGDd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=APrlMmgR;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F62606A681
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F62606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=APrlMmgR
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c52748f6330so266838966b.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598300; x=1797203100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
        b=APrlMmgRm525wI5zQ29V/f4CzDVAfi4ZvQCnJd/6UF4Byp1qUES6uMDk4/BIVde1xC
         4NumaLBnVFwLPZwWaqMvrkWmY+MpeIJfDde8ksl1jriiNQrKisQkmgdcZZmhAxtWFkz2
         ft5tK4GKmrtdDwaXJoZ+Ue6OVPCscNuyEaQc/vbL2gyxRtV4zw/Xr9wyP9m/m53Mh+zC
         94bdgsSekFek/HJP4mOJHSGfnjx+gf7+DDSHdJS06q0Wm9nr7ESwxNOfn8XKmdNaBfNW
         EbBweP1QJAyrAts+CM8k+3QJfmdp5LUVqv+G1f9moaLx+EklsKKeivOk+QGdC2r6nuQ6
         4kYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598300; x=1797203100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
        b=lPhyoDUvnvBxEU49tvSv8UVH6TkACPWnsnrJdxGW9Ghz1OZkCgRZPf08kwCESo5oCx
         DPfuyBOpVii4eChVpT27udyX6DTmcSaXFm0O9uttW9J1W2VTjg2p4ePno8Fo0tcyK2Iu
         axNF6XRIC06Lo4/aN4QtbWMImZI6e+PDVLQsZwxE9wo2IkW9JYmn8BUJa/gP1mGYJMxO
         KaJNxjyg7F9eohH0t0XMFCfoo02UeFZoLxc27Erbeb1nOf6aBtQsLCVpMKVFV1OTrz0C
         UvHxjeTail1XokmdwxyzUcSPMnVo4+cnsNLOyyY0IA3Rue9IIrjHdQdUdkhMO0u4wKCx
         2Vjg==
X-Forwarded-Encrypted: i=1; AL+hErFkjifqtaAbsP3Wmfq91Ahb7HUthvTKBPBSnt6ChTnQ+cX7UHEf4j8DjbPcNW2bXfqQEkTxRHPz5ZmhU7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uulKlQTpMdi99arJRA1SEakGiP1AMmhW1gxR7nA6p1SIGZPHc
	9uOHPVtWDO89VTBAWlcC3TROBT1aIuWAbEmMkvjlRvvL+viQSTEypzIYnOnXKpI98w==
X-Gm-Gg: AZFdTZcVnLpRMX4wv3tSbtHHdt3gqRIYVI1d6yW2uPV9u4iSIZqyUR0TqGWxrivUiZA
	PuvYvsMz/a0kxi7IIa9AqwV7npmZ2syAbekjHZ+yh+wdsstxPyi53PL17i3L4KMP+wzLnwaYCL6
	9rV7gh6YLO3lPdIi9qATmC8vf9Lnl6/T+rYeX1dbPB1pIYTlag1ha1BU/yNbMN3Fnq7IV0RiLrt
	V0oQKI6YrFd7KF0zdA9RO9sBZAjNMOjcaAO++JZ5fFIYEhs8TRykfrmK8KtCifYLGQNhpmmPVQH
	o7pyBtYwYq9njnUyFfOT9rGpR0SuP2ZH5lYlQ8BdKn/fMYOeWM9KO7bs2BSw0wsQB3IhVA2Cqa5
	G/zFdlr8y685b/rM/w6y1Lq51wvmay7r+2ugQMU+n5Kxly4Oe1NtiryZPxCjawkAAcEq2kCrgts
	a0KaRE7n3bRaOL7bYSuePccMPEzcFDT906gGYyMrvTJZM7uxD0xPoaIqHhA5X/wiTTRi1Fwugrt
	qnsjJ7J8b354Jn6mFCwV5VzuCuh6fzPBPOSPmsbouhY8Jc0pNZy563LSOE9wqhQ2ye1qFpwKWAw
	VwGAyNn4nPHuPGUwbgoSZDliORUUBLjkBXIVCb/jzGnpuCtaLV87tftgoRcxEZZtjJ5eqfVWxW1
	iMYgcw5b2zwiL4rvRllV69ll4Uvgu4c8NtBbYJQlOcGuJf0d1JDBeXVPuOQ/pJr5sc7/wavlFzJ
	i4Jw0CgZyO/3+Hh1DsCL0PhqH3jM79eyL6a8ZrLYjBGN0yoi/+vZZfxEt2kR+TmuLkWZAjzrLrS
	NJ1uXJpseH46nC4Qq/kpVJmxLG0SudV0yXD6RUWSu90wN8y1XjOy9SzwuF8BFhi6Dh+qfHP787n
	IilvMruLxxEoBbNM10XxYn9l80tAeIsoYvHN2s+aSFd2aN5j3mS/RjNhX+nCBmQF
X-Received: by 2002:a17:907:3e1a:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c52621ca5ccmr477228166b.17.1796598300496;
        Sun, 06 Dec 2026 15:05:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:59 -0800 (PST)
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
Subject: [PATCH ath-next 13/13] wifi: ath12k: end a reset when the radios it restarted are back
Date: Mon,  7 Dec 2026 00:04:36 +0100
Message-ID: <20261206230436.620621-14-julius@bairaktaris.de>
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

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 22 +++++++++++++++++-----
 drivers/net/wireless/ath/ath12k/core.h |  2 ++
 drivers/net/wireless/ath/ath12k/mac.c  |  2 +-
 3 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 0a7abd8d97cc9..81abf6dadb135 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1627,12 +1627,13 @@ static void ath12k_update_11d(struct work_struct *work)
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
@@ -1672,11 +1673,20 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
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
 
 /**
@@ -1685,7 +1695,7 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
  *
  * Called once every radio of @ab that the reset restarted has reported
  * its mac80211 restart complete, or by the restart work when the device
- * is not registered.
+ * is not registered or the reset restarted none.
  */
 void ath12k_core_reset_done(struct ath12k_base *ab)
 {
@@ -1717,7 +1727,9 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
+		/* No radio reports back to end a reset that restarted none */
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags) ||
+		    !ab->reset_radios) {
 			ath12k_core_reset_done(ab);
 		} else {
 			/* the reset ends once mac80211 has restarted the radios */
@@ -1818,7 +1830,7 @@ static void ath12k_core_reset(struct work_struct *work)
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
-	ath12k_core_post_reconfigure_recovery(ab);
+	ab->reset_radios = ath12k_core_post_reconfigure_recovery(ab);
 	/*
 	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
 	 * hw, so a hw still finishing the restart of a replaced reset has
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 5a996636f4d9f..a121a6a55d30d 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1075,6 +1075,8 @@ struct ath12k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
+	/* radios of this device restarted by the current ath12k_core_reset() */
+	int reset_radios;
 	bool is_reset;
 	struct completion reset_complete;
 	/* continuous recovery fail count */
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e804f60187af8..e296cbdbc9935 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13662,7 +13662,7 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios &&
+			if (recovery_count == ab->reset_radios &&
 			    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY,
 					       &ab->dev_flags))
 				ath12k_core_reset_done(ab);
-- 
2.53.0

