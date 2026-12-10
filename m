Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894519;
	b=Scx/VGgwAVy6Flf3w/yqP/ysUXk8Zwle9jFNcomcHihIYDrBBU45JPOSfKz6CrD/5bDu
	 kjNvQHnCIpoL37pXaYW0W2mCiWz+N9ttkDfJPfKDTbjHU+4K1WzvbKDG5itX4wV0jMzpt
	 +klWlQQkiHnLwawi5r46Ok2badLGLdNgtJlXjQ9eami9RoW9uPE6AMwcVyntxeup4oHYp
	 +eZShfS6Jb7GIC0mkWCT99yP16QklphTrF/R703f9dGk5ZH34iegElY2Ns1SzUlLbyGDD
	 APpri3oMPJS7HqT+RnoSeoQx8hcnoMo173I4LHdLCiP5I2O+2Diopznn1pI9XzZ7PfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9hQ32wjqt59wkKhxyYZvHtW7f9yl8aNuVJRl1Gs9DPI=;
	b=cq7TW5oBo7bxIc1+moVzYxS6gv2V96laJT5UJF7pxJYINQCTX7sbhVORY4FBtRyAE8WM
	 bGEPBc6iuULFmp5XZqDjLZxDNkl8jNVQo4zHbBTRVPGUm9PZF7PvkVLz67IzQQtCYftk6
	 vqiPrTGs/YE/3aV0y/ObHiJRtJr0tv28tX1tjqjBuYz5DYDNDuU7mR0DT/sKt6JDFnbm3
	 lxN/ghPcjTNPuuQbs1lJD5mNn1DAO8xXHR9/jVSkNgn31j2RtIfJRRj69Vmb3kW7jT2Vc
	 ogpy73q/Ftmf8mg9wa2jNfraCR64GGKe/gyWJOuw+mZogY7qeqlha/Bu3HpKYjrhxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEbS3PTe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD910606A31A;
	Thu, 10 Dec 2026 09:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD910606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEbS3PTe
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6wpa43135973;
	Thu, 10 Dec 2026 09:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9hQ32wjqt59
	wkKhxyYZvHtW7f9yl8aNuVJRl1Gs9DPI=; b=MEbS3PTePvuU+nXp4mn8yug2rW1
	qw4mItKaWbRlvH2E+Tlbf7u8OuTlV+dC8HpVPm4MfAie4Q8pGOemyWMuch6ueiBz
	Qp115SfttC1oW2TXGByYISAa+x5dpehSnVIejMoCsJfCMbduSknLaevFvtgI+tU3
	hNDuIowikhfHV0f8dqCYwnSen621n5j2t6Lc83nE46oh63UuMuAKn4EN1HUJFGwR
	MZi1M1n1yaH9Ur6vRJSPs1gwbAxM0WZBP9y7f/sOZ64ZpKorXIuHHV1Y5rp0SMU5
	5ZCsZrBSXd6lIZAOmAKdszLsDe4RVWyNbD2U5wUJUs6jzBLIbHCtcKCtiaA==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523eg9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:21:46 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9Lidw2318465;
	Thu, 10 Dec 2026 09:21:44 GMT
Received: from ap-cloud-sh02-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BA9LUMS2317983
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:21:43 +0000 (GMT)
From: Songwei Chai <songwei.chai@oss.qualcomm.com>
To: andersson@kernel.org, alexander.shishkin@linux.intel.com,
        mike.leach@linaro.org, konrad.dybcio@oss.qualcomm.com,
        suzuki.poulose@arm.com, james.clark@arm.com, krzk+dt@kernel.org,
        conor+dt@kernel.org
Cc: Songwei Chai <songwei.chai@oss.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, devicetree@vger.kernel.org,
        gregkh@linuxfoundation.org, songchai@qti.qualcomm.com,
        Rob Herring <robh@kernel.org>
Subject: [PATCH v20 1/8] dt-bindings: arm: Add support for Qualcomm TGU trace
Date: Thu, 10 Dec 2026 17:21:15 +0800
Message-Id: <20261210092122.288828-2-songwei.chai@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: ITLVnsXInuAmn4iAc1eR4oiOttp7Ys4m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfXzubCPCrCZgj6
 pnLkqGYmKKMSElkx1PgM/MS4juXqRXbyq0DnBjGsJ6/IM7hNb/G8gJi82IVkj+eGnqZsVJ3VqPU
 Z6XDEIvLoTyg15jMcCQSvY80DECDW+cF71E1PgsWFup0gUFj2LpUQn0vysdnqMHapNHsNBFNJjK
 WioTgJhXsjyQGBYmeM+afcQRLkKrFLM2MqBxX0IXr0PPRUHlmDohtrhXuTZ+Htlq88FI+cdKLFV
 NFoUv/hv1NBJTMeG9oufaXkJ772C4VlyOGChxc2hac+UZQKKHL03KNZ6iEBuOG0NXOfmAHvOi4m
 AMqTP6CyOIr84hQo4RmBFBskMiKPiebMx0Zg8jqi1p3VQVqEWYNppiCDjawBfss7AlfQmPcg5Q6
 FCovGWUxa3WI17e/9d5hxVTaM5Ebe7odC8ccwTjKObZltisXIMMTpNSCqDhngh6DGzq0G6F9sAH
 kyKogXqmwN3X5u1NtNA==
