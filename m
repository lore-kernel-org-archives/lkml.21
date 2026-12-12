Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087324;
	b=T2cQyYr6juUiJ6fNryvfywJycu7xN8GHmxA6NwbEquk7L0+Tkp76GFWe1UMdtQ08af6B
	 jOAF9HEb1zUpxXC/XzoiKSXDw23loyVbeOd3cxhFfFEzjdOu6rek0nh5/bp9/FUhKyMUr
	 Q1AZrNmV8OQojjWYjZv4DEBseRDYjBf2gPB1oaM92mMDUkbTYzHTXOE9v/Y1J/jyQPH3z
	 mRDtGkeFeXVcgN3gunYOC+Tqi3BozWMFon5hj6N/3SwbEXJYUmEh52avH788ISZ0vlTF8
	 DSUtZH0Kqk0UDjovGkF3o1vYIR3a+Xzw5sMtX+BBi9sEezq6zq5DqVnAjw5QKmIelBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
	b=kLenVFT+Emeq8DMsDxQwrvwlW3goQrY2OaluXV4JdG6mlaeHyA6P40xYMMuRDUCXUywA
	 7DqtC6z9VBIOgn6+G4gbxswDJWh7lnVuNv0N9LVuN9tPJeQ1a3Nmnz86xiV4XT16KnRGl
	 D9hWk/v7ao59lhfwMUlfWZprNayG5nkwWmMnDxFmCvvkETXmfEonWZP3Si3SeVGf2p8s2
	 oFLLiSYxiVoj6RGA6eKgFwlaNwHOjFp+b6zbZpYXrRGn4XVeTCoLS9H01/m/VaT3DZiyO
	 hdW+WNwFApNmPxue48g5AnMc/qpSPzHD19PS2XtXYUqqv2GEnHwa/AKjjw5Uohm+diQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UPoPepD5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UY2VsaBK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E39606A686
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E39606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UPoPepD5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UY2VsaBK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58XgU2602816
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=; b=UPoPepD5aGSKog+V
	njlZMlAEKcSa49s8PUpio9hqMacM0/ycAiSRWtcjLvim7zlNxCayAi/gO6PS/b9t
	/XbmjpzViqa3zJhdz94YEhYCNBMl1bAyyoLpmFb8vNVzvqcL1tNhej0zX1GdWEs0
	LdZDxFRXkZeeVxZ3bzCQNe/8Gsb5To9cWzKS6MGMxLDtmar7mIB75GMn4lgbA4js
	C9s7rWFSWmYNKn0GmpxAvixae2qHVbdbX79hiltjdDt6x+HDUR1jDT0Hsnku9uL5
	cvtNMyeCyKucOJ98+RYUzZRWTF9kWtia9vV4W3NehXr0aiNm2zsgLHBF+qu3ZcyA
	LmTMyg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt0w89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:22 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1256574b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087322; x=1797692122; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
        b=UY2VsaBKPdxv7Ecjjev3RS/QyWo3s55wztvnf4OQXyy+6rSUVHDqc0VMMT3RTYB83x
         2jQgMs/zZm8ToKXHoIkaeXRK4kWI+pD80CXtqlMyNiFtNjPNnlmBbBUPHS7hPRbiadZm
         iNAnMxfCH6In53y7XwS0+aH9qPULhz5hZpDzgpjaCP6y4rqnOrr2UZ9mWjzybRLh3uPn
         DOuBqABFrRVdvf0Ce0ougmBauT80PiBw24CAE3npC4tdCjMQBiN5U2fFY5N2Z0qo/OF0
         wXe/CewEFER5+b0nxDJcDIA2KH4HSD74NR6xk8zLAPiDxz5KpT91enAqzYFDlZVXV8LK
         KWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087322; x=1797692122;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
        b=BvJVoG3cYlffSqfmqDGfPXf83TRexL+Z9YHMuKYvE0khvjD7G0eqXD+UtyzhyT9Box
         afBjzulkgGL9+HYTGMTiKDj/GSgsI8kqgtnJLBK9SepPBmGX2WP3DGi7uL2gVPaafdrA
         3N+HWtoRv3+uRVX+sGcOjc+/TUMtkr2/B6f4Stsr3AgEgHlbmdQmn26XJ9QYepa0dPwg
         Wh3OvUXenqhc0Uld2HF8c7T3beR4Z2n82RGhUgv9D0bCI+Nb53J5BVDe/aM5b5/Xj/Bv
         zspZmhfbapJoci0eeTGD1VMDdCtcbmzZ32KR4C4t2rlja6ufGZ0cVASA7I6/2aOA11h3
         VpDQ==
X-Forwarded-Encrypted: i=1; AL+hErFw8dQfLAmpPr1t7z5c+c3jajdEIYBN+Ugh29PShuX9OS+D++6AQOYlWArT/LdQ7ctMEcf0BtzcQlZtK/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2vSaEkhvsFGR4VdkOQPz5jeclFTiLFt5nsw5gqdZU/+POSY95
	lGoq8khy3+z09MTAJyGOMm/k/JQrZx2Mp0piQkZsbcPb5hdniMg1BT3vr/5UEzWDDyhGiaMdHuy
	D+d89UF3t8YM2YjzsBhpvFCjS69S4FbVQM+TjgW8uoeWUCcAld9Odq77edNxCt+iBk2w=
