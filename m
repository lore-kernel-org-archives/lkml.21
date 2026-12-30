Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649575;
	b=1sWgYOpwsNZCaufueoH6pp0tVXku6lpMdlVS6cqkty/QND3IG2r9MCGB3ozqAaZdI4Vk
	 1llMEWq5wPFflFq2x/kwzKqhu0bOSrV5O1o5ImX3XRGBjwgs0cDlvYfdsIbuKFXqJkVni
	 Jyme9UyB++ypPHQeMdAuWLM+ogb2Ga0520Lr92jsvyepK7F5W0MptaGKPtLlNvanVcCib
	 UG7E8as9cxGdTWfNKgZK3ByIMVwcYMTTbqn8Wi12tFyNY5GD2MasS+W5hi6gIWwOrFqNa
	 UrDIOWEim20dUsXhxoMHe10l0teNzxWoj0MYZHOK47j8Qt+/cFqvAF8KwFss2Q8ikWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
	b=dBFQx0OSMGpkBc+kN2K0FlEfQJxPqEUPYqmEbnujvie9Snoe2mbuJHY8CDfAZp+HJa8v
	 rbb/e1u3GiEzjMjJVN6OS0SgWuzLCgl+e8DyYNgyFnkUOPyP0JQAidR46lBw99nA3p7ak
	 k5Daos+ta+cwq790wOR/4AadGoorlslyZYOxJLQpd5aB+l5xhzg+HwGRf0+GbxWsMKluN
	 Gu/aCPD7sL82xnd3m9q8VcBLzwEMIIPDOeuYgU0FJzlI9iKvwyuyePADzT5nq/h456YhG
	 Gz7lO1ocEhMdc0D2cGdtWulQcZxViYXWA+4MCi1GwZFw0TAhsYpzKtlgQSsP6GMeBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEbgGs+j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BD0606A69E
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BD0606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEbgGs+j
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGq2xU3646852
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rKhuZUmhKPQ
	BA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=; b=TOQkA3pHPibfEYdWF9wC2j1d3H5
	eA3cyKTT655tgbcLQFfK7BszrINDSiN3RvTdHVqSaN6DzIKhBVD1SKrLxavkmZHA
	KMbYawkp2HiEDWfZGaYqKPBzXnQwNlUXmGTbHoi6/3FL78LSO5vM9RUwu0c9JknX
	JQnbcTtV0fcn0DyvrUeVOu3dvu3iPBSW299yrxLTGm3u1b9Yl2Mlyz+HyRXdybpg
	3zeEtSyhBRCI+MLCBVNWZlACH9LkAStWI+DRqx+Irq/1ABSbW1Yfxa9y5mMc/qm2
	/LDt0bFHa4d645gQ5jljIWPys5AIbT0EVyOKGmwsm/4O8eBSuBY4P/7I79A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38d1h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71d93650aso77447485ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649572; x=1799254372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=EEbgGs+j8ymQvF4srqFJnVFioGyJOHRcpPQuny2kC7WoKrIi29S5fEJzcCtw54Dlj4
         H/hvHpmkUs39PPK95m+gpeSHylDHw50XlasJBWYhctVA03nD+dC+Zb7bgmr1MqEGHDem
         ICt5xoY9K3nwcFQKboYrKkuhm2uAkWRqEO58AOKeLEX0MGmVodsaeD+Kz94unocsyxJu
         dnQX7Mz8XpD0fEpiLRrsbsoJVbs+Vx7ylJf7ZAIljTiGtSXAxmaz4K7nFaIGWWky5NN6
         XgOcr8AJtL0izYjYw18ftqd76gI6/5NBzpBdQLaODILP37fHb29+9UMyMeX7w69i/NPP
         A6jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649572; x=1799254372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=wrafDqC0pz/ro2RHGo+IhqVF2L0sTnmKurmZuxQw4xGPbXQFduVkoQAHf8qqjwGW85
         Plkpj2UyRRI41hdUn9YqGUVWTbanSrqmBW3jUK4IL6hCN+RSCoN66baZFhliy77e8x4R
         /CSVN5ujcNogxL5NdsX0jqnw11ZG9LlTFn/+X9gsBl2m6jXN6u9Nj/tb7jGs7d9Z/D0A
         N80NmNYFQ0l02K1rEuJoxGDaFHqwbcibpkSptQ1QrwhqBqnd8Jt2mpNfxDYlwdRokxyK
         9psWmeJe9/siDQMVv2Y/D1LsVc1d+9ISJjk/GqDukULF5q3U3xBuBOEAQoPtL6kUuVuo
         r7lg==
