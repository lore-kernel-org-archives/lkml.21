Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281172;
	b=Xr6FDvmKrSVWiGrydU+y3Kd/GoTBjoJQg75UdAwvMs5PJVHWfcmv/Y954Sp+0Stu9AiH
	 wXvSQUhAE3YGr+qRGyGSV3ucCGj05BkJQc5Dn8bMq/mOSdUv2mptBsd0aHoKOImE0Lht1
	 cw/EJVpNlZgYYdqIplvo1xJhYNemQ5yzmgLRMKuQZjRBN8Xa983PLwN4R4JEe7PBbDBRP
	 ykTmB8vEV8GRu3kNxn9flEAlHrfTyBlC+oZXYEldxEhLiS4jt9juLzax0wehioGNxQvpX
	 aMMqydB7fsu0nTko3U4qGw9eg7DHnCQh2PuVUSPS82LgDoUqWea1XBOm+yIprCrItfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
	b=x4c5G7tTu+ZGY5+IFxStL4OhCXh5FkZFGRmWmQpWvtG4Yd8PkCO/9DzGfS6jK7Xq3KBJ
	 L68H2uOfUqdJQn6TvDZU6y/Lg1YnBz/ZyS9SvupCTmxv523P0/7+jj7Dmcz14IyxKcWLs
	 ccLC/RiK9vKz17QFKHQQcdKfm0ArJeM2kWqgqAhYY1eLPjrbxu7RuM+fVp/mQu+GrNJlV
	 R60k7vuAhE99jcVc8OjwJVnOGKSrqKIrc1qA2QaaBk3r6jqGf1E6CAXf9M12texWz1Wlo
	 js4iwrf0IGY3PF65ZEVRZ3pYjGDqm8VCPPA+Vt0f+IHvwqv/AQa1EdM2GWQCej2tH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzXkFx3c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8+T9LJb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9885606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9885606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzXkFx3c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8+T9LJb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jxR73479050
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:59:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=; b=pzXkFx3cta9hnHzW
	3H3Dx1Ah6meuNUc1X3T3G6VPH55hHiRH9VFqtV179qV6W2YQRbKeA2r/ypYruIPE
	OWuaaem9fsQCpWWz/P5v5C7WaGH2ekaP1Pdm4WevkP0pRgOGX2ZJT8Dtc4j8Mf63
	0nrKjixI68ZzHoQq+bdRTJh+pTcVth/X8sc1oiEZ+59ldWiHNwUNC6IPIZeOOAsx
	IKTm5kihFgrDCiol/JNoieIaLZrnhlIaQ3psuEre6G/3+3qey4VcpnMbbDqcz4SE
	FHBkR8fZWlDmclbvMoE82AWGUUteU2aV/Ugs842X+nO5oTUVzURCHZy3vmS6gRYr
	j7+i2w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395g37r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:59:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso9890432a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281171; x=1796885971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
        b=A8+T9LJbDhtRF4yNDhk8uKx2gpJb7jQAvYCwpb79lBSZASCfTXr8hkQAcx/nJWWV6F
         ART5qgrg3RtSd3p9ATKTojoficQlL8BOCoz0OUcz6aqG2iqUVKzngvo9+wjkwYxObB08
         0rXniDLQNhycSuulpuFpAgWBf0TXJz3XkbVnIkJKWTJPyfWsJxQBFVaGEtz0Dwv5rhq6
         BMWNSVAKf+8X61UDSnzh9ZPBbIPUao9ah1SKskoI4kY6pxgiqoT6uwOhl7c38MAUz3SE
         1WlUKLrKkOKgRlods7l6CkNtaj5ruhDyaCJAlzanaZ1ZGKEXovaazmz4jGogl9FbnwCs
         nJ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281171; x=1796885971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
        b=zO1O267zSmVAuLNg4NIJ8csZjQhgNM/AKYvbXq2UJ5oRtHPjd/TxBKemq09KmoQwtE
         64R0Lmu0tS+ss2lt4hsxpiLVsz/k4IYvLdUUcK5BS4fc70bTF/oyiYzwal3kleG2OZj9
         A+eaqE9kzLjDkxh9K5G/dk4gcqWVo5AGJIL/uwIRv5DtmBZeSuWQ8bZNCvH9DUJig+BI
         zHVQHudeHrJm+GHPVX7GaqfcK3SIBJiwx+xv7MJMx0bWJ/2+7TnC87kCVr7kIVTxzIfp
         BKlgla9gyzEWO4EBs/FZc1oUAvjozxqs0DAMiZzZFft7A51sy2Ja/CvXEDI4++m8w/LR
         IxyQ==
