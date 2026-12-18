Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603436;
	b=lnjm/z0oOctE5kOlioWQlnKbJYl6qyrsA/bmuoYH5iI92nFg5+PjaJBQeOWoCf0+BLEx
	 qQxyIKAYAdime+Ov0eFUD4nz/z1ovNFeEkwt5890pVbdgWNMPA/I0BpQ7Ts+2C6YO1W/n
	 +iioFaGjVkTKkxIV07/ARgfH79vkH29boF8gsPFee7pRlhRr84YOFEQxqdNx21h/iUA+2
	 JHUUy7m13rftosnsnSHA9mgOjcuDrRwMJPEW0n2d8WJ4jC1eQVyXSdIRairBLB4twu0nW
	 zSUqS/cdRMgGVIxTBStB24/KBDQLWJbtOpiarMO7d5sgfo2PdqWL7VtYKQ0TpEEavLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q5gMgpLdNNz/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=;
	b=at24Lq9Gs2pIe3L8oPa8Im+auvSiO77CGogahNlZY95WK+QFCM430rsJ34BkDZp4D818
	 3hr1aPBv0QtPcVTiTxYslMonoHxt1VrnO4PuB2YKAA+cb567+VqDnImuN85ozhB8LeP+4
	 bCwawleaECgmMpSuhCemu5s81KEazFX/7hfPYJoE6Ppiipj97/EgxsaKeBg6RIXGtwWZA
	 f2M+fAbQfYzlbPyyP+u5UTxER2DW4/0J2MUdryRsbN0wg0D/YUtJBfC6zLd7V4KbTVQaI
	 6Cv6q6/vD9URt4WyhFkkGAUfSGx6y5vadRnhN/e9TipRjl4UIrnmFFGJ9eWR7qMR6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5xmwfk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWJIH1HY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E973C606A6B9
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E973C606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5xmwfk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWJIH1HY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg5F32620388
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=q5gMgpLdNNz
	/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=; b=QH5xmwfkopZyck0ca6LSQoMVfT4
	PYiV4DMaoWvPP6lWRNrB4cs9DSOinbdaIuFgAMjBd0NuAKaZvIqDMXb+IGUPu7v3
	WZm4XDz5FjujjdL58mbJtIGxmPbb2J3hw9q1/hPyj2KX99JV6cIOBxjvAMR82nlS
	2KKkzrr8esJBAhLPwAbDvHyFBJ1v8r/3VeKdppeBeAPiWY3juZ2uG3YDiDnxOc4P
	XrjUsZfPUvMeHfpyeBYU0Hg1mMlEqG+OjDg0u+Nq/mOv21ZyHFNoHGlDvlk6hjW8
	WdLyPz0yFo2+kW7pcWY3L7Gha85Ix17e4oWuFJ4SlL9KSMsSZ9DPNWUsomA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ac35b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:14 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7b206156cc6so1325103137.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603434; x=1798208234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5gMgpLdNNz/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=;
        b=gWJIH1HYgLhrU6k4dMPmULLeMnYZEUFLrF0dG3H+LdRF3ggZgwh2w49wNYLJZTXmBj
         N7ypU3D+Gdwdl6Hl59/JDVN8ZbpJ3bZlC1nRpHj4f4nBTIg22JduYNWQ8BZk9YxLXcui
         I+C6Aq2gZ/BjVxT7pR3dobc28jcvqgUmOfUS5UTJqOy+Bmd7k/Q95vTNVQotlIP0KO0i
         dv/IUerfQ4O4UGhRdxNA6xUb419oZp6ZOEcJB9lNhrRQN88tPoI3IgBMqbLCDZtnJMW+
         +clH552q3LHJc7rrSyHEr4H2gSY8fRcxqa9NYa6xdta/c1YTsI1Im1FznMql5oQvwm0j
         DXzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603434; x=1798208234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5gMgpLdNNz/ZcE5WzQfv+QD/8Y+KVceuOpEj1mGNd8=;
        b=JNJxOOG/NEhgBL4dKQ8FqUlcNZ+OZnVS+UEQD1p30/pjNKXKjOjjnOLIuAmM3K4Q+G
         XsN9MU92sbg7kuKuo/91V9sL216Qcp9bvXF14mQ+jRBT6zM4AW+/6movN9hIgcMpGL68
         DsEgownCIGYABBFaOYiYfSRSFi1tOV6xnljNzVR11q6EirAETbguZhLKr954l6NXd5As
         IZTagmayFA6LH7Dd9grkbACoizUgutYIymUNwMFhNKiA9tGe1j5q+XjCK3OHDM3Cql2u
         VMtDEGmd9yKLL18HpTwUnmjFBDjjQ4Azt/4cTjUR86BSxhPYV/caSE17RSn80ktdT3H2
         z1HQ==
X-Forwarded-Encrypted: i=1; AL+hErGBQw7GTJ7DKvgQroL7UlPr/x2wNOxxnSr6LqiuFpofZJy7k3ixlsapFnKJ/af97cdoPWniise0MxpTcdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGde3A3VJ9rNs4eNSdbfzg05Wg0fHwaOlyioDDL9kKd6Dlka/4+
	oED3o4RJdppD6IfQdogQGUnE1Zt/PWNn6/4mi7e2XszCV36XWinmnwKq7OcD7bSkYe4t/i3QCR5
	WolRNjnn0StWXiC1Z/LwqjrW/QGWW9kFUe2O0MUJP5qqoENGVQ+Q0rHsoIgn/ANiojgc=
