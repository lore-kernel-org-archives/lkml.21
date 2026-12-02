Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191769;
	b=oLPcsANYZ1YBdu8zrhlHsQpvStB7vwu7DCxLroQBZGtNmOJ2LWpEXOgHHKg7muEi3mw8
	 DclCkD9Z5W/B5JT+qi246pH0aTzPmuc7J9Y+8tlr5Y8XRkDhGxomMa2KJDox+UZw/1R7A
	 +ynvxbJkxoPw2vkMnfYuZIlsEvOfhN64ISuS2pi/UjxjSpaOoKOQzwusrHytL5po0CfYn
	 OHb1RJg8pLg3ROGJymhObzrM3wLdluFXdThKbcHXFK2GHN2FBOFR5xB5xZJUbP34odv6r
	 38nmwiP4TaDK25llQkkMvZU6vqVATcb/kWglFm5XVx2k5iS0Sr0Ak2g0nYsuZ3pE1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
	b=wQAJV8V+ewFVMwHU+Y5NGKKNB3x1y2r7IPSXmbyYxq3we9eeeCItM7X/VUslhDvAQauD
	 jo9pFulrkJ4HFPZmD7UA1/WPRo4h+PvvsxKsK2xWcEyMrKEkotsDbM0Q9P04l1lU+AY+6
	 JjpxDZQ7e9c2CcRKVWC/l4f1r2bFuZ6YZDAVN3qcL+YHLW2RTyIWhUcWnLbsiEXSTwLtl
	 8c2jl5tcdwcQ2ABn5II7wMzP0tdbOPSG/cYYTWSyGbSwrMN6LEAr+rz14SGKdSvEJL/DS
	 T9DhhuOHCO5Fskvk7M/hd6OQcbuaB5178wAL+s8bl/b/TDsYMr2i64fER4HqiQsiDOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jWq5DxLx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YVm7/4TH";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10284606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10284606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jWq5DxLx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVm7/4TH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uJZl3158905
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=; b=jWq5DxLxxlESxXku
	sVnhxmqxj8jS2DZCcs07eB5zR7/IxoB8D3G3XYX2/vVEYJt0pUBIqAf5aMsLrhw/
	sBtZekPr4emwbzCTBC5ae4l9IVcejA3WUHZTMW8N3SLrbSqhu/Z7/NeuXnOaIInO
	g160z7hYny6dEZZPSFhxhlAFC1DJDuts/mzRutRieo8rWaMnJSspGq/W3BSatxLV
	eEjFfADXOtU4kKTbu+h4DHkIfkw/hi5L4G74ZEGMV6Ov2GTkX2r6lgaRKNo7zGwF
	1wvPWx/fmXN2Dd5llx0JgPLD1/F1Au54IgILYgdx+b57mcJ6o6qPs9acn20ciK/8
	6tIJZg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1a1n3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so16272308eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191767; x=1796796567; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
        b=YVm7/4THEZUxp9pg1EL0pECqCF2llpzFLNcCTIuqPSS6FFjBA1AWKGTT8jAKXweqaA
         iwGYXmoRPy4xiynomqCFiq3eeK+hhBeINZQReHVtmF+3LM+EYjkbKt9uWKXk3bjqau+G
         PydJ4NAJ9nJWsIzE3sBb7o9pVT624ALCSH7bTDiG8Vd25iKSz8IUxb1E6g2uBJ3bfzvD
         qJLipD5R7t0bix39JOh95LBqtqU+tw801H3zp5PdciukfQX3oA5gUDHA7i1/wD6Qtkbn
         SNDE8dl+FzAj8tFA92LaprubdR2cbQPvKprWP0/vsd6qBxQu8pcwadM3qDx6s54iV7Rr
         USVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191767; x=1796796567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
        b=Y1oNyVkmksqEQuG37eoHfC6dN3pTpBz0l6XxQRrA5zdti1eT048+ko9gqX/Ufp4gdT
         yfZHCfV4XCCGWJhFgCp+t0HBpn+nevwSHctxZlMPqLPY59FswrSgRH28nAUVHuI55nxb
         ihZgRo2rpAqloVuWbOJsaPK4xcktj0MHSEwJY4DOP03EuWSjHCbtFdO/8MGlYpYvIHHP
         ysskoSe0jepOi9sbem346k/qHYZO76Y0Sll7dK2rWohGNq22VUz3Ejc8B1SA3MmipDaZ
         RnSd34ZfHjxUuSFB3rLVEh+BvHlUGwVb7Ktz1CUO2gHmcYxhMtWiOf4m7y3jZt9Dupzy
         XkMQ==
