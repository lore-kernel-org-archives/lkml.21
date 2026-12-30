Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649580;
	b=4ArVeb45SBBlwBM34QvvnLUzqukPoI2WDPLuLuF+lMBFaCTg2gvbwuKlBLP+Oo2XzUcr
	 deZZja3rKa5Cj2TEu2lvT7GToX0tcdq4IJrhzBm1CU0LWNxpWw3MEXdi6tdWIW4VWw0ZG
	 Fta5RpjpjhmQkG7Lpj8TfF1Fl5k7oPFnivf7UgaCj5UmBLqMinaZJLcn9N4+NdbgAxOgZ
	 ii51UwgniaEKbIIwWuXWn94o3zK0KbiEu8bDFuwbT4iOfaxMClfkEKM9p1K6lQugJqS0X
	 Le2vH7speaTs9XUX2f12FDbkhxMm1q/QA0ExkQvutbf0j+sDs8sk5XVmh8b6Js4oBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
	b=orAVTor07MWfoT43r3b3zUZVJ+P9gWnhF2vKC7Oc20VYLb9Vijr7gMLtB9Loo+xfAS0/
	 Ayciqur03hZaGYVZ2Mn0XmSlfnlnkzhRv3xe5B+Q/VfWfhbPB3CiwQTYvUA7XuuzPAllF
	 Addt9SuL5/VN8rzSvA3B5nC5V0HTAiaHH4bnFlxovKLQmA9b2YHWVJlL8tMB+SZ4d0Ixp
	 WwFqI3+mo4nk3GrYtosPpUit7cFyZhQhNaDvuh/5TqIfjAB5EYopda8nWkC6HMaDr8yKB
	 Sey3R0kuNHHx49Ps5SA4+q1qZwZ5OUuxlS92wqM06HPyp38FP9tf7+eKszaTPG3lK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrBNIE6E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA098606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA098606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrBNIE6E
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGq4Se2830948
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mzGvZKLS0Dm
	YN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=; b=WwWmRb8CxJrAksP5iZGt05O1ht7
	VH07wC7TjRcTKARyQaXygnCrul6pKN93pRS97GHbK5DMfisLLG2SKM4FYoAo8UT8
	x7UEQEtLaL48UMuhySarRihfD6zGPA54AGRGBDuetQwwfGmBU9PlwtqBEx6n3+OW
	KT7iLnfROEAbUBHmt2QHOTJM5Bo0LGKA1qgsAzqW9ThxbXvO4MMViP3/i8VJXsUj
	Co+HbgmiIL4BHLhzhU47Z5iGLbTWPFduE1ixhJicgVVVRr33Mfan6a0ml9mF9N0g
	WhuG6qLd71Q3iA+1VScwxYqjLaCMlXFlp4tx2jbmTwKMZ6QZdkGLo+6Q3NQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa42ah0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:58 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso5380352b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649578; x=1799254378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=UrBNIE6ESPpufvbZVaYFneBx34MriX4amFQW4MPXXpo4EjVMmm0mwoorr6GhqbDq9C
         gHtFOZfJUuMYnxxkuCJRli47YtQDX2vMvGQJpOVjB8/eFtV3rZYwADIKnbjJCm2Qo8Qx
         rVnJyVoCW8WdeP9Q2d2arWhCI/ZUM8I0zHvltqk+ELNdsu0rxrfHDMdBf/3Zf8V5qhRt
         IRg3bpcEUtUOK5HCp49e5T326W/vvpyehoW2e/x3V6f9gB8AN2udwM5UYxMApEEQ32/j
         6WxXy0ukp4exVvA3uuCOD1QvG2a6wwUvxNqictf7PHng8XdFe/3xaVtLiH9fqst36Phq
         BaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649578; x=1799254378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=ddaWXsfBbk9MBJntXVJHb5a19QL+8IBgtsqyqGUobOwD9IF9i9PNsnylDrXD51LpqJ
         ZYoY3DYo7VPy3Rnk3e16Tso58SliGF6F73Tc1FEM3b6HX4iCvLjt4dbgVGdzkdCXpvSf
         DtHemzACe09TSfdlK09vdlhK28p31dsrm6xuE716apw/3ZhDe9sisBm1jCz8nDmatFuu
         88s9Vi44eMwN1e+zSlh5KrE869Icnt9OlRu4Cdo2Uxt553s3rwhNPftTWqhImb/WUFzy
         Ppv3aXT/3N9TRkqErNMmCf04VI530JsEt/9pDmUb271HWmCYV01UPKbccu6oeDrQ4CN8
         w9Pg==
