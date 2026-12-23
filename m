Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028497;
	b=GtmtCyuwjN8C3AQJHMNoPni/Olu1P6k4VNHFemZje/Y+XeZMBUibmyH45TJzGsHBxNYF
	 whEp5JuPS8Jej879pzbLe646n4xtxnOrwcrHSf2q5QvEiR2nDL1ugPTpavPWx+iIOiO+1
	 Z7w4MRwDcI5eFd0QRyagBRs2a//Sm3IqCkH6IZb39cJdpDrN0y2u0mXEV58jRUCaCEJnn
	 ryKpVvGck3owmGnUxQXhT1p3A2AAXXQD9j4DxQaDmpoM8EoM/UJjz9MiN7sRkKPDnyOl7
	 r50lbIUNr3KPN60iotk4AAL/9sJLYLMk8Cjw1NKL6fw0lC2VnIGAZ7HoqCicvS7Lt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
	b=U5zns4ZqqJA5SeCxsiUdnXJ2EEvYS4BkZA1fwDCkfLEnfltU6SSpN5iUj9IAEt5rRRsR
	 fAiHTVkvXTizeUg4Vzx2LBl7BWFUwcJk+qBAtLfWkCBwPsT0EEn2z/KXaXf0VrQGeINIO
	 QcmZ84ryuf4n+yf121z1ktMHR1Fyfc0zHTXRQSMaKnRqwVU8CI78CnuhKpMJP5YnjdO3L
	 oiLBQzwMzwOYshSaDUMONkDfSs9iNe/YBY7hkmcEHA2UIa2RcYJ5I7ZaNu6jzEixFBjG1
	 zk2l33+1TnJuwriB5MsklM0S//z707VQuTkRe+bYYipVRopnMPzlJPu3fas0y9UElMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="tWoFy69/";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C3760A5BDA
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C3760A5BDA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tWoFy69/
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598e30a5a8so269289066b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028495; x=1798633295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
        b=tWoFy69/uTfpyyCzvekSVTk1rsmZY3ru/yiL/1x/q4WO6/cg2qVEEah0MXWB4yo7ag
         xydcxILtV5bD/iRhLczZgZd1dikR0u75UwZfJLXkFGrTz5k2nz59kBu/GI/p6/ed9crD
         V7tjuybLOTerVlx3z3kRpVNOdyxhjGcnEbqZQ/PZxROvcqMJGiofBhT0CFJ4YUUAKkBk
         IumcPTjNUYCv6qo2dv7rdE/WcZP+GgSUy+b3JvG5BdQQYshvNRI4M3U2A346tKWOovL4
         wQhwJNKNbbZmm0fwH9/T5vSZGwOQcNSZcmdS1MyGOnwWK5raWd5NMwX97HiBX6ceDKIb
         JOFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028495; x=1798633295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thB1B+cHNFfPS7WUvjI+Xlfp3kxi976RCFahDB7jhpI=;
        b=MvoxbU/E5vxp894fc7zdKMRam2OWoULLUxsDpx7voOSX0hXjvgl9DqcTOelzuLgaXn
         dK3a17D42v8+Rne9G5+Us1rPNrlcsx2gTElBmLklQxCMFAg8gZ//kZhvAH+OsHW5oz3H
         rL92fxGO7KdCcXXXBBe3i6SEb/1GcOJcjTekIMZGOMjNSDh6/asqBXThdSI0DFeUS2zZ
         3pBEwDhbGTfUCEOdxa2Ja9WFsZ8MsutW+Dmpd8/8RbgFVOpdFrdRWL7Lbvl50kfoGpQS
         m6CR77MmS0mjFXepKAeqwW9Y7iyI1Ky79HmrboSUmK21tBLQCbxZfKu2EJJlM+M6OOlR
         f0Fw==
X-Forwarded-Encrypted: i=1; AL+hErEm9Natq0//3Gav0kPNh6o79BKEt6LzK402R+6fEU3kcbpdiMBT+fP44DBeNdkcGCLOqare148squ5vGWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF09hKrxVkam7Gzotk3s2eikguSyHJezT5PqXXTyNBlakJOsKR
	Rx/vm3LGR8gCzKRM5Hdt4hZwPbk7x1oHifaag9uPr1ai41kPsC5QQrBoz3dk3npBWQ==
