Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558215;
	b=H3Q5PJxm5GZTrOwwkT+fVMCECcPFpV/6sVVoqDmCaUd33i8Sl+ZtSdDdxHftXAMhefzk
	 lYuehDlTKlWxH0FWtzk+/+11kgoWpddJbWplymtFdhBAThJfafUploH9A7H1qCITqyvkH
	 BRm3spsv+4axLJbDsglqOzpoBJFQ1MEBKmWMLaTKJ4l/2cR/NGt22dGq4YFje5pkJ9Qb1
	 09Emoi9aZLxDkf99srbs3IUJLlqD5Zol4SzX2bAuubk5EleOpzkc06dnA5lERh7TMNlSM
	 uOUHIfwd8d6WIhmOGlDl+GbfWI6pnXxWBMClcfJyswl4/vPDj6vKTeoIOIE14ecCDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
	b=Bsx7yd7nRBGz84ceVW5pEIAf0W1cF34xwTLgRst5NHlvWJm5kKvvGet4Mm0pcg5ZCsX3
	 UvgyxQ1qPoQse9o62h0MqtexWJDLTYkkmHP5OjitBqXnNI0y2EkvnmpzUzDjZw99THGkz
	 5pBlUU5FCL9HRY3G5dNqwwtF6/5128si5d6W/wD3WGJ5yuOUQrVE5vvMW5Bp7GrY+Swld
	 IT2QUg4faCwpQtpiezjS+sQCz+v8JCmQEQ9SPSBDsZWd1E2AgNwdshflb2pl8qzQ5Km9N
	 /fkselEHk4gWxzkNjTBowsjYr4DJXVFfyYrFby471kokr3jv9ua7WCvL+RtoJ2fHhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm7mee8q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67252606A33A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67252606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm7mee8q
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALF7X684582
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 11:56:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=; b=Qqn8cPA2msdza+y8
	QLbrC19HpWapwo3XLXgoxmYfl2M0Hz7Sa12TpTsHGu2SFR6nmP9AC7geQBbJa6pM
	xKUdaMdXildHtb9McgOqAZ9V7Sm0TTLn0dwRd8xGC1v6HyeB+4vYjFStFEcOSGLJ
	ktmxQAxarRp+n2D2MKnnJ/udmBK5vMMQRqrFBBoemxh96D2xgn9dlAz1dpblESF0
	Ju6cl73O3S/Q5w3kMiDxjbnX5fv1in793hHzwO729EwO4v/ED5ZMEFG0gnatnMuj
	NvDPRRnQkvdvScHj+ifm9rqPFxuY3HZiazMVwRmJGxFsbACvGjeZx/M4D98i7g5F
	013BBQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4un66-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:56:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so5265111eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558208; x=1797163008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=Bm7mee8qmgzZ/xjWyeFLZykpDOJS6XrBct2b4gDVhsacwv6ftmou+RJibzRKYT4QYD
         n6ZI3oRRtjW8Eol9tHvPV653XGgPEMBl33MQll7ARR2g/Rftag0BI8+V8/FOKFxAUT5l
         OGDBuHjFP9Z+LzAkMdcUmLx9pshUjpnZpvz8QyAdA2PuM/Pobas0dEp80crwc6Zu4C3V
         9vL9f9ubH72kT/hTyQ0t2GHKSObIyrs+9XYwaZ7U+uqlX3O7hZfJOOXDzxTRhdNTnxsA
         X5WxCzyDH52K1qjliGTmr/o6fk18Ge/u0vBa55tTFo70LcrgurqJkRbCul4uKTjcuDkI
         nqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558208; x=1797163008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=aTMqSJo6lkLwVxkGIPX7oJBVipTy02wcLuY9TBXpAsjya4iD025rgiqWmv308z0VwL
         ENfYc/i+8s3PhqrbY0+38HfihyM6SApaiWhjO28BK9CgA9JqkYGrdrdzhhrln9CyO1tu
         YZHrW9A8rF6/l7Quh75fGTfh6TCFaHxerpjCca1xgKerqPYDeDX+LuF1g5YnDfuVeGDZ
         bz6iSZBSEkIGrq6IFiEH0dI642fETpvfFmuREiQdTphljfFW/6Q9c7SDvhqfOZ1t+7FY
         Wlku7a4mFWtl3YlluQruH267kan9gZJIZ95XEAveq3tihc49ZJWqtT45P/ZNxj/1zkAQ
         gMFQ==
X-Forwarded-Encrypted: i=1; AL+hErEs4H1EgMxcgQ1V+hEdGRqRCh6Qlv+SpdPvAhWfELQIg4dUJb2on6Kz24Kz9069iTNTghM+ew3ggVXRAkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJuekLrqxOXIBWWq+sb/k7W58qSgRAUZgy3Z7a0nnkbWZTnXIB
	1NQug0GySFB6R8aPzM/qRKidmla6DwtHbpxbz+7X9y7fMVOZAuruP7Tij+voN8BJ8E3p2sSsYBk
	nL2k75FUzUnqsDXanSjEIMyKUZpDz1uAW/5GQ5TjDRC4G4UUnNgw52+uY88xO8ZOYQB4=
