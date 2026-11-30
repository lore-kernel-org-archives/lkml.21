Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074470;
	b=Ig3bARx+o/WuCruy71XkAWY9AJFM+/0Z0NZHVE7Ko9yA+0EPDVnFuZCGdP2S56epxJNE
	 vpRMBCVU7yhT4n2TTRvLYMCZf6q4umI0lMX4TNXv8CJSsKbW/82PV3vNBWlF/j5gY1gWN
	 M1kZ9Kq0yI1bxhGtPSa+1K0xMBiAQZXl6rjrUoWisfbaDeN5KrDsPnEYzX4rRam2db4lL
	 5fYWAdfDCE7ihp18QtwC5Zk+qCj7B+idSZzRJyjPntx/DIlA2RCP7qwCv1qnjWVSD58yt
	 Gjd2M5R02Ed5cSRasECodo5tbIVcZRjMnHHe0o8kYeUksAHyIWZ7qcZcZ8J6Nne9EYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
	b=vqXZBMnmg83tyZfJXvTyY+HG3z4mxl3y67agtZRzWYKe2snTxSz7KZ6AFp75Yns0Hs/X
	 ZAyJTMmVPEJD6bdfgWt1Aj3SoN4MCQRw7yld+Zg7Jzc2WRHO055IzdW+904MhXv7u/92+
	 7iWdbwcbD64QdTvcp1XkRzfdopDYRQ82AgnxdmfUXWGd02jaDddCB3X99JcoS7lXlzNfl
	 5y2T724Ep7hQZHixtweNhTcdjxa2ukzW6OawTpawHn93dobr0Cvkt7RTWWnqoGdAc4x2L
	 y43V85br8bE698Qa+8JFv+bYO9nn9HNm8KK3zufVSh/Q+gkqs/b1WlX9W/d1M0nwGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F40606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F40606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXELndv7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WDGakyAH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQdGk2033886
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=; b=YXELndv7aUTG7vPt
	l5W3B7RFwogrD+pWWmwoD9CdJipZmUraszN6nYNhcwHtA7n6Nqor5B+41XCPcu8s
	Et/K/AWboClDqoZjvepDVr+Ig2y2Z1TkcKMMIuE7IV6+bI+R+yegrP8EGCEYt1uD
	pAG/9fedX1rS9uJkfTe/sDkOnTpPxTOXmE3O0Zc4sQTeYRHjEbYQBPdt1+C6nN8o
	YOqNfuSR0bVMP7SYAYaC4ZcTaROa1fFY90efmSXXhZ5Z8m0LwwNSRv9bpj3bfiqd
	NaUpxSE5/9h6SuPT2tVlm8SzhwQovjJaQRE9u0YbR/l1SyobdxhGbHE8hHwVbmnz
	YXcn1w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0jkk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso10859152eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074469; x=1796679269; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=WDGakyAH/x/4JyZIzOieuOuXlw7KfbmQPHQ/FGuFtHNMos17N+WrAVYnnF9zrPBLz8
         RgtT9Lq2sPlqldKz7zM79GbFenVYjmBN7vpI2dj05sZVf4uNo/HowbrwWdYbstQKPkmj
         GNV3rkUc5Q3VrsqEZJ4ZkdEV6G2/+fNUiySn8UdVcJxCheGGX7wyujx7479p+g4c+F/y
         XqgntXzH25XymP/2/WjK7pH2uPDfy3YbhYUxSPAX1HO/Grt42t4cWUAbgLSeiYYTGWD2
         S1ANl99PQoearEGkT2imdAvJPW86en9TRlkGbZWoUs3Al9qJAzc2OrT5GoBx3ZkBK2d9
         GnJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074469; x=1796679269;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pgpswKcER676zpYiXLDHf4xTd0Aobg0yZWrjIxR3kQU=;
        b=xOkRZxsKbdR/YI0XLWFpsLGQ972NUcv3zA3sN5Xr7H4Az7WGJI4lm5NLqGv4YY8zZ8
         V6+zs7sGE3J8gqpxYDjP2Tv29x2zMcdGKypsY0IXRU3q52bchlxRDhcDFHm3I40q0gWq
         sVOxen4hRQbuBqBkISRKgC4c+PjyuFMcnoAX9oYxEF5guwWMb8J4hTaDwgbjHJ4aIahx
         klHTI8dhqxKevdbXBDUTLglfRsyGue2yIF9U1Ka46yakGrzun+o8kmyJiKZPUhUtrFLp
         nJ10CS26n8t8qOQboJijwDPhZzSvY5S36mrgtg48A7fNqoMqx4ouLa0JOYEQJaZTmnLL
         K34w==