X-Gm-Gg: AZFdTZdSl4imWdsksSBDWQ2Dd3KK9ru2eJlsaZ1tO+4UU8/3BWGqlbOuFXuFwpeRV+b
	9E+IqK6ml74XzcxBIB1TzI1azGSEex3vDcg+MrTH3iYyOsG/ZO/lPQDotVedCkZr7txcIyBL9Dq
	Qz96K39ZnpNH4voLpPj4Wi2jHBOjxCU4+BBa0OQr8I7Bho3cepmjQPr4onL4sgWGupA1p7deHjy
	PLfo2xB4nCxXxX5IRW0QdaSdou3WV4fW5KxgpyBEp9nLcl3x82FGsQyu0AMqwQfaObhRJNhLgDZ
	L+QXycD5fTSJVus4zKhm7SNQShhR+acAtELac0duP0JFF+4jeI9Z3Nwz+faj0iQ2LXQ+WBSPRuK
	yhavRGQ2oLJjnpakNQPmYXY+99FLy0ql4onVhMwifDMZxukngkelIAqHTEzdrquPjfWNDN7sCas
	VO/IoGLq19
X-Received: by 2002:a05:6102:149a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7dd6c50d519mr2824454137.32.1797603433911;
        Fri, 18 Dec 2026 06:17:13 -0800 (PST)
X-Received: by 2002:a05:6102:149a:b0:7d2:7266:2c8a with SMTP id ada2fe7eead31-7dd6c50d519mr2824423137.32.1797603433435;
        Fri, 18 Dec 2026 06:17:13 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:12 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 03/10] dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
Date: Fri, 18 Dec 2026 16:16:57 +0200
Message-Id: <20261218141704.3506896-4-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25406a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pf8lZyejvn6c_wc__5QA:9 a=crWF4MFLhNY0qMRaF8an:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX7j/Bta39LcW1
 nFdcslX5h04k+SqC51X53KV3enc7LKlMinGZ7SSumnpvW1h+upKZ7vVdm+f35MLN/TnLtFDZpil
 B0BQ+dMadJpBPSmPiNSrQqObBkVBVkg=
X-Proofpoint-GUID: SBW4qtbRks1Fs_JqSJV4ceXfDCPnsqu6
X-Proofpoint-ORIG-GUID: SBW4qtbRks1Fs_JqSJV4ceXfDCPnsqu6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+K3EC/i+HeH4
 6EygUXpDGDqV0RDROdNC00u3ZbxDF6+vzQd8WszOTnthYTD5OWKiOVYBnVSVI8yjurWYIynM39t
 Ie/7LykUO4/+B7irfbVYfbTqxY0BlWpV1ixIOl0+NdkCFnkjWVp8yppuYn2MDnKFdTdwpWfMvyd
 SpRrts+Gb/oLnnH9sQ8Fy9FXKYQXLoUAlaQH1zbi1HdavSJjF+goOp46VpscXd5DQM6vurWx/L2
 +guVpV6ia+3i65Q65K/9J0jcx2DfbfIef0Atw0W+Rs9Rp4TF/V/TE1DvLLQDqKNXH1MH+jEk7e6
 xtiGs/5kuZ0lgUdmMOL/HxvjB6VwIdTfQEpKj9i0vKSq2cPnoRInW6r9948PtkzN++1DLMVJQbp
 5aSDKCbNbDw5ITaWBOYjmZLWOxW16UdYZ+EgbstjBZfXFOXD9ss9wVsCWWc10on9f4deD0bqYSC
 BPIJkCGW9WSMLoGyuDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC of SA8775P. Compared to SM8250, the camera NoC
needs both the MMCX and MXC rails.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sa8775p-camicc.yaml     | 127 ++++++++++++++++++
 .../interconnect/qcom,sa8775p-camicc.h        |  17 +++
 2 files changed, 144 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-camicc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
new file mode 100644
index 000000000000..b3f8d8cbb0e3
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sa8775p-camicc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8775P Titan camera NoC
+
+maintainers:
+  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
+
+description:
+  The camera NoC connects the camera blocks to the multimedia NoC and
+  DDR. It has one node for each camera NoC port and one node for the
+  camera AHB (config) path. Clients request bandwidth on paths that
+  start at these nodes.
+
+properties:
+  compatible:
+    enum:
+      - qcom,sa8775p-camicc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: axi
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+      - description: MXC power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
+      - const: mxc
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  interconnects:
+    items:
+      - description: config path from the CPU to the camera config space
+      - description: camera NoC HF port to DDR
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
+
+  '#interconnect-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - power-domains
+  - power-domain-names
+  - operating-points-v2
+  - interconnects
+  - interconnect-names
+  - '#interconnect-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac1a000 {
+        compatible = "qcom,sa8775p-camicc";
+        reg = <0x0ac1a000 0x9400>;
+
+        clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "ahb",
+                      "axi";
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SA8775P_MMCX>,
+                        <&rpmhpd SA8775P_MXC>;
+        power-domain-names = "top", "mmcx", "mxc";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sa8775p-camicc.h b/include/dt-bindings/interconnect/qcom,sa8775p-camicc.h
new file mode 100644
index 000000000000..7b403b9deb2b
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sa8775p-camicc.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SA8775P camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAMICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAMICC_H
+
+#define MASTER_CAMNOC_IFE_RT_WR0	0
+#define MASTER_CAMNOC_IFE_RT_WR1	1
+#define MASTER_CAMNOC_AHB		2
+#define SLAVE_CAMNOC_HF			3
+#define SLAVE_CAMNOC_AHB		4
+
+#endif
-- 
2.34.1

