Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635153;
	b=3S3ggSJlwqddAkkdf0kqK2OGuzNnN7m2H87B0MXCMgA1RqTncIOTtKgNNNRHa4+2xE1I
	 zeAS5UKzKkntS8PcDoZ6sxjFY7nECRAhXYuxbSG7yXfw/PHdb563JPutTtKwtgo1N2nRV
	 t/dJr+Ptq4QMkVaJHiBmDHlBh8OeoGHaKBLWclvr0fyxjupnGFAhGBmOPOxkmr1dBkUhG
	 hSs9Vbb2OZu8UkbHYmstkAATgTfmLPn9YU5mgoCozaKIOK/IMPKwJ8V3JxFkGAxA20s48
	 n8keegSFHRmzantCZ3MGKkCiixRsx8Yr7u+D4k+pD9mvU3UKitezhYgXTNtMSwQ+qHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
	b=jN/IgJuwIbZ59N+XF1+JvR9Hmn+Cu6veOx7Io2D5UAo4Rb5LsBfBIM4tVCEDi0A5Vafk
	 ZIpByj+bzbE84Tj7D1G8XF8pXphk2POhLL30Ejx2gj3tJhnEpTZIaiey1T3BORH/Dpmt9
	 We/S+Tx/g3ebhccASedVelZyAXeebAv8sbkhy72bIgHV2A5n4Zajfg3eNqQmC7ezd0bQB
	 BZ31D/FjCTahxY3lxPz50q/8cC8Xn5yoxGz8xwNy3TXY1hhu3l9W/lEjtdUncek4Sem9n
	 uSqRUbkSMiHlqZ4FPU1NJn2aSHTzpaaPRmx/WXJwkfGXwd4CChl/Ot131JeHMP2DJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRY0Rsgp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FBD606A691
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FBD606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRY0Rsgp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQdQi665644
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=; b=U3YTSeZqODOZgjGe
	FXzkWpeTm8oX0oJb+VEIFW9DbMVon1gF/628dwlHxlypSN6QUY7EUstb7Oc0Gjxe
	Sv4HqTH/dMFx37BnJR7OblLS1dmsJSpZcJb8gxFSrL5GJhrP0hKhns14sXo0LwYl
	7LqIL9wT7NlzAg4/UtJr3yrtEsfp4MbRPnlUbyjB9efMlesrxapVOoAfsP8uo61D
	q9QD7eUCD2pWa/j+E9Is2HbSDgjOMvO2D96H32LcRQH0iHQoLXAavcqeUi4AOQzH
	zGRBGnU2PGEl2KpBXEAMahOO64qOI6vTaff2styBPNxCtbDuOM3MCakixJ0SH7jN
	xd1NBA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:05:50 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd81fdcbc9so787786137.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635150; x=1798239950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=CRY0RsgpASMXajOhZtk+5IZTu6HwVAQoCuSRjQIAu1cnoq5Qqni8/vUake0HSwQSMQ
         Q+SFiOIQTEO3ZPwYQHy0HZ9BNM5sOLnZvIgOkagbgGWAn0mmA+0QkL4mVM7wnmcTqybl
         +v5I6Zx8hIZtUJVQXaxaqW0MoTGJjcWTlKIElCaKjUUk4gucu0sKq9j+BWsEhjvT4rzO
         MAmfwdiYYsqg4hfo5n2hsOXQPOK+57zDeEugwO54oe3+Swq8UgiJgEtXgx6fqqmFwRRG
         T/sFkqsNsvpr16UfxXzUAthrTPEJbylUgqS72pyNuTw+XgxN6o4uIzvIETtPkWQTShWk
         Jz6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635150; x=1798239950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=Hf0YlvA7f8ZOXdSX38b3D9zZnQLtfm7jBo6UymP2Lx5Yk4Twx3QJfQz7zYC7+wzq79
         J9oalmKoynW18sWnUVkNdrwmV7vQKhUzT8Dl8IJ+5heQXRtkkX6KVG41Tazcl53HqrU3
         kSyhTSzyXMzv3Grt954Sy+sWEgji43078bwTvYGCIlvdtvnWcV02I3AtTu8zXkvOXQ68
         Iaq36YzDLTRWWniJaTpN8CQMjJvqH/L91M6dB3HpZV5clMBJBe1y2+lGiCZf/O5poqb5
         dq45tjtqFTSveHk4tiQJiewTW/5uYmFeEwmnniyQhzoT65zRJI/28kd0T7tjMz+6YIXr
         lWFg==
X-Forwarded-Encrypted: i=1; AL+hErH2LfV1FMuY7wsQlcXYUe2nInl2+FtOT57a3lAW8q9j9UM/s2oH6I3yh70j6Fddr4uVB8k+z35YYOmDVrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA86Ozva0Iccg80zLR1URoH/gUImnO6QZwDBdxEKQQqhgOVI/9
	Kr4k5FShKNSAz0/RNadGylvgFBpBG8uOvQGMgvvSdXKM00qKmjkIpro5/pPZISarGVs2FPE818i
	1bnJwfH7xqKSiI6vWAqDA4ha1+mniaKGJhPCh93v19DZFzPaVc9S+4JAcUciPOmjZR+Q=
