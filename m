Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087320;
	b=40zTtlzZkcb+i10C5aUENbFk31X79WTYPbBC/Nhmt79E4A6UI4STcZt5OwzT+t4AQSWG
	 JfqODB9E4NlTHpgXPZCutJjRbW8eI43TnXRY4ZsIyzX2qwdKNlSc2XKL5OH1oXt35KgHT
	 jscIUvpYtPxfAJelTMg6YNABat+2oARgDA/LxoOuo5NvRnwdeUHROZJzqjJqMOKWuiQmS
	 yGVFrq9rPM/0XSGUQ7yNJQJpzOUBYnbwQ+lnfZKx+fpWAZq6JiiqATF24iwW+5fKMGt5e
	 d4sOsuqezKmaT3b007VxBcjm8uMdJD8WWVgxEZrM1ELcJHIL/zvjU0Xdg0my8RVo/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
	b=LE2RXfzd0kDrO4kLOKAwPEzR6FKaLAgseScCvKP9MVGAMX2XuI0X3zt8V/LRGRyygADN
	 Szadd8M5u3hW4IGBxjWQ0p+hsrinhSkufDGO06LC1zbuXZpQ5X16yfc/Tcrs8IiLFPqGI
	 aB0SNgmJ/wfaXYyGKtMOYkTx9OYEPcYq6AtTrji0UY3P/Y4+hvN0/tovKUCcFirX3AEA/
	 xGGLxsyPODW2HaISt1ISi3CvUvwK40jga3k0LjwiRFBRxS2m0kChwt9kVkupkuHTo8ulh
	 2QPxIuCD9iOEy7RLqCVsBHUefTrQxjnANySdKRCc3kMnQayN1MLVMuwj02K8cInnFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+ij5O62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgT9t56n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB3A606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB3A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+ij5O62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgT9t56n
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58W6m161165
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=; b=V+ij5O62ywQIPks6
	g+uj395t9JvnQ87zIlho3XrsO/Hiqs/8VBiKg7AmfD8HWsN3h40vSo0p5a8Ztxxx
	Q0DwLNqT3kuejyY9ioz9AejDeYUHc79rBD50A2eczyxLGK6nmim6YPFgXGO6flhK
	SMd1TEt6HSLr7wa4tHJtrmnRM9aFAAoWyAwQSq++C/3xDqzNqO0/9fPwwavP7fpT
	X8cJ3ZJkIaHzuagcPst7zfmnXQrsLe8aFNWKYaQShMCGMswJDIL1E+wYQelwQcoK
	3l/c4Ky+id5MsZsdV4BZU+i1cru1hfKSLMdL23u64xUT48X8oNXnbUO/dXP/2keC
	nkRwXA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq0wmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:19 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so2535378b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087319; x=1797692119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
        b=bgT9t56no8n5ojECxjc0RSACITLt24WnegMbUXcNEr9Rp+iZjQk4p1wDKf3WOZI5gn
         6POpQvjbbpubtQQiJg8saLdVXBixLAtw480T5yvYgvu4WDg6MVS55VO13FExaUUrs/Lk
         /Zr0nwMwxTp1KjIDzQ7wVUpYRcJBIr4o2gogTFpaic55j8YPeindGLGLNmJQCDj05CPV
         3K7DSUL4W867R3LKYd8GfXwzxmkjCs5V9r8r4/OI36FU96VzhUiV6UK4NoFR0e/MhEXD
         gU5knZBfDaE1u99iWiCxZZ2CykATc4hdiqHhK+cmDP2ZPpQYiB7s0cU55V6R29b1nz69
         nTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087319; x=1797692119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
        b=wqsn64oZaqhhJXckrLNMJLSAa2vYNGbqCtoK7u5NYRcHwS8KD9td3dWenuBw08aKxY
         X0W0ctxXbbLuU/QdwmB3zcj0ppVeOt/unwUtmsldXyE83rjRznd/5FeLXlbBqLLTjDpH
         m6zky9+gaV49Z3ViTBLL0ZNS/41mkOBEb23mmDJKKosN4jW33WofhFjrjxGrb12UGwlh
         W17OIUzKHu/CMuAOr9Qw1Bo7BV+h18l5Plmt5+2I+m6GGwXpSAJ95JlXjyo1lZlF/hcP
         CQp85zrlwroauyNfOpxPFowJ947iMQyqSdza4+lakYJOBG03ohqSWk2Vs1eLjrXMFEGm
         ck9Q==
