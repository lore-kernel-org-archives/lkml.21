Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476758;
	b=d6IKRpLIHjWVwfUuYGpyLJikbrM0be1kGQLsyvRh3WE1iJqioZlrrBUDmAQ0MgmRAsyI
	 VoZBsWxpgiaivtrrB3VbH9SbNR1+bV3zsqaKuqGsRLZUsIDLdEZ1iqlbSJ2eBwqvKxhLK
	 8RMawze0J3NyR81DKvuCRnhaL4DMalxr9M/4kAMl+6JhbR9FkORJBVLKjUJt25tDRhPEU
	 ftYwN0QlTbDIWtxf799FjYVSnMDeto53NSDJjugdWPAPkGm8TDsbqFV2x10kg+3FE90Sj
	 YtWPbx3o+x5NWURQEJdcwBwu/9/NcKnYhpzPa5kx/RJJfgDv+iA3WoCiUViwhnntw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
	b=jK6aTiuBH76bEgA0ilKzG69QEpMKVhRg9X7tg7vGgPGsWxxTAtZTfQJq+WTTzp2to9BY
	 SQQ0U5I8MI2P5FNxQfnoWyknKUv9hRyuztQhyOK3bf6m5MpMQWalrPYOEHozAeWWeqh2B
	 u2Ril6nsu5l7cuiN/1MkdMOVWGiJMNODF7S2+LyniQB9L/iXXKqAY/vlRK/cwAgDKM5sh
	 tJBjUD6CRfEHA/z2h9FospnnI1DWNUOtBQaZDewk47rFcDGSFP2DXNcXqJKmH1PYd0j2J
	 MyJPxBSvUAObiiFTH52zTKTH7TbMtN5vt2nevFUw0zAXJrx1xbE75Y+VnKp/hqJ/sAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDozPbTW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGTkqN9w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E515E606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E515E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDozPbTW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGTkqN9w
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH35fb82332047
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=26CPZXx/eM2
	byzyVq3ydysFqOyjIah9i3juQyWRXzpE=; b=DDozPbTW2QT5OEZIT+/iq9eALsT
	uJ7pyW+n/WlwqRcvcEu15IEMN6NNJldSt9wfjG7q1U1lPnheDOQzdEvzVBxtYr0W
	v94gBcH8pZPa1ILj9KM2GauM1XQJMCHi87GOmFCEu+1iS6ifNyP80kNaPJHduRrm
	aSqUmg0ap408AmB0sQ/gRACF1uPTiAqD1hMsdXRPvJ1foBFHsPqsDC01HQeOtrk8
	RdS/tVZ5z6BYoLGFHiXJgQ482VEqqDkLvTXkAdsph6ZQ2Ks8jz/wZT875CnSb1M7
	+tPyCRieEDsrdCiextZfHkMvn/LdL1VkPmOsIK4TF5XTb2Tj0e/N0BjM42w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgg01g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so272915a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476755; x=1798081555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
        b=VGTkqN9wcIT8wnBf9JI0N/ixL1yHhtv6fWTnth9A0ggQVPPw050AXFITTCKGaNPh0+
         1cGW3TEdZ9PPGzWjFn+hDpNQkEBGCEE4DTLM3GeolrNG3UOZr4Pe5GTYZI3dZau3VTX7
         UBiA+Te7FFtOGRoC+TUwrxziNjifWvLdGUHKUfoJ8Z9SX+YzRLsnFC0IbDrJaeK7xSfA
         vo/ppG0GTa54wCxkbojfvMJtl9rdcjuXhtOcv2dTJ5S1iBxen201leCEL4t7wBMJ4xmj
         IgG0u6JC2iG3u11TZIU+z7VYjqFUgLEGwm9mlZmAJ9NDZPUmU3/XPPj85KFnHPmfYGJ2
         YGuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476755; x=1798081555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=26CPZXx/eM2byzyVq3ydysFqOyjIah9i3juQyWRXzpE=;
        b=fFsyvbcEIwVZQ3wVXb3wp2+gTkVA9T8b7UIkA/o45B+dFpEp+9xLV7vMZLOLNBX7Fi
         gqjiyQ6E62cwrLwrvnmLmN1IBGgeBQlecKmwg9//4ygfLcUokkxXY6tp4NB8bf/hXhSp
         tyJHVupH+rONmr4z5MpWzg90EaJ1bnquyM0bnASW+Z0ImhYasZhg1kaJCnRHz1UDhdpk
         oBk4EWOMmfCVWZ7XzGhVOaLN0PVVh3d+UKOIepqWNv2wi7rzQxbYfqwJa2eyNmqyzRIX
         5Ml+vmWJ3cSE25GLxV43xUnbOXfzC2wFuzsqP9ngjEdkOFevmAzGHvfFRo7XMrvEZRNR
         HACA==
