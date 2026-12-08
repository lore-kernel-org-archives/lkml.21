Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705339;
	b=VCfrCa2e3ajshEIlpFQuTmG6EAkcCb+6af29xOtBFqvEJXJ17IBOlVgSgy9ne7X12/gT
	 QHWxQTFiG/zi3ldm0ioy1TECtctIBKNfFB1O1eyD/oX3oqkZJfllKK86l7xH45Joj5eo0
	 De7g6HCDV32pOdt+o8u7uIlrcG8bit3aJ9X/0u6FKbcxZQtA/xfIWfd7LVbmiclgaDpSX
	 hycI+Ic9W76Tvd/5k82xdV7rkeIGupQZbBwgGpk0rLKpqYKVYePrKeWn8RlNG6Hw/wdSl
	 Dy6OXKPFdLhYHQPo4j7nxCwDYq/+iT50S3oY5+6s9AqjAGpyjKOPYxk9MBVvZkmiWBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yaj3oYVQ+2eGdsX2/0RZ32607DW1gZqYUyBUq3uhsXE=;
	b=fV+Mt9/MkPDboEyEBg7h7QK/dzuj5xyxVhIjsYMvv0uS09aMbGfbwo8yOqGY9hyvhyP2
	 Ak0mQa6J/0bFplmmyR+weUa6bVVjpNPV1GcpMSpiq0sUIA6BPMC9VYJ3PifARqf/CS1gd
	 1CF+cvFCoZg0x8X1dgLB0Q7jfOqh6BDqxwPs/SqmK0v6u+C0K/zV2Nna1OIgTVIcf5nmt
	 2c6Qo/vxtctl4Vn0TB0I5gFkfojdNHR73iSJM1DeNeXxng8QyEqgoEY/8iTF/8CWWhNJa
	 QSjCIPdmx5BIDYw1W39ZnvLwqBsvaiyEgKrSGpfuvga/w3HWfmP3ID2LvWn+EbFp13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfcWkAeD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=In7bcJPe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39452606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39452606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfcWkAeD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=In7bcJPe
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLQx1775892
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 04:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yaj3oYVQ+2eGdsX2/0RZ32
	607DW1gZqYUyBUq3uhsXE=; b=MfcWkAeDYjoxd5j6copPgXtb/2yuysLSYB3wtG
	HlsD+aiqQfmT5lGSCIXsy4MAlF3L8pu6jY/uTtWEsS042o62qh6RDcDy3fD0K/Dt
	KiLDGcDa2EV80qITGM9V8uRqHaj3SDy+GU9my6ZDzFz1uLSFXU8r9HjK3/sIQMrx
	oyu7j5+d8UMG6DS++vDHrnpMFKyYXYDRtK68TKsglTQW6lkcprMh16nsFLfipZGG
	nNdk3jF5FpEDf9mS2iAdBo74Px8DzOwcraW3p975WChfunSSRndssr1XlM4sRxCP
	cCUQLLUyEbqdG9sa5fWhy1SY3cB54n6n4BOtNbyluof0sOUg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm9eca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:48:57 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387568f8f14so4202307eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705337; x=1797310137; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yaj3oYVQ+2eGdsX2/0RZ32607DW1gZqYUyBUq3uhsXE=;
        b=In7bcJPelbkERKes8fiNFOZNbY6K2lkjTEnJWf5Xmn1x2COcZFmQZhRB98Qj3Mypp+
         vce19+c4TCHHgYpj6FJrf63iuRiGzw0jdYk7lcgAc6cvTA+uW9woVpYlxTlSzE50uqrp
         ivY7BjGValcXepq7IbdWIB2M2PwmxeNO5UnuakEBSIiom+OoISFFwRtF6f8jzHnwCqv4
         YEMSjFNJH5aYLZxO1Ge3DHX/K9RqIn5+K0i1blfJta9GYr7+1dOGSVf7cOqI8Qmu7KDl
         mKKknuW8DOMjfnhaoq5sHZ1nNezMn+7UMK5vxpozss6dNp9BdkWuMLrQVInETLavtOdw
         e7lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705337; x=1797310137;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yaj3oYVQ+2eGdsX2/0RZ32607DW1gZqYUyBUq3uhsXE=;
        b=Kt+HNfMFEbP1NUTh/ZR5YEoe5n9UdiNLMRhLBDtZ8/wtoMQc2r/FlwOdxXC6+99qyW
         6ixzJbp7hbh06B9ZT9HTFjYnORBi10PHErUtmyEaRdvuU8B54jgnvnWDSsIQldIyrWGv
         eouAMZ0/wwYhI9nnrL57IvVR5FCLK2qImHRw/DfLBJZFL8Zqbq35BStWrofjE9D17rEB
         TlRActP++CjK1MDGqT2ZW1MFb3aJgO0+DaPHFgua+MGaoItqccYsUzcFKB8TDnVg7SPP
         BAnE6DbaCcN5mBMYII84jJxZPuDZWnNz81NwLXHwzxgOix+Y7uIO0I9QPyhCqAj/IkDL
         1osg==
X-Forwarded-Encrypted: i=1; AL+hErFSwWuEshf3CseOjFb+wq/GcZVgwIqr2yCWxh4HHTEMjO7IfFi78aAU4AlN7sy6kUsW1NxGxXG1hsoA8Jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUJWg4J/5wT1JMpyrcFq65/+bbubZ9Sx3WaeI0JOUMw1q22XCM
	km9UmLiK83c1nlPFve0aVs18Clj1cPyy8nGGVhhxn8D2sL0QHUV9X3/u38/J9ikIl39cXXdTON8
	lcMDJZJzgunOjflrurMa5whliwTDgeBXEpFsIVGmmGY03VJkMevF9uiIUCE4QEce5oJk=