X-Gm-Gg: AZFdTZdoa2IyA7eeFJC5tQ99H5LkRDPLhHmrGvrgYuBkdpWd9PnNZ9oODC+bT82dmIC
	6WYdTGIc/TjODi6Dv27rbyZ89/Qp+fZAzNItXAFWsEtCU/vEnhfEqRA9/iirYhYGNHkiAuDVTDL
	z8hZGSPbQE2ZHmnNA6LJYkfgFbz3Kc8y6NLrr9NNGAPrgH94FWzdwtxmJcRb6lISyvqD2XpzzX7
	214MLM3nOfK/nJQ0AJyK3spT6jK+uGoRMRFCsGK63ySJ2Bfd1yl7lxY7/5uAVbktVW9cI1F4+lN
	GJaHbajfAm8fi/9Sy0q6BoRAMwIeEzOKvau4h3VaZhlD6ms9VTvb8dYhb2JhCQF4hj0nCWeBSt5
	j2rJDoSrENZyrR7tSTLMb21FddgVpn8yvsb3Us79PIcTpmky8IKu63X1KXv3I19uNl2Lm3rZ8pu
	Rbww==
X-Received: by 2002:a17:90b:57d0:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b8e0647f8amr1532888a91.13.1797087322122;
        Sat, 12 Dec 2026 06:55:22 -0800 (PST)
X-Received: by 2002:a17:90b:57d0:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b8e0647f8amr1532874a91.13.1797087321676;
        Sat, 12 Dec 2026 06:55:21 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:21 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:05 +0530
Subject: [PATCH v3 2/3] soundwire: qcom: unmask a wake IRQ masked during
 system sleep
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
Message-Id: <20261212-qcom-swr-system-sleep-v3-2-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=2115;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=IiUQ8YvD0u2+603Mlxu2ctfja4WGrKkiiC/PDHYs6N0=;
 b=wI7pJtwdifDmBPQhhDOcejZdefA7ej2b1mj6IzBh405sGCXzQWIxCVkpBG3TROATZNgeP70LA
 11I/8umpp9XAfA9yOY0sfotcBj4kUu26HZCuZ5Vwzu32n638ENRs8lW
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1d605a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nQz4wtB3UgcyMHmUC5UA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX87o64m4mDVu6
 RT2gYbvjq1/oVL/ZIMBHEkcSfBYA3S6tZOqjx839uMpRHYimeqfkTVEA1tmWeqbiFXXOPEKsk7J
 /CVpepadszhU6nCBk3rcS328C0mTHLgnwwPsG9wpv2EE142adUHNKHWF6g9+v9aR1mqFAmVIkUA
 UAawbrrb+L1wKc+WVRTWhvnK1oJ7xpJ8sJnj0tv5GpXmMO3kKHLH+eB1sQyrZlLwxCmseOZEajZ
 4HVv8vA5wih9X/gICZ4ztqi6xF3xgwmbGE+hK5UiaiSUYdOgfBJVu2ms0dN+040N4G5iWdJQkbz
 5UHiAN4E1pL1snepYDTlGuAr1/PFT2QHsP/kDebo0KM2D7+iMw57X2Elxy7sHOlcDaV18zGu22I
 1S1BkKLz3+HIeVquSBZTmTLThOQSUZNtjStW2TVh0yjl3VP2SXCaOFs/SfrxDCLCCaBVpIchjvC
 oKvyDPd61wDkfhzMF2w==
X-Proofpoint-GUID: nhG0y-DofNdXamF-cYyL9HgQHag7Ff-k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX5lnbmDFmTX2y
 OqBzyx3cBAwQ0Ok/CM/LHLVQ59U0WlyDg/Jh/QYawvAYZ3J2uTio4xflj/4jR0pD5dmA0jp/3VO
 Sj9AFAwhJP/8cEPkhPrUw4Er+86R3ec=
X-Proofpoint-ORIG-GUID: nhG0y-DofNdXamF-cYyL9HgQHag7Ff-k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The wake IRQ handler cannot resume the controller while runtime PM is
disabled for system sleep: pm_runtime_get_sync() returns -EACCES and
the handler only masks the wake IRQ.

The PM core disables runtime PM from suspend_late to resume_early, and
device interrupts are resumed before resume_early. If a peripheral
signals a wake while the controller is runtime suspended across system
sleep, the wake IRQ fires in that window and gets masked. Nothing
unmasks it until the controller is runtime resumed for another reason,
so the wake is never serviced and later wakes are missed as well. With
a WCD93xx headset codec on the bus, jack and button events are lost.

Add a system resume callback, which runs after runtime PM is enabled
again. Wait for a wake IRQ handler that may still be running, and then,
if the controller is runtime suspended with its wake IRQ masked, unmask
it. The peripheral keeps the data line high until the bus clock
restarts, so the wake IRQ fires again and the handler resumes the
controller.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-240601@kernel.org
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ef4fc95cc4ac..fdea800f3a4e 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2202,7 +2202,22 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_resume(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+
+	if (ctrl->wake_irq > 0) {
+		synchronize_irq(ctrl->wake_irq);
+		if (pm_runtime_status_suspended(dev) &&
+		    irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+			enable_irq(ctrl->wake_irq);
+	}
+
+	return 0;
+}
+
 static const struct dev_pm_ops swrm_dev_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

