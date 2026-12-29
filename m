Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522390;
	b=mGGRRCfsWO8MkjLW4GmmDqw46pNyQeH4SO5YnFeAl5XHz7rn9VCHbEWuM9uUp+SOAzKM
	 +vOXOlganYJk5BVCfFqslmKG3nuWHuluGASqJKTEtp6+R4u5S6+aGHr5I8dqXcNf6Ne9U
	 iH6KUgxpEHzCcsQlVbsyaPvqO3QrFZ6iG3pKdJgSUhrdSxsQDij9kqxt2MFVpSFE9/onR
	 8pHO/g/9xi4pW6BtCwFRZaxWo3kz8STch5RqMwLyJOEiptkgLs5fh0N4Kz3LKTvanANqT
	 z6El1syvt4XeGCTrif/nhPRuMe5RcLSh1jwlnX/RFzPW+waC0xzA/zLRVQZe6b/Y6+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
	b=vaEv4W692szjUWbQB5qAXqeHmm14hn+PNZ8+fDDRD9Ags/nFtY7J9Lcdhxd8g6X0gQpP
	 kZu4UqNAa0kWnied+rdkHF6qZnqiwtD4uvhz9HgumzRZ9TOeTyyMVTUBfBC3qyWBjSPNm
	 6LVQ0YN094WjmRoD8KqGxH0BesPPuL5+zu7SkrRPqHfWssXWEaY5CKfxBBeWodZYpgC5q
	 Q8OvT4OiGSGfhkMs2ktAMtzI4OVWgNTMhSanNyAtAxRFwH07zrZcEMfYy7+BF0dt/REJ4
	 hmyJK64dNZqXcNU0ERAT4sL4FWq8xqfSV69NpC1M86W/fxIZVJ9PQjGRIs/uufYN1og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoZeDTbs;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64DD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SoZeDTbs
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0d66a36d5so9493025ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798522389; x=1799127189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
        b=SoZeDTbsBUiFW9DT2mWVMXzWfPpblkIgoY+JfQh59Z8BRUNc+MboiNo7JmcvW8pjVF
         5dawpc9gGkYX/qajX48PJJl2VsAcQ59mC/NhojVcPAO1meNAyGVTXHfNuhKjjJESaRnN
         aNcVzk88XheZoqgyfZmhLZMXnVIktUAjyFP71nZbIN2AuWHhQ6hMev1sqjgXu0XZ33eU
         +RSQ8+Q6MHZJIWWiCesMEBI0//5LsQAnerclqaBZICrj2Rt3r3pnj0vigLjlSTapHgN8
         gt3kxKuB9ry7EHrTTwksquO3poNUjk9ou03YdV4EqNIKwDTAIr0zJ4hrtoul/k3fYwJM
         2Fng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798522389; x=1799127189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VG1vlCfjAJ5Twum8kkiwMDnJ4Z8xxe4t6p5HC/Ydpt4=;
        b=WZ6pdA0feoRQmMnxPAjGSb3j0gLEK82dYLTHnRmLVEpCjvsMMCLTuD57pXN/M8fHbu
         aOi0mq7W0sIIbAuM+j/oa8zGen/25HVWRedOwJWun++IkZxHLLKeRB1KVAXp4wMCVlVe
         kmNVZRTajWREbM/WtZVam1QYLbWtiGJLF5PJWE3FpUCu7N5FnGSDh02VUUm8X9yxsxIp
         YWQL/Fuej17OBRTznfj7bcOIzq8xW1cSkt9kKnDmk3NFexhMx1alsBZ6fHFX9Z/mQPVs
         4znO4x7eAAiwfgdaQj96D0ZWdnX76FV/DoEmvIMY/VPYHcMpoj8QCYMNg9YW6/l/da9q
         fN8w==
X-Forwarded-Encrypted: i=1; AL+hErGlvtbW7QZyndbfX5Q2/O91SEBGDL4GhcyS+T9kXmTncvDlJQwaVhm/ZTU/jOmkj+OZnm4gUuIRbESX3YE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5X3Y1o6ZnCGFKEulYc8V9uy7Zxr1RjadBdNcxgwxgOHNBV6tw
	qlEDAfUynFKYiZ0ggvmlCoFzFkcTSUAy8h9tPIrZ3RJrEZxCQ2jpGq38
