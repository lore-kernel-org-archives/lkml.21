Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429211;
	b=o4zjkbfza1Dv+6OLydehlVPtVIlNPoi6y6AW93Z4t33K9Wknu//gJ4GnKab8VKfUPV1/
	 d0Ijfn7VoOMzu/DCWjbsE0nMIq8Q0IQ6UePviesvIeHMH38ZTbNWcyFj5b3+7W915JxCN
	 cEZ1laQYaOVYFWJgQC2BNUVdUhnkpBsE17F5yc17+PQPgLp0Y5BwqLGr2d0Hdx1OLUP5K
	 sCa1y30bmDomTkujpDWxF7L12Ry8UALoMDYqYS+t1/L1IM1Q0cBgtEWStkS8aeDF51PIr
	 h5bxmo3tD7D1DyvZ5SMdHkQN5oQYUQFdZ1cjMy5CdYBkuOUT+JKK64GgpQWOwCamxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
	b=NSzG6evM2fNuyQfPmO0X7QYkXtNMX+nupmzSiqEDS4u7srnrUh3/W6IUHpGsfpDTQrWN
	 QmmSsthiPZUhOy93f+AYvzxykMH2enK5C4iT20x1ymTvgztjNmUm6j1/Tg76oUIY9WzuI
	 G4e3QTgeQqhuL+fkRugmY85qDB37ClaY8NbVuvnlQevXD9wAHFBMWJJiDAQ7eXiwiBD6W
	 txaF2XWLzLQuPm9aZy2cCR47DTubWADG9y4fbAo5g+WE4CXvRgRvW4Vjvqs2aPZ5vXD89
	 JLzOKr7zloRNJuycR5trP+f81Izkh1GUr9UNNW07cCK+htuvKqQbZTTAIHF8j9Cr9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DehvcWvD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIY8z6ae;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F5B606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F5B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DehvcWvD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIY8z6ae
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbRiS1405619
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=; b=DehvcWvDfeaVqdzl
	quONmbS7kVuCQh9zsYvWbvfvDhlDYrN4M8Ok1xXf3lez1dYQpgVuN+ErdH681Zb5
	xBldieTrsALeyh71yFl8VC6od8X4JbuXaoz6jvNZoLFujPLTYMgRYqIYb4cKwsXH
	YFY0IfrwgymYUVqZeouWlwB3LX6RLiz6YYRQQSSmPqaw/JXt6U/LmaMY91Dqkko1
	Nmm9nCOKB2dDabyffiHtWKa+27cQIrMcN+PqUipy6qw9Gw0KC+d+0+UYVc3piVNQ
	cmreISBAuIkwbsfP1LgoxwZmhOl4jSu1hzefFla523+wKscFovBnaS0cwNSWL2rq
	myMr3g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5c0sv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56022179fdcso33986541cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429210; x=1798034010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
        b=EIY8z6aeSU3/XaeXE5pLIOWHhasmgDh88DlBT3AU5n/dE+f/5+hIWV27LUFtuu6ni+
         uZajSgJyXm2d66VnXxEXGEojrRrlIBkEllCMvtmDZShFirhvWOGH0ZR4V0Iq5Hmke2/5
         BL6qv6ckle8hACbha2bjK0i3GN5tTVwCKPKQZBQprnDLbR9P2YQLce0iyjSnDyeOOCow
         Fq6sD1rjSdvHJRh1KBdBKf5svUKN4innd2sKjjGjXWgqmXbzgCVggm3gPnMLMqGTxMQ7
         7azeZ0Nfc0qBRw1SnoxBJItMkPGFPZymodv/Ddado3RWXUMdQin0Nr+lu8LEoZF2XM1r
         GHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429210; x=1798034010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
        b=IuNOkfLT/IrEdCvwxuQTXu8dCr14Fc3YA4JQf5kehD+uuGeV4G7Y8aqTlwg7Nmd6lA
         vUVo64OYavV6VAtHfUi+AQOqgJmyrw/cJHsZYtyRV3x138HqRWPzb+ZmCo0Y4Tkmnl2d
         7ruqmL0gACaO9PXIG6L8CWaecrypauZy9aSRJsbIcBOXirci+lNiDQv7+EpQYLFw+0U3
         JVVKxyh7e2AvqKJy1klUWEi3LH5QKKELdyVg8S+cbNqNiD1DNX4TjKrRgTomDBj5FRJB
         stqpwwV6KcZAlVNLe0d+oM7h4Jd1bHQsM8+Reej2ctuNvoa9KdUG6jZ7ArAcmkPowbR2
         kX8Q==
