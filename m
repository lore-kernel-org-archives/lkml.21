Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635190;
	b=fijUFydiQ0vohbXvbvVzH2pcqSuGhtv7trUCzlC6epCCcpM3T+SbXgBvPQ61jGt/J+sN
	 KeSRQLIXVIg749AUNKEJZZf0d0Vq/saahUDucggHRKU8F6e/uv3m851SgYKkHlIkiGG99
	 IxZYqz9prS7u/8Sx+3U3TJzJICL2+jZUuR+Kw5QvxuJYbyrIsnPONTNrHY8FQ4h4SvVdg
	 wISFNC5LHAmTgddBhg/5QJ6s9r1RUT7OqfO7M7ECpSy4Zi1W/EQMi+WdsndeDSGUbonX9
	 eLpNmtgvZ/6JDjpfWqN+CVULOH6KvlHOfp4SPwT0eAEobz7qe9zkYU9i4T55FQzXRpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
	b=Pl4QeMTH7ueZ18K+olctXSj0RDCqjsDSaijcfBoZj8I13PYb79pDIvWCCD2YbOnu1ygw
	 OlEbRIWz5wWnbMYTP5ZdbigI1kw+QLu5zi/B504zBFCAJBIDNGldQMP9lIRB6hNtnKfP3
	 J7Wwm0rwVHnCa1AN5kTVxFJUGqs/xmz3drnBI/h6SYNeV4AOYiTLaR50DoljjWFVsqzjc
	 5Nzjd8ztPv4k2h/Lvc6ekMe/19918IYqwq8KtOPeQD9JiDM9D/RFLQi78xevJEVHDwIod
	 JUO1bMWUDN4vn8gK0+LU/xQWpE6FmpxjZD/58GLHubteJb19qmmyxvbPnM22j+4F2QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/IiOqvH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89950606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89950606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/IiOqvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQVN23678708
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=; b=N/IiOqvHfDvD/NUx
	U6A2X7C0bLY0Pj+Xr/VhdlDdzFG/FRbvubHj1/a/ksaGO+QvyAHBP1kYx1zXCC5C
	/v1E1a82kU9GMMMEenXTf7OZ7pZsvmwl00fgJujC2fKO+KZyX6x4wCVyal0hLwys
	3xCfx2886r+gL/WdXZqQqC6kybNCWeL0vxkTLDNY7AvlO7XoPPFqHs8UbdLkCrp/
	FCuLmtll88ei0zPuGsFv958IJaLfoIlIxOaPwzepN25pcHZ9xUvJKvS5UcyS+K04
	V1jsnGc+W56KNyGDBZBnEEiQ68CBYCb60SIclCDLwR7P06Gl3ALJAVwrIjnnPF6C
	sKlYTQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf180n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so297407241.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635187; x=1798239987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=B1xGwQkg24KIRwFVJIH3DXBHgbLOpMzhQBlGSkS3Pi97y5+1BQWgDPRmtwN33526NL
         JmqBQAUyq0VqtRVPf3ayMxHX+XC90LmF9O51ssue40Yz3GE02HMKVcThXyxn9Mjzhuvx
         nF0iPfvY6UJIGoLO7Sk0SH6YiHym62CHTI4DzfHl5bUZyj+nDbfr4ZouAFshETf8C7uB
         rRCpeSs0h9uVSfLkT1CvkN6XljkoksOT7uwluRCdSAtA5Evb45/UiPQJXq5q0n5ffUEf
         mkJBGDoviagzblIYqBEbJ87PM6snBwMQJjoRAjbwo+KOgupvSzxsXubT+YtwtLdiTIe8
         +fnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635187; x=1798239987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=b7d+41NIYI8BUUMnszBY0ua6FDuyMay+uTZryqdi7BHBaex3UoSuAkRFe6BVX1yrdi
         Axq74rSxNwhFHJJt72Nv/Q8GH4P5HuyaXIVK+Z8s/QVO+UWqBCV99mdmaLjW/Kv+YpXn
         KD2jSArPAmfcrxOasX8vyjfCXNI+v1smVsGxk7GWb24C7xef/XhrWq7u8+orCcyEqUG+
         rIIJHioyvEln4wu9Dv7NsxNXVjIjpXFiZbXOdc+UWJ3+aFwJ8yyyANu1f3v0H/Mpgody
         WSDDfuT0f7xVbigMr+UuO3f0sfbFAEMeFi0Xs6LOOAnjnZdMz+IoPofl5M4BG51SPXZY
         RRDg==
