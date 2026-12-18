Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595001;
	b=A55vzth0uvK+pTjJLxHuMR3wuuGEv8HQtl70LvgdRPr+VwvOPfKLApVYowrgRdMhgNNI
	 IE92aYpqpexZpSXUl4izWWCgeKTb3CExnbDzQJEJF7P+0L8729jsWNrWbnE8jB9qpJ3js
	 A4MKPrb8IgwjhhXf7xTxsa5XY1BG65JysdVS2MJalD/wkgjNcrDiCptkqvBQcFQZADIZi
	 7c5S3CWLkWAds187WUI5l+zTdheXQu7ndl6objS0IIvwrMfFF1c0n2pFbLmo+yYW3pZ+H
	 ZWrE2K2xEmw2umMuvXvSS6mu2jpftue9xJW+t5iiQ8pyKeJZm6CglgFazDzfhYLsbTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
	b=e0pnv/aL/a/aVYzBnKFKsdDKFGVMEVOpnteHu1ireFAXpC0ZgWZtlNChNrnYS1yviaPu
	 TAf9beH1OKMLmdgBjplaiDDuK0HD5JiU24HxRm32+AEN/lNZ34aVlfJaD3a9/5LVG0QHY
	 Itcy5VYds39glByYNjRfoElgX4G82ujDtPgg3P0ndOBbkfkBdDAFkAR5Vpy0RmBXe7swL
	 9LTIIgM0mL1qqCKs2aJD/FCRzD3trbipOI3NXgg4nXFE3kO6QplP6Ag3QNA5QINXG/sMG
	 qOyPtpa61/CWNoWoUIW50JRbO1Yeuz646B1FlbvvCTs4aiqxP0O9RMh/+iRtHbeC0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmGG1qa3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1a9QUcQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B5D606C369
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B5D606C369
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmGG1qa3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1a9QUcQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfeY5471326
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=; b=XmGG1qa3Fa567I2E
	Z7mw9+xhWTlrPHHWM/Xr4Qazq5rwiy1iJXPFkaaNSee8eMvv52Lmd1zVjPjmUWJ5
	U+fe3EvOPhFtP0q0lplr/6ITyzPYrDycz90XvPoR5Y2nSZBfpfwYd5IJ1ME4ryM6
	srzK58ZVYWuBsI96gjZ9KVaYUcM9UpjGNHYo61vGicc3rwimLDDx1oHRSoMGEsLh
	wM7gH9Yvpm6gedEwIiphuCIa+C82YuaIqlnAgONjqgh5AcDbZ8Eq4yGyXQkVUSgr
	w8oRzG6jwdR6D3FuSCqE/DLsADLh7R+a74fuYQWD0fhYFYuD3aZU5P1gfIcaVHpc
	g5WOXw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9tgh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso271879085a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594999; x=1798199799; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
        b=f1a9QUcQ8WRG83isM5X4uYiFIhWIEyr+5ijsl+BRgyR17OzPz2j0p1AQErDGeLPZU5
         xD6GL1md8S8CT0Z2bCZnC4zZr/hF/mIrcAeJe9SDhVFLA+ew60aD7loYlefteiaP5SVl
         jHlfco+IktbjrtCPxWuEeT/lOx63E0ARRiIlh4CSq7x7SDqEqQ0Fet1IfTIWHIRX70h8
         sQVieNRL/1evC+1boUyIfDZFZjMyjx4utoyGs84xI7A4/3UcXwl1inBMbfuyz0KjoHci
         WRh362HcJIv8MXlbFDCtgrA4RbbYQod8xg6R8deDn9LkoDB4Mk8kpGwWuduJngXfF87M
         H4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594999; x=1798199799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
        b=wLd1kKbM6cP0XSgoki5MRvOSMqbuNDO0cqlPHaIj4z7bQLhQrl+EIGvItQ9tECFNpQ
         PkeUpVFAviv+rzvyDo0ptzO/9aMfpImbxQghg5AaJnH21qG2i0iMCyCIZpnQjC47xbM7
         t5H+s98mGx1M6L9JW3T/UgtmbOYaUmOy2zqW6+3h6AYG/n52sgHtnF2PfPrEr04B3RT5
         kzvb+MuFL34Bhe9Q9oL4ZgFQJDAamZkn5JO9qNH/d9m96Wb2DMeKLAtvsRSQ9HEYrXZo
         QkroGxCGWqAID5kf++HspgRA23e7YhrYWv67n7v7a8npxq+Hv8NiBlsN1M4f35hLuG8D
         IbXw==
X-Forwarded-Encrypted: i=1; AL+hErGjDnJ50PChwZDzb+rx9g+yebY9tVEoC2BW/lQ19UKyOyEH0zXLm3QUUYt0M1I0ptoiv4PI7QfVifj1TQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1FF1qAZSr9MzCrcQklNllirtstZvNCG09e6jw8EIHU2b3XbpA
	ziy7vpRQX4FQ7e6eNZVLLV0JQyCIoLQI9m+f1sRgUoekGqYD1Gl+9FX15SPJg6C1IJuUnLykZ9f
	ZrVB92pt8TAt8FngpLkE195ExdzUsyr1r4RTHHSwSGpvzySWoJ+JzaA1sSyNebW6J9Mc=
