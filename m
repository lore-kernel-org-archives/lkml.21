Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281183;
	b=mZLdLQI7j8fNzYrgcFAFIGFHYRfw3/56qoN2VkAjpwPs8AkDhI8Egm64sJglIfTnenGm
	 Pz+87o/VCPbk51yE4Tjuujm1fSimkTrkiY6u6N6rjXXd1yILQFuga7Rvmkrtlw65/jR9R
	 qaajAfOClQZhxmko9XNgRhRoowScYjiqu8VWlWlJ/pRQ4RiRGkAfSp35muRthoj2CfMxd
	 gwkxKfxZ2/mSXQGZ0d5VdgwVkrDEU4eNwAQPi2BQUkDGFXKQ4qwKDuuRo3IA/dcYOxFkb
	 w6t+O2wdYU8kGhSGacHalO2lEXDilZewIJ7/pSIq0oiYSyp1NVOPcN3LurYyaYF/kRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=;
	b=cX2FJ0nDFyXqsDIm8Jy/6eM3p4XF6lM4jdqQwNdbilfp0oD5eX5JGhZlbwW7L6PGlIes
	 Hu4VVGNUzTzTbBkJXmlB9/jiQaW8XyXb1XWy2KheV5KU96vzGncuorNZn4eFxbdnmLGJS
	 QQdn2MQOg5iYcJvBZ8QNTlATrHqQn2SADSFcyeL+Vr3kWxQKQuhic9e+WPw8C/9RNgV0f
	 h6G1I7m8VZ7kDmSK9Xj3qJGMW80d0Tn4dKoUmQgaMy2UvDmUQrJGIYFP26fDFwTf90btP
	 s/+qKUuRbffb7omITdeVcHct1Mon+n4TbpoE6qefegdQQe7odVvA+MqD6q/j3qFnJeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hifkik6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gV/RHflT";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10ADA606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10ADA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hifkik6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gV/RHflT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k42u2684465
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:59:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=; b=hifkik6sQMFk577z
	hsNwrup6V9GGLHxo1+7mI4Qb7zw3FHHy632O6CW8/qDpyAYpy6UDsI8giZhu0uzk
	4Y0yvi4z0ij12blXVPmpZnTVhdGxtIdFK6ptK4rNJjSZmX7Inu1OXmLhbjqZclbK
	RFRjo8dE8qggNHjh39SbPuhPp1N3VbmQZ645QlN2GtHdA+UvcYf8oBcG+wEL5XR/
	vGHkXMH2990mLj1xRSzB4m3is+xsTHqj6Ec2OyKsl3n9KTk9+incUzDCydpFBwgM
	LTBUcB+hS3rwCNYdcm8QHsiUq4fjlSzhCVw9shoJL+ipVmQzh07vUhCJrxek96t/
	0QiA7g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbrg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:59:41 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so11721568a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281181; x=1796885981; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=;
        b=gV/RHflTiiNMN/69qpjMkamdBXk/JjOSvDqJY0YQ+WWLzyrkWmP24eXluXR7uoQOQE
         2d+ocVTXQq79IJ1vu8QA5qeHHkiTv8OqxjaJhd6S40FlB4avcq0fMxGzROhRaJMxnvjq
         U3jvd2ZhIQX/zIUk3X/5+GGLXTKFunIsF9yutepf4cAyCpgTxlreSeziPe/7CNeXskKu
         bHUV58D2b/y9Pf93oIfIp0UF/9FdFlUmJbmZK7ccybKN81hjJmxkcQmHezO4h7O1kAEK
         i+h3pDPWA2b/OcqiR2c0QTrUkOKvutSxPEDLSRg6Da6UxnzwOyd98RA0evro0TUZIavA
         TpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281181; x=1796885981;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH6FTOW6LzYl/mkw2sTE44XDksnzpTP5EmLgjofELtE=;
        b=UvHrWHM01QURrfF0DdJDv6PTGv3dHMPVWA/PVSzAyMP39ov7APTRedMnP4tA1+WmUT
         FQS6PLKnoAYehrBfVLqPDBNuxJY2g8zBp00K8/fVEeg32kE3a/FM2S7mCvWKkqL8FfQD
         hSkvRADB4xWlxtDLoWuvxSoDLD5DblJlp18fxx6pZ12m8U61JX1SByBG3M+9q+8K69GW
         u2P3TUh16MaLeZPCzV/Iew6b/BOHC7uiyHB/EQZ1fIROxI9neCrkFIpLC+Q0CVZYCUwq
         gufd56s8zkHtR0JV9IuvUoiKKBcAeygqtBeXUsSxmrlRp5WLVtscqJsuArK0NfyfO2lZ
         Y2UQ==
X-Forwarded-Encrypted: i=1; AL+hErHVman+SBS/Vl5hYv2Tn/wnvQ5E1AJCnl1zaAp42v9lXjKAUdOsaRq6DpSectd066b6Cv075/W/OwbE7EQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K7o7VZCxTpAj1lIPXdE0QWfZth3yJ9epbNrOTb1+jImfw3eKl
	GY2zowuex2e++ogvXEL+ZBMgK1EtaRX181pMaMPkEGzVYbzylJtr0cHWfSUs+HwVZZqP9FHx+VV
	GN+1Kvwiqob0aDP452q0SR9YcXWsEaRli4vVPcFPLja883xSZInnXOl+KSV+7WsGv3oU=
