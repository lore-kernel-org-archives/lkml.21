Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660012;
	b=uPGzp0cPCvY+JBsJvz2L+6CJXFnvKDROaG3STo6ocKpzHco9D5TSftyHQKgTMvVycSsh
	 MYDePObRDaLTelFArB/gdVflJObRD2uKeD4AoPP6z0/BBbwoe4MTj61/pvostwuo9nKwp
	 47/I0KDq4YalU86jMAjoPNZYFd47k1ttjJ4eJiBsTqbbxorCagzttw5g9hRh4dFLgNROo
	 sp2l3quTLHCcNyU+pdcNntl849BSfTocZAmVSp1Zwhwl02IBovkYsQH4hDFV4SU2Rolh+
	 QCMk+GRvPKJ5OO/JfRYVe4zqEYfbs22WGoEQEHCFR3E2c1hPVb9pRO0z2XKSoTVC/bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
	b=RbZsol/tqWSyMRlu5QFJKPRDkalUX2DvYnQv+ZE/zt20Msb8NiPb9ZTdnUesJNPnZwQw
	 c3LbU95BxItt6WUEWkvCa48XfE7pkrwy/WSAneITh+gq+dkYzhiSBV/VxjWn0/pvOUjbY
	 buZ1FW9AUQr1ncbtgiYrBeNIooutuf8VVblE8a3tOIDK3QZ/inJ3OZfB37UibmWAEXqEZ
	 u+ipWvJcwqsV7TGdhn81sGRxOe3CzJ3/lQgfZj7qP6foVQZjmXQoTNQVeyS/pqH2qSjaV
	 Lqs1oP9ImwfSHxGU8Y9jRfJY0m3f2JxwWrUwRiSUYDQxlu8vjeTCU4LAgB8Ox5w0hNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TlsIwmz1;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0487606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0487606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TlsIwmz1
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so442534266b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660010; x=1798264810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
        b=TlsIwmz1WNOq9kJWZ2IVwxuXTz4raBRQMRaWvxxjOyGzjowp7+3GxbazVZ9MlsfnFZ
         wTyC8ebXoVOataFmHV034e9Qhazlpucy0UN6227CbuxkhKdlvtZMkt1HvP7YypqHEkdx
         M27XMc64hWCl4kLchIMlAvr+O8/CzbsjpeFU5/D5nBw+BBR29KNGygSZN3HicDo6/dkY
         lxTP6+0AHTjiZvuZ3G2VJjK3HsTqwd8cXBAOy7P5qKQgd1m9KVkMqR1E1oL6V0jUqOb4
         R7EwmD18TP5qFfUVmMifriZqe0ZkRbHDBd4gCsDA/lhg0WuS1kSqpd5vF4NXndSaDMbH
         86OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660010; x=1798264810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3hrc93SPuk4bdLgsytvzvgL4pFyyull2VH3BoaEnouc=;
        b=I8Nv070sV0UXm4WqZkMlytsGGX2uxALFNJIaYmyxiwuLMaEv1vDmwAA6Q7sqnHBZXG
         RujYH9jRbw11uetXxy8oKwCftLq4NXw9FKHUHhIv/s9vR9J+uKMrZbjF5AXAPKlzZLyf
         cx6DFkKoR03UHNisq1uEF+SQogYtyFqgGPJw7Ekm++kqXY2YU6mKvDzBNy+u4WkxpbdC
         llJAL0Lq1Z8ZtwQL3mY4lA9KMQg0w3N6DaIDVMVqewc3pDl6H2B8Q2Ral+poqw+VmpVu
         9qbL1Q6+VgQ2w0Mn4GrrduEZzDEURVvlujbkEbTmUJopmdMwpyTY6mX006Ht/d3MXVCS
         mQvw==
X-Forwarded-Encrypted: i=1; AL+hErFfoFuaWyfngLs+gPVgEA8CN3H7M/dYPqveNFJcbd120QJYsqoonRMxMjcwk3HEJBMcKC/RC+xhsNWLwWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmqAOQY9b/+Fhnp+aeFGd1OkPzSfq9F8w3u88sCVCShLdVEeDn
	V8y9BiOCnY3G1JYJD97fPgGW16qcUG+5f1EAD8MfHRUaaM9VryydBuHzVZgR+nzguKsblNZiOP1
	DdzMKJ0L9