X-Forwarded-Encrypted: i=1; AL+hErEUcPPgvdemnU6tqd6pcjhdfyZWfkvqGqsulmpnqXntxBdIqsu2xJZM7ysUAPgPdlNLuD4farvPMjqe/Pw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G2CJcoAPFWqgc3fRPTsYKZCctRRyMAS4mdwXhTJ34Uk0Yv7oL
	0IAZrc7UJkqeEVN9TBCu2ra1FTHnYhPyxTR8PiJq4Q+nQXb5BR8n6xBsbh/nvQgUWwM2M6dUEkf
	9tkCdDlnTE+uwvw8JjXSM/hqb6jDwc0P/akA0L7rvLo6LpitK3Hdup1WIvliVp7nxUro=
X-Gm-Gg: AZFdTZfzjPhrPM6rMH61ZVX1MacqEPDC6ZEE/F6hHUdkb1umkXU8II93IojsosledcZ
	GF/GlYT9PUzKa2GfrHClo35DVwq9vcWJon7ufUofV0RjcKwH71ksGPFgruUqSWDj56ifCRzz4Q8
	q4k2jXBOPqFfaVWARWOyYHkhjBQE3DWOeLBFDNkr9xUd+pGDeDUEgjLWE7720GXLnKsk8xX3BWC
	RCMVPiilkDP0V8/TXAsxvOzjcP91RGVAWAjUIqbWB4HognCkD9ddtx5JOWQJbz9bA0KNShbr4Xk
	oMhsk/QBD1ufA9s0VpMAa7n+r1h4Wm+mrrG+XSvzVR5GIhrrGVHnryBxTjLt3xBz8IRo0X2O4d2
	I5VQof2TmY9fZQk3T7dzvNZFsvd9PMBWnsCWGDVIPjgWj905mvg7YE5QUoqPF+2zpiKCSnwqW+W
	6wYNfBStBNcYfS6nmTPWleBrGW
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr26748500eec.10.1796191766407;
        Tue, 01 Dec 2026 22:09:26 -0800 (PST)
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr26748484eec.10.1796191765891;
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:11 -0800
Subject: [PATCH ath-next v5 02/12] wifi: ath10k: replace the recovery
 failure count with a single deadline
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
Message-Id: <20261201-recovery-v4-v5-2-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=6094;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=3SLVxsYBazuy6smjII4OCoyEoscFXssA+0o7dPQE0gU=;
 b=zT/2XUdYfYWFmmwY9SOsQedsqBuAdmPez3U1+n71BwBP4iFlLRfUjQr3qohFOJEzdFhnS5v2n
 1pqKUqN0gYXAAN8JBN2F1+YVSjyRabVzAwWOAU6GVsVR96UTlWkwVWs
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: 9phkEb1v4JB5-cUnnQjvIOVFn3XV8d4s
X-Proofpoint-ORIG-GUID: 9phkEb1v4JB5-cUnnQjvIOVFn3XV8d4s
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fb617 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=XYBpr08n-QOV9fPM5ogA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX3IWy2E69AWnw
 SXdEM+i5GqzE06cNAFb3djZLGcxF4rGmRMQOP3ljIgK9YvZzcE9R95Eszzw4FncGcSsGrbOw234
 aohtVrDmn3PStmzNVc6xffC+7vCzoTiSwmc3Z8RhcnPMCHWBshgJeRl1jW5HItAmn8/8t7ghkEc
 f6vihDLeujnCDgIP6ayvz2X8MgXD79UJ3zWrA2s5u4gLqXHXQtGu3RPU0/FapaSMeY7HM7V/mSS
 xfAnu/MSPzYfroTWgN7E1Rur47Rt4iUUoEXFf1ivDmH011yvmhwJxVEPlinnYkemSw+/wdFu6Gs
 WBxotAlO+2HTgrZsRGWcO/p6i0PNzebWBh8s3PHaiiqawy9dWZFjMG2idZm5omt6fgbl/WOYLXL
 14PQbEzLQkR249l5+jNXS/pyckl9eqNe0o6vzhxv4ckvKnvWlFDJFnxPjn72sHiaN+Cvv0zdoU3
 elUlD0QweELnXE3f17g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX4VAgVp7508KT
 5gYkb+cUBfV3JQLD3Nq933HC5DJjE14VfwOu68PCC9MLurr0EhlWk9EZYdE8J92VU/pPCBQY8Cv
 +XbiSCgIPbnVvFO6eyk2yZuZkm+CThY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

The recovery monitor re-arms itself every ATH10K_RECOVERY_TIMEOUT_HZ
(5 s) and counts the expirations in fail_cont_count, declaring the
device WEDGED once the count reaches ATH10K_RECOVERY_MAX_FAIL_COUNT (4).
Nothing restarts restart_work between those expirations, so the count
only measures how long the single pending recovery has been running:
4 x 5 s = 20 s.