X-Forwarded-Encrypted: i=1; AL+hErERHcxm/evPgGTRh8l+gpBYk8Jr4y1pgPwt7RbjmlJweCvvI2MGnGDL/dnHkBSCiiUCp8yO4tr6j0LOVmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKmr9LjSC1dHyTVjq2wKgM1eVBrzFngd+n4SAGIK9dWpJEJsnY
	QxCiHCGK14Dd6DwSbYj/zKG9pOeeLF9bB4gg48NoEZsFrauC5OBK/DliwMs/bWq7s4KRgx3N926
	SKWq/kI0GUvEca+cQYALqtH/nh5P696fmHxmSgg8sNaoQ2OrKlxuu2GKAdNZ5+2lesgk=
X-Gm-Gg: AZFdTZfcnKgg9XJToGvMRgrE0hUdhnuJ4B82TIyYyNbkrt6Aya9f+cSc09BuTcZCPQO
	HfcFVCpVFJdqUTioMSQvjeMXFRpv34WGyeL27iBmfRMj6yqiobL3iIvB2qXP0sYkUpyHbgymBRa
	+NXd7qa7gTMWDPwWMnPzLwbO1YJzuI5JZexObkxW6IeuEs5yb7zrnyEEjCoRUh2diw56Bn+vhVl
	hjGAK4BkLBlBYJpWv2h4HwfXzq/z+AY5zt8Uzk3bMSt8ykCRt6Ic7YgV0FU7VyNISNjh8K4ozCP
	JLVrN5pyi9NhyA6XlJW3j5NtT81eDjFzBvWKhnCHKCnepj2CLF7oLZBCavQSkZubf0cDMvGzKWr
	79SUiDxu2727oaA78EQBNrrgJKNcqNhOsCVX+anExwpq1mkYLyk6x2Hg4TyUW8xZ6YiqHDfCcjg
	FOsA==
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8e05c022emr1527582a91.13.1797087318778;
        Sat, 12 Dec 2026 06:55:18 -0800 (PST)
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8e05c022emr1527564a91.13.1797087318328;
        Sat, 12 Dec 2026 06:55:18 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:17 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:04 +0530
Subject: [PATCH v3 1/3] soundwire: qcom: use the current PM macros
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
Message-Id: <20261212-qcom-swr-system-sleep-v3-1-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=1933;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=5eVhY9QzejLbhfxV0+tpoFNZIKMfox93t/XtCnfdejY=;
 b=r4NUddTAafST/vBWamSYdPNYFJHtFGU02Dzq5XBOsRD2PJ4m57Dv5ezFusfPyV1VhP8FJWCTz
 FSlK/frbOhUCfZXNtv49Pm32I9Nph1Lxl2dxpdQZHO90/4JCTuIzUPD
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX+B4oTRRC8M/8
 tSQkXe4NJYigcK8RWUxxE5wgw/vx7J2CJJzPR7a+jG+LAju4Mdzf+GCjxAOfSAfA0zz8hz6k3nv
 D02ZdaPnUn26ZbeGddVGohsB5blIfRsO4gTDQaRTRImd2S+AGPBgPHkTKIRMECoJ64rv+UBplN4
 nqqA/hdWdkaP1yc2VGVQZoWV7EZYQK0aEOOQzK1dS7lBXHq0FsCIeYU5YIWRQnJ9sd164qkJu8m
 w0oR/bdChOZb3E0O3ycWagou9STCBX3M7anwsAwQjtPPg78zfVm13XTW+ozORFQiKMy1aS0uGKf
 GPbmrYoag9C8J/4uaQyUqBiunWu5gCHUFD69LvKRf/4ziJr9iTg45OyZxzja6z83GVnHKq41PwR
 QvspJsJAqdTy9zzJRcvUPZbqEjjYKl7WMXv/leEiNJOuXVx/bcekWrC3K+pWTSd3C7LLkJt12g+
 t83ssI9REg7lGSDsVSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfXxCGVBdIVK4Ts
 8VU1VRdZTAkcAab4fICRTp0NIcogCv+7h2kKXB0p3V1o4Bn784f8k1ZLlfQm7Zd3RbBrvZPGgci
 9kwTDyoYEIR4VekyJQzNc9ZYnCH+9Fg=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1d6057 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: jTTQaIZMozodmd3c9mAhmeWsje_UmwV2
X-Proofpoint-GUID: jTTQaIZMozodmd3c9mAhmeWsje_UmwV2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120059

Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
runtime PM callbacks are then always referenced, so they no longer need
__maybe_unused, and the compiler still drops them when CONFIG_PM is
disabled.

No functional change.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..ef4fc95cc4ac 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,7 +2076,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2154,7 +2154,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2203,7 +2203,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -2225,7 +2225,7 @@ static struct platform_driver qcom_swrm_driver = {
 	.driver = {
 		.name	= "qcom-soundwire",
 		.of_match_table = qcom_swrm_of_match,
-		.pm = &swrm_dev_pm_ops,
+		.pm = pm_ptr(&swrm_dev_pm_ops),
 	}
 };
 module_platform_driver(qcom_swrm_driver);

-- 
2.43.0