X-Forwarded-Encrypted: i=1; AL+hErHV9wdb7YSjWwJqCh5HWqA5ZKhThDoSrBHtnxbDdT61CxJK2TKgqJDRG7PtOGhNCOE0zIYXK1aa9AM+je0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ0Q/FqvQmdZMZilqe+D1PBa75yyvlPWQk9k6+vxw8Rv9it6QT
	uFUCF4jqNMJXy3BFcilj/ecdsklxlBILyd+E3wJP1/tJsrCr9UmN11EXy2e78SiR3EnqJqFaZmt
	FP/m1MsJAcrFK1MDy+MGhQCQFBGWHql/fxmyJ9gH02XbKYN5ItjLDxW46Ls8pkyYUsSc=
X-Gm-Gg: AZFdTZezXge5ZN8AAOrWifwVdRQKXnx1X8En0AXHEVbkETWQE5BRUN8v0f/CdXe3bXo
	djWxBb1mUy2zr6ssqnhnq/AVIiJQOVAxMw1o+OiWDPUcmZcwktk8tx7Wgi/rPCw4cg0ZkP97Q2R
	8XGsTkBoZLRYPFnvGhz9dy3JfPm5HeEiIUmhjsJL3JRsVBwSR1MddNRXWoJlLqVLSe34qwaxG4b
	v1MInTMbJsRAZGsH4E9A7hQ+hnJ87+NpsRybUfHT8U64L4QId9Ny05U7RNR9zaq+EvX2/BwxlZd
	Sbm4P3CfrbHxC1txBUZIY4OwOPnynH5+Xp/7Wp7l9TScqpW5kYhWzx5ipnw9IVwHZ44i4wmZD30
	XoLcwNOt3mNO31FVgTZKhPc9yx3Vo9Oj5xfUFQMDh5XFycRMLM3+rCYnVGCCjcKBrG+lzjsXhG4
	7lRVXIxu9ThUXUwfXxXSWHy74WNxK1esKuYOWbo0chC7zre948RD+maw+2YgOQoCv4O1dlsHNLY
	A4=
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193944955ad.37.1798649572421;
        Wed, 30 Dec 2026 08:52:52 -0800 (PST)
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193944745ad.37.1798649571925;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
Date: Wed, 30 Dec 2026 22:22:32 +0530
Message-Id: <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3536e5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=BXX-Tzz-VvpSXZCyi5EA:9 a=1OuFwYUASf3TG4hYMiVC:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX9OOU48euCjAz
 6/gNx1lNpFy/n+2nYXXMMZzwkoiqv1T49Yr+8wu98ISpjyf+LW1SyGGAe6+fiDrl6K+asdcu491
 ZzXSQybpubHbyTu8+6y7d2WgFW3kPfs=
X-Proofpoint-ORIG-GUID: gTiXdFHcK2DnDi9x-f2jPu3c7KlCbGzA
X-Proofpoint-GUID: gTiXdFHcK2DnDi9x-f2jPu3c7KlCbGzA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX9nrFrXLADQOC
 Et60vjNxHWbDkoeZoEa+mmMwCmvUTIoxQJCB2kGOiObc+d8Wi4b7vxByzcTMNMuTfUac/yZrrRr
 NXsegE4la0liLF/sqj0064TxwhfwpCa8yFOP2WCRRfMQ6eofJDQ8UgWMjmf0wDBBs1yO74SGlcl
 KTm0LfyFoSQktGQLZ+NP6o8ciQrUP/GaGSCcZkl7S79RsdRuj1ViRS8QVG6ptG+9LR5y06psGNM
 WOp7VrJp3RQ/SN4v1EuAP+Ci263ukls7X5h635U6bZ+znFJXZc5ScJk0Oxalu0Q50leOpWl4Vdd
 zzDhYbMhOHoKKt1iVpuQx0w7T8IxWKuTQDEJm6SitRr/I/fAhorn4UFjf1RXL0QdhuyRsUQyKN/
 YdDrrabapQI99T6R7WPYK3cy/JHxWtsbhm9bJIHP2dbaCPbeTQz+MgUrbmVsvWlPsx9sf3OZ2K0
 zwKTvpy626JXYKjGcaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

Add a binding for the Qualcomm APSS Shared Memory Interrupt
Notification Unit, a SoC-level hardware block providing
interrupt notification registers for communication between
the application processor and other subsystems.

The unit provides doorbell notification mechanisms through
the APSS HM CSR register interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

diff --git a/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
new file mode 100644
index 000000000000..0b3bc48cb217
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
@@ -0,0 +1,38 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/qcom,apsshm-shared-intu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm APSS Shared Memory Interrupt Notification Unit registers
+
+maintainers:
+  - Ram Sargar <ram.sargar@oss.qualcomm.com>
+
+description:
+  A block of SoC-level APSS HM CSR registers used to trigger doorbells that
+  notify special event notifications to one or more subsystems within SOC.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qcom,sa8775p-apsshm-shared-intu
+          - qcom,qcs8300-apsshm-shared-intu
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    apsshm_shared_intu: syscon@17c00000 {
+        compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+        reg = <0x17c00000 0x38>;
+    };
-- 
2.34.1

