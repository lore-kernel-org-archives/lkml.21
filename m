Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191770;
	b=HLiHPUvbouiJgmoX4/gyZNpbAtMJPT81TsmZ6GnfPyobUx40SBkuHGoZcNOPmaHJbd7Y
	 DwBjpCO6/iAthbkOEsoqAR4FI+nZhoKn5r/hci8h0r8KR4bdQ2qI/PqAFuIhcrRy5NfAb
	 nQRqZSZiWJmIz7mG8pvcS94xW9bxD5rSNscMs0NbRiYjEVlgL8Kag4hYGao2eHmo5ZNMS
	 9aTJ4efElkZM54P+WI1hLhdGyUPj4N1cm9yNkqJFuEY5q8UHCDpsjbu2EAi1RLZHNfXzz
	 ksdrdR01lQOnhJU9G6PNyJQfMm5xSJVs5rTa0EbVgtts1+xAVrTmALuZusg8l1IPCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
	b=TEa8QPdJ1t03lK8IHZ/8cwXMcyQLqNMuJroHPn7M2Ldpxr1WRp8HmQb4A2PJUvNMe6e6
	 Bi7c2038SqsfS7B4DqyUFIFXph8IeBnxTGv1g49RuZMUQWNtSFnsMIFSjtL4bJqL3JToc
	 RKUfdvEkHPgDNIZE04pd/9ztjVePhjzKcxXIy5nKpGknE+A+tf9dqc78FlBpqEwZaOv/y
	 v+VrntrY2Sc5O2vQTPg3SD7lEjBF/2HDTp8z+JUy2mGURSaFuzuaHjTtkszQ5kcRlMTG2
	 FNIGbSjpi7tZ3LtoCsjbeH86kGtiLafN84PPnDrJc7Fdw6yVgABSfPn8kZKlWk+9GqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbCiIAxJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvbNkoyS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFDE606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFDE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbCiIAxJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvbNkoyS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4sG3932933
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=; b=BbCiIAxJJ1NC9V7N
	A3iGl1uSnCilo4Ys8auhGtssAJW7gcqO4Bi3DW3V67R7Kyi1vsdekfDZLgPwPTJz
	8nUSxUO+pBG3gv33TbbhyQQxhiiB/fvQBE4j4ior6rkxOu5K7J2Mpz6IcE5Qtels
	pkfRirHYp8NSkC2N90tLuXwenc635emjrzp01dztVAsy+atKm+TNx5YzE2bA3LEg
	SiEo1nkUZQ8kvAT6irUbMyP5qg6kQZCsCdxPPHowq6NGvdJZB5soNQl1yyfD/1KF
	5X33keydKNSRjajQJ2b0VplEHp8sikkDWR78oBsh8raBAeHCGRL0UhQswqXWR9jT
	GyCXmA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2dhf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:29 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so14201190eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191769; x=1796796569; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
        b=CvbNkoySjXr0IJSCvhU+cD0yjx0Qr01L+dcgfLfQo6zQc8/w+FRLZRREn/Ubrgs8kl
         8Ntt0fqum0DUY2TRuzpVZX+eYENM/uKN9kxm0EUiHfzOfWpCNIWtgcL3Bf+ICCNrbXEu
         wsFgwW3QurAv5K2jtg//zqzDb9Yb2NF//IJnLUXVh3WR2IdEtA1eZLCEzHVB+PMQMwvN
         lcn2vpuoORPt1PjhyVfvBZmXns7QvkmuWdCynxxA8IktQe/Zye/zo+/JFcSS2oOUS5ZH
         Sh2VZZdGB492avhW/P7hHYvMtz4rB6W+ocsOhCbhoRXD7cMUBNudziR87lfbCcJlGIuR
         t0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191769; x=1796796569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
        b=xFr3z9t3OoH2JlbHVgZGhyuD7qR0MBXLhZaPElZ3vhExxpnV6wo7+g+tVyWkhjts3Z
         7FGky3ZuvvgVLqlG1fs5QwrtlqkPQCZsSat53nOVuu1ZMVETn8A2dQ6uwvEssWXvz0nk
         EUdrxHzy9czyelsVxZBeqJHLmIiTTWQDRpdbN003yrzd97ErNdRb9ecW7yOHYD3e0Oct
         Pba79mcFjCwb+I7iS5+P0WdZogV2IEAw3PpoYT4K3HMZpSjT/t/3yhVBrENq+zTMsJUZ
         ViL7y4aSnjDNbduL5JcAlUIBN6SsDJ8M8kFa+n+1n5cG5AkZ5RJQuhUNc/qsEMQIqvm8
         3hNg==