X-Gm-Gg: AZFdTZciaeGaToP3vSW6Wlj+9P3DrxbyYsuyHAtnxnntXx1RllkXgLNyP5ZsctYspif
	T/Mj+uHDA0S5IPazn4NFDBMrqCvaZhyPGNvaIDh4h413SON1ggs5IWXR38ZjR+C22z5l29+dgF6
	/pMw+ydB+Xl5GOkUIlPzmgbQKjk2sxXelK8+C3RUw2DtRiTN1uJaYwG8mrfJAhjQGIJEaZoMGt8
	mpLNn591RbkKHgSN8aG7OsM3kutNb4OhSBjwYZri2FFdejFsVfEffKqAnwmosmL6shUibI69Vo6
	yzgqPZOX5RT0es+2ZmIhM02ELNFu50x0MhHVXAHgv9zCOw2rkEbqZV9TVU2ddbaWkCpILp9BLzr
	mz+KNgXNz/YXGpObVjHI/q+lrdrmGeAY53/Pufrxme9xR4vMdKOryGgXC238Kx7UVAYpcH3KCky
	ut+IZzTkGCCFCyNmK60T7bLvudEDSfBBWsb7qD/p4Puf4xcM086IlbSigIUX9rzKeOndpIXztXB
	Qrw9KiX2DiFAtV0nSCDGFjCAV0JL96dxxLGQC3DPEMzilo8hLN9DWeP1OVTlriHXcoDQ5H/SJOe
	svoJnB7cNOoipClOfHNFavKD8fHZJZf5UJYqWylwmgPIu2OsKdV2on1FOEgDPg==
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3bbbaf64feamr30581109a91.2.1798522388957;
        Mon, 28 Dec 2026 21:33:08 -0800 (PST)