X-Forwarded-Encrypted: i=1; AL+hErH1mkS8lSEyb7gSvVed+CMuMCoANQ3dIu84A2+k6r4zyCRbQ/xikkMz8pRuCNdo9Bn/a/Vv0UGutyP0vYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dk5lfBYug2wFVCpVJaJGQj9KpnT/nBxeDFYa0zdQ0xMppLU94
	9SZZonY0ou2e5CpvXjWfylLMC3Is3GL5IfmXDaEVww4I63f0LL0exxBqs5nupjAZQh6iLu9aO5M
	kfG9l8Z3Qh4v6rIygawxg4i6WECWCrB4X6m/6usb3YWEEXIHD/+Xy/oDSLevW+F3EwNekfHEVs6
	s=
X-Gm-Gg: AZFdTZeixYRqtu2VT6CCWqZGOV6DnP6A6pVrlOdhEvwfhcfFTjm64V27I4cTyFUcS5G
	NmcByrpl/CDx+7Xd8/vL+I9J2PMiGYCnMO6ZhuD++G3v1AsKTm+U2wsoGF228FD6YIu4ctuUu3a
	pCFtiSINTplH8sBivSG+/1esJzP9Z1w2ehidiXlutGhKtr/ZNpeU2y48Q5VtE86pLa7LkUeZGtC
	9UPgEWkfObFfyRddbHBfdUwK1i2xPJUmAkdWu6vFXwj+F8HijYS7tRghSRh9wq+WODeBc3Fs4fV
	1zbvaUzSsrPDXviO49zT+0P1FWGLnXeEfB7qqBwaqnho+0sB47nCGB9uMnsqB1YHbAiLRWfplKb
	ELnTT2X7dazE0c8ORHnSg6wTJiBpWrNy7iJKClyHkcJ5bQIczj8qs/xaehP7Kt+Lx4G4HX/1TFF
	5fRPJtKkx8kA==
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255817eec.11.1796074468619;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr33255798eec.11.1796074468070;
        Mon, 30 Nov 2026 13:34:28 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:27 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:56 +0530
Subject: [PATCH v8 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
 codecs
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
Message-Id: <20261201-add_shikra_support-v8-1-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=2759;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=1wWU/fHvgrdslnFoPP/V15JOViW3cYARtHoBh8ReS+E=;
 b=Hs21QreZ1Ik8v41Byju3ba+eYdh95PTI0tpqhxip1ehUN2q1og+zhe6VZWXslvVzJghARex7s
 9XzvTRFPMOiBSh0TBZ/6Dy3qLdPA2bhj8d0LwsHUG5Ygq2IxKYTaBrt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0debe5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: pb8dUwamUwd8Z2vSFYe5fhC6rhoOrZn2
X-Proofpoint-GUID: pb8dUwamUwd8Z2vSFYe5fhC6rhoOrZn2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6YgpvQyM8E/U
 65+pUA0y7C2GEsDv4cyjPqEiRnTG/e8TVKpp/k/ntWs6XaHUZ1Dm/Q+5GU7P2dgOYcUZoXr7GpT
 qZkyhNWX0iplxt8TLR70wW1IvJxuFcU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxLKPQs+nly+v
 sCi6LN7H+KZ+enDsGuUtO+OrQDd0mhwEBzpIW7eEQ0AFMxfbieMdkL9GfQOp6AXI6RmyHQHmHUi
 SkWHEU6ZAECHk0iieKLPENXeLeN0aKyxp/6+CZZo3e0405SL5BLG9Q8cgP5vaTMVmnh7zPGmMt6
 Xbh1WeRO14acRLr+TFqadxwFr3R+2IM7Fdf2fRh+ffYFypEIOKrTe5YhwJWfp4oAIgQxzvGrOoa
 bSKNioEhXDcz0JaNKMJMqoxSskyyo4P8k7z7+6AeEW2kQk4GjMPO5e6tIB6qO/ZOkL7M17gC3h4
 V49uwzdYdpT1dsn/alN9t/w3M7dYX/GQwhylQQroMMhAqbY/if0b2Lw28YLkAR8pI5bMonoKE/f
 EnQ4JMjQOxZZ97c4r4q3Nw82Q1KT6FYAEDo8DVBLcTAIlLSx7/BHdBZaLg8TRVfyz2ASwbgIrN3
 uXLWaNpqOUmgXhaD20Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 5e1940fc3e9f..4dd3e4be8051 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-rx-macro
+          - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
           - qcom,sm8250-lpass-rx-macro
           - qcom,sm8450-lpass-rx-macro
@@ -143,6 +144,21 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,shikra-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          maxItems: 3
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index a5466e61b0b1..eeefe2171c57 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-va-macro
+          - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
           - qcom,sm8250-lpass-va-macro
           - qcom,sm8450-lpass-va-macro
@@ -171,6 +172,22 @@ allOf:
             - const: macro
             - const: dcodec
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,shikra-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