X-Forwarded-Encrypted: i=1; AL+hErGOVqv3Bly5Knb0QFhEduY4Pt25zRGTgx/g1aMX9R6YesjewuAYd6Bs1H1cdSepNLTGKQB5vMVw2XeiTGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NMkDcG18rtWHsdXHPyRGHAv4iaVmMnRIVxzbTHnw39IV7N0Np
	F7oK+gvx8bEYOmu/DMsX+O3/d4NQEJC95yeT/kNJlbXF134zj846GS0ptmPpahKaJe/3Mds6I3q
	jmpN/IKcYPo+Nvnwnaeuqw08aIicKDTY0TUHWIP5zfRmWIj5PYxGayaYVZFBoS4SyLXU=
X-Gm-Gg: AZFdTZfOLp7p/jiIYnWljfR7poQ+9yIFXbGuEBzwPXvfbnQfRdixpKHoWlh8Xkchr9z
	1fRssuJJM+F/eDDLPJoV9dV+krVTQbnQ/tc12j/6XFa05z4ozdQ6kXseBmEeLFl9BbJSMwEkL32
	gazyjpkXCk8MMxca3FrdoZBU6s2dhRqXHN7ul8Jc6sL9s17XTaTy76TWY2j/iqepKxGcUIe9ToO
	veb0pwlknKlUQPJd+xGDdLu8+QnEz5BZgR678ucRb+0g/ty6s6fIydXri71AoRnQ8vdcdxuiuib
	YyT/B5dA171Qd0TGmpP/Aw3x5/8jGsqHkzFXf+1PbrbNLLv6MBOI+rz+81exd09Nvz9VMIj2wFE
	Air8TlIPcJI21aeqfiXRLtEVJ/BRw1PB1O9kOPWW8/itRFPIHkVG1RxdGmdr1X6lG39zZwqX0P3
	KCt6QhHao=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b41c9080fdmr42356301a91.34.1796281170516;
        Wed, 02 Dec 2026 22:59:30 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b41c9080fdmr42356272a91.34.1796281170052;
        Wed, 02 Dec 2026 22:59:30 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:29 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:29:05 +0530
Subject: [PATCH v4 1/3] Revert "media: qcom: iris: use disable_irq() during
 power-off"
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
Message-Id: <20261203-fix-disable-irq-safely-v4-1-2774a9e036b2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=1475;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=YXMWNeV1pkqXZzNjOFu43kvMcBuSWjdiPLEN2L97reM=;
 b=GcmYDFWmEe0ztZle2w1Jwb2rcb1k5X59VPjmEfI4TeM9TcaqNtAgQPcB1UPFv4bMRcrEBSVwS
 klz5eU6rwpvD+mJuNpdVtS7KD+7dGLA1Pg91Uk505Lz5I6FBhvKtoLC
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b111353 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=f9qQdqNCIvW5R771ZgcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX8JtVf407pML9
 QhSxaXlvAFri6XMWYztid1ln2AntZFsSxXjYebHqLeVLWsOY/3OT5Ki0Wv0NOYOhM37FoFJ8e7s
 KedHUwKJUhBYYcbShR2Lap/As70i5Pn1A6WGisTLS0ROdI2XQwKd1iZzMZTlIX1MbKL7wB8tfMJ
 2ftSs4yUcb8EK9YzbFKiz3I+CFWHvgGjxHEF+XYbYG3RGstEaELbpmvnnBBFjOd6XgsTXgFu2sy
 wYstecNRWar8PIA4s2zsP5XMzIA4zNSLWu3SOsjgvkG4CLFmRbWkuRQLzReubVeBYvxKuA44iRN
 bo+mJbvfFSywpB8uD88v8ifc6UtRQiA4XUJVnkj5ihlQMo3Hh/53M7JyzQYbZbCyZK4/8spzMja
 F7hl6gXif5inNxOJxYZxfPhb5DQlQWtgTMUoMODHqDwTQSv+WuezWjo37iTwqUMXiRFKXbuSpq2
 uOEVZ8Z2Pc8qJopoDMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX1ODb7HanTIHH
 AiKKVCHPS4UIdHa5rlBvx+LToffTwljO3NZQJazjecB2aebuvfs1n59ya2UALsb3at+oayJXYk1
 MIGHEFGNDecQ7T0Sh3E0PPQ0SYZ58VI=
X-Proofpoint-ORIG-GUID: j3TasZSpvj1N2ZSpuY-MNWJ9L5f1G2uL
X-Proofpoint-GUID: j3TasZSpvj1N2ZSpuY-MNWJ9L5f1G2uL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030027

iris_vpu_power_off() is always called with core->lock held. Its callers
are core init, core deinit and the runtime PM suspend and resume
callbacks, and each of them takes core->lock before calling it.

The threaded IRQ handler also requires core->lock to proceed. If the
handler is woken and queued around the same time power-off is entered,
it cannot acquire core->lock because it is held by the power-off caller.
disable_irq() waits for the handler to complete, resulting in a
deadlock.

Fixes: b9c2215bdedc9c ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index 243bd845349f..1e183fc4e58c 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -240,7 +240,7 @@ void iris_vpu_power_off(struct iris_core *core)
 	iris_unset_icc_bw(core);
 
 	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
+		disable_irq_nosync(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)

-- 
2.34.1