X-Forwarded-Encrypted: i=1; AL+hErF2gSKvMgb60k+8Zb/XNpbU7rtxQCGwzEm8jxQiDw7SFEpfDUyuZxkkzDha+l644P7VLcNvLRxgLUZH7O4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmir7Vm4h2/16QEZXPk4xeFa/wA1RLZTyt9CbzhA87Cuq1bHuW
	30/xa8nn+gViZx/2KmBnJMlh5I0NcKfnla5iaRZeNcxaOus3jhlvE4qeMuWDt1E8uM/vfEYnPqo
	VSQRm+DcZe2l7nRJMcVH2ivAyRLony1Q4kmRvzsrXdqTpBNRVhvNcUONCeFeUVZ92gHw=
X-Gm-Gg: AZFdTZcsWVE3yWM6G7OqqmGgIQ2KmXy8TRulX56e6EbodwuFZmraCJDTLsYqdSBGsl4
	zAjs9S/4zVfePWKUbQBEw9nTduoJicfA1bt4jnY0FneEkkhBC2gDePFRPwVzj80jbzy8jSBGd/9
	7AWuVpiHd+IJWsXXCxOqsPsRItydTb4wOW867QNJL7T6jl7rqmU4jBorD1OUMadQ2QTuAliZp26
	OfMASZKA4MukuaLTF4qxLEHMx2g3t2DysZtDDjJOMNnxXV0qrbHNj8xojc7YpMiZ46hvlU8Eqnx
	M6YbFodbA94cuWSolOqZmk0nYDRjIYLrTAxhvHQPCfDE10rf0Fg+UT7ZSb0l+CZAoJNKIRhxEp2
	/d6O5ihexKsQLkYFn2I10aYY9X2rwF28mpqgSObfSJDdGqiPNL/MtlcMsu7ldho3+MiVgZ9h+yO
	EMVHsPgcki+bpQK21pwoH3A/WlEQRpbU6XqFKVOrUkMrFu9WNfxP94dSoK0lT48Dtn0uPBQ5lO
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53551137.22.1797635186533;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53513137.22.1797635186020;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:54 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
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
Message-Id: <20261219-cpr3-gfx-v16-10-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi48lcDkDUh7l3gx/XT2OW4B2MY3usiFidR
 VXSZTWP9UKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1apJCACX93NeZyhSbFMx6K4LWwuE5Np+DGnE+0ECIGSMOidFoApCwVh9byr85YK5VB6Mp4cFdxB
 lExs49fR3b1PK+QfUBJ3MRnKLlBuLch+1/rOh9ia37E6IylEkRKXKAXpVGQfZI7I1k+BpLmnVKq
 q5mvq1dCbAOS5ZMue57GTL9DOEx8yk2SpMJpBDakxx4D1lyQsX8OMoIGfwfsNbLs3bNASZX6dZ+
 KSZKApbxcLhD/sCPMdRkq0AeBUzK+7cSPlcz8JbYmyZ/aELx+U+m3XHfTur5D4DzRYLgEOFidxi
 SPzNkWdGzvraF7ge6AJPMNW6vCqN3PXyycQB7xuQ48pLlatc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bc73 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=6yU68FyUe7NTxhNvBrQA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7e3O4c29Y6Ih
 /d8lc9pLvN2kDNQGxTCOQVXc4zx0pbPfmupRdlY2b/aR+LDsvwJTrrd12NVwr638kc9AcJBIR6D
 cUQZMqhwC+pUj16yTBktxk1IPXjpOOs=
X-Proofpoint-ORIG-GUID: 6iFVwAeiWV1ROrwZwbDFXISTGKWM4nvw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+hryDeKzD4Q+
 3ARHqP8LDpSBwz4e2vQyZgsOd9344NjCBHKL1FefFLDSyETaZwrbmMZzrIkmggiah0I+Ukcoerf
 17+MLI/ZvmVvCxplfp+izltsPeGAHG+MTPGqDjAmN2iIhc+HLg4xab2Xi/2pfoI1uRYJuc/nTrj
 sftcQkeA3gjdLlmVRqlUPTdmXKHVCuGedFgc8F/dbRgjY8XHdU6h8OGI/efpZ2hk2nqlPVRD1VC
 HVY7/c+fGVEVZPxFJ+Y2MIaDPdD4oYXXgy3Sf17DJVvaOalh5A0HyWco0K2B0BfbyCbYM3deMM/
 pjtZyixcFt0Gh06bum0zJ5Bd7IXZT+ceY8zd/qvcYTOgNPFlnwWVSnIKe4SlloUOENM6ayBYm/X
 1AxR+A5vNNo1Zv+OBQaHdDiTuQuCL0x/AQniZliFixbd8fyv/3h/6Qy3+7u80u0BUph5baGHDbz
 ra52bwQWGWmQYfHUMqA==
X-Proofpoint-GUID: 6iFVwAeiWV1ROrwZwbDFXISTGKWM4nvw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3

