Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976505;
	b=KHvTIbr1XrXwp+fgumnw7pL+O4IOedSHIng38uRBXvo5Q53kxg7Yp1z224U3stzWHPMJ
	 aeSAclcTUFKDnUyRt9HzwQLaA8+EoWeUnDeupBVs5GrQJz8wiwtAHudPMG8XY3AJ64ltH
	 Gv6KsAi9diCO2aMoJDnaFSofChx927zkJ2pFzC3Gkrok1JKnbY+vhGVt2atMpv2ghZBzu
	 4fV+B1T09q2JrG5wq02hGTEOIcWQBKmGmz68R4DIKTWTU5egovGF1j4m1Z6lEMKQxq3ym
	 dM+6koFT3JjmnEE2ZdQc5WAn2tZtL0iHyo8wzzdcRSJzbeLkXyFemeCkiwoW7Zmgxow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
	b=S+mAxuni+fS9UAvWstXOc1kCRiJDeGHFxBGKeCmmptlcRqcUxiqiavfUk9K/1zpaaKj9
	 lCnSqGG44kEB+gySXKUOMkbJ8ofZL87A4Y60PxCD4aOpBi1IipwmccC9Ifrum/lsVw+LB
	 rBrbQJOYped+Au3axKwNJot+w7kDMjKU1kWFpkfbpdS+3gqBl8xdGs/y6z1jtx+gAIkV9
	 NV6STXUvzwugvxDjX84shmLo7xZ6ut0Fnym8VSrK52Ue9rfgdML/7COIqiFhEMLIGFD0u
	 B3TaU/VYF70LmFwNyVYHAN96nj0YEF9m3EFjWYxumieXmZUuJfkp426yQ5hE+YqCEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cMC1eERT;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5913606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5913606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cMC1eERT
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2238450a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976503; x=1798581303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
        b=cMC1eERToX8L7bRuW7eIdk94uD8y8iHM3Mu1cwYFR+slqpH81f0QFCXIowvPFvEF4s
         93+dN6KOvWOGRmO5o0kPQOU9Y91jyAplca6Ro08VCjqrwFLxrnLNn09NgxTMQwYNhUF1
         tkWeas4lSk9co8RHjCLdg8o6pkR07xaKPm0P33/p6upW+jWZsNKPFN2fGJiOpQGel7sc
         aUBvb/BMiY5fJ3cAsTM4riXCrDnNqzBqjpFb/2rgqgsWldRDCr+oePGXDGb089X5y0o9
         e3+yQIHxBqLUAUSAxZVSbI4eIkQ0acqWVVkVBJ7aZo1ek6k9TqXK/PMyAqgyiCHZmN1+
         506A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976503; x=1798581303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5ddTZNX36qn//rZAK2Vn8SOoMhc+SWGHIYQSqBMRBE=;
        b=VKd5O2TVMijYzNVZnGpAJ7EreyQDBRnUu8dmUJNBA+z1sPmb/GNVKvNsAr1oE2cDTS
         aW909XXgStM9Y8q4HxIXQlPJCgD6cQjlDVZSxHCykK2jx5k/mvN9rS6UB5KwKFLxJkPF
         bfacPEsS4EVR8MwXUZgj0JtEKUW4aUfb/vCAQXn7A9rJ9etQZLdXRk1f4jM0XscsI688
         1/3zejvd6g22kiNP9bVxF4YpdFnG4IjkUV+JRnLA/u3Xr7Os5geBypxIg3XCkwcIvHoe
         r5g21xDw9MDPBHPyAFajp0TWO1qTxfsUkSVlvkBQiH5+Nzf4qMw4xn+bseny1a9jBf0x
         rugA==
X-Forwarded-Encrypted: i=1; AL+hErFiDkcheOPC1RvbdPX0FdJzx3oiIGqryiUnfeNFn3vJa8fO60SWpaT4oOZ4E+JWO+H9XBwWnE3b1s/qamo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+EKWiICqoM22AqUIGAShdazRHBPNBOL0IqQQx5jZ2x08Up9ti
	H82e1QUysPclAFovr+1GnHMUICOjXJB8L9IPWPPH52LhPIqZynkCKPf70GChwnxufQ==