X-Forwarded-Encrypted: i=1; AL+hErHmiEWmTvEXzCd9usQgeu4qKgaSIRRwtnAjCZZKwzZg7MunIzprJ8lyNsc6gWcaNtNdBZZI/TvVORFhppU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyrvVleKtv+Ar5giUTkEkmo90PdL049G8eUDamaKDFGuytl/S+
	4SLFxVXuX41xvIMDTMRDdP89VspdKRN1psuFkR0vBW85t3QrumRSU7N8MlpZii+gs0BeUiD5vzX
	nLq9r9M+FyYVsWqgutlA8d+fmGMWOzlojjACzKprPTdfuT5ZrPaDQ1jIIW/HhUe+exJI=
X-Gm-Gg: AZFdTZfnl6siX2b99kmbcazcCN0ebLPSagLCcUdQCEXxLDy6mO1FeU5ae8hNz1ePowR
	/PuW+Cw7PMrtTjMjil4081u1HWuG9cjLd9RUNeasnqadodb6lHJ3XegRgctSmUaYeO2BFUuTtv1
	wGXDd18sk2uQVFE0px3nnniIe0aM0saJJ8WkZW7ddS49h/7O09So46Vv7QSX+9tgP92qk66tzax
	r2mYIkWdpYTqqVXinEF8zMGIh6aCC0cfx5iSCOq+Sh5VQXBigRqV7GHf4CEbcj6xwzVdAeSFF2P
	bm8yS2lxN/5iahcUmJGQdM0rE6cuQVbzyX3c/kOddJfrc6WsKrOUahsCF0l5ECWJ5heL75q6SAB
	WbTk+0WEmmoQS/Xuyizvu24jtarvnodR4FR5CwupRgHowNeflYMtQesta57yz0l/f8sd9tmjtke
	o8miKeKbqUIf2EzeU99tU9bqeYKK9UKKr4hv8gzSbl2BqcSV7eL411/aX08krn4PrXLluR2Tc4V
	yo=
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034060b3a.7.1798649577635;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034045b3a.7.1798649577163;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:56 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
Date: Wed, 30 Dec 2026 22:22:33 +0530
Message-Id: <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX/GsP7y/5ymA3
 3j55gMg7k7skK6A8YNmPYTwjYqhk/U8EdTgzBTS6VKTrOt0Dwq+TGnyrrtFCYwRqWs0liZeR9+q
 7zZ3eQMEOnyfsb86atWP+Eo7Nhzu1XpsbCLNYP2TwovGzBH5GbPwyN0/XxPEJ6Locv6M2i0Bn7Q
 m5zKM9dgxp2jK3b/Qc0DaeIQPSepT0DFQzwKyc5NnixQCzkc8+Vi4HKimcsPvlAnX6RvDfSqppj
 J64LYJlQHQai8IbgidPPFJLex0ClJ1LghwfKkypZ0y38dYpZ4e5i3E900B292n1ZqNseZRfdLnW
 wXW52dVLqBKwxlNUvc9h5OWmaGEGctuQsIDH8UZzTpeIaEevU/ZQAmEd+v4lXbUN0izLqFUGzFZ
 YOOTex3Yu4Gx8W+bM0/y4uzUgqk25BWjgL20nhEM2+LRyRaVU+QxQjBu+I20YFD4H7AjhDqXgFP
 MgfcwovEP6DES7rfzuQ==
X-Proofpoint-ORIG-GUID: dFKM35NpIJ1kwv4G8nal7_OQDsi2f1zi
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b3536ea cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=_CERGKnfinuD59yQKzQA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX21Genv9o42ST
 NEr4M9Mo21KCmuGVGole9/gfrcusNiT1CFjIiyxE5mfD928o85QWD/daprcQIygfBAaYJ93CIvA
 ZZYZ8sNbkEX4tjvyESCj6Jp4CcExOmc=
X-Proofpoint-GUID: dFKM35NpIJ1kwv4G8nal7_OQDsi2f1zi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

Add IPCC client IDs associated with the Real-Time
Subsystem (RTSS) cores on the lemans and monaco platforms.

These identifiers represent the RTSS communication endpoints
exposed through the SoC IPCC hardware.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 include/dt-bindings/mailbox/qcom-ipcc.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/dt-bindings/mailbox/qcom-ipcc.h b/include/dt-bindings/mailbox/qcom-ipcc.h
index fd85a79381b3..b9f358a9b7ae 100644
--- a/include/dt-bindings/mailbox/qcom-ipcc.h
+++ b/include/dt-bindings/mailbox/qcom-ipcc.h
@@ -33,6 +33,10 @@
 #define IPCC_CLIENT_NSP1		18
 #define IPCC_CLIENT_TME			23
 #define IPCC_CLIENT_WPSS		24
+#define IPCC_CLIENT_RTSS0		27
+#define IPCC_CLIENT_RTSS1		28
+#define IPCC_CLIENT_RTSS2		29
+#define IPCC_CLIENT_RTSS3		30
 #define IPCC_CLIENT_GPDSP0		31
 #define IPCC_CLIENT_GPDSP1		32
 
-- 
2.34.1

