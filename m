Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599338;
	b=m9qJAd4RMlEMGeFUleWNjB4m+TSWZbILB2JMzM4VVGw2tcriO818YoFFGwuOWz31ZtP1
	 f5mjcdxzWx0YrHMnDFilGaNeniw6nGwvpOtpiQwTwSaJnd8LQKD4muNg1i4wrsvk4EQHM
	 p+Q0D3349vIDx2/NAgBWV0906Jsx3rLZWx9TP4dBU6KdpQmBubGR6vnGClcgav3L9GbXv
	 r1ZFy88Lm5tNoVREaN9n+TClrrbT50vq2K5KLpFLf+9Eh5TeBVIIQwYI9oirGrLYd8hMq
	 jh+TXksbCvQlWNPLQyY5igM7t0jwmX4qjJSBigjhQ4V4vkOD+URmJi8t5wl5b5RHMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=SwH/otvfrpO89U9sgRpUEYrCJytN2BuZAKUlPA9zGtvk6tDW2sR161KXtyN7y8Bb9z9W
	 eYv1UN6JEfXRcbrAkPcVWx3/i+uk+1TFW5fLci/sVWQQ0oiaq3cg0/G4Y+bq+RIAT0839
	 pHXjY3HNZm5ZN56MaoeTpi+UNXNXM0FHutxEsPi4Qvu3uJU2KsBddQtgnxTVif8i/wX+l
	 FVIbbwG/Zmd93Fspg6tuyxFPm5eahVLtWyv6n4wKDvZoLBTfCaaWHbHpw7/K+5L+KnMO2
	 8DJ0jk/4/+/qoX6m3VBf988NLzeHfTB0JHOd+ALluOD8jTnWhVBtWI++kwdQ10wx+pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJdpiQl7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AC1606A690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AC1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJdpiQl7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsKv2436753
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=M9Sk4UT5J704nv/R
	fLvqv4Aq/dqLaqiTko1sf/1dKeETeaxKv7TifGaveqylu9tjdUFfXcRIpz+3bjz5
	s1WWnmY3PpvUhl8SchrRFMbPVPbHai+NufgHSw0uQEtAPIWqY5MQ6FSc7AQosmqr
	cJaxHTx/jBiDI78PbGPlJ89OPO6HCLgWHVgUlM/jtEjFN8WU4KK2gn4N4CckgM2G
	QyZkadPJHDWEis+U6RNBLHZ/hiY9a0ASy7ECWu8Ckp3psTO5xQq+LccGn5p32YHd
	jC6ZKLcDr5lskgdlsLrsRhwxkjQffV5ggzsUf/yJZfUFBIC+Jz+itm5VpORJj9zO
	4xVxBQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2rmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso2085074b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599335; x=1798204135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=IJdpiQl7jqTCD0aoFD6CzxN1DHWBX0HKwBcQRn168f1jOBjb8imqJPBvt/r3lKAQjg
         /dYOt84b3Yk/HY1EgyVxnzxVRYigmRaD1CJSq4PCPi9WPtz2wSK1yj2CCdH5dsnIoSny
         Yf/SLNlxBTuzb9URKC8Zns3mBrgg1AQHv4eCtQRymYWYCg+SuqyQ3F17YYncTs6FdJ+R
         ZRCGQOzRVKRvWygpdtfkae6CN7dSs4AO0sDc5NxRK7n4gGuOpzlAG3lG7TMxzE3tfZsJ
         8fUCZoPZ3Hs9k0JwPpIoNeodaXEhuG1iG+RLMhbsnkVDh4Hnf8KfkC8f+2Duy3aJ9YVN
         93QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599335; x=1798204135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=as9eKTlBlsp6c0o976GjzMcwUsgri20XA5Q3KPvdFTrXC4jCZywIRVrjKq+MarCq+m
         IPVDDz/06KNJQklQhKEqUQdipmpAW35zwMx5nzuvQgotLElyMrpRzOQotEvs/cirWvjM
         6EJhm7lxiV4M/0ixVOQnkNkQimWAxZDoiC75bXajVnUCzeK6B5QAq7OKLSRBueEmNdsY
         9NcnH1XmhqGR3kxnE8Tea0pdpRlvS8u9XDd6ckx1XSrbHU4agHpgC9rGVFH2+apgC0Ij
         V6u+5KoYFdrG32U1zbIwwfScz9T8uGeH+S7T28L4y0Ap18YiwIbJZ/Ji6Hmh0IqpYY4I
         P3pQ==