X-Gm-Gg: AZFdTZe0NbDP7Ags+DsI5BdDuHsu8jDPBpBjORuWLM4A/0VsDV5ih6Mv4PeFq4tTTjQ
	danTT1vnKJwlN7X4QH/iAIALC9Ycf7WGovsVWJW3zNO5fKcy75+GudUQr7wHqRljqZchYXOHsoj
	WfJDiJ1byecGT6Q5cU3QrP383+8z8prmZDBjwNeFaQs8bijj11ePPu22ulgAVb9ELgVwc8/zV95
	HSzJhXVp92b6ScROG7+vpzAsVIQ6wcer5Cio3nN65uC2BklbRoVfFOYZ+gxIJxgt0sZ6B1tdOli
	OUPG4iP6jDP0ji/hwp5L9p8xeSzwBf+wEizJxcFRSrUS81w+Sij/nVWE3MRwKgamZBZ37ue0YI6
	xU3oF7K/NIwV9zZP6Lyid+/lJiGevP13gIeY1EaswR5S0/PPmSAASveHM4vW3Ouv8mxQfwumgDE
	lDYRPXa1E=
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr37174755a91.14.1796281180852;
        Wed, 02 Dec 2026 22:59:40 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b41c8e0c5dmr37174741a91.14.1796281180333;
        Wed, 02 Dec 2026 22:59:40 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:39 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:29:07 +0530
Subject: [PATCH v4 3/3] media: qcom: iris: Skip register access in IRQ
 handler after power-off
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
Message-Id: <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
In-Reply-To: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=2555;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=bStMM5+qTOUVyOcgvZdDAF7LCHB1F1tGNRMjQL6CD14=;
 b=RCjDrmDT3RKBHgMe0E8HhauHoFqmTJfaV6wnh3/l8dW1CPtCm3l65tJRaycqSQjw65fabOk7X
 X5sYRN7ddk7CdGeAotgTIApuu88sV/4yDot3Uojnit2qtX8Hw88cxtL
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX+mjRWgzqXv/T
 wRsY98z5oGnUf5RHUY2gnRG1ujqBsnZxsJsGPQi25evjvXv1YjaGU4Ut6Rw1+eBQmY6g5KpGfj0
 aX9YKLdcb3mqmrlLi9lQKz1nBGWyBBQ=
X-Proofpoint-GUID: u8VRd1DWpZbFIcam1ogfQ9aCqjEdQqTg
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b11135d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Hq6AXxkF2pLUmTS5_VcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: u8VRd1DWpZbFIcam1ogfQ9aCqjEdQqTg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX+Ynh/dGb15sc
 +vUYaa0wKP94aDkTNseGOzcWWRPRvOxsFG7mZu/vsVmZe9BrgHK88p5gYBEM25BswVDxHFBsF3D
 NFa1o+5tTosNGQE16QfxnFy8q6G4lS1U+ZEzvACj5JS2J/0CQeLVEBw5dJvJn6UfpfqDubAIcf7
 eSxgD3JPm7+BBsCn5ycGaiBep4ocPFdyl6PnKhyMV/4AQ+VKmjt6HI2jqcFo+du6Yy7apZfKPyb
 o3k0KfO4QKsm/tKeAVap4PiCfW/h5+OvNR0XKCaZtuiGUfPHbHuhjHSjFr0eNKSghFTXn/IcTFU
 xsBJU87/qsgTp83tRwieF4V9fxI9JJ4Qh7kk1K4fgyOw01WISgwoXTEl9JjtsgeQJzWiQjK0PAo
 p3+g3BYUm3IazHqHqQ/EF1hfa/cjd5/utercuB6ITK91lf9hFix1if18CjiI9anpOyJCKvk7BuB
 xzOqac14RAPtEXnWZ0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030027

The threaded IRQ handler reads and clears the interrupt registers
under core->lock. Power-off disables the IRQ without waiting for a
queued handler. If the handler is woken and queued around the same
time power-off is entered, it runs after the VPU is powered down and
accesses the registers of powered-off hardware.

disable_irq() cannot be used to wait for the handler. The caller of
power-off holds core->lock and blocks in disable_irq() waiting for the
handler, while the handler blocks waiting for core->lock.

The IRQ is enabled only in power-on and disabled only in power-off,
both under core->lock, and it starts disabled due to IRQF_NO_AUTOEN.
So the IRQ disabled state tells whether the VPU is powered on. In the
threaded handler, check it after taking core->lock. If the IRQ is
already disabled, the handler was queued before power-off and the VPU
is already powered off, so return without accessing the hardware.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Cc: stable@vger.kernel.org
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index ed8d6e0368b4..bbc5d632473d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/irq.h>
 #include <linux/pm_runtime.h>
 
 #include "iris_firmware.h"
@@ -98,6 +99,18 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 		return IRQ_NONE;
 
 	mutex_lock(&core->lock);
+	/*
+	 * Power-on enables the IRQ and power-off disables it, both under
+	 * core->lock, so with core->lock held the IRQ is disabled only when
+	 * the VPU is powered off. This happens when the threaded handler was
+	 * queued and then blocked on core->lock while power-off was running.
+	 * Bail out without touching the registers of the powered-off VPU.
+	 */
+	if (irqd_irq_disabled(irq_get_irq_data(irq))) {
+		mutex_unlock(&core->lock);
+		return IRQ_HANDLED;
+	}
+
 	pm_runtime_mark_last_busy(core->dev);
 	iris_vpu_clear_interrupt(core);
 	if (iris_vpu_watchdog(core, core->intr_status))

-- 
2.34.1

