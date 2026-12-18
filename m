Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593227;
	b=FN/AH/UhnDALUjkAW6HlGAv6oC3DPyZZXL+fdPC2ckhuJzK1ya3kl59naeQcSp2QLk3Y
	 EdBvHx4xPHLRvXXC2mn77YwFHUCFn2fuqnBa+Bhgz6/u1QtUGIUDCmeQbM8Lo6Pd+Ua99
	 sgiPaskIwAbKDTi2XvclHbOGaaWXk/il/qrZwx/p6RohAAJCsqexUhddvTdRqFXvbV/zl
	 FNhexeQu4/NfLVKZo7kHGmBdVYAgo6HcCEoD8hjubCH3Laxz+inpakDLqpCZ9q71QbhNZ
	 Hmn5WbjqfxMnV9/jtp0l3HbE78Bhu9jYVgZMJgicT03RF0WZb7sCbBZ2LcLVyotAGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t6bE7N10sbpjkRqABCgTEdkwgEJ3NyflVJSsUUSId3g=;
	b=ixrP2Bos2YToQFOhPlU75hsBEyzOOCZPL2+7rPo4j9v8M8WexZLAVv7FyM/UIqwEQOz5
	 Eh87wK7nqFs0Z+UGNe5exTRSE+Ug1GaLnIlCux86Yyz8UY4iI17NupxnG3Kp8uh2OezdC
	 qoadRmiqaQgZh93uaBEkNn860NldVQP0G5uKxUAHuKwv/RQbT5BQ2nxnUITszgdWFUhtP
	 8FnKDTecShllgNi3yu4nkLepl5W1VN3NJolp9DkLpGMqe4EuAGArvQS4S/SoroR/CyagY
	 k/LvOB0t9ZPxXdo1SEq+BhLcThE86mvNynhMXMpsvTxYdiPJs7WFxn+5MJLv2R2XKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSCAKiUc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XVDVRPVg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BF0606A686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BF0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSCAKiUc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XVDVRPVg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psqj2852078
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t6bE7N10sbpjkRqABCgTEdkwgEJ3NyflVJSsUUSId3g=; b=NSCAKiUc9Mhq0wLt
	8H8hYyP/QpfeUI3anBAbX1diINcUulnNzy237CV9ePuGQmPtSxUyE1k6lorzhqY6
	u9JcA7wPwX8S6sK3OGmH1wVjXhaaVfqhFsCnButpIXw0qvXXZwkTDqhKYA7jmC3p
	T7NpqJg663tgUrKOWp3w3pEtGd/OcONOtRJQL58i00EmrF9+cpnxywdVl0k21KgJ
	SZJ44zcDyLWNAoO2LHXm/7AU0z2sndbnKq41dnCYeJjKO+pyG6CvlSh7bZ3Us6V6
	GdCOfvGj9RhDjYTfqbdaHodPXEpb0uI6+I0uGx6jwfmTUp4eP/kJgFpNdN8Rgiog
	dqcE4Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb965e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95041ca2e02so171027685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593225; x=1798198025; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6bE7N10sbpjkRqABCgTEdkwgEJ3NyflVJSsUUSId3g=;
        b=XVDVRPVg2emVSOXmw7Zl219vIeFd7buKKJ+lP02fr1Zu3SVSepbLFIfUdaxhspWsn0
         m8Y6/m2ZgGdC8tcynhQD6hWsMB0WtxsF8gOQB+0bXSPckr+5UO1UBGzOHZboqxApSokJ
         MQmvMb5KWLj99OgF1upJJsbBdhQyTi7oqrYfn43RKX/V1NY8cOk+q1/BOQUqrXXOXOQJ
         2zfXdk0/wFD2X0mPVGgyR97PGr88VW9UAzKZhtIYtoErQ71e03sbgNWfnZojtV01B0pM
         htKJtCIfuehrfDlRb5T63KSuj8z1eYQbcbticacXYQsZau9tONtwGZn9jg0hKs6z+pHC
         Is0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593225; x=1798198025;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6bE7N10sbpjkRqABCgTEdkwgEJ3NyflVJSsUUSId3g=;
        b=lbB8Qx8sPfURVdstdDqmVIV+HxCxyH4+7yOX85q9zVpoIlHkzoFY3Zh6ArEUsthHR2
         ezD+SZYetPDMBS0gWrVKIL221NChQCyE5taMpfLN9oPmgFYlPg69Eds9g2fpdn1B6AxJ
         JeakV6mYYuqlssphu9U+UrKmwJyi7t+c/9rr//BwnElQblcMnH5j4wOx5bGgytwl0Hla
         brpdqOwpK+NeLnA65/Lq44GtOZ/3IpUNG5ViPDEQXZrHW8tRUV6ZuE7i8r/Oma9TnoYZ
         ZRaRfIV9R+SU4PL0tmme7rmvfXPsGlYeidasUDxVSF0WQEgH7cGZHBzQ68pxAkTUeA+Q
         GhSQ==
