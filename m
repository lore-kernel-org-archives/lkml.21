Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022768;
	b=NmvLYrq1yyGLwKElExrMcelokTDEFgp5aOdR6MZgfKpyW6W/we9akg3rF1WF9SyMs5pw
	 0YU6bj/H1cb19U0iGzoiE0C9J6oj67nVF9QShIXnWdCitHJtrM+ZcV+0DEnCVFPlHMMr+
	 +3ZS72ZlQ83u5qb6bJLy/UUQNnBFLID76V7UsNAlEAQdQo5AChQGNMTUgnQHGB6snciIO
	 muK5e4hUBe1uhlZvqthF92gKKJkPPcFLmlQyb1Oq+I0fTET/vKxEaGKgHzfjD+dloFdR9
	 k1vwH2pCvn4WFtWnuCY6agfISUIGqblEeGgNnowEQ3GWg6mZbkfK4Vn1Rt0tLhTOcLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
	b=LGtAqIFVPUYjDqo61i9tKfS2mwX+psLxg+4zdofuhxcIyJd0BSjOuN+wbjiDCs7iP7r/
	 DwnbYxPrUpFGT4MrWaohE7PeTw2JPiPYM0YIU8D2v0/u/R/S9UTDzCGUeX5ZssGJLUw6q
	 HywjyGYNwceli2+10kStqzw6qSKrjmBuaU/Y3QSM5jHTTKetETPjzeQxl+9ryJedpzyzp
	 TUXQYNz7znvJ8ziFNdACffhII7Dc6pYofH7ACYZbfSyBerakG+VMxpgdW8s+kcs0Co5db
	 O0xto8mf26yDGl755EBqgj/GqM6gI1lv9u6r+BtYX+MCa+qdOfgvWxFNmwsaklFBk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYN8moFF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="COT6r+/m";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DD8606A6A2
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DD8606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYN8moFF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=COT6r+/m
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GaUY1152359
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=; b=YYN8moFFGnjY/I2i
	D757YUQqnvhCxB6EOhbhIvYypCjcs92uPRYQ368X4UaCYC67T4Tw9GLAd4MaGbHn
	1Vj3QBRwXOgKa/mCyKNeBvPa4118aud/i+PF6Llnt0e5mIzfWQxyYjUDH1hhL0c5
	52IoW1IC/a9p2JRa3vldfd4uRrg+hCECxQ7hI2cabTBkXv4K+DIsufkBtJ/a07X9
	J+8OBsvqtjKLmHecLtwStZ8Kmtrdg5aIJlpFcr74gJOS/1AIvntdpdrwoVstFAkT
	AEjPQd+rBhtnDL1dN5yLgHRpsRmrm18emKE7g/YYfS4oKCCmil6pMhmrFmKby6k4
	ijkEug==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqen2s0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:43 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so7816184a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022763; x=1796627563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
        b=COT6r+/mOVhONmIoAK0jmcJaEG3wsHEEJqUN53PdmcJb0PBukDsI2Umc/DLClP8yRP
         t3eQddX2QuPSFaLEp7N2vi1zRD6DM0CN0yUwUKw127zxwh0p1UkZWcbhsPI638tQDT0J
         lfY3Pys0HvQ6U3m/8TgoGFCTOJaOC8AflJ82APURtOCYOgOG0911YUfJG+uCVgODM8Cr
         K/BnT1WC6wXa+UAlCgRo0nXVqXueJtKxE0wncEq0lbUL7s5dliYIBLxAMJ2L2hbfPdVr
         0Gmhog+1M5DXLj2SZNT33AHYlaCemKM+nY9rQBQXhzWlo2hvF1Kf09r+63sPaugAl3CL
         8QrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022763; x=1796627563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
        b=07SN/Dj6bNL747fDkuXsJ3NtQAKnK2liZJR0e+WFt0KhMvZ9x078J1jhIHYC8LsLRc
         wpETAFnYowBzORo1dKxWlKkrEA0yvcYAI7fuevD+Z8VYIXG6Ly0gKM0eG3AkXuXai1rT
         wJjDjZIw9LnbzZIM45FdWCXrHZ62ClixLfIZiVkPFfz1m4mb/iFiRs9csMUNJjzP+CL7
         dKxcyNy6sBDrE5v6CAcFdDLWX8uclpSqy8FLVT3Az5zDYzcKofzK6NIW2rtCc1ujTCyM
         hTpDThDug5JxBoFpJV1QDn4ZxZDtCP85WH05GicJWoqTQkNh9sKjI4blCiKWSuASNlRW
         Oesw==
X-Gm-Message-State: APuU4Z+I0S/dLagfyBvXMfUuUCrBG8oPU63cL2/J5JE3IVXqzUUFMI7y
	MTp7kLJgtkCVksYB7sVG/HUa3wOItDvA57L4ku44OhpdWa4QVtv1UHs6J4IbNLZH9lP6W/aJRgc
	15wrUaAPQQqy7tGTKT8HUySQKZKh+vnz6ZkcO+CC59oazoEBekA7ui/gXfrQcY5cOsIg=