X-Forwarded-Encrypted: i=1; AL+hErHaVe7SLiRL/KGgd4T+3ZuHH5d0+9ucO2mc9/97vjwpzG38PxYCbn3fPhNy2eBkvcZQ1mavLmOBgjcwiMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe5Nr9Rx8HrBKJjbO8liPOp4s9+MpdGuTc59tK9d1FY8S9EtLS
	P/9ne1Xp2ZTeSC8D2W1HOb+5xCccv+5dtwA88ML2APe1/vMV6QC4IaBq4EMoFE5RjEzsNaKtr/z
	3Hpkv2kKCkrP9THDQoInUG8zNGjtrGe8IlhX45+HdJGZ+IWIrGYgFxAsc5z2oGsTv4gc=
X-Gm-Gg: AZFdTZcIj8zaymmcsc1AgVUmaAVqO/Umv9CILzWWUe51ZqB/yH9Q9mpComrsRd6u1s4
	KjDANL6Zeg0bADZU012LfYLcIz1Pn0jbx5p6DJCA15iRwtmd6bfW33TlAG/OdNX2aR5Ocs77+2U
	PWH3OkkdIIx+i/5sUERCcRO0V/QrSFDfOr4vtrRNtFsldFeNMmrmZKIlQV37hvbVrrRB9BFn+vN
	x35WJNoj3mGBPJlgj1sUwDyO4DiPniXomAleFXzAlhB5zWMEHly8gWXTkuC+3zREXt3gelw4Oz3
	AhtdXVkTEhUCvbc6WfvWXfPYnmU/04cUPsJ2nfMDsj+2pDqHWWTnpmAIV+QhwxC2OdtdnjVzr66
	YpW+XoKZC9ixiph/BBv/JVWkhUMxT4AvhpeJwTUJp+SXxQp8JUjOsNyC5BvSh9S+AMcHtncrHfp
	0zx7oX+RZyHss=
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5b4b:eccf with SMTP id 98e67ed59e1d1-3b96f55cec4mr310828a91.7.1797476755229;
        Wed, 16 Dec 2026 19:05:55 -0800 (PST)
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5b4b:eccf with SMTP id 98e67ed59e1d1-3b96f55cec4mr310807a91.7.1797476754685;
        Wed, 16 Dec 2026 19:05:54 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:53 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 2/2] wifi: ath11k: fix IRQ imbalance when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:38 +0800
Message-ID: <20261217030538.2426787-3-wei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
References: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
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
X-Proofpoint-GUID: tMuy63Nm69GkPz6obaTVrOmrVoFlK_Ns
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX7lTYqydwnQyC
 P7IULjCEHv3WUKNgYJq33VbLWXwQOef8ZCVZMYUFuq96yL0aCt0cNAIc28WBAHVLK5/GsmDf9vi
 uWrvRIS2bQFEsX3dTwAn25glPx8T1uF0kBYzLECvLpsJPsjYCGRt+Cc3E94BQamT1TpA1JXHTjh
 qbVwXd3rB9NGgo+ImpUrihV1O+Ez7O4Y9QTb8EhKehFRwcz4+jz9vP6gxTE9imJR+4Z94YeO2ST
 Nc/iAtYnrvAJezA5nl/WduJBoJELZF4z6+HlnhUFdwPksVmMr4wkUVTK3Avuqkrdwj/EccbBq3W
 f1f9uXyEj0PhHqdO8v76f4VYZvjvtGuYLV5X7qZY3lv1s83Nqd5wHHObecIjptJgscexV4r2bFk
 hDIUukk4UdYQgALR8tvQQWdOzwFltXGTv3H0Wa0z1/4cgFR5l3YQSTOwiVqR40biG3lDC89kdJY
 ly1PPAXDABjH9TSKtPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfXwb5Zvf0dKh4B
 gx/WTYrPCmbtBybu+ggEWuLOyeeYu1JUEsXVTspARyKn4pd1YdPQ3CO9nYe+XJe71r6Nhsfa16t
 gNIAz6dZaINp4bswv6hQMUEqMw8atrE=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b235194 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=-kTEiRAIVPYMpQclB0EA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: tMuy63Nm69GkPz6obaTVrOmrVoFlK_Ns
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170011

