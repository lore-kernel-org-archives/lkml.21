Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976511;
	b=p3wd2OmXpvSO0/ZjoenXq7TMQEAuxkvhOv6gN6KyeiBoMuzCZ77SccI/tSmFDVtWBOrm
	 EbIQ//oEdbVZ3DccRtpLe6OKJ1G7MNWzJyx4ylYZvAOWZ8t5tQ3Rmnc3JFACzmdd4Mj+1
	 eduNo2Zuyu7OxALf+uVQvb9WBsEIGaPDktvnYF7DDtPv9r6j/pCRujhvvfOu31+3BipqS
	 NrjVMrV1+Hx2pul66qfv3e7UDvGBcj8XJ8VAjaLm0Slr6OTOgAd1xkgWlh/+VtSjFPQyM
	 KeYxBcId7FUGJ5StKbAie+tXMzn/6cBMBOqLc6ndo6OfB7SZuyBYyQtewUQ+wNBaqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
	b=e4OnSjzMuueDWzQfgB6OTwC5ZrewCtpmfF1316HTLisxKRk+W4E7sZwhvXzMv1s7oO81
	 DScIdIzUdcf12u4Yy5swv0XqgxeFxX2bxUk0AdZQnz24/SQn84Fmv/LBm3pwb0biekIZd
	 7jSkg67oWLsRh9DRDZZVXUW2isf6fc4PM/ziH4fPN0bA6bP7XrzAk7OIfHqIu0BI5O+CK
	 J87Xoy0c/rMTUOizY6zOsg3sq8L7wNTEx+Bk054WYLk51jbCPqngcnZZAY5ghk3s9Unuj
	 rhpI8AW5BFiPymVAd8poPWv03csynzLc3VwbsAcPPbBguKSi9HZ6OEndA4FyJp1EZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Zn5Cg30z;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDB7606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDB7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Zn5Cg30z
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1719400a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976510; x=1798581310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
        b=Zn5Cg30zO5DCEUDGPSboT+hZapwqbk2+Dq+AoVV4K7wkVee0lttyVhY7OsLMqDdJ6R
         973dmVEfV27b9Shr3eKKLJYcxZ3LTN0+whuluk5WTDUNJwcVj/SZpORQJp6ezC0TU9ev
         fFW7Xuz0Qmvxpdp8BzWA4WtW6bMpgaMJ0n9Cpyv9wzj4CPRY6/pv62KsFDRsYyt5XjD5
         cZm56axDXlyciJALPm5lxN7nXPgdJn7HOVfAde3nRO0Z0tA10yzU+oNMWVYjYb/b2dup
         FAYN5ClngHcNgNS4JSNl6JIbpJL7kAEud3K9B1k7rR3DWwuOPIXHBALch8+kMfLT53FQ
         sEKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976510; x=1798581310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
        b=VeJMqFXFeLDsJZFeH/na4WMWgDgk9pv5ar+mgl/Gz48pvuMOG/DXeo7LhNVvpBSpMa
         OjSwZ4i5YsY39KJRjmO3AnYLT2mCFceaIDaTiy3MW0qgvfvla77AtQavlllRf2ieZGk0
         tan+ZF5tsmJdcUYWbYRBuccVIKHs3kWcKWpCHT6288sUbFo9E5UyFZEA3csVd1ZLENUv
         fKvN95GUgNMV7zo5wbqiLYnUDyyz4scnYQmAylciPyGTCEfgOvVXu2UzIWqtr0w9ZqM9
         8obiphWmzrEG16czOA9lgc4bY9WLZLOzkAOqnqZ8kFnsTpS6LEEuQ41DuJyDz1u4Qpw4
         t63A==
X-Forwarded-Encrypted: i=1; AL+hErGsMV8lqHGBPMj4bslB/Dyf4vunr7We5YwLoFG+U3jL53n/XDuSDX0H67Co+8y1kPqZ8mf98tRD1liQX3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3My5zgHgD6r4u/VsvSaZVHZ+U5sHtGOcJvrv15sAawrZaT4y+
	lA9mcvJAZXImWr4lqIyxjlp62mFEI1ktKfTDLsuq7OQwA8ee8eKs/UF/SsTvFnZbIQ==
X-Gm-Gg: AZFdTZfJzKKYPugYaMd1ppnpKKyBAgwA6Y/58qHLhDR+HZuLymiEnHRyPRDT2aak9RP
	AziGojmUehq7gyVWKuif0jNZEqxHzlzhlw4X7SfEazuCywsEmjy1aXZm3hX+Bp139XRrGvNFnGe
	rBYfSlU8MNYJ2Q0DWya4kLHmFs46/qsuqhqsRagTLGziFy3OSWzDyo0erIdq5mgOxzpmge43x9l
	dx4uhfT6QIkkeL524ymj49Vo8Tan3Fyt93Qix8GivchSpMJUCjuXF5qInB8Q5BKuHp4jsZ7DqC4
	oobRoUSgqcIrGDpcFnLIkNUXYjmlEcACshAhTAvXWQgGTcld/2TdenASXZcMJfwrOIRaIu6uvyY
	3SIWrRZiTTy/TMBXbQDraIctBJqONjAU3XDFAJtj1gwdkfi5e7UcRXfunM6jJpR3rj/afdvAqB5
	O1AGh+LJBdyN/3CE0UVb5LIewZfp6fxIguqZr7id2V/8IqhOURKoSkp+Y6YSl07RYCWMqZkxXG7
	TQNgXw2RBER7ZtLRLSHEJ0+tL/WOFIYKZskJ1oRHTz9HVIRoCaXvtdxv5ztMLT5KaKz3qHQ1kQV
	rY0w3wuEV7RJXpYUgpbwDwxy6j30wfv7ZkjcyCTAmn0JUlEK2CbV9qycbvfPiMTxwp2s1lwAS91
	tWJw5TRo1dZTrmufBPbFOjP+dHJ/APXKNFEftqbSnOrT2zkkyd63jTHamOuAZQJ3OnD5DbIHa52
	5EerXvNBhaHCHuUJXmViKUcEpv9IJoVLW5Zydl9bo/GIJpqZM0koz/NQsjz58EVOYsbKhmJaQs3
	r2zn3IxkGN3qCroaXd78rPOPYXXm82FzvbsWGouIG3QDx1+NluOSX9cRF2x0am8+Hc931gwAHMq
	KRDpwTWFllyGbcm2c1JdITmqwrlnS8g=
