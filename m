Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462934;
	b=fzzrBk63O9tNvAmu3zfXfm4sPVGPscDqeRooOO0GIMJBRXECpv0vH/B3DHSW+vjeuwBh
	 HYjJJWaGOgjtAFASv32W2UMgkIjGjwPkhfYBI+Ly+sLehKclcGmpCkRwmIwQno2B3c7vS
	 WcgG3sxbNuyFQtxZbzSmj+81mcFopPVkEwdZ72BLd6jLGwl94hosF/WoorIUE4FrJ5fUD
	 9ZwOlDFjyFWQ1K0mZHdJzvM4ww+zB6QO9Cvzvrdxi/yXIFExWTGNbDPIZy4FQuuNBcgrT
	 YZzePlm6jfh7ktJp/GdY5ARHLtdLqWVQDmXzvyhbBjAUj18uAw3HWeihLMKmE/KRGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=;
	b=GhkCQLfu8C7EskY+BL3JY5QE3bcDSenshzhB7Fap8yiFtNWhLQeiZEgfwItAiZruZg1w
	 OxCFaTYPsOlm8CUMff7Vkqpnsl0w5z6UJymYWproxKXKztINe4ZloHqvKcsnpCb0vuy4K
	 v/yoG0q8EDwA4ARenD0cIPVwjOVd8pCo1A2wrAbUmK/8ON4i2tRah8dEaZkK6t385sII7
	 Lb6bl8gWfT+fdALB184HRPNUqK3gLfnnNiWdV4X24eEuzOcrAXlDriJ/2ilwCLCASA2HD
	 9QDGka7LAQBB2UvXtNThHUhC2pwu66iYulEyrllednybzqAfEzb9evX8vpeIgTrZelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMemmetY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEx9cEcK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB79606A6A3
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB79606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMemmetY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEx9cEcK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6m57325331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=; b=jMemmetYkIXHuA/W
	IzEEueMUok5+iojtCy6TYiPN3py6Klt4ggygJ26o1RaAYt9pHl/XKOD7xw64eaMN
	dGKwt6YpP8R6ffw8LsfEfShPKhlszZCwGm+fnSprloot9DO/Iw83kRQMyvcjfvrT
	Y8olzrq1bcE1k3kQZZPrWD2odJVA7CDXPjxMfETQJh+wX5DAPrWVNGt/BAP7nhb5
	5AjRTMDpCAaD0tbH6yeR6msrL48cQi/wFepRyeKxeRFaLfOQdTQaeccWi/ufwWpL
	CDSptuYNboXD3ZwWoRqtJiXQwdKq9JMR6n6LOWxM3XWpSY3CiKQb6lJ8lxfAxrSl
	cCPzig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cf0da7f56so48083485a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462932; x=1798067732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=;
        b=GEx9cEcKL+uMBMfAPWOZoHP8bT3L5hAxybZ3WbTRhzARO9bLCOX9jGd1VBIAYpBgHk
         uaP/jXjOrsDUzT9OTfuOrmvGlCvKfHBpEYvvuBOvolUkEeyntcYzh84Ybtt4DgWSUP9Y
         lhp0oSyGUEu/5EqDk/3nXUP3zNpGes3Nbj9O1n4tpAdBMUhYDxPomDlSoRvCB4qXsgF0
         1Xk4dsCb0Klwk9G0C/dR8kWu+NZrbCKhVGeUDPgsWtuj7qj6dceju3VVp9eTkIBNM9/V
         GpVS6mRNbmj2TTXMGhi89RHWpPq2Ikv+nHHjKq4FEuGde7Rs5qmhnN0bUJe0Krypv+Bj
         EpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462932; x=1798067732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=;
        b=kNGeWeRtqs0JuidjdY6fNcKRiLIi7XckpI3pTf5lQFuG0GlWxdrd+kKAg3IDtB7Osm
         LRuWGZcadTZ9Nuge+tML6h8Kb3qe+OEyAOVYM1oPOhRCALBY4l1uKu5E31Zl6AFXzyf+
         mEOTDwPmApRJK1dqS1hFf3ZhWk/DATtb3Aga92JMl0X/Hl4VfXCQcfG7G1jraIk4uqA1
         FLnOiVzeit+zTZH5lntKNiRdF0oNC8dEDfbmW91Hga4uto/26xtR1j5k/5/3LUAWuL8j
         Pn+429WmB2NjeRy4fvYV5FCAXCAa7CPtUnRIubq2BO0yvBFXPV0X4iZsUolNAh/kwCtT
         MrvQ==
X-Forwarded-Encrypted: i=1; AL+hErE1CTes9aVFjcE3sCCnYTm6+cS9r0N9NPgXZom2YIofyoHX9YBCyEw9d5M2TQIQE9E0zJOe0yZKerDZso8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkzesYxGFRbsKzXHwIUQD5kSOrb7yeFP669G+X91WDLJ6zQxgO
	8YC/jAC1ncK84n7GO1xZRQtU4eLyvMP9Ya0I8Urpa39bKE/hPgogylcJuJaiS0jt6Z71kl8qhxT
	wLNtpTUBIG8ee7i3YmaG/rnqM1Beq16P4moW/uHjEmELqbsK+a33tRmTWM5vg2k6Ga9haxeA5JI
	Y=