X-Gm-Gg: AZFdTZds3akPI8iJNE2P1cqnPiOm3T/Q8oPnyHkZqO3SXk7ah8IudZ9FvLZSKZg8zaG
	lo8l7AxGeEpdOu6ltoGCw3EIYtXqs6KA6kLG6vVVRmNE4Hjclg62jI+COPGzvUHYWbGdoCl6/uE
	/ilAjic5BjD9OcjyWz1b93KSMrwoeNVDkOwf6ZkmoMTG7mXhBGd9loNAxnfYWuVTyGhLxG2ajQw
	FEf9IdBkHoqK63QBrDpivVhFqlAfP8jdCnMFV2V3V8u4GGlZvnTQahImgTgOqqWuouAtSiFs5MW
	pAgrYYO5s49Xey5uXFNrQoUHBXpSfyEAEx7vXcxd1WD+HzYZ0dYBv4fPYDOicE9124yBLtzGUyw
	jiuHB/DK6LWm62k8ZwnWtFL7MBfbN2si1tJXZNLjjgatS75AykkNlkT/LXicnM5X8cyuJXbe/t6
	gr90Zn4oiyeJ7M8zaNSSm3uVfm4hSpj+OXy1D5oAops0w8K62in85J/jJOXVyf3xgvj7SzHTBtQ
	uWt0ZrHSpz/
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr12396992eec.38.1796705336505;
        Mon, 07 Dec 2026 20:48:56 -0800 (PST)
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr12396959eec.38.1796705335983;
        Mon, 07 Dec 2026 20:48:55 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:48:55 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Add a few minor enhancements to the Qualcomm IPQ
 GCC drivers.
Date: Tue, 08 Dec 2026 10:18:41 +0530
Message-Id: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACmMF2sC/2WNQQqDMBBFryJZN5KMVkxX3qOI2BjrtGo0o9Ii3
 r1Rl90MPP7/b1ZGxqEhdgtW5syChLb3AJeA6absn4Zj5ZmBgESkcOU4jIVu38WZEq8l1CIBqaS
 KmF8NztT4OYz3/GSaHy+jp12zNxqkybrv8XKRe++0K5B/9kVywSuIwURVrJI4zSxROM5lq23Xh
 f6wfNu2Hzv9scnHAAAA
X-Change-ID: 20260825-ipq_clk_changes-f12f06219193
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b178c39 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8
 a=IpJZQVW2AAAA:8 a=XOp6rQRlVM7cOMTc19QA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=FO4_E8m0qiDe52t0p3_H:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX9i4VcbL7UW/x
 qbnkPqLJlBwc52W26wYQqKeWTqdwi3lCgsK982zXb9bWPrZ02e1XFCxR0yFdlWoIGT6Rti4i68B
 Dytyvblnzckjx8KToLwXZ51yTRAJAGU=
X-Proofpoint-GUID: JhSRBjEWr1holCo4JSri8d7vIXMLqn1F
X-Proofpoint-ORIG-GUID: JhSRBjEWr1holCo4JSri8d7vIXMLqn1F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX6a/U9bNHU8W3
 bq7QcQkZPAtvXOG13JDASrZLwAhVR2eQ7YlWljfZrAvACrRhDG/+yIQpaxFVb6QdHtRUodYSvYN
 nTN24O2L2AzeX1l5UvT+XtlH1KJRGmpPYCPX3yD1CiA0h9NHl9xzhOTB+Qz1C+r7TrgGd2LL6Jh
 Cyfx21A4GEApU6t6aYlNpvLSlX1BPyQ6QTzj5magSf02dH78U599QUruQAO3kVeAh6ffPs0AK7r
 dBS48bpYlNyqd7TTb/cqD444AQRIJeMMqZeNIiy7aXqyGjf/kh90CyDZ7h/ZsRMnOdAUIr/Udr3
 RxTp0a+WlN8QgzbWigTONkWFsYMrzj7pzzA4Cm810a91KEwqBX5iNBeg5kceyGJFCsnXS+BpAOH
 ZVyCRfktmAQSxmi8c78MLA8LdOCuRYHakCRlwk2Aqaop2hP0VPT6nAqz0IeLEWVHrWwzmBz3ALj
 Dw16HF96iNC3luHdJYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080018

This series adds USB, NSS, and clock-related updates for several
Qualcomm IPQ SoCs, including:

  - Configure the USB UTMI reference clock to 24 MHz on IPQ5018,
    IPQ5210, and IPQ5332 to fix USB enumeration issues.
  - Wire the USB3 PHY PIPE clocks to GCC on IPQ5424 and IPQ9574.
  - Add NSS MEMNOC clocks and corresponding clock and ICC IDs for
    IPQ5424.
  - Connect the IPQ5424 PPE clock to GCC and document the required
    clock input ordering.
  - Add UNIPHY XPCS reset definitions required for NSS support on
    IPQ5210.
  - Fix IPA-related typos in the IPQ5424 APSS clock driver.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Changes in v2:
- Dropped the IPQ5424 related changes, will send those patches once the
  conclusion is achieved on the binding update. Remaining patches are
  independent of IPQ5424.
- Rebased on next-20261207
- Link to v1: https://patch.msgid.link/20260921-ipq_clk_changes-v1-0-d242e3d49648@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-clk@vger.kernel.org

---
Kathiravan Thirumoorthy (2):
      clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset entries
      clk: qcom: apss-ipq5424: fix 'ipa' typos

 drivers/clk/qcom/apss-ipq5424.c | 10 +++++-----
 drivers/clk/qcom/gcc-ipq5210.c  |  3 +++
 2 files changed, 8 insertions(+), 5 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260825-ipq_clk_changes-f12f06219193

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

