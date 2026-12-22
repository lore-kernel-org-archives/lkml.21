Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922494;
	b=J6QtaMtyHZaUc6GY5jLcGcQpZOG2RV6pgJHIzmzX0DlEqulU4mcPDaXc6Yh6TZLE4TgZ
	 veolqZ+t8Nc2cXoxmuPD+tDlSl5HGTsJrNXaZGVzub/cFOcN/pBPRaPlMyCZgWmAFXf0j
	 L9VUBKt/UHiVIHsk+yUPmzDk0Nq7e/LEHmM+aMzVS9j/23VHL3nAnLcQx/fhN1Wcj0RJO
	 6UWtlJrW+Ifn+VOJeO87IcPmg226eK6+sk1mjxvtBfwLX3g3ElvrytJBPSm/AMk4+ivLN
	 eHE1OPLRUX94b7ZLhlp4RKSy2Y4j2PowdRBzw0fsrSVhMOU2fFmcvfn+VoLT3acT2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
	b=LWotxUHzWukeqaW31DISzBhdYH8wy1YbbUH7DhTpmj1brFadzywBAXpSi9nLllf/Iubc
	 74eKXubGe2cyIcLfSDmN5cKlNb8ArPzTwo1C0+/s/YKqN3wqE76ximum1W9l1KM8YgDxZ
	 6eNLah6esCoG3pyauAWAfqob1Sd2j4XhwStMN2jun+UUX6SG+Cij6vIfZ2LE3R2A3YBm1
	 OkfVFsEX7oYhwnVa1uZfq/rhjo5V+zZb4AdOt4PmqaAm9FE19413MKSPzNCz7hT8V9KpN
	 4bGdfl1Uij9YSpWYOcoKPUIzk7oINP1vaMO0NB95sAfAgTxPvRPnjCDkFdE7nkiLB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2522B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2522B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V3301518781
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=; b=FovgBtzOc83WH4AR
	1LAQ8dju5ZqkSk08m2KJysf2UAs9lXeq5yEMgGt/IghmiILsSLfGJrYBpENfCRGY
	xAnXPm8Ay5AhGJnzrKc+Y13A+WONZ5JyNTWLrVfxlWKLBL9dH7roFDJQfhgM9Hof
	hIlbAcOWCAW+HPyjKJftSn2KNEwCyuVeWJhWArVSx7O5zLYvK3ESkwsRgJTs5D9+
	PKqslxAq+J0VhbyGQv5cRn0zBI78EWkqfmtoiYuB4KiXKGw/Jg19KIp6ePMiDZgt
	XxWaqtFQKOzhAva3EbgkJx2aGAjKLfK5VqUEyKAFKxGUV2oQVHKeUbik7+uxOgRX
	d7tcug==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvasjcg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7720c6979so6231475ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922492; x=1798527292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=iV9ghZ1GWGKE4UXwbzjMX2md9fC9xRearOVqMWwEfVzikwNlgFTnJiuJXOWw1VH8E3
         /02YMMK6PclL+7F3Nvh6XYMVRKxEHyAUt6Jv307EkNHquq3wao5lcOo0soBl/4ZIqCBr
         URZIo+whurJ/rDQ40OJWfO7hZiua+InRfNRtsoRanJIJTOdqac+0N0/uFrgZyGV3khp2
         HXcFvWmj91N1M1Tryxz5KhzaKY5mEozb95npjFvkaq7ECQyBFJ4GKDdd3B4EUeMNg3RH
         1pu5EZTfLMzzi8yPEOB8AiLtiCtf1axK4vM2p9TpVbg4qgO1Oy1lit1JS3VKFeYlK8S/
         Z7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922492; x=1798527292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=U5NROB7/moAsHqyn0eva+CpPR6smXc8YX/o+Xv/QqCGrah5Fqyb6eeftmhkWf5V7mH
         dPimv/7KgkcB7wgtXQPz+spVxhnklmAoSv9M0hwKLGoYDa68IhMH48hvqG0V6QplYsUd
         4yQOoDAEz/6pj26oPbyMK1k7x59bOQTyAecAvB6x54cO904Xg4ZlYCRu+trA7gj2SXfw
         mGVTV3/QFidUun6o21TO4JgGaykxqm5djAeqiKZu8pla8iSyNcyQJ1cZN7s8xqCIDeBy
         LrmyuiflNvqVl4yZJqhNtJbeweOcsIGaYQMq95Wss9miaS9U+IWbbmhxfZCz+48h6FoM
         Kp2g==
