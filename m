Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976508;
	b=RLNPOh8TZfEM+HZ9MNzXfroRAeO+KUDR/iE3A/oHVcYDxYsVRQypEcx+lEsFP4bVdCwS
	 +cf4gHDD8gWPXrkBrniS4ujayVaEXRhdEWm/cgYkq/poqRr7Yi06LxCFWaISef1GmsH/4
	 FvzxexC+xCMy+fnWgapGce8y33kcaKDQeES9KQaeHBvn+UHk8uNxo91Y66sBhH8Q3Se/1
	 BhJ49aM4i3mB17rBwkYqZijCm9NEuildKBcKjaLR2n9fB20SRLiNwpBS2S+3eTy9Ddo51
	 rBMHmgAXHdiZDZEFSWE1rMfQNN1YyTZpEL4oohDqRFyYJCrI7Z9YncbAk1VmYcfVhyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nuqFRxROssKZjBEBmW3VN5lNEIjKUAeK1z3L0RXwarc=;
	b=oxkqQKlrt4PD4BH7D9FXeYUk7W43lCEHXxhvIcVv0SA4/n4loXfspNsN7MNplsSU23fM
	 Jp6DE+j/U9YnonWOkgA5Eiw4RK9ONcuFUmQnFLsNRbj2FnVZsYtwYI8l+ynhhiRVhrr5X
	 MzkzChVIPk1T2IFgwJhIJN96ybqmIlNIzv0oJkD5aZwZEbAySMJljB34RMgMKUCw3fEb+
	 awpBFtbr26EWTanHsCM+R+DS4dP51lrAgHuE3Y6ld3NK7XcVsetcxUpAvlrdLEVqHP+4w
	 VVMXT2o09U92/qHqYFKkcXnPgDeqeQ4hdM1Oj4HR0t1aq9Q3EO5YagBeTtsfteUiU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aW2tdxUD;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88908606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88908606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aW2tdxUD
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso769474a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976507; x=1798581307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuqFRxROssKZjBEBmW3VN5lNEIjKUAeK1z3L0RXwarc=;
        b=aW2tdxUD1CpHJoi6kOu1q1/ATBOZ1HaBDPXskAFIrxTGQWuVpMIqY8ZSGGyWo1Fcu6
         MWZfYlQmWYOvaNiOKkOKvbv6cIYSem875KK1f5NhY3asLa+p3K/0kpy1WNsrmcZgQlqx
         9hfvekt30q0Ej3UJwFbXjebPjs8FVAUO5NOJDH2pYPOA7D2Yf7ZxIf0xZ3PHrxQ3psj9
         pGFOKCuaOibVLE0HSBA+qaKoA2Yyr7E+NikNE9oeS9OphjjrtMjVc7aw1z6lCX+sk+vy
         uPBC/qNeGyNXv0UceHQBcRBba9A3UZ1HHWmiHOgn21gnaYbyFUxDDeMmVvhcLM/s5s2H
         IGLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976507; x=1798581307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nuqFRxROssKZjBEBmW3VN5lNEIjKUAeK1z3L0RXwarc=;
        b=CS3SA3TLEt13+gBptLkVF/30ItBm9dUYC/tkfmypAI7S5q6kqQtQMgpSu+pOlNXk9o
         5WhHQvWAXcOVCn7PAaOcuoywCDhdh9tiovpDAPl/t8UzM5bof908/hGvkt+Jq7M9VATF
         5QwmYeWhlo3+MidzO1PRwpF5GeozHdp4yYswjOy3Ga1F5v7XwQYsoAL+aZnR751aOM5D
         5QdVEQ1RR0v3T3eLcEVGKVYlVVdmLh5unDDf8xc2pfhQD0yS4eu4jE6C7astXBCoIgTn
         8AD2oSJhTai4CG6KJPaAEowxdwxW1Qm2cs8AcB3699k3priuxQATn7bL6khEY5LH0B5g
         Qp2Q==
X-Forwarded-Encrypted: i=1; AL+hErFxhT7rlIh3wo2lRxglocDlBgq6wCRYP9RoGs7YPiJd/olJNZ08BGkLaYolyi288JTT+UHErrLYhUj5Y7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1qvb6UcS9/k2+xRdD4qnokDT/rJlWXEegKU23qbCx45eZfio7
	Ni9jJpVRvs709Yu3jOT+Le0Fau8iS89ABiuSLB5OQTwc9KBgqR0jzLkvOB9P84AUrOU9Hdl0HHY
	8txeE37oq