X-Gm-Gg: AZFdTZcGCTS55n7msmaaCLUshTnRLy2LzNoQ93RnHBvcyTvxsVPawKbb7ZhwNfWa9nX
	ShZU9mvO430bgj/AdQe7HaEbWUK2jPSD5PqT4BQvpk+yTl3fp5ImzQUZHaJzMOha5+UMFepCKpE
	f+snHTb8ToMA+fTl8WE7Tp+VaVRsnMFUnK4oOITB46Vmk1TezYbaZD4htfpDjOXrIrR27w/PxQw
	L0DybePi+VDXmWSHLT96KGjjiRHuDjMWMPE1jtXzYHsQRKZtCLaeQFKPTUE1GnVtiNKSAnHS5eE
	I2Eouv3M6/yBEV5da1Fih+OXu43Qa56Enl4rKXrOvpI2OH3T4dfpTuRJbCdDOUsXLPaPlbjNa3+
	TvZfHdyO7rlyGlLKFZa5ucXgmPjfObJbI+uqmao6NNUXj3LBOT2kosUVCPSzIqu1G8TqW76I91o
	oCkCbCrgsPmFHErb83A6Sv7cJ7XxwNGXKucchE2TaDhV34U9aMWrp3dJt0hABEwYrY/esQ1X+0A
	OrvQjPftjdwFM3hM69TgAzmoCfQFGedmlyzQkHTjM3Vz802yNp8oUkxPIvvDGwADotp2NLQcPMt
	iMZ6875KdMsk/t1GVDN6UutOY1/OJ6vc65GVathbKuQTTo3pH9rXREG4MsXFqja3DRJG1568E95
	GmUFmNVD7MrhQuLjlXsZVRa8vu3yJf0kkSwH62AmNo0LvfvUp6Xo8rCVzpSM3qpakft9xdoW5Ml
	lHaNLf3K61MRrFT4MW5Xbw22muswSfLThBl3+a8lQMnSsVnTSnpOGLHPtyRb+jhHauaj+WJOjhv
	7dYcKwLT6WuiOC8gAFnifZsmuzvW1wtCVITuCTpg3lC1Djckc1beQUmwgF04r+Fn3dy3fDnYNYV
	RItWhuAbNO+EGKuh7YQBKgBN/WsdGJM=
X-Received: by 2002:a17:906:c142:b0:c52:6be9:86fc with SMTP id a640c23a62f3a-c59e141d814mr354514366b.32.1797976503117;
        Tue, 22 Dec 2026 13:55:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:02 -0800 (PST)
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
Subject: [PATCH ath-next v5 01/15] wifi: ath11k: initialise the CE descriptor waitqueue once per device
Date: Tue, 22 Dec 2026 22:54:43 +0100
Message-ID: <20261222215457.2646267-2-julius@bairaktaris.de>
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

Firmware crash recovery reinitialises tx_ce_desc_wq in
ath11k_connect_pdev_htc_service(), reached through ath11k_core_start()
and ath11k_wmi_connect(), while a WMI command on a device without credit
flow can still sleep on it in ath11k_wmi_cmd_send(). finish_wait() then
unlinks the waiter from the reset list head:

  list_del corruption. prev->next should be ffffffc084293648, but was
  ffffff80075109a8. (prev=ffffff80075109a8)
  WARNING: CPU: 2 PID: 1782 at lib/list_debug.c:62
  __list_del_entry_valid_or_report+0x134/0x174
  CPU: 2 UID: 101 PID: 1782 Comm: hostapd
  Call trace:
   __list_del_entry_valid_or_report+0x134/0x174 (P)
   finish_wait+0x68/0xb8
   ath11k_wmi_cmd_send+0x150/0x2f4 [ath11k]
   ath11k_wmi_vdev_set_param_cmd+0x64/0xd8 [ath11k]
   ath11k_mac_op_bss_info_changed+0xe8/0xf6c [ath11k]
   drv_link_info_changed+0x128/0x180 [mac80211]
   ieee80211_link_info_change_notify+0xe0/0x100 [mac80211]
   ieee80211_change_bss+0x1bc/0x250 [mac80211]
   nl80211_set_bss+0x1a0/0x328 [cfg80211]

Initialise the queues once in ath11k_core_alloc().

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: f951380a6022 ("ath11k: Disabling credit flow for WMI path")
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Tested-by: Florian Maurer <fmaurer@disroot.org> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 5 +++++
 drivers/net/wireless/ath/ath11k/wmi.c  | 1 -
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..767210dcfdbe8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2744,6 +2744,7 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 				      enum ath11k_bus bus)
 {
 	struct ath11k_base *ab;
+	int i;
 
 	ab = kzalloc(sizeof(*ab) + priv_size, GFP_KERNEL);
 	if (!ab)
@@ -2770,6 +2771,10 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 	INIT_LIST_HEAD(&ab->peers);
 	init_waitqueue_head(&ab->peer_mapping_wq);
 	init_waitqueue_head(&ab->wmi_ab.tx_credits_wq);
+
+	for (i = 0; i < ARRAY_SIZE(ab->wmi_ab.wmi); i++)
+		init_waitqueue_head(&ab->wmi_ab.wmi[i].tx_ce_desc_wq);
+
 	init_waitqueue_head(&ab->qmi.cold_boot_waitq);
 	INIT_WORK(&ab->restart_work, ath11k_core_restart);
 	INIT_WORK(&ab->update_11d_work, ath11k_update_11d);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..5f2412982229d 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -9102,7 +9102,6 @@ static int ath11k_connect_pdev_htc_service(struct ath11k_base *ab,
 	ab->wmi_ab.wmi_endpoint_id[pdev_idx] = conn_resp.eid;
 	ab->wmi_ab.wmi[pdev_idx].eid = conn_resp.eid;
 	ab->wmi_ab.max_msg_len[pdev_idx] = conn_resp.max_msg_len;
-	init_waitqueue_head(&ab->wmi_ab.wmi[pdev_idx].tx_ce_desc_wq);
 
 	return 0;
 }
-- 
2.53.0