X-Forwarded-Encrypted: i=1; AL+hErH5QO74v9l4RXqIqYIvoClZfULr18PSmI44ZnKwyuxk/OvXBTzzsX+A9iLGWDbtHR1XmmVcYMz7Tg79ggY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MitIG4YIYq/RMnsCWgbWcT2P56pDyVIYb3BGgbLwYzvEOJlyO
	rqJCpetMlmlfp952cQh670vxMxwroZhVFkNhXHJwtm//uH5/G1a/ZZSDqL7mUFD1yv0hpDldhTm
	Z0v03OlXHlb/RwIule18KC1GL6I5/+lCZTtm3t629twkWCK2Nz1ZCN23iPLBFeJ3N7N0=
X-Gm-Gg: AZFdTZe14kArq4yzJPwwhplCKK0Ws6NRABuzIggd3uQXF3oJgfe+NZMEaXmJDoZKurK
	qdrl6lo90HMHfrwGGSgdb8NNmLGTOhNTuZDBZV+/KalfO5pWrTrOmEZbeLOBaM0a558wN/zBF21
	9DgN0UoBKflEPBQM0UNp438MnGr+eTznGZp50GDIKhCCkck3wWtZg0gIKuuYEMVSaVzSa3VTkun
	71KV1/z8mPfYdJIhRM/8nnpPMHq9mxr2PWfeKaUW7SXDd+kMj3LY3G1uAVuS/AXQV9V1aRkTqMz
	k6XyJMKp8rgcXvlWkms9citGi9yGnWCZsZsdO6f0ltXiFjkYkCnpecTUU/pRfT2fj+saa3TZX/N
	bHPKMtK49JcVvkHGNVyLIQPHna1oIiyFQeCPHt66nax7iUMeZKqi/sNq1JEX36ROtH2AwI9KvqX
	lUcBk8gjmiR4EEK31DAQ2V2FS6
X-Received: by 2002:a05:7300:cc9c:b0:386:a217:aade with SMTP id 5a478bee46e88-386a217e7cemr33123530eec.29.1796191768975;
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
X-Received: by 2002:a05:7300:cc9c:b0:386:a217:aade with SMTP id 5a478bee46e88-386a217e7cemr33123498eec.29.1796191768216;
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:13 -0800
Subject: [PATCH ath-next v5 04/12] wifi: ath10k: wake blocked waiters when
 entering WEDGED state
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=4095;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=AP+YxEaqhAd+NVDmpTVSzerGv4dD3VdqTf/keQwcs/0=;
 b=/bnScMnsEZjyCn8x1qq63Gt00N2N1HEgFpeUde+DDpKqAHFbR1cbLycdP92yqHsCBM/Guwgj9
 9Yt2x8NdLxvBy+prBCJUQaQZuYg6BCIdCIql2qvUCTXRYzimhur4RWq
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX9EiBognWZgPO
 63vTJ7bLmcXoIEB1X8gktvvx28/5v7J8cgFSAtZqQWKty5hFDiIvmTD2zpFqsYdsqzAKM6ER6xy
 Elyf1X1EWblCWing8k8C2tcfGQE/q98=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fb619 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6QK6Bl5UZFK8huMW9Y4A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: ttk8WLabf6P3TtdftFfe-0ynkKsm9xtc