X-Gm-Gg: AZFdTZfkzrusiA55eDq1jsfje7EH95DVMjUy4EYyGqfQkgC5bwsmHDNkkYEqTCOn6IS
	nP2gAmRslQ33wh18o0NTGYRV+XmwJlwI5sHRuY8QrM2MEGvo+tNgctTIY7xZSjpDTN10de/Rr15
	u/DCbSyygOPxA/A4APZ91hX/vC7J6LEwBLPKtYvG2RtTqU9aPpCQ+iQTyhx0EZSWKiCQWL5SBaD
	Fdwstsj2QFHmsMsXVrpfBzk73RRQDhgCVY+ILhD6vuoBRRyfCdmIR2JotIIwH7cSKSO81kqcREv
	HDFmqMKnkHcALyKFybKc3OYQDktLnBCHhku5DVCnOQWbamGR8YiwKH4y1QB8z4nuYDaE7YII2Bf
	KuL4AU2e4O1o2kctNbDxDt2g8I4B4ZB3NOXt5cnvoBp6k2WpHZvdHCwi4NPnVsusf4C9uLR6Elf
	2aiayiSihy27qSw350oG7EIwFMFFWFhUJNxIv5UB/AQqSpBmPkr2HFmmEa9qo/D1wFMGFADxAMY
	na7FPAz1bzZNvb1vZ06Btw2GWFZsG+gaBW1tVqVsuMLaKy0+X3IFYi/gKwESWB+25D42fWwu/TZ
	RwjdGgxxih9oV/fw7B2Y21o7eM3nhwf/WJ802RDEZCtwOlycdRwjusn8q8gRggfzZPGen3F5D2U
	JC4fm2ubXAoRtZJh7qX9mO6XZ1Yi7WuLD5MecZ155R2cwFU3H9FGfuH+RGHi1Zdijs9V6wCDxeI
	93p6Ug9KGmsYiIYh1QCfCdef9Xj9El5uJHz6bX/gvnT/uy/8YY04qmxdPJBBwbH2tTsVCf9JxWO
	Vsndu2Q3mFE/qO8rMfuQy5xik3+JWghnNewSdrPjZyEunRbLSDoKRn9K/lXuAXNfAWLyjJO2P+d
	/2JtRDDgyfqe75Qk5mUpiiPtdYYtjIZYjowIIwddeQVFtagqXUhC
X-Received: by 2002:a05:6402:e84:b0:6bc:6dae:9b6f with SMTP id 4fb4d7f45d1cf-6d30055b260mr2073843a12.42.1797976506885;
        Tue, 22 Dec 2026 13:55:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:06 -0800 (PST)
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
Subject: [PATCH ath-next v5 03/15] wifi: ath11k: keep the srng allocations when a firmware recovery fails
Date: Tue, 22 Dec 2026 22:54:45 +0100
Message-ID: <20261222215457.2646267-4-julius@bairaktaris.de>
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

Since commit 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize
and re-initialize again") recovery zeroes the hal state instead of
freeing and reallocating it, but a failed recovery still calls
ath11k_hal_srng_deinit(). This frees the ring pointer buffers and the
ring configuration, which only probe allocates, while the rings still
point into them. Driver removal then walks the copy engine rings through
the freed buffers:

  ath11k c000000.wifi: failed to reconfigure driver on crash recovery
  ...
  Unable to handle kernel paging request at virtual address
  ffffffc080ee5090
  pc : ath11k_hal_srng_access_begin+0xc/0x60 [ath11k]
  Call trace:
   ath11k_hal_srng_access_begin+0xc/0x60 [ath11k] (P)
   ath11k_ce_cleanup_pipes+0x16c/0x4cc [ath11k]
   ath11k_ahb_stop+0x2c/0x3c [ath11k_ahb]
   ath11k_core_deinit+0xec/0x168 [ath11k]
   ath11k_ahb_remove+0x30/0x90 [ath11k_ahb]

Return the error and keep the allocations for ath11k_ahb_remove() and
ath11k_pci_remove() to free.

A recovery that fails before ath11k_ce_init_pipes() rebuilds the rings
leaves them as ath11k_hal_srng_clear() zeroed them, lock included, and
the same walk then reads the NULL tail pointer in
ath11k_ce_completed_send_next(), at removal or in the next recovery.
Nothing in dev_flags tells such a recovery from one that failed after
the rings were rebuilt. Set ATH11K_FLAG_CE_RINGS_SETUP once
ath11k_ce_init_pipes() has set the rings up, clear it where
ath11k_hal_srng_clear() zeroes them, and let ath11k_ce_cleanup_pipes(),
which every copy engine teardown goes through, return while it is clear.

