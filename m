Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148530;
	b=QkQKOrb/p/E9Y2trwcSiy6OtV8+DZ9HNwXiEThCw2/LdjMSE3fF8h7BYFrvZwj0sUVz1
	 vIsoAyhJer+8BDdyuTiSmm35spgAfXL9vvQ8A7bMrUl8d1fYgFo1NomiY98cA9wGMrLeL
	 HgRffW/AbzXNC285GRXHDeAyh2e5EZZ0hUV/giM8eC4lFqZicuyqlEwoF6hfTvz+ZSNLG
	 TAjHIu4lBe+od1qWGPSWMrci+kCYCZZDGosN1PxhceCirQwcavCpLQnh6OFjqkOcz2dt4
	 tcSqRN/vAhEzUYt/6zYOUiKHZWQszh2c0pqn3l/5wmLPCm1bolOnjiuSYb+v0RKUfIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
	b=c30jUdER6J/eZheHIEs8a/qx7mf/xxvx6eQz+UmDapvOk1SBGJTdwsKu8jveOPAU7EQf
	 LxGm6kpIH72LStsdGnlhmbC4jkQG1jE1HTSJ4VIv32oIdgW/R6tkdQ00PFBsxOwv9eiHn
	 X/CLCymeTHAoz8L1HQltDwlAxaMMrGRZs53tiNwTkt+h78r8jDP8uxWL3HoG7rujz+6/c
	 m5yd73Sqv0Yl935ZO4Dq4lJthf0U2Cjx8a4j5nB1Fio7di5puDsJS2PkH1Oil1r+XnNjD
	 Kf4rq+mV8fnciTtgvzdBFPuF2MjNnAl02oyhmCCXfcgXBcOBHhxAec7UdNs6TR6mkUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h0lt70gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F5gSSBSx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507BA606A690
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507BA606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h0lt70gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F5gSSBSx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTWw4138289
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=; b=h0lt70gkMZkn33g2
	srLMiD3Cdf4ubf6hiujVftjHBuUY2N+nBo+Nw5Z4MI2b8NyVbLsO41L5b3m3SXtI
	zvaM5sp8Cw2DV9LXzZW/NeRBXTlrgGBfgUgU3YTvLES2QdT1sr5hH3K5CH9e0JRA
	b1/SEmajctBwg9sX9A41Zovfz60/nkd9rytSyvpTRB7nw1HT65c6wCQ7HMv1Yvgf
	vGN+W4bjEGnrhSQXIhDM7ypRsXB2dc6LufOLVDtzAHhl95xxmO0SE45uQMQM9LPq
	RUs9qlT5kyNNLTbYUAAFAgtigdSYcg4Dy6XJ6nFaPegVS/zCbs7bLdtAzHkLSuBR
	ANeU8Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj327u8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so2895865eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148529; x=1797753329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
        b=F5gSSBSxzj7PmfOoJEZ7nl3rG0aW85WbWgKjA1heI8TZxcZejPdtfjyJT1gXc69Ozb
         jD9vQp2G6AbTZ2TJuRXuFJKv5t+CZ9JxOGe8LJjnHqSHE1tcofxM2sXFTWYDlVK7TECc
         ZtJmmJv/56cER7PIWeVJmA7sLkKmS73pKt/iDjDSRiIEyW129uL6EpZdJlacmgqshkDE
         aSACCqgIMEBYh3YuUBrkmXc/LY5j/XqI8T4+fe+gbsWSNctGdl0TGfdL8Np48xDQJAuT
         7m3mOT8AiLYNzeKrJ+WxpVIJ9sd8C+Aj6kAFkOUDAp5nadVQ8xhIPGAFitcoWqMuOSpQ
         oQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148529; x=1797753329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
        b=UpClHZVsz405TfhIEIL5qIpxKlI5Afb35YibpP5TCAZzc6WUo7C4/WagbC3rPWHJ1k
         xvcb8GrFdB5OhxErAs7Uda3ExMbK61Hz4AMAO92vn+z8grSa4Xf6j5vzl1qk51EILdSa
         f+d1rAaMTyBNbbjpeSPBUFLk3ytcNQnoc0JCgu5jVRZDV/8ylZbABzztD9guJYupbYPd
         bdvddLQDf5wE4tU3j0Mzu40P8Cbegu8qe7RlYRzUvaG33hPjXfcb3DNe8ktpxGya1GCZ
         r7AeERMaZsS+MsAxXUH3chPDJwwVoqDNdFH0xhYkB+AhA/zGoBWqlsHhCWg72Hu0xQpF
         hnRg==