X-Gm-Gg: AZFdTZfuGRUbiBWfaEV0f3QsqmuZg6dN75Wup6OWd3NsHtFKa89NMZqwwRoMn4gi2CW
	3MDEYMyQGhMFI+Bd0u8giY0axFXZRP33JI7+ivvNWiHbOAw8WTodBr8psvHwpuyS3R8P0QqGyXC
	24TP4w/yyjosBWXP2jXMU1ifuzD9htqmPhmC23TlZ4zZ4F8pllFoJMDDbH/7yX1XIdJBJtnTjIi
	zYzJ4XSNSRYUaLFFKbqjAXdE9TVPLIWIdQLf982spo3oUzORX/TuSAsuMOJ/OL9GuTPuB22MQS7
	+G7QQGBCzRsHKlD2IzByVUNA1gPjKGTz+qhyd0Xu2V68pCqeZkA/chSd+mRNB3W6ZYFyKV9dME/
	uDQb/Te+qyR8dJ5y3y3heNLHKv0PALEK7bV0EMFCnvi1ryRToihp2N7MeGI0+0Gql8zugkUm7Z7
	F7T5byGmA2/nWf2hR9tELu69eldZRhW2sgy7JWQ/JbNbQXT7sTGVVp7q4Jz4XZfTAtmhNzooD9u
	0JFr9NG5XKdJcuDmzlSWuMMga/vPplu84vmORFpKIZkWqChpS2NvBzTJpQ5B8DAi8k+fZQ/Nb+9
	rngxJs+tUqvm4998SLdQa8CVsVx9rLj3wtPm+NUNXOCf1fkTRAJE4SPhkfPoNe07IuQQe/jKYsq
	Ij96uhzqCYhSX2zUsr6ShMOsBqJP8IbLU1dlT0ShnLFP4z/S7v32ByS8qrVyyt2qqzZf3h/yt0i
	zxI5iLfga+d9XunlcqV94ZUfc1uQt8dzo4sMH9CgzKVTce5xYL0BoF9pEbwoq62oFbLVeAf5lNT
	W1hogmMRm0I78c42v3haw3AbcTW4S22+oK96pZn42XSdzHL69SGqMJBPiWgHbgN2SKV8quptsAW
	t3xTai/2OqL9vAGP+lube02jLajNfKwv3A==
X-Received: by 2002:a17:907:7293:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c599c6835e0mr29065866b.24.1797660010203;
        Fri, 18 Dec 2026 22:00:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:09 -0800 (PST)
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
Subject: [PATCH ath-next v2 06/15] wifi: ath11k: power cycle on a reset once the first radio waits
Date: Sat, 19 Dec 2026 06:59:47 +0100
Message-ID: <20261219055956.3803827-7-julius@bairaktaris.de>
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

ath11k_core_reset() restarts mac80211 on every started radio and waits
up to ATH11K_RECOVER_START_TIMEOUT_HZ (20 s) for recovery_start before
it powers the device down and up. ath11k_mac_wait_reconfigure() counts
the radios that reach ath11k_mac_op_start() and completes recovery_start
only when the count reaches ab->num_radios; each radio then waits up to
ATH11K_RECONFIGURE_TIMEOUT_HZ (10 s) for the firmware to come back.

Each radio is its own ieee80211_hw, and ieee80211_restart_work() holds
the RTNL from before ieee80211_reconfig() calls drv_start(), so the
restart of the second radio waits for the first radio's op_start to
return. With two radios the count stays at 1: the first radio gives up
waiting after 10 s and reconfigures its interfaces and stations on the
firmware that has not been reset yet, while ath11k_core_reset() still
waits, and the power cycle comes 10 s later under the reconfigured
radio. With a radio that is not started, which never reaches op_start,
the count stays short in the same way.

Complete recovery_start from the first radio that waits in op_start:
the radios after it cannot reach op_start before it returns, and they
find reconfigure_complete done once the firmware is back.

Fixes: 38194f3a605e ("ath11k: add synchronization operation between reconfigure of mac80211 and ath11k_base")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change (was 5/13).

 drivers/net/wireless/ath/ath11k/core.c |  1 -
 drivers/net/wireless/ath/ath11k/core.h |  1 -
 drivers/net/wireless/ath/ath11k/mac.c  | 19 ++++++++-----------
 3 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..ec9fa8a8188ff 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2581,7 +2581,6 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
-	atomic_set(&ab->recovery_start_count, 0);
 
 	ath11k_coredump_collect(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..075880b907780 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1023,7 +1023,6 @@ struct ath11k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
-	atomic_t recovery_start_count;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 432abb6f5956f..8f721aceb18f8 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6605,20 +6605,17 @@ static int ath11k_mac_config_mon_status_default(struct ath11k *ar, bool enable)
 
 static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 {
-	int recovery_start_count;
-
 	if (!ab->is_reset)
 		return;
 
-	recovery_start_count = atomic_inc_return(&ab->recovery_start_count);
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery start count %d\n", recovery_start_count);
-
-	if (recovery_start_count == ab->num_radios) {
-		complete(&ab->recovery_start);
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started success\n");
-	}
-
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "waiting reconfigure...\n");
+	/*
+	 * Each radio is restarted by an ieee80211_restart_work() that holds
+	 * the RTNL across ath11k_mac_op_start(), so the restart of the other
+	 * radios waits for this one to return: the first radio to get here
+	 * is all ath11k_core_reset() can wait for.
+	 */
+	complete(&ab->recovery_start);
+	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started, waiting reconfigure...\n");
 
 	wait_for_completion_timeout(&ab->reconfigure_complete,
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
-- 
2.53.0