X-Forwarded-Encrypted: i=1; AL+hErGZIke/Zmg/dHx70BpPkh1ruCKlTgGj7hJLiWoaEcAvNz+gvTFjD+8revsduv0NXAPH5qj4zc0abj6K12g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIwiZKYUePVBJzRICD47ZqB/IosJ8Fc2WQbsaMSBzXKvxHCKAD
	ccXxfPQRUHUKOY9zahDaidllXqbQ+6E05SrpFncBhTdFgqwk7YKlBa6ATzLjwsmvYePM/fi9ZWC
	IDeyhDe8lkJODc6tfcnDemuGzXnRtBhS8H/Zv4Zujs+XiThBzqyuXREZwTV7aSN/xocw=
X-Gm-Gg: AZFdTZeO0pO+alm4o6P8cGd11lPX0y4R5PkgTyZhnZviR3MlmN2YM9FAaIjES+HG1Bm
	E5/6rImORAeL+Ju5AGXocmcMCkBkc+pgY4ISDcShbYvS/67JASvvnTb9mfwA7i07wzQNU6CGUZz
	NvwOggFtL+vVMdzRv2Atmep+31WakRm62vYOd+k+FiQiLCV33Kr0vQ0uoSynl0urm9IHUuqpztI
	LhyDOKgIeDhImT3ab/hPfDrXF/YdKFbuMIP/i4VDyUuT/9S1YlG00tJHvVaTQgEFodbwNBpR4cJ
	um5Bb429QEYK+P5yOHu6guuvEzsnrsdGnOKOCBGqcEVle/oQaVgUI11rWdGZ51V/VdkrdZx94jQ
	DCeOlbc0kO/RSm/9RosXSyUjeNokZUwiQRiIblF13SSwvYMk9mF9PZKaFLOzVXEzg4tQTwI/rT1
	JnI92cOdoSdP1HaMu7d46pP9bQi1SFrAF83Qt2hQ9/9Y6xMpcLPv0FUoPAf0Zqdmy8VmVXRk+K0
	w==
X-Received: by 2002:a05:622a:1a86:b0:560:2105:5006 with SMTP id d75a77b69052e-5603dceb5ddmr52163661cf.26.1797429209669;
        Wed, 16 Dec 2026 05:53:29 -0800 (PST)
X-Received: by 2002:a05:622a:1a86:b0:560:2105:5006 with SMTP id d75a77b69052e-5603dceb5ddmr52163111cf.26.1797429209096;
        Wed, 16 Dec 2026 05:53:29 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:10 +0100