X-Gm-Gg: AZFdTZe9cGary11ywN92x1nBfU7Ke6gAH4vvZN0vWPKVwhw0PHgHLhjaExgFd/hZ6NE
	VB2XTieZZ0vHA5AEKbK5p5yWWey7UkLOUQRSdYq/qvFDCoaoqlf9VxOLcsrhj8rT4teAwhVsC05
	94q3q7MnJ58jQrhCGP6d0bmBpSGENUwiRe6+2d+LnN4KU6w4k5D9mL6BTP5q+F8u5+kPfozpJxm
	v2jbxkWWW2q4Sov+kscdwGCj30cpe0qkbrtBufgi0vQCCiQSdZjbEEVJP5aVJFrzxWPzotNwcyp
	cDlNV+EVkaSVYuSyr+5SWKb1gNHkywuF0yyQ+KyhvBsYFD8dCHOwrps/c0ar3gWFOv3wSQWDMaS
	FDjscFWpj6mJ4TknHOSUMKS82ef9/dYqMdEaKlVt7e6nRgb9k6tCCpA/LXQ89bs8Nq/CzwBrG1S
	KV47Pwxwn86xBdzixTKsxXWbmEaI0CAOaL8leD6qa6AqqOLhd0BFgsmohAujN3YM/2J696Im5W
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60239137.20.1797635150275;
        Fri, 18 Dec 2026 15:05:50 -0800 (PST)
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60225137.20.1797635149863;
        Fri, 18 Dec 2026 15:05:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:46 +0200
Subject: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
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
Message-Id: <20261219-cpr3-gfx-v16-2-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GXldrBgrRhHiegHNUmeVAT4mV0B/3QlcGu/3jSCI4vI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwe8fYmMfI+ZDtqTOIa8bv4jZTjlDXxOY4z+
 /+aJV8MgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HgAKCRCLPIo+Aiko
 1WVyB/4hzljJBPZRkUJMTwl3Y54H6YMFVpRxmp5VUQGfegsgw6E9Upit0QyBLetS/qeLHo4g0d3
 HEWW8mkH62swUNvgFJJ9tNYGY83KcoV28l0XnoY2C5EjBQALvHuI1Q0an1pGKHanfn8n0M6+JiB
 VLrAPTjfKtHr00KhK4jqOv+irOSqbRpeEY/5M0CYDlB880fqoWQzf/2IS+crw1GXvlnp+i9hY5y
 mYn0OlcDUgnQdU/NLorPChDpeMIjbLGhF08eJqbQajQjgajw5WufivvPVqMiHx0n1fSgcqf3k3M
 uSuPX8spAXeo5Q0VEH3wNX4U/76/D3OKWgb3G1w+uBQYEuoE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc4e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=PToxhg0myYJN1uefbfEA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyMvXm9oMqxzW
 YxqaCVR/Qm98lRZe/Sy4GBM+FxcrS02TmSRGPoGzxboJTPHsOgam412swZm55CFf9UXQMbjJMDD
 95YXNkJ140q5bCqo4B2wq68Hicz3xa082T/360CCX7ZqeFF9mtiI8n9WXqGI4t5lE/OlnAKxhXC
 46PkyUPZeLThLLXM7ypamF/JGSveqGzTjaNwUbTaLqB/7Cyo2iWDgMAF5eChemX+Fm5xPLUKfK4
 RjM8Rh3qa/oVqx4vtkmyk9GaTo7tKjVgbFnogtrgGZs4+Pcr1WvSI7snxROq5vOJwhPh8cGDOTi
 b24LCEu3wbZ08cd0oPXmov2/3uog9/EqLBpMyvaKU0lpPnTM9rGLZTZIFJy9R/ONjSHkBGgJz1j
 OXI2h/g+CjABWpL1XBqTbdsrXT4EJIgpHisQAbO/ii5X22OrtD/9UDbP9kmDe4LOBqxieRAXlKN
 9nZs/i50sPynOFwrZvQ==
X-Proofpoint-ORIG-GUID: p8O2qLbzKmdowGhar_TP0t8Axe7oYUNP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8Amk3CpSi7wX
 MtWVx+9FjToDeK4EVCQ4ngKm1mSgrFkB9IeupCz37W4cFJLRkIVEUn5gUn5YwFsracHfcnPiECO
 fKGDNYJItprRT7AZd54L9cATSOnQZLM=
X-Proofpoint-GUID: p8O2qLbzKmdowGhar_TP0t8Axe7oYUNP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On MSM8996, MSM8998 and SDM630/SDM660 the A5xx GPU runs from a rail
whose voltage follows the GPU frequency, scaled by a CPR controller, and
the GPU OPPs also need a level on MX. The binding allows a single power
domain, so the GPU node can describe only GX.

Allow the A508, A509, A512, A530 and A540 to list the GX power domain
together with the CPR performance domain of their rail and the MX
domain, named, and require the names when more than one domain is
listed: the driver looks GX up by name. Keep a single domain for every
other Adreno.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gpu.yaml       | 41 +++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..4142c78d5160 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -96,7 +96,12 @@ properties:
     type: object
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    maxItems: 3
+
+  power-domain-names:
+    minItems: 1
+    maxItems: 3
 
   zap-shader:
     type: object
@@ -297,6 +302,40 @@ allOf:
             - const: core
               description: GPU Core clock
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
+    then:
+      properties:
+        power-domains:
+          minItems: 1
+          items:
+            - description: GX power domain
+            - description: CPR performance domain of the GPU rail
+            - description: MX performance domain
+        power-domain-names:
+          minItems: 1
+          items:
+            - const: gx
+            - const: cpr
+            - const: mx
+      if:
+        properties:
+          power-domains:
+            minItems: 2
+        required:
+          - power-domains
+      then:
+        required:
+          - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
   - if:
       properties:
         compatible:

-- 
2.47.3

