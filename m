Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016332;
	b=g/yUDUkHmLDTOyjZllGh0eUW9nAXXERIP8I00fdcGJa8I/ByYhPZJkLiGmDbd4JJeakl
	 EfDmGKEoL76wqcr3xzEt9zDC9dtR73NtKx6Tfg+e+TbxucHvk2oQYwrhHNQDlE22aQvjc
	 gtyvAPn1j+HbryoB9iOUwEi8HIchfZxbwmwISSz/qNZL42yjro8lYMbUw3K5cqjey93QQ
	 tt0fxXLxdrFJ4unNV6//fBS4YQO4m9w08eZrFIDmk2LaxFttqAMabO9z9ybpLJIgybJjW
	 m0EiBCQDb5TO3KOttf6jzDYszdz5W5dTquoomqNdPjb6DxbcxCmCEI4qyYBqzENLB8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
	b=CsSlDle5lcZlupdZ6UaOfaghvjoiZS1GAUGEIjYNh7+ik7pWcSwWTq4Ac9+XPyreikNG
	 Ka2pD91VVM7az1rFWLKNf52hEjbSpE2DazRyZM+HiuPKiSSuu9iYfigc1r1zy/y5WShvs
	 Tl+Vqc8/dg7toZhvm+qS12KDgYoNrROHnK2Sqx3zA0qwfF6j/raXftMRDc3Vgj64Q0MbS
	 etmnKUPqV670y8EUDVVW+PabvgIqA8xilN/MAap9Kfr7KCfolaYCDjO8koIzq1fcc5GLK
	 e3/+AQu4u8E0EYYCQS09ZDzRINOWjB0hjPeccqTGHcL7us7NQtlfjhgNHEdkykEVMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QAbPKWe/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzefg9je;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32019606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32019606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QAbPKWe/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzefg9je
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7paix872579
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=; b=QAbPKWe/6JoeYGDp
	u2YldB5RyqiGT8BZY0hutQONKw0YHqTeN4vYbR95AQ0RTGUf7eBzKcMz6nZdz5E/
	mbKAjOS/kAJW4EV6q5D9p3vexqnzHzJ7+xhiRtM3bcTFbRDnRwCDRJl87hQXivxj
	EjyVMsQ3zvZ37bN/IwTnT3KxZE+sN1shbhza1dG3MN2IyHvQpBM6RZ1LSiyxQNcb
	ilV3ZeZBFcAhHxmUbRcldfE3Wgq+qLNOG9WTudqoNpyBiyoBfIE1v8Uo7yVO84rH
	/cT7PP6+guHWYg4y3oUE01n06ALbr5zJqe6r4o+VqkvWq7YvKHjSw+02rasxsTWX
	8Y8ScA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3duh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:58:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f747a69ac6so14144535ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016330; x=1798621130; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
        b=dzefg9jeE80XHO0A6SKh10kNu/xMcb50EzfQ4tKtK4AWZGmI3sSip7rwbHP1JFr5/a
         /3lsfZc8F742vcxveBYhWuiqWByUnde4v0+7A6RvSfpbCThuKyADyE5QOJzp0vB5GGPq
         o8oP/vwF7M92DGPP2f85rT1mFoxiXHEzeXsx1c+xN20yPdRKYCdNRleyj+pADGUmf8dN
         KdXQ3KwqJ31YzUT9SwfvQZf5008i7xt2uIwRuWpBM0s8rlZMpBhRDL0gwF5yxvjL3FoK
         6UOlYzC52OZP58scilKMAsoF20mfcu+3GFWQiVPvf2QzLqgOEpt9V8Em9R4/O3W7fNyW
         QFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016330; x=1798621130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVLM3hliGysrjEm0UO0d5Lyr7s3m2M5QR2uv4+YCobg=;
        b=LHggFXAar93RePq5gfqxt2bUvbn5AYbX4Vu8en/MUhhRKJ2NCdncSccGYlSZDsYTqQ
         78Nk8NHoIhKU5BSQmjZoCWmuQgMTbkaTkiQiGVHTVKdkQlyRRNG8tKaXw0FCAm5PeApc
         mz5SGna/Imei1s8pgtzf95Aqvrhg0hTliZCTjGAiZHm7zpML0WrTSMjFprvLaLAUYNtJ
         ZsOMnAulzhpBonYKwBRL/dBFFBWlzec8SynJmhGxrXmmB8KD3/echkA+f0AfiNTdkqZA
         Y91/t31yOufv2gQhiIhLS70+QMtVmF8HppbkEEoyCIWCRbwjAyr2O6pU9bhpYzs6A2dP
         jskg==