X-Forwarded-Encrypted: i=1; AL+hErEAz8Jek49hNxTHBtABfmLGV9fdeYqRAUqiQNPzVLl8Ox94EpJAeKy6OZqsH1VxsFHVmzDfdDSF/BPqhQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDhChmpvTHeMrI9Yt7XGj4V3L9EgiiF43jTPiAu8oXWQJqYOIn
	7dNZ2DOPaEkp5yktZ75CgcNRCcQhoKRF81KAEjXhEsvFOj5waA+Ln83POL3FQGSCcN7D8mmGJl6
	ZSBclS7M4Q3pDC/MNaRUAWf+0/yNEBeQ8qHOLw7N2wClBEYdvBi4UguUWZKYTWfYYAPc=
X-Gm-Gg: AZFdTZdAs0+noqVf0EVTDwjTO7FjfYUeHlbI0cKtQ7reUXl/CeuZ9dHKVTUSn84f2o3
	rDetb997TP6NmlF1adRmCAcm/29gZ9/IqRWd73U+foSZiXS4j14C9ANCjKxSJp+IGB0GKoII4t/
	Kh6KYHrJVA2ZnBX0lrW1M2n2u9Zyxg9NHFBcqB1qbicLoT1paT6SVSQaxDNyRIqb5PpHKKr5Ruh
	nVP9rSgZ9AV/DpfLmSpjPksMCHcZZrchVGcdyLBs5gaKEMs7DXrdlsje19xWi2rE+YxCeSX0Otg
	+yAwoRW0XwdwRWZlW0snHNsAsHeArFHhud7D2YDncqV3PV+CojI1zOVHVznJr0R9JhqAD93KXSI
	jZjNzwl5zgAuDsTYqFeH7Pcb8W338ASX4zdZStbEyTRtKuho3PS4U8wc4fI40epFFdd1mKa1a0m
	lyTKZznuOIjN9WqjY=
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261355ad.35.1797922492069;
        Mon, 21 Dec 2026 22:54:52 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261145ad.35.1797922491619;
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:21 +0530
Subject: [PATCH v2 3/5] media: iris: Fix NULL dereference in the decoder
 instance init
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-3-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1131;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=RrXfzmj9WO9fyYrv263+NufW8iCMqqMu0I9dwsrXIko=;
 b=CRADzy5N7zkbmyp97aMUb4tA9vhTKDXg609yObegH7THo0orAnHbCi2sDZF4POGDqNLaH8sFN
 +2NBpMLkmwUBJK+0ANOHzmfrlsvbgX4a7TQuk/KgFCVASLVPv/tuTM8
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a1ebd cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QVit9S_wQwOreKLCQWgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX82yviU53YJQC
 eG2E0NwM4Ca1V8TrmUFt4y9ppdh/9xzbQBNf1yecob8AcfjWOBGLv3/W55d9VZmFXC9RvPH2dOW
 jkPqD/zg87e0ogYS0Xw/efZuEKKavLpg9jiFelHxdEAdnMuJQpbp39+mHAmBh7Gp/G8x6ZG6u/n
 ehGJourvOfDX+Fu5Q/5l2eUQhFlAXJ6YyXULd9XE2Wqa7k93Ef3aV5fMwUtZBw3fTfhyyMQaG8Q
 idwV848fKG6hCseJgpaGOCXpUVoxa08SCK4AM5POavfXNVX1SG1G2UBJOm6hGmAS2IYG5OPFQrz
 EgVuBAbroLOBFBKT3H2Y72IsMcfChIKGF/gzTmFQf5vF/qSEcWqMyOoX2vG3hS/aCjhu4V5qGwG
 oVeJQMeF+GEYyz3BThSprhcwDA2hBc3iazjsaELOmxSXkZ6HpS7oI6OUc0YU2x7Hqkbq9KNRcut
 GmSXcnS31gKMWuci0wA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX7ZrGXEjCRgJd
 DbV7lhxZCcQMEx8c84MecS+fARaWbcV1vLtpV0p+e89DFu7oa9nZiCLcNvJWtSHfbuv5QgJr2fA
 bcpcbMPYZKGAC0svY9r63fvjrRBLhic=
X-Proofpoint-GUID: 7yjV3O8xu3NMjRB1VY0LZ8hEVUmxJbQz
X-Proofpoint-ORIG-GUID: 7yjV3O8xu3NMjRB1VY0LZ8hEVUmxJbQz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

The decoder instance init uses the format structures right after
allocating them, without checking for NULL, so a failed allocation
crashes when a decoder node is opened.

Return -ENOMEM when an allocation fails. The formats are freed by the
error path in open.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb0..2c7d173ebd0b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
+		return -ENOMEM;
 
 	inst->fw_min_count = 0;
 

-- 
2.34.1

