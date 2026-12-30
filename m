Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621807;
	b=3qi4gTrIGNj1BNfVegLceLlJMF5KITb7CMcOvC7h7owJ7fcNEULVAl9WZxcVgMzWlsdV
	 67PNsph5rmjWPW+nv6dnubB6nWzIHSOTDeDtAdLpZamId9zhMhtTbvzhLWGIlnCEDxPJq
	 CNSNvdoelURNNo8go++3b8ww5zO2443lxHWIejP2U/03DVPEudGI0qAP7/rDuAYxn24ta
	 dpqd597wkdEKmR3bCouiHLojZgdq1A/qSsiVLVbTxmz0QXbSPzCjvmbE95vESwhmPQN6E
	 eF0ZqC/u8O9GoDe20uPURDFBG+053S7KBqC61gSBg3+b0wAP+1Nt4tSu3jBmyMkeC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=fmEG15YmL/J4UQDSD+eOj7gqOVkKmuRLBwmPjOGCl9hf4ehA/QpTC6BkfzU/aBHiF9zu
	 vO4xig1Gs3liD7yhao+H6n5RbBg86UJUuH9Wk181L7boD5vyBtH7tRG/uKmamlLNIQSim
	 ahsZsu4/yeuUCjYrABuMSnQc3JyhR2086FaaFhVKlEEvQ1AwdJnN6dEumd6bP5WWHX4r1
	 OUtB9IMBZ7oDkrIzL9VJOqkfBzMZi2FSmslhuTyunUmZVwvt7K6RBEKN82MNoNsn2L5Kv
	 RlwP2mxcjineuDvuEFHuCV6OkrvEPTw8fLQmFi5H7K2gapa2rlNSZisVVd8dyDqNawg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjbxpP9K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E68A606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E68A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjbxpP9K
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aBjq1325268
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=JuhxnlrzGu0VCidx
	ZbxhmzF7CaF+ksP5Pv2kOKjXjVUFjVOD2lkeaGXEQ1XWL9O7tbu9F2vDaNU1Glbe
	gq48OwCVBTD9OjXzi7S8FtgqZJT0tA4IaQEV9I0K9PHDgL8hM9AGULaObi8TTVht
	L5YH8Rp2uoU1EXKwmFW+mOT9viudGLDZb6g4E/txzrsMLC6LLfDmJZHvsuRgDYXo
	yFbtjAtUxoWqdescKNrLMFqHPM7Id/e8fmniShnqA1skvHKhf2PYi5jy8TKmwoRC
	uZoYZE9ryq7drAsjrbGwlpq/2urKmqxzKW1r7oJgU8FhagbVCqYtFsmcYNv3B97D
	amZgmw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26ad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:06 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f79fd09dcdso57274495ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621805; x=1799226605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=LjbxpP9K9mTuWhYLsEDfyGKdHcLOQRVZaeAagn5Qt6VAP6pOxVSzaxxL6hIFZZERYK
         JME8klzmyqKpvGc3f2ttWNDYWzc7LzWlNnIaUk/QTWSP/RTLkz68m4q6HQrO+LBi1enE
         GKp4PeLg8KmBngAYbryUr1YTkzjF5UgDvuhtTHKK4JrkTsGC3YX8aWPoNmsZ4svIJw5r
         PvUhCZ8tQwLacoP/Iojc+csszQdOts9a0kNLpfgpeze5lAxgS+ZVBh+LaHlmRCnPX1+T
         0ApISI+R/EcdB72SPEDmv+mzv/gm4KZC2av4u9QNXEesSjR3RfmbI4VhA0Biso554A0v
         iBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621805; x=1799226605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=vyYrlkbHWtZ//gCXlzFMZ+mG97OOFUHWY3PeJWDeglB1X9EEg7OV3yRSwuCfFSMjpO
         h1Wd+cixjTpwAMfs8OXFlX0q/y0E1w2zw9ph9Wmb0gQVdWMeO6E9+uqi8bQhKN4P5FDU
         SeY49d0VLuG1TGIt93wohZ9EjKWoS6ok+GxgrgpnsogDrfa/KFbx2pNR1MzxCT4EIZzO
         WyKiRkZARtyAmye7kn7bgYLULrlo7WOlxnowM2a7YC+k3WuhVi3Yy5HsRlB946UmwH3/
         hOgf3rfeHFzhWP8pZAON+H1YjxqmEfSk92CyELDG3nIG1vsqqwha0bYsFFIgVtJoyJw0
         6L7g==