X-Received: by 2002:a05:6402:2353:b0:6c3:4ef2:dade with SMTP id 4fb4d7f45d1cf-6d2ff5e4c51mr2045269a12.13.1797976509873;
        Tue, 22 Dec 2026 13:55:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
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
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 05/15] wifi: ath11k: hold back WMI commands while the firmware restarts
Date: Tue, 22 Dec 2026 22:54:47 +0100
Message-ID: <20261222215457.2646267-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_core_restart() brings the firmware up outside mac80211's restart,
so cfg80211 operations keep sending WMI commands while the HTC services
reconnect and before the firmware reports ready. These commands crash
the restarting firmware again, and recovery then fails on the unified
ready timeout:

  ath11k c000000.wifi: failed to receive wmi unified ready event: -110
  ath11k c000000.wifi: failed to reconfigure driver on crash recovery

With iw setting the RTS threshold in a loop from the moment the firmware
stops, the firmware crashed 15, 15 and 11 times on three triggers
before recovery succeeded. With this patch it crashed once per trigger
(5 of 5).

Return -ESHUTDOWN for commands from outside the restart worker while
ATH11K_FLAG_RECOVERY is set. mac80211 replays the configuration when the
driver restarts the hardware. Test the flag on every try of the send
loop, not only on entry: a command that already waits for a WMI credit
or a CE descriptor when the firmware crashes would otherwise be sent once
the restart worker's own commands free one. Wake the waiters for CE
descriptors in ath11k_core_pre_reconfigure_recovery(), as it already
does for credits, so they return when the recovery starts.

On targets that do not restart the firmware after the cold boot
calibration, the QMI FW_READY handler clears the flag also during a
recovery, while the restart worker is still bringing the firmware up.
Clear it there only on the first boot.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c |  2 ++
 drivers/net/wireless/ath/ath11k/qmi.c  |  2 +-
 drivers/net/wireless/ath/ath11k/wmi.c  | 21 +++++++++++++++++++--
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 844199edda2d2..d5212895ab924 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2464,6 +2464,8 @@ void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 	}
 
 	wake_up(&ab->wmi_ab.tx_credits_wq);
+	for (i = 0; i < ARRAY_SIZE(ab->wmi_ab.wmi); i++)
+		wake_up(&ab->wmi_ab.wmi[i].tx_ce_desc_wq);
 	wake_up(&ab->peer_mapping_wq);
 
 	reinit_completion(&ab->driver_recovery);
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index a176e6498ec92..aee32aec8732b 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3291,10 +3291,10 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 			if (ab->hw_params.cbcal_restart_fw)
 				break;
 
-			clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 			if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags)) {
 				clear_bit(ATH11K_FLAG_CRASH_FLUSH,
 					  &ab->dev_flags);
+				clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 				ret = ath11k_core_qmi_firmware_ready(ab);
 				if (ret) {
 					set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 5f2412982229d..82b8481ba8186 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -303,6 +303,17 @@ static int ath11k_wmi_cmd_send_nowait(struct ath11k_pdev_wmi *wmi, struct sk_buf
 	return ret;
 }
 
+/*
+ * While the firmware restarts, only the restart work talks to it.
+ * Tested on every try, so that a sender which already waits for a
+ * credit or a CE descriptor when the firmware crashes is held back too.
+ */
+static bool ath11k_wmi_cmd_held_back(struct ath11k_base *ab)
+{
+	return test_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags) &&
+	       current_work() != &ab->restart_work;
+}
+
 int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 			u32 cmd_id)
 {
@@ -314,7 +325,10 @@ int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 
 	if (ab->hw_params.credit_flow) {
 		wait_event_timeout(wmi_ab->tx_credits_wq, ({
-			ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
+			if (ath11k_wmi_cmd_held_back(ab))
+				ret = -ESHUTDOWN;
+			else
+				ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
 
 			if (ret && test_bit(ATH11K_FLAG_CRASH_FLUSH,
 					    &wmi_ab->ab->dev_flags))
@@ -324,7 +338,10 @@ int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 			}), WMI_SEND_TIMEOUT_HZ);
 	} else {
 		wait_event_timeout(wmi->tx_ce_desc_wq, ({
-			ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
+			if (ath11k_wmi_cmd_held_back(ab))
+				ret = -ESHUTDOWN;
+			else
+				ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
 
 			if (ret && test_bit(ATH11K_FLAG_CRASH_FLUSH,
 					    &wmi_ab->ab->dev_flags))
-- 
2.53.0