X-Forwarded-Encrypted: i=1; AL+hErGobWOMQkDdWLk91pvd0cN+ltbBqYebuq4Zf2USEKpSUO2e651zGseUEjqqsjwHIEvokx/upybB0zXuF4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxb1Q7+/u35xYCUaVRbJOA3FRha09BSARMqqMVtMD1XxCeSBNJ
	3aTHnawYiJcJLlq1vKYHXClXCcTxUr3dhRtOVSgIf5RcnJjpvJfwnKRVYebHO7+54sV3uJHw6KV
	HlMA0mJy5Is3yTv5qTdhSr42pTW2QGyL6XB62AX0MHtbumlGAFSey+ycOy6oNqkKmvQ8=
X-Gm-Gg: AZFdTZdGA9MEbRTi/rAsvxoZq1VCljbg7l/LPXiEZT2W7G1GmVMmpVdnAEVkiM+4hMt
	ytTFMlr1zhPU/Rr62OG8TgNYtEJ9qBxptKdd2FuLH06sY2mqm2WCSiNTgX6iIXLhEjM9G2Z5IW6
	qVJBloBeTn7MsimngFzXxg6m2VIUfnjBLcbmcfAOZr89SxmEo2S0rVoknbiFVIkQCBArNo9occR
	oMB/zK8fN09Z0WAzR0oa7qgEZUA8Wrc5b7jqvo0zyzJNO1kc1KQrDgJD4rd6sNgqo3JiHFJsfgJ
	unylC/Vofi/f6wDC0cPSNhMJkefnFMP6p5LvrUtgkUB/T1EU3PhEbRmTjejMydzlbd1/GTAdP0I
	BC0Tb8NANrIlkGRycE9CBaRjHXyozGkErMjzNVC/Bo1T7BxJntUFDXeQJs/djj4ZqdgP6YdFVNL
	7//wtO54hkghwUYqFd4Oq7hQPfZXYxMCEpt2q2IpXNVCp/ASbxs7m8vCOVNwJKxFAiE7ZfkXPg
X-Received: by 2002:a05:620a:a902:b0:947:7857:bb7c with SMTP id af79cd13be357-94f124d79aamr754745285a.33.1797593225299;
        Fri, 18 Dec 2026 03:27:05 -0800 (PST)
X-Received: by 2002:a05:620a:a902:b0:947:7857:bb7c with SMTP id af79cd13be357-94f124d79aamr754743085a.33.1797593224753;
        Fri, 18 Dec 2026 03:27:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:42 +0200
Subject: [PATCH 01/11] media: iris: let the VPU ops override firmware boot
 and interrupt handling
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
Message-Id: <20261218-iris-sc7180-v1-1-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3522;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GAt0u7sCE9jYEZZoa9aXQdM+Z8D2iqPWt4MzMy1GQh8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRh+jyb8EPC26VimqgDBU3NLc3bM/YqbAxTFt
 vzc5Nv48I6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYfgAKCRCLPIo+Aiko
 1dyqB/9TlqhnfHKO2J4HXSVOVBC4VFNcBRb0QvmRuHk+GhOEVs7O1yVFwuEaeVPbxcngPOyHuaR
 gFpxUk/WaQkb0WAQkHW2ja1xfUHi0KHtxxzvXdu1GcP7Xt9r3JAzK4GyKkPmiPBW3BZsGbaENZo
 CCS7FXJNBw41pmqWMkoCNB4WGMorHvHRmWvRlcbMwLhxt7VlAz4hrgtKF1NoXpNK8QycqMdjW+h
 F+vgn+RC6vMsba4/AXqXuoBDGK0XhH7bscVUQzhMcOWoGMc5UiF5jIfPBf5/JeTX4aLY8IbgUwF
 hKWsUuh3CBoYg/40DjrJVnyq+zVGUrqNk1zj/KJlCD76agCv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: JKwxVG-FzgeBz4RPqNSOBb3NEjZ6q8Hp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXxls3co9DsW0d
 pId0GhTKqWOX6yTHxVTy/X1vYZazzNlV6hi1Mft/0OHoTC1fvUnI92PtsYdzxW7H+i477Mkg/DV
 ZYrbzmvi+WWfLdle+LicswvA25WAJEc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX6cWPnf7fFEhy
 bWqrRZ14H0ooLy6H1/vPr8E1G8omGb6Qwrd7DqPJhkiwXkjZVil8WD0gYXCEa8pVS7qlQatMpQf
 fm/mZXpyVVs29uDknMRpq1KWQmLSqekyC3TTcySw5ojNAuRTWYmmsMlWxYtyz/U1/ABe64PAVOp
 FDesQU/OJxeLHoN2VKucNwrOyUsp/fa9e5mWhDIMh0m3AwBhBzBzgsVO7md0vnQ7FBmM3huf11h
 TWj5ZP+qZST7MoWNKhLCfipHdv3zL0AUau17hS2MwzhYILVrEortc70jmdYP9nYAKoVQlh1iUfW
 GDW85mu86AYl3LAPSqG1toi1EEUufnDbUAT18lw2TYzj3/wBvmyYpHJ1VRH53AeRrLkPuQJc4iA
 TcJUaU6QZW+M/2BstAE1M59a/wZN1S69q6E7O+W4bHIji+Y5AVCsR16w9ROpxHAtoFwN+yUYsFM
 ecxFeKD1jvwaNeb2Hww==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251889 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=dsACpYooNSYM2Z0voC0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: JKwxVG-FzgeBz4RPqNSOBb3NEjZ6q8Hp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