X-Gm-Gg: AZFdTZfDQqwuPo0S6lvRROzAloNrY9Qe8mLbsvftNMaTJMYHJ76obfF/zWcD52vNwt7
	W5SP74AKLgEL1/E8ltec5Dx/A+qhoRQ0hBkz/w1Cxwd950FyPn8cTmSt1nV4GTlD7nVZK63km6r
	ifzJ10rgdQZ1pE5QMSci1T9XA9SMXmfW1ugERJG5Ia8iEUv6lb4Z1i0Y0Y3P37KGJBLH5jjVXWj
	2wCBdQQxM9/zP5TZYQsoAS1V2MIwZNv2haC/QZhX3fzHDFlJ2eh90AT3kNTt8NNsUA1uyHXqsKL
	v2hGgxkjxO4wvsvRv+4t59dxqRYTh6c88Gb4y//wVzgid4bQKaWqgZdam2ILoReXOxXCEIAyQEi
	ayOndVK783mA1TgdUp/oQW+yXvn6zhOFKNDQuunV4yvYRrrLDjN6DabjaFNYJJhEBUOS4DW3029
	F+jAQG0TaV
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738386eec.39.1796558207350;
        Sun, 06 Dec 2026 03:56:47 -0800 (PST)
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738359eec.39.1796558206748;
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-1-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=3987;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=HVI9EbzEsBB6ESWH6uGZXUndO/V7OEJfigFoHvUg/lM=;
 b=WpZvgjgi6C2dMpTAo/U53VOr5EXmoclj/oqmAjTEs78rIhNDgfp4Qy4w6rUBC0JN+p8NsM9b9
 FYKVdiNRuRSDRROpKqTaByvj6zwf6S5rkmPq/jUWXLhLwV1bOI9HT8d
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-ORIG-GUID: mwfZ45L45H9khXL2C1NidDUWdk-1186h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX+oUWaZ500wa2
 wUEQAHqiNLATvSeOH1/vjnDlxHZdJGYVhLo4tPPqDEv3ri1kob6RztA1fIQoRSEo4+UB9VIQfS9
 ya+CuREeSkw+xVEK3TENFqhn/tw5VkY=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b154d80 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=1jCPeVIQljjuBcNLk_MA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: mwfZ45L45H9khXL2C1NidDUWdk-1186h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXx7G2RNOekYdU
 a8m6gzxAyW9gLrJcT4gC6RvsdbJ40kPefspuxJXdRo1j3vpA5Mwy3iJSGcsBzFTAqAfPI9TPcid
 gV3F4sccpUK3uNhgjZr2SK1jrzMEyYrJTD67ysHuDoOcUja6ARs8K/qzyyDOtCkTVgVGLa1/C7u
 H3t8HbMk6xGm4GIVY7Ny+2NYrUUcFLIFQ7CdTUQV1VIA1Xo3hdAQUlr3tgZYKKUnWUr/WLgff8h
 UhqZDGeVUpRnbL0U5Aewk9wcm6vjJ5PoMZSCEmiYtPRNTPHT1VO0oTX76x10MDr2ODVvTeABXKC
 hkoimu/XihJocxmIerAxAf1qm95t6rg0J73cUAl8WeQBYnBI6UcOQ1UDFd5zA/KfFtGoVhEZN16
 ynbPpYTQHe0nOssre+jI+s/kBnGCMOCzzGAJo+QuIBTLLupQo9J18P9xBvqrHX4moL1oVeoEVpi
 IsayRUVpA06GCVrixQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
that provides power monitoring and limiting capabilities for various
power domains in Qualcomm SoCs.

SPEL enforces power consumption limits to prevent thermal overload,
maintain system stability, and comply with platform power budgets.
It provides:
- Hardware-enforced power capping with configurable power limits
- Time window controls for power averaging
- Energy counter monitoring for each power domain
- Automatic throttling when power limits are exceeded

The hardware supports multiple power domains including system (SYS), SoC,
CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
independent power limits and monitoring.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 63 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 69 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..ebc77b47b01e
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,glymur-spel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur SoC Power and Electrical Limits (SPEL)
+
+maintainers:
+  - Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+
+description: |
+  The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block that
+  provides power monitoring and limiting capabilities for various power domains
+  in Qualcomm SoCs.
+
+  SPEL enforces power consumption limits to prevent thermal overload, maintain
+  system stability, and comply with platform power budgets. It provides
+    - Hardware-enforced power capping with configurable power limits
+    - Time window controls for power averaging
+    - Energy counter monitoring for each power domain
+    - Automatic throttling when power limits are exceeded
+
+  The hardware supports multiple power domains including system (SYS), SoC,
+  CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
+  independent power limits and monitoring.
+
+properties:
+  compatible:
+    const: qcom,glymur-spel
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: config
+      - const: constraints
+      - const: nodes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        power-limits@ef3b000 {
+            compatible = "qcom,glymur-spel";
+            reg = <0x0 0x0ef3b000 0x0 0x1000>,
+                  <0x0 0x0ef3d000 0x0 0x1000>,
+                  <0x0 0x0ef3e000 0x0 0x1000>;
+            reg-names = "config",
+                        "constraints",
+                        "nodes";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..d256df53948d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23534,6 +23534,12 @@ F:	Documentation/networking/device_drivers/cellular/qualcomm/rmnet.rst
 F:	drivers/net/ethernet/qualcomm/rmnet/
 F:	include/linux/if_rmnet.h
 
+QUALCOMM SPEL POWERCAP DRIVER
+M:	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
+
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
 M:	David Collins <david.collins@oss.qualcomm.com>

-- 
2.43.0

