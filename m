Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009444;
	b=AVm3XyOmN8mepHJVewJmduXny7bBktve72OdsYuhWH14jFj/cbCZ2S24Udt4ajKMVfEq
	 3p3lT7W7lGhol8nSVmaGAcXXwZhtFHU+e5ctwKaOpDTPWTtyrJspIzWLkzqpgf6RMktWB
	 np8jE1bg3MMS0wSUueoOv6WQ7Fvr8CIVH51R1EQp+skxYIi0Lfvpd1r16m5Dt33opJSt8
	 lbPflmy2wzeCec3Z0AWJgLGNgsdS412R3TNEXjkE2X97e6o4A2qYRkFSOZHPAhq2YQMNe
	 sPGaUOqBfH4BXAnU3DUlziLxBnV7luVen7Ar6lt/onquDylCmYgfDoToyB02YKO+30A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
	b=5B28D+gg26S7XUHUJPsup8uTySJb0eLimhjyGHHOP7iMocYALyVPbjalcqsdNPFa5poS
	 N2OcT+xxQPIxXs95BedUzrDS4WSt3jPWuPVPB3OjCngRDt8mf0QTl5OxqNOMuK/gzicDW
	 YY8S30YTzOebhsLUPRD+LJj1j/ojnnCTQgHRX9T/jR3VdGTVqk/oOgffguApzZ3VXAwX9
	 tTbyLIBKf3F+ak21un1rvPf5CO4fNS5DmqPugblUWO3gZK2iulQBlyTJNXWwOx5tLYPzE
	 Pw6rHjvvQOW/9lqYZh3R3R3I4DCic1h0vK2rE6gxiTvJBUCVDgpvmWydYb4M0X9iX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COI9ePce;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqo908sB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0BF606A681
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0BF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COI9ePce;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqo908sB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41KXN3123050
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8CHLIkVANRm
	7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=COI9ePce9yHhW9EfFFcZeIz/Lj2
	O39cpAsTlygxPSfnADGbADqHIim/Dc6K06rpQVEyoI7+yawXz1cMMC6xVmhLVMtS
	WbboT9+BQPyYZIKJVDkhmIdb1Jz8/L9HWLnHuFDXU+MnbfFOy3xaYZoVe8EyZYVX
	MHB9jptTsY0jlgClEMJTMK7FlCBt2o9xsWOq0vuGASaRUuMosxhv7sqEw/PK2we9
	mxWqBI3KPXsyFlBO5zTEFn/epcYCWneZy7NGjq9/zKUzZ7m9wvf6+AR76F0maGo8
	599fA4+nwKO2Qq4DKBsLrFwe5U96A0Asfp4sQAnkaBzPyntD6gyFgyBAlQA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp18mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:04:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f716ab12f6so22039405ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009440; x=1798614240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=aqo908sB9KoHdi7H3Gq+rwrPM8LDpvWiXo37Y0f1OxFHJ6ZvCm2arbUhx4MXoSLtxe
         5VfbsqUqPWlp2IUKswGtA/4zrne/VupMo2wwsNWVICfuZJI2JUzd8dPNUDEEQ3AJyA+V
         CKuIGDeItoRUSEyIPcFc1bqfLRUB3cVHhIb/FrBTsjuxzeu4KTnfe+yOz93Y0RWnb2sN
         cC8vxlLYr/CVrfK8K7SBum/T6gQei+xOck7UdqsBJFGcBJNe5r5x13TEaNxj8GrkS4ks
         D4D99zMHduIVXmUehwT03FBG86++I3I2pnglMZVzQMFIizkNAgwv6SoU2E6BW7Jig1d1
         2YGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009440; x=1798614240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=2bbrFUOe2Gl1z60e3o5KLixrMk7jHFjA1j/xrMu8E3KKtuXBtPA8RFqF5+Ag8IIrKw
         mqMTWs1aCAEQWM3MrZMwDuiVziDxiv3m26lSqx5TLrmV+Vv5gCfm1fhCIyvagyl1tewf
         0FYbyAhyRCdWVZPlIjLYWJp7Ns28W/mAtTddf84FbZ8xZGFypK1m/M2JQFccvQxBGsRN
         dZmhXZmjba7KLA9s2bCsEV7BiaqGjeBtW5iY+VjfMdTHUBKeLBQOowxduG57uLWI/ZQd
         N2vG0kVBxF8ECSmPgvwbCMWOBEm+5by5QuObOYEw3+0gY23xaalISm7fM/2bZHhDEfVs
         o/mg==
X-Forwarded-Encrypted: i=1; AL+hErFfmJU/IZ0MjjFf4LHF0hNa3UzTzmYqi96clfKh1fxGoG/uimo11GcWWKiW7hPXgYWoSw6D4zBLWbh3YMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcQ4VLO1z30T+vlNqW5oClOdY8Jgtqa9iMV9krd2v7Uj80roYH
	LZPnKAxJ8P9z6offJkqGh+O48B+Nc6xNmMtdiSn/0m9r4yHp0Iat6uaWujT3SlHUsq2PFMPTEkq
	KhnuMWSoFsNPkmqHBQJE4T+1241WJoP72l5/h0ZeGwRBIopr+GKC/Hb7MUv9+bOQVp4783lwFed
	8=