X-Gm-Gg: AZFdTZeZoXags1vakMNiqo/dOtfCUuHnKr+Q2NP5HoBn+13PrlpDkdgxIlBvmJa0x2P
	2/wTKbfAUnyeaXmAyCyAMzD7PY7IMSHU/oRMSGm8MTzqIljAPqFTe6m6+Dz/QNhkPczw/kXD6lV
	eStATUEmPohgcBxzmeYROs3NvbyaCPHi8oerk+wWg0xEApRniTpV2tQvlu2uctfzGgGUsZUWUB8
	i4PgKsKmlQ9Z2bj+hjTD104tQp+ELgIB7uji8hpQS8SZdbNZAx3VGV8GOyTD8uAQYLS4fxq8DeD
	29jY3EjZkiUlgmSIHMCd815FlueGtPcfxNFbhMmCpW5KgqWIzqRpMRsBbpyLO0ZuJ1B09rAeL5D
	mC6iOwLSXBJTp2aGQwAQlqgHwpzqpSH+4F52w05t0twdCNrY6dLbK4aZU84adM1/cjLt4GKsGLb
	e2NMAnlkQM23MrOro1vRDIprsNvYW5oRVOJgkpse2K/4XDVgJcJ7Kk8X7bi0sZzEfHEnnj6u7S
X-Received: by 2002:a05:620a:40c6:b0:949:3365:7402 with SMTP id af79cd13be357-94f11149d91mr966974985a.17.1797594999023;
        Fri, 18 Dec 2026 03:56:39 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:949:3365:7402 with SMTP id af79cd13be357-94f11149d91mr966972985a.17.1797594998483;
        Fri, 18 Dec 2026 03:56:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:49 +0200
Subject: [PATCH v2 26/26] media: iris: decode streams down to 96x96 on
 AR50LT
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
Message-Id: <20261218-iris-gen1-fixes-v2-26-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5329;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+3xgHhi4PxASilANLXbhwSkhdtwKJuSqPtjk5ZxUp1k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8+YfAwRPkFr9POwpMiW6lAhb9ESX4pnNALb
 Q9gEFnWT4+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPgAKCRCLPIo+Aiko
 1Rd1B/4jTVuzOEdV2dR0BX5q0GN1X8PIn76n2AuS96I3+P0i+KVaJ1zr/CPGmng3SqWklEg8s/3
 cImugzBNibRbMdO7fFoLqQRuNsm6YNPhJbSUN6Ph36CGcpUJfgDc+NVKqY32NDFzd41URMeC05G
 TzNoAYty76A11rToKm6HBAmKbV3uKZcp2wLtdcAyjThj0XE3fPwBvp0jKcZPM1oZ8kS5ghscqrv
 FicaO64Q2/h7EjXYoD71IWZmCtXF1xCX9IlTPvw6Ks9mlfeDm6vORg+YIVtwq9NtaBJ6NZqBPyI
 FbW1bvk5Nr/aczIGDJx20CjHXmn4lfjSK/uie3sbwWI7JTNR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+IyXTVx9RYH0
 MgoomaIhIITAnUmGRQAKBIInU87CHatqbdAYcEkKw5xFs0+WEour14/s9VAMuHt/U5lD74x4Kgc
 U/iBjERBDooCG1weqa4FVfbx00s9FKI=
X-Proofpoint-GUID: Q12d14f5-jsfHSiE6RxbmS13WMP0hWcY
X-Proofpoint-ORIG-GUID: Q12d14f5-jsfHSiE6RxbmS13WMP0hWcY
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251f78 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=XtCv2XaKaBfMw8MkulwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8EJKZjSYkx42
 adX/1us/30lbqyPOjpQnbV6z2Co/0YGKNZ3Kha+HRkdEpy79xF5gDsnGoIq0QlpgnRp/5ZdoyFv
 MC6K0H/tkq4NB7yz8LwUAp7y+r4VisiGl1VM/i+fln1fAK9qy5KwS16gUyCqtTId2tucfNymXYX
 Fkd+tj0hs7YZc1bm2cGFzDKo2vDdqRKcs4BaAgq03S31QWI2OPDymsoHUZsNj/6QX1cL9jvCMWy
 soCm+leuYvdcsY/QBUTB6Ip0nCnaQ0KcrGkt1vwMwsAGhD6nLP/Pj9oERGIH/xytdHJXh3n+nVH
 fQXbk9dIJmD6Q+IljLGkbHOjdXHOyI/3BLvdrJxA3LSTeIGWNS1rxA3CoJPH1NBgaUAzLvgfsDE
 d/1n1IpauP3yzMnQmZA8bsFfgT6ZCWsSIhpLGxxU14l4aTaJuf6C2+ne8TIwXphDOMDRhEJ0m5O
 I1IEfYkH5vRSTKLqWuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