X-Forwarded-Encrypted: i=1; AL+hErGfkwmOIwFJILeBbTdf7V6yOwTDPB6v5nmTDf5tRMekn7EpTP0Gidsnh0xqY4wPBR2bjswuxCSRa6cAbPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqWUH1+a3YfXRXL9Hsy6XbJalwYTSfEPpduPRMJs557GDKbZg/
	ooXBh20va6a/gJB4fAHiizAMJv1eut4aQmrUEB5AGElFlHbotEbApFItRMUPpTY/0KMm4pivmMO
	ea0tU2erEd3kz+jLrKdw3FCSrPM4msiIG6iVmNeTgtDONqQGmPSA73bSsdd2keQQtl3U=
X-Gm-Gg: AZFdTZcgmXjaoJHC7h7j3lrAdJjUVW0K8zDNS8FliyJb+mmII0vHI2dycGZPOf3AcPh
	w1FeGMZlj3rEFGr1JNr35AbD7mIEzUrPn3igrIIASQC/+gY9lEGLasweTBBrh4JJMugBVPHk7pc
	GWQx/BFVuKBGdGc59RJXYW7PefQ7A8NVVqtKTQfYHesf1/7BkhUQE1YSQdwBd0NJNXzzTfiJGJ+
	OWwhJ/q45nkaWTjTDA8HBb75uG2uzu6801yHV2KBD71kOd0fs5r6mF1xv3O7iigkT5giOcqxrS7
	kfPQRRMy0Qw3+t4Fkl8vWfJ6E6rIAC1JWd44RrR/KH7JjyTeMIkKuTJ+jyNu8Z2P2af7SMYUklD
	29zLCr3VHgH0fedCT8sBwNHjBBTotETI1kG1i2GZo93XWOBV6maZ4zYodbgCqa7ctAYrw1Kcp3B
	HL1Wh2FLzUk04aaBXE6My4WtuUct1em01WBJcG+ge0SOKsdxEXXA==
X-Received: by 2002:a17:902:d58a:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f77236eebemr42648265ad.45.1798016329847;
        Wed, 23 Dec 2026 00:58:49 -0800 (PST)
X-Received: by 2002:a17:902:d58a:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f77236eebemr42648125ad.45.1798016329275;
        Wed, 23 Dec 2026 00:58:49 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:48 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:02 +0800
Subject: [PATCH 1/9] dt-bindings: sram: qcom,imem: Add dump-table-sram
 subnode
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
Message-Id: <20261223-memory_dump-v1-1-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=4478;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=gu6hCqzS07rC5uTZpadZ5wF2VFqb4Y8gKU23T276nHE=;
 b=wHb4L5iUDE5MumpT+yJB5AJT7YP6uvxhxrDuRpFjUSHy4mvH7WvYmQo+TzjfWilm3QBFQ1kt9
 ek/XbUifdysCFyZn8CeUd7IJPUAj3tsKsZLXs9et/TjsR8mgq7cGrM8
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b8d4a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=196c7ihjzv_Z-bOiH08A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: _hevmBwMP_JzISkbaMmZikVpVC89LBDu
X-Proofpoint-ORIG-GUID: _hevmBwMP_JzISkbaMmZikVpVC89LBDu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX3Av4Wk9hTbTB
 YHyNs7hXrknlxHT/ie7n1xr0lv51QYuBocPGO/CBekRhrL2Y7ZQuc4aRnlPk4eqtor8XBuWd2cf
 aa6JfypsIsDFaf+g7WoOhLwK3iVqDa0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXxb2h+fUrTJ+e
 LI5pS9D5FmN52qTdgJQpdAQ0xH3BfYDM4U9Fsy5Ys6tLvlStRv9ue/Wtsft2P35g70rDWM6BTpj
 OxIv50mPU3bCjBkRPliY2Zv3CP0vyCVUOPapoiSs8L+DvgcpufpDO+/kg7ShIttvGGRpJQBVA7E
 emBb6hcx/skqkMcYtRAFsFGiudbFIDV+q2DciaX+xkb7uI4n8ru1wzBU4J7OU2Rz6CqwyY66cH5
 s77Y5GDBF68vAfIwpLD0mTcnk7Qk1o1Tnd0KkAw2LjYcv6YqRmpjYy5uKwWW24RaUi9T7tQR1wn
 1I/9pH8HkM6ubIaXZ/6C8eGdJEiX7GVhKQ3Ic17wyYhfy++btXI9NUZep/CMTz8yl9lk4lLS4ST
 1u4NAglrZvJbqzrII+MAYU9y712KRzic7D9UidusJ78LoI5asax37+EZBMXsPT8JONrCnzLwPKL
 hqRtyiaV6YYfq8tshOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, the Qualcomm firmware