X-Gm-Gg: AZFdTZc+70vlC1L+m9d8dhbaQ7ya0unBAiKJqsoLQydJlrb8kN5mE/Hnj0Qh7gDzR3Z
	4GpFWwSg7X0h9h5BhA0y2sCktqmPr3iEi/e5tvG1l7/JArkJh+F3qbkhBVbAX95CtXCb+7RTvTl
	W33S7/UTnf1ZuZ1gdPCEMNEkOgPRNaNMPu724oZE1hZ0o7D1iyNkcXh43lQboUiSJ8kPT+4oZtP
	dTXJvXEwNg1YliGDSRKpuX82HaC4NzxslwA+nLn55cVFBRm2fg1NI6gGfCLNyEuVi7GNne1Kywk
	UuDZmGyXtHTEyUtJfMw0N/jKSTLXOo/Nbji1x+3SNe+qH76J9tzAClu2Jfs9ZzTefzmCyo2SLnG
	H1xEim9wJ95s2iUm8XtrDAVazTZNeTYZoXBtnveAVOdJA0CcXUTbNl/R1KADfaAz9IR9A6HlRhA
	U8Y+WT6UqEItXIV/0jQ+whK5O/M8hqHWrHqvnXTsTZvQ0tsQQbJnhbkf0oKNoKWnKG9iLKIk9qW
	4wUV165sIlAuxeYhYFIvmZ74ZkSqTidVpOMbxsFkagryiHtXKbfU8x5cGDcrIzi1udLPH4F2Qad
	btEBeheADdXfGwJr70KtXsMyTOCttXCD12El/nzeaDH3EZrWRB5eIpAt7qpz7ksTR7DrA2QQbG4
	BO3G7DQklISi0y520Zd/KLN03i234jWaUvZ8v7dp1Z3Y0cuSOqgvQ0ItINqu2o5YyzpJsi+bPgs
	uEOqg6DlZ/p/1vm7pwIevwppBNCB6D0ZrS6/zkRzwzqkV7cYljiSb1mWL9o2uGOa6V/jXAGooYo
	iH7XKShKOlvANzaPjEljzlp8fhQ2FzbMpGfXlyEHsBai+XMW61cZHzgBeI8HIIRoZhwmacqYIy5
	jCQ3BopUgCNysMp4IJu84bV95/xOZDAyuA==
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr373482566b.37.1798028495332;
        Wed, 23 Dec 2026 04:21:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 08/11] wifi: ath12k: move the monitor to the new channel on a channel switch
Date: Wed, 23 Dec 2026 13:21:23 +0100
Message-ID: <613490b3e565d0cd6239fd251a54347083f5fd2e.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

When the channel of a radio changes, ath12k stops the vdev of the monitor
interface and starts it again on the channel of a channel context of
mac80211. The context that replaces another one is listed only after
switch_vif_chanctx() has returned. ath12k finds the old one and starts the
monitor on the old channel.

ath11k has the same code. There the firmware divides its time between the
two channels, and an AP sends only every second beacon.

Start the monitor on the channel the interfaces are switched to.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 29 ++++++++++++++++-----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..92f54e5078dc0 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1454,7 +1454,8 @@ static int ath12k_mac_monitor_vdev_delete(struct ath12k *ar)
 	return ret;
 }
 
-static int ath12k_mac_monitor_start(struct ath12k *ar)
+static int ath12k_mac_monitor_start(struct ath12k *ar,
+				    struct cfg80211_chan_def *chandef)
 {
 	struct ath12k_mac_get_any_chanctx_conf_arg arg;
 	int ret;
@@ -1464,16 +1465,19 @@ static int ath12k_mac_monitor_start(struct ath12k *ar)
 	if (ar->monitor_started)
 		return 0;
 
-	arg.ar = ar;
-	arg.chanctx_conf = NULL;
-	ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
-					    ath12k_mac_get_any_chanctx_conf_iter,
-					    &arg);
-	if (!arg.chanctx_conf)
-		return 0;
+	if (!chandef) {
+		arg.ar = ar;
+		arg.chanctx_conf = NULL;
+		ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
+						    ath12k_mac_get_any_chanctx_conf_iter,
+						    &arg);
+		if (!arg.chanctx_conf)
+			return 0;
+
+		chandef = &arg.chanctx_conf->def;
+	}
 
-	ret = ath12k_mac_monitor_vdev_start(ar, ar->monitor_vdev_id,
-					    &arg.chanctx_conf->def);
+	ret = ath12k_mac_monitor_vdev_start(ar, ar->monitor_vdev_id, chandef);
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to start monitor vdev: %d\n", ret);
 		return ret;
@@ -11990,8 +11994,9 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 
 	/* Restart the internal monitor vdev on new channel */
 	if (!monitor_vif && ar->monitor_vdev_created) {
+		/* mac80211 lists the new context only after the switch */
 		if (!ath12k_mac_monitor_stop(ar))
-			ath12k_mac_monitor_start(ar);
+			ath12k_mac_monitor_start(ar, &vifs[0].new_ctx->def);
 	}
 
 	incumbent = &ar->incumbent_signal_interference;
@@ -12595,7 +12600,7 @@ ath12k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 	}
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
-		ret = ath12k_mac_monitor_start(ar);
+		ret = ath12k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath12k_mac_monitor_vdev_delete(ar);
 			goto out;
-- 
2.53.0

