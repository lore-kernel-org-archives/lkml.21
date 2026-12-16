Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398400;
	b=BezM4sJjZCwlP6CJY0Ab1extiGUsBvZZnhcZRQiL4tLnZuDyBQVjxFKlPMzpf1kWbV94
	 c3P3uWOHyDqxUAjEoiem7XvUPeMjfpBXw57Sk0XsCZPT50ihOoyEn6m9qludJ5gwGPUEm
	 7kmtWTQoovGaM4fy7mK/xXLz5nr11a3tJr1w5V0FIqYSvt++kdSLPcRWyHN4bb3IGHGEK
	 9Y37CRurY+xppmIZrUqggWZGb4PCEy5PpoCoAqjNf4B+8I4yP+3+zuya5BrCox9m4jHDY
	 KrlEK2tGE43ZLD3tNJK4S4xBJ13V+U6zVq5PfKDGuGaYeS1oLIj5VyNJwfioaBfFuFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
	b=gljgSdGy3l1vDn3s1Xf6ZG+EXHVIKXQdF8SKPuOfqJGzXlttmBi0LqUh/A0bipya6Hgi
	 l+tnPIfqrZcliLapp4jdaNfFqJm3ZroVRpAiqXfvQAzyJs/OBKwXCrIy8DkDm28PAt6RN
	 Uo5Ip33SKWbGG6hq/ZMP7DGoR7GIFRmR9ChnfbfBQQlpP3AxEvMDJfVmY3mSZsio+kEx+
	 TfBgYO9bfmlmgLluvDyFYmCutaaP5r1ouOXK/PcesKJ1PDhtwkW7/QKwkm6U6WLQ20wNM
	 g6jr/gQA5At2mIR0QgQN4v6DYnd6j13awW6NakQaKLvVWQqGIiHhI+qI40Xhulbf5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDcD6zn5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKRw5Tnc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687D7606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 687D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDcD6zn5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKRw5Tnc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b4IW2939596
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=mDcD6zn5B1B4Lw0T
	RHzdI0cEccp6KECYDwYirIZ/IoSsztURolOHocGdnge2o6xdsSR15a2gjjw7iTAX
	rSEiXCQxPmVhn4ffKK+7M47dAx2Z/cm6O+HlsTTkyNZhp+bccyYaXV1biVzBPOUo
	8s6pD+HMV5P4DqUBnEV39Z+NcTnkuGjKVb2fVidt5H37o/ij67GMRJKWKFdrWF/6
	fjy3vllJeAGqc8HWOkyuU64ufk/egrkFUFZCOVsu+c0RL0h2mpdJ3MIVCMohvLx+
	sd7OXt24nOKCWJY9e4qHhQdJPiE2rQ2OQxTHLZOjNotJAH+AMYImupRmQVxBu8dQ
	0Ex0Ew==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f22sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2072192a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398399; x=1798003199; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=GKRw5TncYkXlLiLmZ1cZEnJ2JltbwGph+8Hc5PEdYR0xLrgbvaUcfHB4Zpy6HpmMt0
         OVL2MLYtx2bj6dTjGkKJEay99cZN72KO6yA33AqdMc838wnz9nsA7CVzl6xuGBgUqIyF
         W8ZhCmW7I6za8tGunvxFajY1QXxDIWSjDcskHx65JakSSFz6MV2O8Rw21Tauw/4sAmcA
         eA4p7DSdLku81H7+Epqg/GrodN5qH5KhseO11R1gCUbi0fX0ve6Oh+P8XVO5zfmtM15f
         sl7g1f8gcbdWLpdY5wtTHxiVzmyWKWkl7R+J/GLwbivTSQO3HPazdy0JWhyNaaF3lZD/
         uuyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398399; x=1798003199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=YyVA5M2A1TRVuu9OIVeu6/Vash2wQUToBzWAemtsCVr1MQK49BiLbOte2h9UhaeY4X
         jXOsBumLyXb6hG9CAMHgVYSPwsp9wZHUSjUMS0/BkW4/Jd//w2d1sbVOI8lqx60Q5V0q
         5GXYAIScPsza/HQ9UDPIOYYalsPygs+3mg557MvrJEEKaOPwEgtCn83d1YwhqXmMASNA
         oe0B/LSWDuB7Uo+9onVETikYLTS6osgqBqWF6YQHzHLuLhOzUEVUw1D/CgU4DdOAthZ/
         AAA9qe4p9WJFG2kvFNXmEdQIGYrUbt901xPEsv89QU7bi05thoj6bR6y3wvKB3DRhXEd
         7iKg==