locates the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size. Their offsets
depend on the SoC's SRAM layout.

Add a qcom,dump-table binding describing these two locations as the
"reg" entries (table base address, then total size), and allow it as
a dump-table-sram@<offset> subnode of qcom,imem.

The firmware parses dump table entries in one of two layouts, 48 or
56 bytes per entry, depending on the SoC. Express this with a generic
fallback compatible, qcom,dump-table-48 or qcom,dump-table-56, behind
the SoC-specific one.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,dump-table.yaml         | 66 ++++++++++++++++++++++
 .../devicetree/bindings/sram/qcom,imem.yaml        | 13 +++++
 2 files changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
new file mode 100644
index 000000000000..78d8a4ceffd0
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,dump-table.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,dump-table.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm dump table IMEM region
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+  - Yushan Li <yushan.li@oss.qualcomm.com>
+
+description:
+  Region in Qualcomm IMEM used to expose the location of the dump table and
+  its total size to firmware after a crash. The fallback compatible tells
+  which entry layout the firmware parses, 48 or 56 bytes per entry.
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - qcom,eliza-dump-table
+              - qcom,hamoa-dump-table
+              - qcom,kaanapali-dump-table
+              - qcom,kodiak-dump-table
+              - qcom,lemans-dump-table
+              - qcom,monaco-dump-table
+              - qcom,shikra-dump-table
+              - qcom,sm8750-dump-table
+              - qcom,talos-dump-table
+          - const: qcom,dump-table-48
+      - items:
+          - enum:
+              - qcom,glymur-dump-table
+              - qcom,nord-dump-table
+          - const: qcom,dump-table-56
+
+  reg:
+    items:
+      - description: IMEM location used to publish the dump table base address.
+      - description: IMEM location used to publish the total dump table size.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    sram@146d8000 {
+        compatible = "qcom,sa8775p-imem", "syscon", "simple-mfd";
+        reg = <0x146d8000 0x1000>;
+        ranges = <0 0x146d8000 0x1000>;
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        dump-table-sram@10 {
+            compatible = "qcom,lemans-dump-table",
+                         "qcom,dump-table-48";
+            reg = <0x10 0x8>,
+                  <0x734 0x8>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sram/qcom,imem.yaml b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
index 2f120376a8f4..537dec2ef8e0 100644
--- a/Documentation/devicetree/bindings/sram/qcom,imem.yaml
+++ b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
@@ -66,6 +66,12 @@ properties:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
 
 patternProperties:
+  "^dump-table-sram@[0-9a-f]+$":
+    $ref: /schemas/soc/qcom/qcom,dump-table.yaml#
+    description:
+      Region used to expose the Qualcomm dump table location
+      and total dump table size to firmware after a crash.
+
   "^minidump-sram@[0-9a-f]+$":
     type: object
     description:
@@ -140,6 +146,13 @@ examples:
             #address-cells = <1>;
             #size-cells = <1>;
 
+            dump-table-sram@10 {
+                compatible = "qcom,lemans-dump-table",
+                             "qcom,dump-table-48";
+                reg = <0x10 0x8>,
+                      <0x734 0x8>;
+            };
+
             pil-reloc@94c {
                 compatible = "qcom,pil-reloc-info";
                 reg = <0x94c 0xc8>;

-- 
2.43.0