X-Forwarded-Encrypted: i=1; AL+hErGYTsmi/hgF3V6MC5EEFW5+aGh7xK5GWnwxR/U0uQVFhNP+gC2pDbQISdcC33lwoy7cWw7N6vuqYHJEsjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7kcj+sUS1caJm1IXvxALbNNNePWO/LABNvX5Iw2kat292sgpS
	R48HhEzzOimV5ZVjCF7XFRInXmE8WGxVR65PgI6qwNazREu1qrVl1pKCgDocfgBRCsamZwFbU1Q
	QL9D+L13sgOMByPlt00zaWRPzmq0MbnC1wofNDkYRbz0ejE4SXXoJ/1IK3kaJWc5cmk8=
X-Gm-Gg: AZFdTZfccMO+odwcabaUMYDwSkQLfp/tKdmPL5f+GxMA9nryMLKaoqtj/ibLUDRlRZB
	jauivKDDbvbECOgCynNOYSLGthOI7Vsz9rEjH2zlhyGmnrgmh1f8av5k2D3t8RJq+RCckpk1ZSu
	f05BUFnyPbIaHAwlT9CE5912EdQmN5zZPqF7cIR6iXP2B3BRzmyI974kimhd2eUs/f+21t82ZpQ
	z9YEpp7MYDc5y+I1jU7wELj1qgUGFWBvugDyDWXtuTV1xm+eR1IQMk7bArX1r+6mxGlXrZNub9g
	oho8RcnI0J8H+KDf7Qf/i6N9pGQbZ+T8/I7gQP8FOu/413NrioGFr4b8WfCtn4kp+M8oSVOOdOu
	IhZpdFkyLXZy16HmNJPA77AirSguF9uSMc7TByz6ja7V7reJrl046xNKDPgf8tTedwIP+26xCy/
	HyC4hVGsoInJkhLQ==
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088535ad.39.1798621805187;
        Wed, 30 Dec 2026 01:10:05 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088255ad.39.1798621804689;
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:43 +0530
Subject: [PATCH v11 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261230-pm8010_i2c_support-v11-1-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=YrJIBA8QotytY7Bv6n4TLdHazjzaIyAGelHpUyeDH/vjvpX7KUdm+37xetEcv6K5THnZgqebv
 CHKYjYWjRvPAfHAjnM9rJziSf73lelZfXjofG1IYeufUA4N/c6BU7+N
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX5dHJJRLtwzhg
 jZLCxtrjsGKc/m3UJymkIg+JRlLURxfrmv4N0if70niq4U7mTEoO7F75h5A2Gb+HWQNBnu555IE
 xFW+ZJUKEtBs4a30xy8gl4alTUTTGq0=
X-Proofpoint-ORIG-GUID: jrK0roxYeB58-wZHbBboqiYvfg-Lud0o
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca6e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: jrK0roxYeB58-wZHbBboqiYvfg-Lud0o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX3l2cAad5LnRx
 NNSI6V5UlP2wK81usctfhi9FSqgVn7y7n7B7+MN/wcWqMO0Umckf+ypFbVe7PJt3t4WcM9kGPco
 sibvnP+7DTBvMyAzHDCYm8NS9qS3u/hApQnXtPxv4v9OGbbMzLz7Lm6sJsCKqhvZ+2InUzlGKOP
 nqOQ3fpc2adl+rr78mTD2wkZn55BttjTArbP19Eu0IJCTT8ZUqaWuoavQNyvTndv/VOmdb4rlz6
 yjq/0uSbFzoXB8wgSzFFa0bLda9N5yd95RhY7yvZ8xRPUDEzOureClyEcsFgLC6vhbMt79hfoiL
 B33M5xyqNkCRAYDgjXfKHwH672UIO/HTg5NB2fzykUSHEcAl0TW+7QlKHkvBRrede1xH4a98Cmj
 OtLsAlvAfc6eeVsI5FEk1pM3Uqr4N0AQG9KJrZWgCSzmn9x3BKLdfQFZk5MtJL5GVhFJeyiqaIe
 MaNZssSkY4ofZMcsbcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