The firmware boot, the interrupt raise/clear and the power collapse check
are open-coded with the register layout of the VPU2 and later cores. The
AR50 and Iris 1 cores have the CPU_CS, CPU_IC and wrapper blocks at
different offsets and need slightly different sequences, so they can not
use these helpers.

Add optional vpu_ops callbacks for these steps, keeping the existing code
as the default implementation.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 21 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vpu_common.h |  4 ++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..f151c6dc04ab 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -73,8 +73,12 @@ static void iris_vpu_setup_ucregion_memory_map(struct iris_core *core)
 
 int iris_vpu_boot_firmware(struct iris_core *core)
 {
+	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
 	u32 ctrl_init = BIT(0), ctrl_status = 0, count = 0, max_tries = 1000;
 
+	if (vpu_ops->boot_firmware)
+		return vpu_ops->boot_firmware(core);
+
 	iris_vpu_setup_ucregion_memory_map(core);
 
 	writel(ctrl_init, core->reg_base + CTRL_INIT);
@@ -105,14 +109,27 @@ int iris_vpu_boot_firmware(struct iris_core *core)
 
 void iris_vpu_raise_interrupt(struct iris_core *core)
 {
+	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
+
+	if (vpu_ops->raise_interrupt) {
+		vpu_ops->raise_interrupt(core);
+		return;
+	}
+
 	writel(1 << CPU_IC_SOFTINT_H2A_SHFT, core->reg_base + CPU_IC_SOFTINT);
 }
 
 void iris_vpu_clear_interrupt(struct iris_core *core)
 {
+	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
 	u32 wd_intr_mask = core->iris_platform_data->wd_intr_mask;
 	u32 intr_status, mask;
 
+	if (vpu_ops->clear_interrupt) {
+		vpu_ops->clear_interrupt(core);
+		return;
+	}
+
 	intr_status = readl(core->reg_base + WRAPPER_INTR_STATUS);
 	mask = (WRAPPER_INTR_STATUS_A2H_BMSK | wd_intr_mask |
 		CTRL_INIT_IDLE_MSG_BMSK);
@@ -137,10 +154,14 @@ int iris_vpu_watchdog(struct iris_core *core, u32 intr_status)
 
 int iris_vpu_prepare_pc(struct iris_core *core)
 {
+	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
 	u32 wfi_status, idle_status, pc_ready;
 	u32 ctrl_status, val = 0;
 	int ret;
 
+	if (vpu_ops->prepare_pc)
+		return vpu_ops->prepare_pc(core);
+
 	ctrl_status = readl(core->reg_base + CTRL_STATUS);
 	pc_ready = ctrl_status & CTRL_STATUS_PC_READY;
 	idle_status = ctrl_status & BIT(30);
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.h b/drivers/media/platform/qcom/iris/iris_vpu_common.h
index a62b6184bde7..bf3ac772abf7 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.h
@@ -26,6 +26,10 @@ struct vpu_ops {
 	void (*set_preset_registers)(struct iris_core *core);
 	void (*interrupt_init)(struct iris_core *core);
 	void (*disable_arp)(struct iris_core *core);
+	int (*boot_firmware)(struct iris_core *core);
+	void (*raise_interrupt)(struct iris_core *core);
+	void (*clear_interrupt)(struct iris_core *core);
+	int (*prepare_pc)(struct iris_core *core);
 };
 
 int iris_vpu_boot_firmware(struct iris_core *core);

-- 
2.47.3