X-Gm-Gg: AZFdTZefbJAOnOgFkugULxfYmYaT7J86vk+fRFaBS7ttpk06dRQXP3lctzZeXFTTDGX
	4r0+2KNcVSVouFdWDJ0JuB66Q9uXD+2lawKgy5Q64j8Ubhu1DEe+1c/TznDdJzhFCWnScrbV5de
	V18ON5eIWwnI+IbaRMme/+gG7eALeyJKlkUj4hVtNy/afdqLHnXX9ciPxW2dVadZkqxJtNkg+bN
	QLbebozZ18tqOVqH+mAWTe28pydnRptTps29XwEOm0bHDscJfD/yZsY2f+fCtJEbx3Y3KCBo5ss
	HN4n0QKrzZiXTnBxaPk1TTT0ruzVhc1P+70gtZccHVZtMFBdk8wmrDix7PTO5K4Ao2y40eHfp4v
	9GfByv+WAyzL75UtEnpD7yXoLPTnkk1zHVrSzRJv6siV09aHwk6KIVfeuY4xfuPWg5k2uu4SM17
	iq0xWWW9gK6m2izxYZ1ulnkrT3o9rgIBNFp1c=
X-Received: by 2002:a05:6a20:6a21:b0:401:350e:c451 with SMTP id adf61e73a8af0-4014b65c5a8mr38378827637.23.1796022762833;
        Sun, 29 Nov 2026 23:12:42 -0800 (PST)
X-Received: by 2002:a05:6a20:6a21:b0:401:350e:c451 with SMTP id adf61e73a8af0-4014b65c5a8mr38378802637.23.1796022762371;
        Sun, 29 Nov 2026 23:12:42 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:41 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:33 +0800
Subject: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=3463;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ZEnpVL/GgFx0FtJvfFuWgYw2uVeP2HxKQ7TN+wCTOus=;
 b=aX9zJBw5wK8E77T18PGv4fkMqcrQCSbATBPft9MmO6aDWEVIgTDedPtISt4qaKaH9H+yJsjAZ
 6YuWKKfMFStDxzKOmWvmIOvqLVKNT6N3IwTIXD2mkuEnbAsZkjXGUgq
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: WuwkRtEhnW2R6Fk2wI0w-dSsVGHKVnx5
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d21eb cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=bvj_MyEvAZR4VjOIp38A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: WuwkRtEhnW2R6Fk2wI0w-dSsVGHKVnx5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX8MJrj8ZuAOLZ
 teKo76DlKLdg1CLa9/TTAdjLKb+1Pg9Px4QpmLX6im5O66QvkqJL7tCE+n2h6VDohSYRvk7GPJu
 Ks+zhi0i+frOw31by7PnIO6rUOYZtfbjWe70573x9AP4TFzYQ8cAbVKdq4lDta7nuhsY/diX7d8
 KY8sQ8S7TQhmF7H35LnCOeLmnSmFjLhusgewMXC/Y0oWm2lc9a35jitWxGKh/Gdbjpv1tBDYsxB
 7ByaxyJ9BKyUdZaGr1f2CyS0XjElr+JrSkip3G4eFraM+mZE3ZzvTZphVhkjgz4WWbdYTu8iuJ2
 VugxT0Z/DAVFz4tK/TjMSm1rMQBPBFxzZPawK8P1xTDtMrJZXZSkS9cCeK+y/WBoaiHWhV54IzM
 xUBtDiuc5yFFMNWL0nYwfHxtRYvJpNFCaq9FcTT2Y9Pm77ZVtvreCYO5q/2K11MTaZfPay1ymbj
 J+aWrl9zqXrY/nA7XOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXwHWFQSDzArM6
 jtu10/HwxTJHWS6/RxSQm3721JeRntu9TckYfggBaplARKNscPB/IqSche8bXlOG9ls8gqM6wVu
 kX5F6GG+3ZXXwK51iZKbQTpZ5QUzR9Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300028

On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
(STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
registers are only accessible from the QECP, which configures, enables
and disables the STM on request of the operating system. The stimulus
ports remain accessible to the operating system for writing trace data.

Add a binding for this STM. Both the control register region and the
stimulus port region are described, as for the generic CoreSight STM.
The control registers are only accessible from the QECP, whose firmware
identifies the STM by their base address. The firmware service used to
control the STM is fixed for each SoC, so it is implied by the SoC
specific compatible rather than described in the devicetree.

The Maili STM is compatible with the Hawi one and uses the Hawi
compatible as fallback.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
new file mode 100644
index 000000000000..1461ee294739
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
@@ -0,0 +1,76 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QECP owned CoreSight STM
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+
+description: |
+  The System Trace Macrocell (STM) is a CoreSight trace source for software
+  instrumentation, made up of memory mapped writes to its stimulus ports.
+
+  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
+  Co-Processor (QECP). Its control registers are only accessible from the
+  QECP, which configures, enables and disables the STM on request of the
+  operating system. The stimulus ports remain accessible to the operating
+  system for writing trace data.
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,hawi-qecp-stm
+      - items:
+          - enum:
+              - qcom,maili-qecp-stm
+          - const: qcom,hawi-qecp-stm
+
+  reg:
+    items:
+      - description:
+          STM control register region. The registers are only accessible
+          from the QECP.
+      - description: STM stimulus port region.
+
+  reg-names:
+    items:
+      - const: stm-base
+      - const: stm-stimulus-base
+
+  out-ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    additionalProperties: false
+
+    properties:
+      port:
+        description: Output connection to the CoreSight trace bus.
+        $ref: /schemas/graph.yaml#/properties/port
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - out-ports
+
+additionalProperties: false
+
+examples:
+  - |
+    stm@10002000 {
+        compatible = "qcom,hawi-qecp-stm";
+        reg = <0x10002000 0x1000>,
+              <0x16280000 0x180000>;
+        reg-names = "stm-base", "stm-stimulus-base";
+
+        out-ports {
+            port {
+                endpoint {
+                    remote-endpoint = <&etr_in_stm>;
+                };
+            };
+        };
+    };
+...

-- 
2.34.1