X-Proofpoint-ORIG-GUID: ttk8WLabf6P3TtdftFfe-0ynkKsm9xtc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX2/J/4avADTpj
 jrHy7+9LiHV972b9T0IVx1owy9YgF13wKDsF/S+GfKhW6uzuwhLppU9Q1zepAGInvJe+j5F7YXD
 CN0sV2KmU/3DOTRyrfUED0SltPla7oLgaVinGE0vGkF5MaLsiV+Hwhtiq1rmt58dxLJCorrxMfk
 4zD+sZoG3K2y3iZRiiBzyu42Rgs8Snfd30ND+k/rQ7q7QTvNlVHbHBDltngbbp+KP7fdNP7guZS
 NftB6Dpf90Twt8DNZsFZfQq1IAWhnkbiZXfdficerlBAQUivS0Zhv0F+NRNO7WfLOXNx02Q2MW6
 gIIVjkYRcqg3ATbqn4HJWcKD8Uc7RXul6tY701YkOvtROIpBRHIWzayqDY/Fu7WF9e0adSDsY/D
 Xqzt/x96QMCUDHuc0B6NpfGjlH19BuQt1YdrxgUfcg8Gjlvqf0Y+oiBgHs53aH4qmjWnYo5rQJA
 HJD1YmiOVo4TuIYTwTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Commit c256a94d1b1b ("wifi: ath10k: shutdown driver when
hardware is unreliable") added a fail-count based transition
to ATH10K_STATE_WEDGED after repeated recovery failures.

When recovery starts, ath10k_core_restart() sets
ATH10K_FLAG_CRASH_FLUSH and wakes waiters already blocked at
the time the failure is detected. However, additional waits
may be created later while the recovery attempt is still in
progress.

If recovery ultimately fails and the device transitions to
ATH10K_STATE_WEDGED, those later waiters continue sleeping
until their individual timeouts expire even though no further
progress is possible.

On suspend/resume, these extra wait timeouts consume watchdog
budget. Crash logs show cases where one or two such timeouts
are enough to cause the suspend watchdog to fire before the
driver finishes shutting down.

Apply the same CRASH_FLUSH, queue-stop and waiter wakeup
handling when entering ATH10K_STATE_WEDGED so blocked callers
fail immediately once the driver gives up.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: c256a94d1b1b ("wifi: ath10k: shutdown driver when hardware is unreliable")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 43 +++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index b617066df652..e907ca1aed3e 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2533,6 +2533,32 @@ static int ath10k_init_hw_params(struct ath10k *ar)
 	return 0;
 }
 
+static void ath10k_core_wake_all_waiters(struct ath10k *ar)
+{
+	complete(&ar->scan.started);
+	complete(&ar->scan.completed);
+	complete(&ar->scan.on_channel);
+	complete(&ar->offchan_tx_completed);
+	complete(&ar->install_key_done);
+	complete(&ar->vdev_setup_done);
+	complete(&ar->vdev_delete_done);
+	complete(&ar->thermal.wmi_sync);
+	complete(&ar->bss_survey_done);
+	wake_up(&ar->htt.empty_tx_wq);
+	wake_up(&ar->wmi.tx_credits_wq);
+	wake_up(&ar->peer_mapping_wq);
+}
+
+static void ath10k_core_enter_wedged(struct ath10k *ar)
+{
+	ar->state = ATH10K_STATE_WEDGED;
+
+	set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
+
+	ieee80211_stop_queues(ar->hw);
+	ath10k_core_wake_all_waiters(ar);
+}
+
 static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
 	struct ath10k *ar = container_of(work, struct ath10k,
@@ -2547,7 +2573,7 @@ static void ath10k_core_recovery_check_work(struct work_struct *work)
 
 	ath10k_err(ar, "recovery did not complete in %u ms, will shutdown driver!\n",
 		   jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
-	ar->state = ATH10K_STATE_WEDGED;
+	ath10k_core_enter_wedged(ar);
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
@@ -2608,18 +2634,7 @@ static void ath10k_core_restart(struct work_struct *work)
 
 	ieee80211_stop_queues(ar->hw);
 	ath10k_drain_tx(ar);
-	complete(&ar->scan.started);
-	complete(&ar->scan.completed);
-	complete(&ar->scan.on_channel);
-	complete(&ar->offchan_tx_completed);
-	complete(&ar->install_key_done);
-	complete(&ar->vdev_setup_done);
-	complete(&ar->vdev_delete_done);
-	complete(&ar->thermal.wmi_sync);
-	complete(&ar->bss_survey_done);
-	wake_up(&ar->htt.empty_tx_wq);
-	wake_up(&ar->wmi.tx_credits_wq);
-	wake_up(&ar->peer_mapping_wq);
+	ath10k_core_wake_all_waiters(ar);
 
 	/* TODO: We can have one instance of cancelling coverage_class_work by
 	 * moving it to ath10k_halt(), so that both stop() and restart() would
@@ -2650,7 +2665,7 @@ static void ath10k_core_restart(struct work_struct *work)
 		/* hw restart might be requested from multiple places */
 		break;
 	case ATH10K_STATE_RESTARTED:
-		ar->state = ATH10K_STATE_WEDGED;
+		ath10k_core_enter_wedged(ar);
 		fallthrough;
 	case ATH10K_STATE_WEDGED:
 		ath10k_warn(ar, "device is wedged, will not restart\n");

-- 
2.34.1