X-Gm-Gg: AZFdTZfO9mIGvzgnaNOuV1BHRGuNFPBt6WmUMk1yoaLsy/qwWcWr72D8XV4mTlcRUfg
	EOdm1Ns6VJnHJ7bnDVi3Um3VGpnQDsP7EMGS3btJb4z+5MI6WATEK4eCFQmIkQxxCTESIMQ00M6
	eYDKSAXTxGe7iz9ldVuDKAySrJw6GPPzEuIc41K6cDhmcPYydy+YDGA4RgGrPOwklLrHCfC/NO0
	lRUHcop/C5zpwODFvI8UNeG5CW3keFzPnNs3hKMke+K6q6jyiGO7NI9YHgO4rorwEOfqWQ4Twcx
	GWB2wYFxAKsGqM56kh9EiXEfig79kTVfpvMdST+09K/FJQp7MAdj9FgXh50/Mrs4Gvp7uUXrv2u
	9mil9Nsrjv7RywdBrn0CnuYiynklF5vByIXjF5wBIpCEaCOkIi5T2YnaiA9kqOeP9SpGmKw8aeV
	ztDRO0cDnnK4kQB7HV3qrjUELiKNozmcFjsAvUIFNT0sxrvwGVC/wZRcM5mlMH1CKH0j2QEJFc
X-Received: by 2002:a05:620a:40c7:b0:949:68b6:db42 with SMTP id af79cd13be357-94d485aaab6mr796924485a.23.1797462932034;
        Wed, 16 Dec 2026 15:15:32 -0800 (PST)
X-Received: by 2002:a05:620a:40c7:b0:949:68b6:db42 with SMTP id af79cd13be357-94d485aaab6mr796918485a.23.1797462931489;
        Wed, 16 Dec 2026 15:15:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:44 +0200
Subject: [PATCH 13/27] media: iris: refuse decoder and encoder commands
 after a session error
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
Message-Id: <20261217-iris-gen1-fixes-v1-13-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1811;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=S3PCA6svVRBAm8aJd4ZTGHr5vN3myHsC+kLF1P+dmMQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtqpTF8DtX3dVCgmyfCYFw1+JlaGmy2KaaFz
 N87nJtCHdeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbagAKCRCLPIo+Aiko
 1c/ACACAAtQV7gvFpsPYrm+Mfy44HS9sXjrlrJ5iVRZyvNMJou42SB1+7w21ZqxmOG7F5sRzu9U
 0Q+D99QZOYJVx3//mXA5QjamJL4l0nIwPx1AqW2+9WMA9vfNxDPdXt2eQ4WUzn7yo0OkRioeth7
 Oy1ndcbVcNB7fT4R92hX3YpZNZgJgqW/FMexO0e8yQzxEMFDqlLRWcAoP0Z1Q2ReOOULOkiPNxa
 hVnkj5b6LUOAS3UddZC3qbTIjjpvwHux5qOGviMRsL+zn4EmcnrpNRCxhLEpJh/NWIxPGg4G/xG
 bKoVJ/m7JQXN8ywY4nv5UqDbV5agvg28Yxb01aZUimCSPEuc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b95 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dAobwsFCaUZEYKZ_9yoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: WgI-IJaByhkfBtFxpFNMvo2mvy_kWOtX
X-Proofpoint-GUID: WgI-IJaByhkfBtFxpFNMvo2mvy_kWOtX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9EPSrFXUeOZi
 SIK66JD16gblOVwZpfeHTpzPcPFDlZYXPKcIafC0LVyPIuMkJABKHNd9mMsL/Yo2DSQJtN98O7Y
 pE8QBLWGshhsylDUFM+hDl1csrRSJwg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyslTLOo7ZnA8
 dgdQJnWXyIH+YNLpCN84yZHlcVNljIK/cRn/0LJMDPnuLUV191Cxv39+PEx7HeWB04tqgbmPIKt
 HpcM6a1cP44PZRs/kzYqf++FP/2iI/O4JJIGVl1sUL52/thai5L0wv+1FnyS1AN+IjvNTwJNo2R
 ouvRApccIgzcJGugGTzrmeKnEllT0jjZXiIRkhMIvM5YFqBbwV8EylxlNkRd/T1GRuckzRTCyJC
 ZoRu/I2azCusM25vfbu9174a28mfdgoY7gw3y1eK2UfVEAHiILykTJk76VkFvpnEB8WvwPOY3LJ
 ffNYkob7nDlFf003Yb7qJ/VLcsF6pZllzg2tD6s1OcGubXiy7mCl0CQJncueayPVVcNurOl3CnS
 rFl3enOkVpnd/flhCrdyULGvMu/okmfbGk/WPlC1IFQM6dBo24iWsoUFhKN86Qy9YYX9RJ91wpI
 0v+8p8MA67CU1Fqzs9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When stopping a stream fails, iris_kill_session() closes the firmware
session and moves the instance to the error state. Closing a Gen2 session
frees its command packet buffer, but the source queue is still streaming,
so iris_allow_cmd() keeps accepting V4L2_DEC_CMD_STOP. The drain command
it sends then builds a packet in the freed buffer:

  Unable to handle kernel NULL pointer dereference at virtual address 000000000000000c
  Call trace:
   iris_hfi_gen2_packet_session_command+0x34/0x64 (P)
   iris_hfi_gen2_session_drain+0x60/0xc0
   iris_vdec_stop_cmd+0x24/0x50
   iris_dec_cmd+0x8c/0xec

FFmpeg hits this on SC7280 with the Gen2 firmware after the firmware
crashes in the VP9 suite of fluster.

The buffer callbacks already refuse an instance in the error state with
-EBUSY; do the same for the decoder and encoder commands.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/media/platform/qcom/iris/iris_state.c
index d768ac5eba02..1ebbc7c50ec0 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -263,6 +263,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->state == IRIS_INST_ERROR)
+		return false;
+
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
 		if (inst->capture_setup_pending &&
 		    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)

-- 
2.47.3