Subject: [PATCH v4 2/7] dt-bindings: arm: qcom: document Seca Ride boards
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
Message-Id: <20261216-seca-base-dts-v4-2-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
In-Reply-To: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1506;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=CugslmeZUmGCsvcEjUde/RSzGYVfi4AOsHKjgLl4GnQ=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfSds/DnUe55SmMnKP149PaL1/65jXtWaIoL
 yCytX4Z10SJAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0gAKCRAFnS7L/zaE
 w3h2D/deZKM38WGE0GU0+LX056AZdX5c3/7Ozs4UVmahw0We4RTgfgHCtBfKfrcaYaXcMKIn/w9
 OO3x5DwnS6aodp/SIgO0yvDPa85vWb0qZ+LDRAoGLY4ti/VFGSmYppq8ci9xPceafBwiGFFL2X3
 9Onxrvqz7gdjcKAdhzIOLgnPFWSOVM6ODQFlC4oRyybdry6Sl7tnyiv6iOJDAgb95z+AUYXQH8p
 F/gOYrvEG5P3iEBoL5WlBk9wCj20VaKS6SeSrbYe3KfON19HRPfhBFBFPdxr8w1k8LWmwBwm86w
 NWsObEZmSf/yz9LN5zdqmzPNdocoXw31SlLXmGVaHTz/9fI28KF3xKMvVpWjWOBlC5ZrJaqqgFi
 pl4WeG7v9GJypPYvsAmclT6vMef1uNkNR5ZeT0RRS9OVix76N2GxAI7Hknv1wajKJNyx5cZRWPe
 XiHgneSpQHPhfJcs5mM42nMg7kI0zq15CHysEjaJqeR1KrF0eYLlrskX66IhE/UXxfRZm5zfisD
 EjqRpwEDrl/GZjIacEMKV4H4Aoobb1wQrSxXtnUZ3KSXaLN6EoKI9yj5m0MCiBwHAiER1wgllAJ
 D9d6+z6EFormCRyf29AFcPHENp3J6266y7pKn48a6omGzAq7L/nLq3UwT+Truc17HMV3Mkzvtnc
 EXvnlN/UzYc4L
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX/qF8JAJKsp0m
 HR1GkCCQ+VNFrCnqzGZRYFuv0xvfNE9GJtm3qwtW4oSAGAuMN74Hetw/5qyDEZAqRJGcPRXE67+
 8N+LaWT3K4hMKy1GEQy840otW1L4C8o=
X-Proofpoint-GUID: HtDubVUsbJ3L27VKOOikxt70bKElHkh8
X-Proofpoint-ORIG-GUID: HtDubVUsbJ3L27VKOOikxt70bKElHkh8
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2297da cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=LojKXSyci9O2TspJznUA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX5hf/JXD/bImu
 20zJXGt7bGqoR2gYrmCau8OS6Xtm1DRrAgbexdOkHRIeUexyzwYfHqZZKe+Vltv1FiX3wcmYllD
 b2dW6GZ6O7biYhWxTCyn2JlzniZEYsfIx46rJamWLIyAad5oFtaqIg231vd95i5gfhEhYsJOZlJ
 rcR0IlAYeVFdyjJhWa7ufXRDC7jye1GzmD8zh7cXViIhqAzNwEzO+Z8HIHHNIHsYF1h4NdU4030
 v/C+NvamUtZQgZGjkHAM8Y4u4ukC2S687OU7PfTVSR/07cSmiTydddWN1M2n2w5uI0Vwu8PlW1x
 cYzy/kQ02jYeTV+pWKwPRBUPeUVJzdltuwttLXwpKGBrs2hdlGrUXwEacK6QNfVi5lsZZKwqF5o
 mgCsywsLsAfuGxK5Ot+4EifZfcZz11A7RAtDjTNrHDUH8DCih/a3PKnncuhCxqZNw2Gl7SiBjev
 NrL3kpq++Rp/ZJwLl6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
Document its two Ride reference boards:

 - Seca Ride, built on the GearVM variant of the SoC, where platform
   resources are managed by firmware through SCMI.
 - Seca Ride Embedded, where the operating system controls the same
   resources directly.

As with the Nord SA8797P Ride boards, the board compatibles use the
SA8787P part number. Both use "qcom,seca" as the SoC fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb0000365641e05f2cd94e6c838e5f09887c..7106a35088ee1e1d9610cf90037012323840b204 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1091,6 +1091,12 @@ properties:
               - qcom,sdx75-idp
           - const: qcom,sdx75
 
+      - items:
+          - enum:
+              - qcom,sa8787p-ride
+              - qcom,sa8787p-ride-embedded
+          - const: qcom,seca
+
       - items:
           - enum:
               - oneplus,billie2

-- 
2.47.3

