Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341645;
	b=4lrQ/Gnxu1bKm6sYw0hfyJB4oLS9M/GwTfAOMFa4JGRVX0nfC6RVt9Vi7CU/L38BCDzu
	 b1ri6e3b7m+dZaxk2/bA8E1yot7/2x1KrV1jGb2FS+PVyluhNc3qcSQa1m6ZWvvsNaH9Y
	 ZmEw4Med1EH6vcrrZJm3OkTvvSVrvMCkVPlBO255aNhYIWb+V2aIw+TVIf+ICUUJJwVS8
	 O6qjZqpqIJagxvf+Ka4XxYVyTf9hTpGeuO4zdbELshzQCIn90EkuJ+nsybcu2gc8rwevZ
	 Ls8BF0KFNg42XBfgl2QXdh/XmzLf5+KTYSnvswIfPlYBmkw0jJeTmsJT666n+Az3EXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
	b=j0gpQU0J7IjaHInAhXH8/7GIME8D6rSiMHdYYo8bL638q5EE7MHgd0SQC7ak9lzBW59y
	 UVoouWvv8N+1FmLgSXLUzYdQTcmZrqVSW87/5IUyJ+tUVrqce4YzbStdGPNbZTNIUB8+A
	 9WNdFwWABlSKt/LXpKg7J3woXp9hhlX5KrmAz1pfsw/4K4o7Wf5/fOI4JtQARhLBQ+hGs
	 2Sfm1B3WUfdpKT067f2uPT/3uu5wcFFCBw5zMBH4RCQzt+eHC/PhE5Ok/NV7FsjXyswWi
	 bbnoapF+brtvk4c218TzV2N5BKdEvVaOvqQwTLpOUsM0ICJvcBfjFLMIqSpjbti+fCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA3HNgEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OdxWLnmq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D1D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA3HNgEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OdxWLnmq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD25B02573090
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=; b=MA3HNgErsAoOs4Tw
	84x5S/ZCHRlpvPx+r8pigJjUO45PwDjtxcN/X9NTQtS9NfDrTfbc9RuBZslQIMMC
	MqKajXEwq4S0ye5qFp9usLalo94BEy9ggMFnZSqV9de73aYAeCYFiCZ+3eNFoRsa
	MW5ZUpey6odnXw5qJ25Ywgsu2PW5egs4bojlp6H7vTvJ4Yy6b7r8JcQf4BdjtPNV
	vIOu+wLkoK7M1yGn/u+ipwTRICQWpS783mdRSEortR+GooqepMZdVOEtgdwhlkKe
	/Xck/5a0AiFMMJo2FPoRhj0uXSTdAuQ/rXS7Fq66xbpqkFQ4bGr8n9A3yc8C30py
	+nnfBg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4256b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso624448b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341643; x=1797946443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
        b=OdxWLnmqJctI6e4SZYtfQ4SiM1OBmDej1eUP+KYipGDMmIgdO3cmfw6kOEAsn6Lzv9
         ghOUst99M7uEhZD/ZlZhpFCtBwBeJfUCvR4/NgWBVXJw6jrb6khiSTCodZEDTQhELp4z
         L3QkSpMPmdCbX0jBHiwwFCXxoovvfuFfsBDHn5UNiVBJuC5ka6S+fbPZK40/QPIMhBg7
         B9fBbl0U/FfijTioXsKPzErna9PWncqlpdmIY1pYXdLxR/6zgXiZ+xvxkHajxNzyZOp0
         XYHMCeAbe8kcwaqCKPWo7kcw67KCChMSm0xbVsum9GrZaOLe3TPTS0a5d2Ep8/9GcP6a
         hGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341643; x=1797946443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
        b=oApu0mLqFShX1abnVlw+GXc9hcy3oFomcy0z7odFi7MArAsGalDGieFvbQZEn9033C
         3OvhMHOtmS49MhhC4LoWYibZKg1VoJxaGM/qIMOY6Lyer3icsR5+sUQRcU0amzW3uMKW
         1BhKJ/yFTMSKM9yOWzr0QWDNcs5Bj06qCHpRz1T1r10yxu9NpoRXueabDi7H4N4cVDOv
         i9Q5GqFFM3cO/94p+vSqJGK4AMsAMgk6319mnX6R4g2QwRtztRes2m0C1uhLhto4JusW
         lBqo1QGFXl42MqGJ22i3SR4aOY8ExBDfgvhPU6kre4WZb5W3DgAlSLlGUKTd+sDg3P0H
         GzFA==
X-Forwarded-Encrypted: i=1; AL+hErEsdDVHwz/n8t9MNddMtlMA7YDaTXRiJYqlcFnTjG2AgXpPp5vMaMBDFo+uMIocqBuV/G4z4dgIaINR4bM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZKkV8pa/jc0b7u6bCRGJalg1N+EhEeq13SL0PgZAOBRqt3b9t
	QxOTKPNkwKxgxuBW5+9n5fP4gTJpTWa+CjCyWXJVsvXMSxC/Mt5Q9bpBL6oRuQzkArTWnKjv4eC
	ekYEq7rQThAvv9RCJIY56G2pLW0kq6mSgLmdNry8HIr7PLYclpMVGU+U0B1zpsYjoWGc=