Received: from gmail.com ([219.142.237.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm4244547a91.3.2026.12.28.21.33.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 21:33:08 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Hari Chandrakanthan <quic_haric@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] wifi: ath11k: Skip spectral disable command during crash recovery
Date: Tue, 29 Dec 2026 13:32:59 +0800
Message-Id: <20261229053259.48979-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

During hardware restart, ath11k_mac_op_start() holds ar->conf_mutex and
waits up to 10 seconds for ab->reconfigure_complete. However,
ath11k_core_restart() only completes ab->reconfigure_complete after
ath11k_core_reconfigure_on_crash() returns, and that path calls
ath11k_spectral_deinit(), which takes ar->conf_mutex to send a spectral
disable WMI command:

  ath11k_mac_op_start              ath11k_core_restart
  -------------------              -------------------
  mutex_lock(&ar->conf_mutex)
  ath11k_mac_wait_reconfigure()
    wait_for_completion_timeout(
        &ab->reconfigure_complete)
                                   ath11k_core_reconfigure_on_crash()
                                     ath11k_spectral_deinit()
                                       mutex_lock(&ar->conf_mutex)
                                   complete_all(&ab->reconfigure_complete)

During crash recovery the firmware has already been reset and
ath11k_core_halt() has cleared ar->arvifs, so sending a spectral
disable WMI command is unnecessary. Pass a fw_reset flag to
ath11k_spectral_deinit() and skip taking ar->conf_mutex and calling
ath11k_spectral_scan_config() during crash recovery. Leave sp->mode
untouched under sp->lock (it is protected by ar->conf_mutex,
ath11k_spectral_get_mode() already returns ATH11K_SPECTRAL_DISABLED
once sp->enabled is cleared, and ath11k_spectral_init() resets
sp->mode before re-enabling).

Fixes: 161c64de239c ("ath11k: disable spectral scan during spectral deinit")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/net/wireless/ath/ath11k/core.c     | 11 ++++++++---
 drivers/net/wireless/ath/ath11k/spectral.c | 18 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/spectral.h |  4 ++--
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..a17856886553 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2070,7 +2070,7 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 	return 0;
 
 err_spectral_unregister:
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 err_thermal_unregister:
 	ath11k_thermal_unregister(ab);
 err_mac_unregister:
@@ -2121,7 +2121,7 @@ static void ath11k_core_pdev_suspend_target(struct ath11k_base *ab)
 static void ath11k_core_pdev_destroy(struct ath11k_base *ab)
 {
 	ath11k_cfr_deinit(ab);
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 	ath11k_thermal_unregister(ab);
 	ath11k_mac_unregister(ab);
 	ath11k_core_pdev_suspend_target(ab);
@@ -2336,7 +2336,12 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_thermal_unregister(ab);
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
-	ath11k_spectral_deinit(ab);
+	/*
+	 * The firmware has been reset and has no spectral state to clear.
+	 * Sending a disable command would take ar->conf_mutex, which
+	 * ath11k_mac_op_start() holds while waiting for recovery to finish.
+	 */
+	ath11k_spectral_deinit(ab, true);
 	ath11k_ce_cleanup_pipes(ab);
 	ath11k_wmi_detach(ab);
 	ath11k_dp_pdev_reo_cleanup(ab);
diff --git a/drivers/net/wireless/ath/ath11k/spectral.c b/drivers/net/wireless/ath/ath11k/spectral.c
index 03af39071839..e01cda7f1f8f 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.c
+++ b/drivers/net/wireless/ath/ath11k/spectral.c
@@ -897,7 +897,13 @@ void ath11k_spectral_reset_buffer(struct ath11k *ar)
 		relay_reset(ar->spectral.rfs_scan);
 }
 
-void ath11k_spectral_deinit(struct ath11k_base *ab)
+/**
+ * ath11k_spectral_deinit() - tear down spectral support
+ * @ab: the ath11k base
+ * @fw_reset: true during crash recovery when the firmware has already been
+ *	reset and must not be sent a disable WMI command
+ */
+void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset)
 {
 	struct ath11k *ar;
 	struct ath11k_spectral *sp;
@@ -910,9 +916,11 @@ void ath11k_spectral_deinit(struct ath11k_base *ab)
 		if (!sp->enabled)
 			continue;
 
-		mutex_lock(&ar->conf_mutex);
-		ath11k_spectral_scan_config(ar, ATH11K_SPECTRAL_DISABLED);
-		mutex_unlock(&ar->conf_mutex);
+		if (!fw_reset) {
+			mutex_lock(&ar->conf_mutex);
+			ath11k_spectral_scan_config(ar, ATH11K_SPECTRAL_DISABLED);
+			mutex_unlock(&ar->conf_mutex);
+		}
 
 		spin_lock_bh(&sp->lock);
 		sp->enabled = false;
@@ -1034,7 +1042,7 @@ int ath11k_spectral_init(struct ath11k_base *ab)
 	return 0;
 
 deinit:
-	ath11k_spectral_deinit(ab);
+	ath11k_spectral_deinit(ab, false);
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/spectral.h b/drivers/net/wireless/ath/ath11k/spectral.h
index b582f2c36c08..5c85c80692d0 100644
--- a/drivers/net/wireless/ath/ath11k/spectral.h
+++ b/drivers/net/wireless/ath/ath11k/spectral.h
@@ -42,7 +42,7 @@ struct ath11k_spectral {
 #ifdef CONFIG_ATH11K_SPECTRAL
 
 int ath11k_spectral_init(struct ath11k_base *ab);
-void ath11k_spectral_deinit(struct ath11k_base *ab);
+void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset);
 int ath11k_spectral_vif_stop(struct ath11k_vif *arvif);
 void ath11k_spectral_reset_buffer(struct ath11k *ar);
 enum ath11k_spectral_mode ath11k_spectral_get_mode(struct ath11k *ar);
@@ -55,7 +55,7 @@ static inline int ath11k_spectral_init(struct ath11k_base *ab)
 	return 0;
 }
 
-static inline void ath11k_spectral_deinit(struct ath11k_base *ab)
+static inline void ath11k_spectral_deinit(struct ath11k_base *ab, bool fw_reset)
 {
 }
 
-- 
2.34.1