Replace it with a one-shot delayed work armed by
ath10k_core_start_recovery() for the full 20 s. If pending_recovery is
still set when it fires, recovery did not complete and the device is
marked WEDGED. The monitor is still cancelled when recovery completes
or the device is stopped.

In ath10k_reconfig_complete(), move cancel_delayed_work_sync() and
the pending_recovery reset in front of the RESTARTED check. The monitor
runs on its own timeline, so after an unsuccessful recovery the state
has already been set to WEDGED and the monitor may still be scheduled.
Cancelling it up front also pairs the monitor cancellation with the
pending_recovery reset so neither can race with a late expiration.

This drops fail_cont_count, its resets in ath10k_core_start_recovery(),
ath10k_stop() and ath10k_reconfig_complete(), and the self re-arming.
The time allowed for recovery to complete is unchanged.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 24 ++++--------------------
 drivers/net/wireless/ath/ath10k/core.h |  5 +----
 drivers/net/wireless/ath/ath10k/mac.c  | 15 ++++++---------
 3 files changed, 11 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index ab461aaf5c01..b617066df652 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2537,31 +2537,17 @@ static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
 	struct ath10k *ar = container_of(work, struct ath10k,
 					 recovery_check_work.work);
-	int fail_count;
 
 	if (ar->state == ATH10K_STATE_WEDGED)
 		return;
 
-	/*
-	 * Pure monitor: only ath10k_core_start_recovery() starts a fresh
-	 * cycle. Bail if there is nothing in flight.
-	 */
+	/* Deadline monitor: bail if no recovery is in flight. */
 	if (!atomic_read(&ar->pending_recovery))
 		return;
 
-	/* Record the continuous recovery fail count when recovery is late. */
-	fail_count = atomic_inc_return(&ar->fail_cont_count);
-
-	if (fail_count >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
-		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
-			   fail_count);
-		ar->state = ATH10K_STATE_WEDGED;
-		return;
-	}
-
-	/* Recovery still in flight; check again later. */
-	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
-			   ATH10K_RECOVERY_TIMEOUT_HZ);
+	ath10k_err(ar, "recovery did not complete in %u ms, will shutdown driver!\n",
+		   jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
+	ar->state = ATH10K_STATE_WEDGED;
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
@@ -2574,8 +2560,6 @@ void ath10k_core_start_recovery(struct ath10k *ar)
 		return;
 	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
 		   ++ar->recovery_count);
-	/* Start a fresh failure budget; the last cycle may not have completed. */
-	atomic_set(&ar->fail_cont_count, 0);
 	/* Arm the monitor first; restart_work may cancel it. */
 	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
 			   ATH10K_RECOVERY_TIMEOUT_HZ);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index e8fcbef38ca6..2e100dd246e2 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -87,8 +87,7 @@
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
 #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
-#define ATH10K_RECOVERY_TIMEOUT_HZ			(5 * HZ)
-#define ATH10K_RECOVERY_MAX_FAIL_COUNT			4
+#define ATH10K_RECOVERY_TIMEOUT_HZ			(20 * HZ)
 
 struct ath10k;
 
@@ -1213,8 +1212,6 @@ struct ath10k {
 
 	atomic_t pending_recovery;
 	unsigned int recovery_count;
-	/* continuous recovery fail count */
-	atomic_t fail_cont_count;
 
 	/* cycle count is reported twice for each visited channel during scan.
 	 * access protected by data_lock
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index c224d3db10f6..a51eb070d987 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -5430,7 +5430,6 @@ static void ath10k_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_delayed_work_sync(&ar->recovery_check_work);
 
 	/* Works are cancelled; clear stale recovery state for next start. */
-	atomic_set(&ar->fail_cont_count, 0);
 	atomic_set(&ar->pending_recovery, 0);
 }
 
@@ -8166,21 +8165,19 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
-	/* If device failed to restart it will be in a different state, e.g.
+	/* Cancel the monitor first so it cannot wedge a recovered device. */
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+	atomic_set(&ar->pending_recovery, 0);
+
+	/*
+	 * If device failed to restart it will be in a different state, e.g.
 	 * ATH10K_STATE_WEDGED
 	 */
 	if (ar->state == ATH10K_STATE_RESTARTED) {
 		ath10k_info(ar, "device successfully recovered\n");
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
-
-		/* Cancel the monitor first so it cannot bump the count after reset. */
-		cancel_delayed_work_sync(&ar->recovery_check_work);
-
-		/* Clear recovery state. */
 		complete(&ar->driver_recovery);
-		atomic_set(&ar->fail_cont_count, 0);
-		atomic_set(&ar->pending_recovery, 0);
 
 		if (ar->hw_params.hw_restart_disconnect) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {

-- 
2.34.1