X-Forwarded-Encrypted: i=1; AL+hErFwZhQJbkj55GYA2jRukCrwKeuwpCTXpZqyxx7io2nIGJhgyCCFg+kZtSbyqM5HILf+JjaPdXYQR2Ls3VA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHESNLC6q76SFr3Ih3CFA/JnPpc2VGJW/o/CmHcRFcVHtenypcM
	T3mqJZbgACojuEWnFoFD5B+/wi/g0Cf9r3AX00chmvkpfdg74vGziTIRe17CpdFgtbVa5rnvAtU
	KGnPSWQ3cFdKeRfjZ/0CbtAMcPgIw5gxMlG1foGmLW/V3tkZWYYL0FKtk747pB7BB32E=
X-Gm-Gg: AZFdTZd5yoGLJqIM/1fhFbu5FzVLNol3rANGQedlQUIIlSer6mkWHD1ADo85+f6BW1r
	f2rLsdfmcumK4FTI5LziLI5op7vBks9Djdf+5R/L4kohfFJhhgpGyI82ZO9BmnDgK3g42X8CoQ0
	ivoU61VHSRvjxYjcA74l1FqNdF31WCIanOgXjPfHYFUgI0brO15I8ZkQMOXbXcdmiHN36cbVLek
	w4QfKcGjkL9pB1nQXzBx8wEEw822dLfvFDDHIFctHVgJ1yTGLZfg3ln1iOP4gd84W+ig1B1v0KF
	M1UMYPvlGRXC972a//PYDE5vm9VVI1eUFj3kbYFzfUgnb1b2L33rJj9GR+B7H1QOhnxS4pDfMRl
	99VbrfHnX+gPp2Tp+QmQ+QVBGTRLsQ394ycqfcqLUx4C+dOQIX5/Iw+sm/O2/njkgIqxLmdnp3T
	x8ZVk=
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr2780836eec.19.1797148528757;
        Sat, 12 Dec 2026 23:55:28 -0800 (PST)
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr2780819eec.19.1797148528231;
        Sat, 12 Dec 2026 23:55:28 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:27 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 13:25:09 +0530
Subject: [PATCH v4 2/4] soundwire: qcom: use the current PM macros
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
Message-Id: <20261213-qcom-swr-system-sleep-v4-2-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=1933;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=0BCM79n5JbSHxw79pS+ohTXKz8q3XHYHxh+GnOQwAuY=;
 b=QCGetdWyOD9OqHuHazfXXv1N54mV/ltirW65FeTgfdz9f2jcEPkqSWc7+PgDM09qSIy+muI5w
 VE7ENJwJo4aA0V6OhRCIxCqg3udS3brv2XoSvKFywCkqnkdNU8v4w4N
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-GUID: ZU-d9uzhP-4MVbjNDhO8MCdy3mBBTL0i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX6pW7OLxTObdP
 UBwKVjQYL5l9om1xwv3Zb+nHuh4F+Kkf5BBkr9z7/gGZvC75c6Po+Ui0aYz4bR4I4MPtSL/4PY2
 4/RdJhmYZORLyjH4ZeWFMagP4dBooWybDIHn3Gq55eJ91EGuK2wXTyhorEMoqMaYtlESXZMU0LE
 YuZc+ZUQVI1ptnoTVRWlyb1looZ93JiwacJk1yoZGqf27wtHO2zKnFzqvrZdlVBHm83Mt5RoMTr
 +VAgo/btYRF7d7bGnZu18MowCJHf/mY9L7QJyJXgCnskW771fDykf1lQKwVadBUMUPfvTKaoY5p
 rEDw6XNuaRHbnVx5KcxTqAGrK9Uw8Uoud0crw5+GnbXUaQHW0dmM+Pm8eg/RAVoeKTodeqj9wzP
 NxfzFdYXqkj9aActIaF/7CDBjbdNa+YmebBblOoeG17A9KkaXNoAf+FJqBBFlwSoBHVd8F90zoL
 x5s4b/timwDG8HP39Uw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e4f71 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX3qqMMdEI2gXY
 AwMuns+z9AIY8FMgxK1IL+mVGcXq4YNmjNU9Mj00NmmbjC1FfVhLT0a3v2HyA19v8WictD0aQFM
 6Z8gaxq/qsi9/OJMwAIGTYmMIXXirYI=
X-Proofpoint-ORIG-GUID: ZU-d9uzhP-4MVbjNDhO8MCdy3mBBTL0i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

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
index 9788a3727af5..7c505586aac4 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2082,7 +2082,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2160,7 +2160,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2209,7 +2209,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -2231,7 +2231,7 @@ static struct platform_driver qcom_swrm_driver = {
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