X-Gm-Gg: AZFdTZfvyUD6k0FpVUlC7fvKZRnEZecnaLnqYCYolOWhY52QtkAlSLOkIawxit34SWk
	yYI2+zqKQXj6BpP78hm2tdrQGagNzPpXk1+SDTRsi3kmmBVGOlNiQ/nlr9+rgFuFT6eapXVwaIh
	bSCYdDgLg38Bs3qorSY6aJc9DTkI6n/cgffTUWdc//iTRVWsj+sUAkQjsEoSP+dsp0Egb62uBkk
	yTjL7gg/38bFgItokGw+aZlfe/GGzu4Dxblgc0hIJjk9Naj4roTjLfRr2FUOz42XnY11xmBLUpu
	GAyf3dFcM8BdsJXkX6rpprVagP4VZ9QxxfgS8RJvPKuJr6H9eVZme03M4eBTwr6DhzYoSO8D5BQ
	E2rRfPBL+Mv2kDqRSTRK5fM+ONw3K5TjWGx3sSG+S0ZpCycVSE6C/EMrVkifYIrugTskb3sHs8s
	RWK4O+7sRG9Vh6YHEC6ALl9uosXbSPnzAVtHjzahi4S1IVemI=
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr45867025ad.35.1798009440367;
        Tue, 22 Dec 2026 23:04:00 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr45866705ad.35.1798009439811;
        Tue, 22 Dec 2026 23:03:59 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:59 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/7] wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo
Date: Wed, 23 Dec 2026 15:03:39 +0800
Message-Id: <20261223070339.2177493-8-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b7261 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=uVTqhnFW3QojRcGe5QoA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: bEDlGUZiN9vknUFWOHM0U8ygah8f7vye
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXzVU10I8NgrFy
 4q5ib2KZ6/ExgcvVx9+78fJpI7AoI2ZzXOxpjz9HW/kS+nLePbTVOHSAGi5YMcxZ//mejoAp4QN
 L6Ec5/C+0Kgc0aQwtv4457IxoV8oUVk=
X-Proofpoint-ORIG-GUID: bEDlGUZiN9vknUFWOHM0U8ygah8f7vye
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXzhSlqJxRUmeb
 qe1/FT9LnSFoIs2uEMbkF3tdNA8nFEhh+fCheHu7Ourw6ZpZ1alaAy23j/wEDRv8FnIkXUrhLQf
 RJdzg69QiSfImUVoeenHPXKDt5yuv2dttaZP9MPZqMCxnt62h9YE3hbQbPYtGewfaTmhT1sS2vD
 V7yIXKcwXp23qM1L+YxU9ZcYqnTcmkQNZ8vqXUMyjLdYgMQocPwImRVnzzjfSzDD+OC7kdTTH3m
 eOmIUNnsXtHuIx/SclAI8qC0z7dqHGs/fJFf2p7eoEOqgOivCE8nBIMz6ez2e6gw2xElG+R1bhi
 YtWKLP7zHEY3FJNpPVdcMu7eMFOxsshvPmHV9x8etozozK1RvmdYwlRf18du1ILivA4altxm9qz
 Nl5YflNog625JaQRc96aF0qfw7FEk7R2SNoPavkOznczvzLz7RNSACaSeGvbjO5ITlgepMZXJoX
 ReosgJWYz/Qb6IxPLdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230025

ath11k already exposes a two-channel AP interface combination on
hardware supporting dual concurrent stations. Per-channel CAC filtering,
channel-context radar routing and one-DFS-AP validation allow one DFS AP
to coexist with an AP on a different non-DFS channel.

Advertise radar_detect_widths for this combination and set
radar_detect_chan_limit_override so cfg80211/mac80211 registration
validation accepts the explicit opt-in.

Reuse radar_detect_widths from the single-channel combination to keep
the advertised DFS widths consistent without maintaining separate masks.

This opt-in applies to variants with support_dual_stations enabled:
qca6390 hw2.0, wcn6855 hw2.0, wcn6855 hw2.1, qca2066 hw2.1, and
qca6698aq hw2.1.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 293f89e48e2a..7338fdc157dd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10566,6 +10566,14 @@ static int ath11k_mac_setup_iface_combinations(struct ath11k *ar)
 		combinations[1].beacon_int_min_gcd = 100;
 		combinations[1].max_interfaces = ab->hw_params.num_vdevs;
 		combinations[1].num_different_channels = 2;
+		combinations[1].radar_detect_widths = combinations[0].radar_detect_widths;
+		/*
+		 * Opt in to DFS-capable multi-channel ifcomb validation.
+		 * This combo supports one DFS AP + one non-DFS AP concurrency;
+		 * runtime CAC/radar enforcement handles the single-detector
+		 * limitation.
+		 */
+		combinations[1].radar_detect_chan_limit_override = true;
 	}
 
 	if (p2p) {
-- 
2.25.1