X-Forwarded-Encrypted: i=1; AL+hErFn20FpHVhlC8bpDRpGkjWXr4s2kzd3JOmRnTTtiLWT8rb5jBN1h9iC9n1HWA5wZ4Ues9EluSaCtIgfC9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEod8pZ6PtxySLltG0C3QT+98GlmCD10HyFyqxNI7BBfs+HeUZH
	6VPuaBbajJBceqXjwdFIe+3Pc51A5NTv0y/F0irYk+gFyJ6Is7xGHkXxsNKAUayUWDg73/mTg/K
	eOR6J73IcSJuFG31qI17f+zGjujNe+aF0MMaeunmGSWkRw+4W4rcSmtbd3jn+bRv7yJU=
X-Gm-Gg: AZFdTZe0n9WaJvlR9rV54qSrfWxB1ELGcNljkOLODJAukmOSEnFIVL0SKRMHPgynDEK
	HkeZ57lioIDEUQi5uoDB6IgsSQWEcXPRQxIRrmk8gi4eHIcIZ+Kh/WuXVVt/f61kAWkq4Z94Sem
	xuzVO6/JW3PnlAefEaliZtCtiN3FCvjbTiOvUwixU5FV8i3Y0aVFInB9g23DzZU+ia5bCT40cBW
	M7dlikIorRLJcDhNYZfVpMD01WoAZwj//n7grOehjTKGs9vaFDIeD/pnPDPHk9UNYVWoywrd/lQ
	JVwf2DDIiz9pNyGT287ovpQ8eXGKvY//0YoRgYKNeAAAA5SHulweEVRHQpCMFqmLCtc4Zwf96EH
	tXvwbWUKJ+c0YNJdsNSfS1M9Ehrbst+D+Ol6vRRfJgeNmf2MmqS8vzBL9k2+ysiwfJNqJOvLO6C
	t2n/41FBOhRCI=
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408742b3a.56.1797599334746;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408703b3a.56.1797599334231;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:08:53 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:32 +0530
Subject: [PATCH v7 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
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
Message-Id: <20261218-nord-drv-dt-v7-1-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=gTh+LSLQdx/6LcHTICqQO6787FPKzMSCweMmzHZTv7DQxaEXb3LbUjhaeFLkQ/OhqEBVVnUTX
 38IvtH6tStPDp6oAGF+oa92HpjUAL34bg7lQLuMblh2DYzpEioVBfSL
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253067 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3Lg1Gg9ScdiH
 eHmmIXn8X4Ym5Bgc7vjC1EaxDaRF2Arkczm11YVhqM3kBWOmTrwPfkZzRe4Wp+z9EYPoGBBwWuQ
 0MlUbIA8UPLElOOs8ofz5T6yiAnzAIMB7blduw8SZxWcHTTaL5eDrMSfRrcIBTgAM2IIo8iN5I7
 ckEMwmZ5Cv6Qw888DRNrPf9x81O1lXcs5BelvbNS+cBdZc1EP+1ilzrxic0by+1kmv2aK+NVrBs
 O2DxUQYFTYlDx7qDD/26V3mJLOhwFjO253azTwtgscG4/exGnMdRxjSnU7rGwqcw+rclRHmNR3/
 pVnZuY9y8ynopAh+YY8r8ZnUjOLEikTzi1bnSFKaQ+p1Ob5h/1BML7HLdwy9Y8nKAd85Cjk+ESD
 NJD5OJidE7lKBznIePgmHcW6Fw23R2s5q+ACnNVLqFHK5v1GvRPMqQF237ZaDDzeMQHhviJJ6Km
 GaH9jq+8Q261KTv3HWQ==
X-Proofpoint-ORIG-GUID: g0v9oQwZjumkLx_3zHrq5SYIsbikMNCK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/4065beQIuWW
 52bw/EVkxJ9Of8hj31dH69E4g5orivTAZuC9Wb9lYOfWmIuZlNny8zT4oTr03BR6VYDPl+KiLVP
 +VXKzvyjIqobktZHUFGo/CQ459YP0FA=
X-Proofpoint-GUID: g0v9oQwZjumkLx_3zHrq5SYIsbikMNCK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