ath11k_wow_op_suspend() disables the CE and DP IRQs, but
ath11k_wow_op_resume() enables them again only if ath11k_hif_resume()
succeeds. It fails when the firmware went into error state while the
device was suspended:

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: SYS ERROR Detect
  ath11k_pci 0000:01:00.0: failed to resume mhi: -5
  ath11k_pci 0000:01:00.0: firmware crashed: MHI_CB_EE_RDDM
  ath11k_pci 0000:01:00.0: failed to resume hif: -5

The IRQs then stay disabled and the crash recovery disables them once
more in ath11k_core_reconfigure_on_crash(). Restarting the device
enables them only once. The per-line CE and DP IRQ helpers only change
the IRQ disable depth when multiple MSI vectors are used, as on this
device, so the CE and DP IRQs remain masked and the recovery fails:

  failed to receive control response completion, polling..
  failed to connect to HTT: -110
  failed to reconfigure driver on crash recovery

The next system suspend then crashes:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Call trace:
   ath11k_hal_srng_access_begin+0x14/0x68 [ath11k]
   ath11k_dp_rx_process_mon_rings+0xa0/0x4b0 [ath11k]
   ath11k_dp_rx_pktlog_stop+0x6c/0x140 [ath11k]
   ath11k_core_suspend+0x54/0x220 [ath11k]

Enable the IRQs before ath11k_hif_resume() so that they are enabled
regardless of the result, and disable them after ath11k_hif_suspend()
succeeded to keep the pair symmetric. This also keeps them enabled when
ath11k_hif_suspend() fails. ath11k_wow_op_resume() is only called after
ath11k_wow_op_suspend() succeeded, so this always pairs with the disable.

Tested-on: QCA6698AQ hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: ba9177fcef21 ("ath11k: Add basic WoW functionalities")
Signed-off-by: Wei Zhang <wei.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/wow.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index 1cde779bb34d..15643833bf5d 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -746,15 +746,15 @@ int ath11k_wow_op_suspend(struct ieee80211_hw *hw,
 	ath11k_ce_stop_shadow_timers(ar->ab);
 	ath11k_dp_stop_shadow_timers(ar->ab);
 
-	ath11k_hif_irq_disable(ar->ab);
-	ath11k_hif_ce_irq_disable(ar->ab);
-
 	ret = ath11k_hif_suspend(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to suspend hif: %d\n", ret);
 		goto wakeup;
 	}
 
+	ath11k_hif_irq_disable(ar->ab);
+	ath11k_hif_ce_irq_disable(ar->ab);
+
 	goto exit;
 
 wakeup:
@@ -784,15 +784,16 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 
 	mutex_lock(&ar->conf_mutex);
 
+	/* undo the disable in ath11k_wow_op_suspend() */
+	ath11k_hif_ce_irq_enable(ar->ab);
+	ath11k_hif_irq_enable(ar->ab);
+
 	ret = ath11k_hif_resume(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to resume hif: %d\n", ret);
 		goto exit;
 	}
 
-	ath11k_hif_ce_irq_enable(ar->ab);
-	ath11k_hif_irq_enable(ar->ab);
-
 	ret = ath11k_dp_rx_pktlog_start(ar->ab);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to start rx pktlog from wow: %d\n", ret);
-- 
2.43.0