The rx_replenish_retry timer posts buffers to the copy engine rings and
ath11k_core_reconfigure_on_crash() does not stop it, so it can fire on
the zeroed rings too. Stop it before the copy engine cleanup, as
ath11k_ahb_stop() does. Also test ATH11K_FLAG_CRASH_FLUSH in
ath11k_ce_send() before it reaps a ring rather than after.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize and re-initialize again")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ce.c   |  9 ++++++---
 drivers/net/wireless/ath/ath11k/core.c | 10 +++++-----
 drivers/net/wireless/ath/ath11k/core.h |  1 +
 3 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ce.c b/drivers/net/wireless/ath/ath11k/ce.c
index 1e08b0970b148..af08a2a24c6d2 100644
--- a/drivers/net/wireless/ath/ath11k/ce.c
+++ b/drivers/net/wireless/ath/ath11k/ce.c
@@ -718,6 +718,9 @@ int ath11k_ce_send(struct ath11k_base *ab, struct sk_buff *skb, u8 pipe_id,
 	u8 byte_swap_data = 0;
 	int num_used;
 
+	if (test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
+		return -ESHUTDOWN;
+
 	/* Check if some entries could be regained by handling tx completion if
 	 * the CE has interrupts disabled and the used entries is more than the
 	 * defined usage threshold.
@@ -740,9 +743,6 @@ int ath11k_ce_send(struct ath11k_base *ab, struct sk_buff *skb, u8 pipe_id,
 			ath11k_ce_poll_send_completed(ab, pipe->pipe_num);
 	}
 
-	if (test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
-		return -ESHUTDOWN;
-
 	spin_lock_bh(&ab->ce.ce_lock);
 
 	write_index = pipe->src_ring->write_index;
@@ -866,6 +866,9 @@ void ath11k_ce_cleanup_pipes(struct ath11k_base *ab)
 	struct ath11k_ce_pipe *pipe;
 	int pipe_num;
 
+	if (!test_bit(ATH11K_FLAG_CE_RINGS_SETUP, &ab->dev_flags))
+		return;
+
 	ath11k_ce_stop_shadow_timers(ab);
 
 	for (pipe_num = 0; pipe_num < ab->hw_params.ce_count; pipe_num++) {
diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index f7afdd5e01b61..e29857a503b1d 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2291,6 +2291,8 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 		goto err_firmware_stop;
 	}
 
+	set_bit(ATH11K_FLAG_CE_RINGS_SETUP, &ab->dev_flags);
+
 	ret = ath11k_dp_alloc(ab);
 	if (ret) {
 		ath11k_err(ab, "failed to init DP: %d\n", ret);
@@ -2341,12 +2343,14 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
 	ath11k_spectral_deinit(ab);
+	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_cleanup_pipes(ab);
 	ath11k_wmi_detach(ab);
 	ath11k_dp_pdev_reo_cleanup(ab);
 	mutex_unlock(&ab->core_lock);
 
 	ath11k_dp_free(ab);
+	clear_bit(ATH11K_FLAG_CE_RINGS_SETUP, &ab->dev_flags);
 	ath11k_hal_srng_clear(ab);
 
 	ab->free_vdev_map = (1LL << (ab->num_radios * TARGET_NUM_VDEVS(ab))) - 1;
@@ -2355,15 +2359,11 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 
 	ret = ath11k_core_qmi_firmware_ready(ab);
 	if (ret)
-		goto err_hal_srng_deinit;
+		return ret;
 
 	clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 
 	return 0;
-
-err_hal_srng_deinit:
-	ath11k_hal_srng_deinit(ab);
-	return ret;
 }
 
 void ath11k_core_halt(struct ath11k *ar)
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..593e54c59737d 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -288,6 +288,7 @@ enum ath11k_dev_flags {
 	ATH11K_FLAG_DEVICE_INIT_DONE,
 	ATH11K_FLAG_MULTI_MSI_VECTORS,
 	ATH11K_FLAG_FTM_SEGMENTED,
+	ATH11K_FLAG_CE_RINGS_SETUP,
 };
 
 enum ath11k_monitor_flags {
-- 
2.53.0