X-Gm-Gg: AZFdTZc4w38EPsdUpYP0Pi/9hpC3yBJDOkNk77ei6kmwyFzIhgnfFkiby9iNjMv61OK
	PGni0W/vofQm6DWQI5ijcP6Jll/o0CQoDWsP+xMP3HzBBn1FIwQe8G+Og9PoJMMK0dxa7qufiww
	yh77P9AErqp//p+bEr/RlrOZsi9So7fWLSvZHYUhHrSDg4pU/VXrkdCLReyM7gbHIAHWujkO0qM
	qEJOz/lK8Ix8k9VYIp4Ai3mtp9jLC0BQjuTNlI+Y+5r5oTSHvZVs2WHSGJddZ2ivWZy1WWkOVpP
	FeATw1uuWnJCqwlqJvyrcSMxHlyZ93V7/a591JwQQ5BuHHSBoPADNlncxrlLREV8aWPxRQwRn3D
	5+4WjNGLlwhyVNPOR+knyzxssDhwrS6QZopp+ylxfivMCHwlqJyrBypIVg+yd9bOgNgrWNjblXQ
	==
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr7849223b3a.58.1797341643148;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr7849191b3a.58.1797341642648;
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:35 +0530
Subject: [PATCH v2 10/17] dt-bindings: display/msm: Document A845 GPU and
 GMU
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
Message-Id: <20261215-hawi-gpu-v2-10-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3018;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=gBiszdhARCZbyjRfNXLBljcupGb2eHpzcNWvkvvVr8I=;
 b=yuz+517HUZ7nBdrvv+2rtfCHt5NVPf8ZPHuDBroci1sddwg/mmc/W1c2SfuGSMxTpF13K7ZZ4
 y1eX60eQRYQAgXfdEarpaaGD2kkhNNeoIDw0LSZQS2hNvPs1f/zDKXg
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2141cc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=a9CL6ynMyDAoyjswVbAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: KeLMCtgRDTvdY6gOr3x1DS56TlsDJvwK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwVYIiz6kZMck
 4g22An2d1VZcQ/NGPr4Q0dQFaeegMT6HhWUZARcxrSFTFXzj50gn2Wb4jO+evtMehg5RVAxT2Nd
 U2n4muY4inzyZUB26X1UA87KFbmrw8aW+Anz7IsOuZ3xP5Gi0oCtrIukou2LGQn6chWrqidOCeS
 1aG5U0dyJq/llyrwVCaLKsrWD4knyEfvkkkX4/UwNh7Fakj7wc3ixZc/Zb99q1gXunfrTYEsLVM
 XiqhQQgWXnQZutUb/chNMW4sRbPyI2IKkWMU/8ncGBxxentLN6Z6+Z9FUsx9uB571sOty4AIg8a
 zG0aJk0RNJIwLhcVTktdVcrZqJzAwfux4EPkCwfPJA3jWaePqkqAV38AkI7duLAKmciy/30bLpd
 W7bHbrYE4UXwPoTV+TQVuyT7h+uBC+1Mp5tCuVMwl8Qi4N0iSjlqdXNP1JdWQmAD55c5I8dGDBJ
 Ro9T1iUxLLioFHyzLgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5bRaP7/B68mv
 /e3+Aiz0QBnC12PZkVKu7oNyvnuJBs5Oi/bIUP07Xbt3qU0MP2V26Z6jo2LF9owYrQtN3lVm3uP
 rTDLEJZ8xM3c4xSkL694HgZ+JcLZYEg=
X-Proofpoint-GUID: KeLMCtgRDTvdY6gOr3x1DS56TlsDJvwK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Adreno 845 GPU is present in the Maili SoC which is very similar to the
A850 GPU, except the MALU block. So it has the same GMU clock list as
A850, but doesn't have the MALU power domain. Document this GPU and its
GMU.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gmu.yaml       | 37 ++++++++++++++++++++++
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 ++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 12d9e959bb7d..b0f188dc7c5b 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -402,6 +402,42 @@ allOf:
             - const: memnoc
             - const: hub
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,adreno-gmu-845.0
+    then:
+      properties:
+        reg:
+          items:
+            - description: Core GMU registers
+        reg-names:
+          items:
+            - const: gmu
+        clocks:
+          items:
+            - description: GPU AHB clock
+            - description: GMU clock
+            - description: GPU CX clock
+            - description: GMU HUB clock
+            - description: GPU SMMU vote clock
+            - description: GPU MXG AHB clock
+        clock-names:
+          items:
+            - const: ahb
+            - const: gmu
+            - const: cxo
+            - const: hub
+            - const: smmu_vote
+            - const: mxg_ahb
+        power-domains:
+          minItems: 3
+          maxItems: 3
+        power-domain-names:
+          minItems: 3
+          maxItems: 3
+
   - if:
       properties:
         compatible:
@@ -442,6 +478,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,adreno-gmu-845.0
                 - qcom,adreno-gmu-850.1
     then:
       properties:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index b6651ac84897..d5ac2774da24 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -414,6 +414,7 @@ allOf:
           contains:
             enum:
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401
@@ -454,6 +455,7 @@ allOf:
               - qcom,adreno-43051401
               - qcom,adreno-43051701
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401

-- 
2.55.0