iris refuses to decode anything smaller than 128x128 on AR50LT, but the
decoder handles smaller streams: the vendor driver allows 96x96 for
decoding on this SoC, and H.264, HEVC and VP9 streams down to 96x96
decode correctly with both the Gen1 and the Gen2 firmware.

The encoder can't follow, as the Gen1 firmware fails to encode anything
narrower than 128 pixels. Add an optional decoder-only minimum frame
size and use it for AR50LT.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_platform_common.h     |  2 ++
 drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c |  2 ++
 drivers/media/platform/qcom/iris/iris_utils.c               | 13 +++++++++++++
 drivers/media/platform/qcom/iris/iris_utils.h               |  1 +
 drivers/media/platform/qcom/iris/iris_vb2.c                 |  3 +--
 drivers/media/platform/qcom/iris/iris_vidc.c                |  3 +--
 6 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..f8d25dac7fb7 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -117,6 +117,8 @@ struct platform_inst_caps {
 	u32 max_frame_width;
 	u32 min_frame_height;
 	u32 max_frame_height;
+	u32 min_dec_frame_width;
+	u32 min_dec_frame_height;
 	u32 max_mbpf;
 	u32 mb_cycles_vsp;
 	u32 mb_cycles_vpp;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
index 43460b82ae77..7498c4049f68 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
@@ -75,6 +75,8 @@ static struct platform_inst_caps platform_inst_cap_ar50lt = {
 	.max_frame_width = 1920,
 	.min_frame_height = 128,
 	.max_frame_height = 1920,
+	.min_dec_frame_width = 96,
+	.min_dec_frame_height = 96,
 	.max_mbpf = (1920 * 1088) / 256,
 	.mb_cycles_vpp = 440,
 	.mb_cycles_fw = 733003,
diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index e775e3ebf59e..5c070ab9b30b 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -32,6 +32,19 @@ int iris_get_mbpf(struct iris_inst *inst)
 	return NUM_MBS_PER_FRAME(height, width);
 }
 
+void iris_get_min_frame_size(struct iris_inst *inst, u32 *width, u32 *height)
+{
+	const struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
+
+	*width = caps->min_frame_width;
+	*height = caps->min_frame_height;
+
+	if (inst->domain == DECODER && caps->min_dec_frame_width) {
+		*width = caps->min_dec_frame_width;
+		*height = caps->min_dec_frame_height;
+	}
+}
+
 bool iris_split_mode_enabled(struct iris_inst *inst)
 {
 	return inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_NV12 ||
diff --git a/drivers/media/platform/qcom/iris/iris_utils.h b/drivers/media/platform/qcom/iris/iris_utils.h
index be23acc0e848..b6e61e7c9758 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.h
+++ b/drivers/media/platform/qcom/iris/iris_utils.h
@@ -44,6 +44,7 @@ static inline enum iris_buffer_type iris_v4l2_type_to_driver(u32 type)
 bool iris_res_is_less_than(u32 width, u32 height,
 			   u32 ref_width, u32 ref_height);
 int iris_get_mbpf(struct iris_inst *inst);
+void iris_get_min_frame_size(struct iris_inst *inst, u32 *width, u32 *height);
 bool iris_split_mode_enabled(struct iris_inst *inst);
 bool iris_fmt_is_8bit(u32 pixelformat);
 bool iris_fmt_is_10bit(u32 pixelformat);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 16402938aae0..c76c5b1be74b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -37,9 +37,8 @@ static int iris_check_resolution_supported(struct iris_inst *inst)
 	width = inst->fmt_src->fmt.pix_mp.width;
 	height = inst->fmt_src->fmt.pix_mp.height;
 
-	min_width = caps->min_frame_width;
+	iris_get_min_frame_size(inst, &min_width, &min_height);
 	max_width = caps->max_frame_width;
-	min_height = caps->min_frame_height;
 	max_height = caps->max_frame_height;
 
 	if (!(min_width <= width && width <= max_width) ||
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index b15bc7e5ca55..c839891a17af 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -394,10 +394,9 @@ static int iris_enum_framesizes(struct file *filp, void *fh,
 	caps = inst->core->iris_platform_data->inst_caps;
 
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
-	fsize->stepwise.min_width = caps->min_frame_width;
+	iris_get_min_frame_size(inst, &fsize->stepwise.min_width, &fsize->stepwise.min_height);
 	fsize->stepwise.max_width = caps->max_frame_width;
 	fsize->stepwise.step_width = STEP_WIDTH;
-	fsize->stepwise.min_height = caps->min_frame_height;
 	fsize->stepwise.max_height = caps->max_frame_height;
 	fsize->stepwise.step_height = STEP_HEIGHT;
 

-- 
2.47.3