X-Forwarded-Encrypted: i=1; AL+hErEvQyFZxH23wjQyZzdzhzDrXGGHt5GSyvuw/+adHgn1jg6N6zrxlr8VT27yDZpdjyAqqoHSl2D/pezxPBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMD15yqvJhm+pMhHZpp0SjExIeIxrUfLGEX91+kDamQUUT2TkY
	bkMbD4WoAGJn/QvodcOTD19StM8yhf5ptmthM9NV+Qs6ND07vbT7pLMvTSeXGULo0Y6DMCRZk27
	mGz4YR+Bxpb1Vh4QHfd+1GYkvprkoIEXQFILih739a7orAQ+Bp6B6t5gZeeAloFgDvKM=
X-Gm-Gg: AZFdTZfUxAVbz/eNPX3T9P37ZbWlFZsBQTDNQZ9YH3opt5YUDW3luNnxG9ePzjk9FE/
	KepComQ6wrhcdRHqvHAg6+MBUVATwDJTkyJKF1gj54FBpKiir9VDFkHLbka405Zya0zX45bwbdp
	1486WujhU2AFu1ZtJ4gcKa8fzZvulmt9XkK/zkkqCot6Lk+38+ktMVTaseQhpYsTdCVdJTRysoB
	BamKMprs72zreQVl4WTETNn/S8XWKwF/V1Lw3BrHc/VnA0nwQICCO6TgPh73o1bpDtXMJpaK8sw
	8UH8xF62IwzJ/iLfhNWrjld5jn3OtC7YlShc40eenMpTdU0yHvG6rugJuq+j2Ysp9luN2SOIs/h
	t1j+10GFhO8+yJ3q4/y6Ulmi3cHQ8SLI5KC6sBvBGcttosY7MWYXlBLmaZsCQY7Ht9p2LBQrjcy
	FL6vhY1hXERmjum1U2bCvFwemhs6OW+RyNgFWzF79l/8gPSKAqdg==
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845987a91.22.1797398399151;
        Tue, 15 Dec 2026 21:19:59 -0800 (PST)
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845957a91.22.1797398398634;
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:56 +0800
Subject: [PATCH v26 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-6-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=Bx/nGHr0cZcIKz8MNRVEsqmGOnucTCBROGR/CkLuUHiMUJLVGR5/sUUBEfqRAVnWkQv3ZYWij
 y6HiWKAz5EYAPZInKvoWY4w3LUoW2tZg1Mfd5WF1m4KpHft/8vELeMr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: Q68MT-lTjF4Bzx32ArGKFElWJafFe72R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXxIvDkEwuo1F/
 Bd7TBdWRswBA7MxL0s6KNSzuulfTvIMwcFhibMTUwJZZJcvdPDgOwdPTxwjfAw1a4y5QSyg/wtZ
 hDdLhZusvh6LDdmxNczmEA+YxY/XYFjZAoyhdrMOE+ghGh3CSpjfc1Y+D++jw824StyCMYRRFow
 Cucrz8ExuDjU+4iuPUYOl5EsIIWW0Srs7prcEY0EeflUSF2F2u7565weWTPMsXxM8SAfx93tifS
 3u08N0y8gUwlQg2WhFdHAwb5cI/+Tohxl9xkamyRUKcn7A3/NqI9qnY0t4OEeetJfF+SjqbUWrl
 LUA03cp3bbxFDvS6jadLWbb3W+rF+vtBLZ7jrQwQMoGQu4lR+tLlxpwf2qTPtoqbr15NGEvRK40
 UkFzX9NzzI0Naj63l4h9ljyx+QzW4ORnYzeDW4r5kxYHCU6apZq1/mm5RKMkG7fpFgk6eD/5LJ5
 OccDNJ8V1KaZvX+SX1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXzAT/yfuaG8CO
 /tS8I4Qvptq+QUQi42kzbF9/cN5VNSA+j6iO2s4RTi6f0psODFJRL+6TugBweXSD5WRyrQuHqJI
 igvSC1rHg7LOzZ21LI3vMPHfTFEJ0jo=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b221f7f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: Q68MT-lTjF4Bzx32ArGKFElWJafFe72R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add an interrupt property to CTCU device. The interrupt will be triggered
when the data size in the ETR buffer exceeds the threshold of the
BYTECNTRVAL register. Programming a threshold in the BYTECNTRVAL register
of CTCU device will enable the interrupt.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/qcom,coresight-ctcu.yaml          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..91fc195c94af 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -49,6 +49,12 @@ properties:
     items:
       - const: apb
 
+  interrupts:
+    minItems: 1
+    items:
+      - description: Interrupt for the ETR device connected to in-port0.
+      - description: Interrupt for the ETR device connected to in-port1.
+
   label:
     description:
       Description of a coresight device.
@@ -70,6 +76,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
     ctcu@1001000 {
         compatible = "qcom,sa8775p-ctcu";
         reg = <0x1001000 0x1000>;
@@ -77,6 +85,9 @@ examples:
         clocks = <&aoss_qmp>;
         clock-names = "apb";
 
+        interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
         in-ports {
             #address-cells = <1>;
             #size-cells = <0>;

-- 
2.34.1