X-Proofpoint-ORIG-GUID: ITLVnsXInuAmn4iAc1eR4oiOttp7Ys4m
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a6f2a cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8
 a=EUspDBNiAAAA:8 a=N3VNWiZ0WD7Ir0aJMQYA:9 a=sptkURWiP4Gy88Gu7hUp:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX94qhAecL67an
 aflAQfC1hfZhFKLldVcv12cKCzffYax+m++/8GRoMXup8vY7ChkEcJvyjbw9N4kBY92KdKzYVNC
 pkECDmAhIsgkwmPMZ9WntrVERxYUp/w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100037

The Trigger Generation Unit (TGU) is designed to detect patterns or
sequences within a specific region of the System on Chip (SoC). Once
configured and activated, it monitors sense inputs and can detect a
pre-programmed state or sequence across clock cycles, subsequently
producing a trigger.

   TGU configuration space
        offset table
 x-------------------------x
 |                         |
 |                         |
 |                         |                           Step configuration
 |                         |                             space layout
 |   coresight management  |                           x-------------x
 |        registers        |                     |---> |             |
 |                         |                     |     |  reserve    |
 |                         |                     |     |             |
 |-------------------------|                     |     |-------------|
 |                         |                     |     | priority[3] |
 |         step[7]         |<--                  |     |-------------|
 |-------------------------|   |                 |     | priority[2] |
 |                         |   |                 |     |-------------|
 |           ...           |   |Steps region     |     | priority[1] |
 |                         |   |                 |     |-------------|
 |-------------------------|   |                 |     | priority[0] |
 |                         |<--                  |     |-------------|
 |         step[0]         |-------------------->      |             |
 |-------------------------|                           |  condition  |
 |                         |                           |             |
 |     control and status  |                           x-------------x
 |           space         |                           |             |
 x-------------------------x                           |Timer/Counter|
                                                       |             |
						       x-------------x
TGU Configuration in Hardware

The TGU provides a step region for user configuration, similar
to a flow chart. Each step region consists of three register clusters:

1.Priority Region: Sets the required signals with priority.
2.Condition Region: Defines specific requirements (e.g., signal A
reaches three times) and the subsequent action once the requirement is
met.
3.Timer/Counter (Optional): Provides timing or counting functionality.

Add a new tgu.yaml file to describe the bindings required to
define the TGU in the device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/qcom,tgu.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/qcom,tgu.yaml

diff --git a/Documentation/devicetree/bindings/arm/qcom,tgu.yaml b/Documentation/devicetree/bindings/arm/qcom,tgu.yaml
new file mode 100644
index 000000000000..76440f2497b9
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/qcom,tgu.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+# Copyright (c) 2025 Qualcomm Innovation Center, Inc. All rights reserved.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/qcom,tgu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Trigger Generation Unit - TGU
+
+description: |
+  The Trigger Generation Unit (TGU) is a Data Engine which can be utilized
+  to sense a plurality of signals and create a trigger into the CTI or
+  generate interrupts to processors. The TGU is like the trigger circuit
+  of a Logic Analyzer. The corresponding trigger logic can be realized by
+  configuring the conditions for each step after sensing the signal.
+  Once setup and enabled, it will observe sense inputs and based upon
+  the activity of those inputs, even over clock cycles, may detect a
+  preprogrammed state/sequence and then produce a trigger or interrupt.
+
+  The primary use case of the TGU is to detect patterns or sequences on a
+  given set of signals within some region to identify the issue in time
+  once there is abnormal behavior in the subsystem.
+
+maintainers:
+  - Mao Jinlong <jinlong.mao@oss.qualcomm.com>
+  - Songwei Chai <songwei.chai@oss.qualcomm.com>
+
+# Need a custom select here or 'arm,primecell' will match on lots of nodes
+select:
+  properties:
+    compatible:
+      contains:
+        enum:
+          - qcom,tgu
+  required:
+    - compatible
+
+properties:
+  compatible:
+    items:
+      - const: qcom,tgu
+      - const: arm,primecell
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    items:
+      - const: apb_pclk
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    tgu@10b0e000 {
+        compatible = "qcom,tgu", "arm,primecell";
+        reg = <0x10b0e000 0x1000>;
+
+        clocks = <&aoss_qmp>;
+        clock-names = "apb_pclk";
+    };
+...
-- 
2.34.1

