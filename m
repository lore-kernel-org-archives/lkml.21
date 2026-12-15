Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318795;
	b=Unz+m+quQPRBblVJzCdnEfRKSnCMJBjJmZLmhgEGcOVKnS4eb2WNw3WcLRPnNpWQwlZT
	 c2kIqF3/KWUvuVEGpJp5G7K0a9lMNXUrOTG4xXswh6zZg6J+NZURUKZ4QW3nvjAFSsbGe
	 AK56KpEdzSL7hdnmUhlgHkRMWnKvr0sJ2DYRe9eKaKO4TYYB1LF4clu3pAKGuWghdxrS0
	 diT2b4xNuTu5zNxH4nvUQGv3+uI7PdOM2Tx3nOqnEAk5zBt0HV77ZtpvHyzWSeQgXUec2
	 0iRYclsEP5h/6RUDHf5IudpZMgWaU9tk/pqzHAQPtZ54zfRGfgqLmi0M3jsfVd8pXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
	b=zSgi3+BLvhE+zfIX84SHyb7wVPadqRWddLZop8k7rm2a2Db4koafWLmizlxFm9Ft3PLm
	 wVqJwFPRFW7G96VoQ4KdSc3oULLl17+KIbrjLOha6kJH9DARXUOZT1uzgR5i5lrRj++3V
	 mUEKSxpaPqG/n3++qm6JkKycqZud4+gqadmKThK8JfNs6wwp7lXrp+S1IEyTrAl1VqdQf
	 yBQbKghvKlnyigzg6CACS0CHDERZVammTi7z5JGwDvn2FzNxtMqOLOtOJBee8G2QruOuo
	 G3hiJX1Tr3yjuRy0crQ9LOyIDHLZM55W5WLcU4OC2eIRfwakoMR34ByLSE/sPYnfhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmTMUePF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxgkJBUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E85606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E85606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmTMUePF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxgkJBUF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nEJd1748539
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=; b=DmTMUePFDTZMxs94
	+mzEfoc0dA3Je8iBrpeoLfTxKrmUeOPTDjKoN1qDnkt3CNV4heFGAB+APUXn7mrZ
	JCCy85lxGmUrmK0lU+pkFHqLCKxRmbqEiLwZCVfpUSrLKv8YiqBtrQuyLIr9dBsp
	hcLEthO1ZGVYECwwAKzLoIMyxpMV+UwKMh0QFMzaMR2B6oL83DjZACayWKAGqrxZ
	C9VV13jdtinOtJnAZ+BywI3OXfRgWEbJWzXBiziww3V4phlche22RRaeykP+5+MU
	PHmhoBXhyU4xDVoNegDX3dZKQyL/l1Y2nVLXJQjIyKcxHS0JNgOyAJ8RBA2zovhx
	y/jzLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma030a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so548503a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318792; x=1797923592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
        b=QxgkJBUF83p/B5aHsClzHEWXrCePXH9YbEpDWnIdNVfQZnb/pW72nYJI6cvSzyDc2G
         4AgRp/zxsywQDxlZnOhbWaLW+onmY+0aRqFs8/xv4hSg893h4Vi9JegX743on41A/MoP
         jTiPKRAYDGTe0zbANXlfpZnNmrW3LgvKMHPJGv/1dumjqTm3w262dIqD7+Bh35WdV1qR
         O/VTsM5BLP0FzUkjJwmA71a+kI6/XBJEl5ZlwgYhP8y7LZMmS4Gi64UxdPmz1j66RsR9
         aBxoPYtQ4pdzadL06cl7UPBicoxqmmsp6x99N+qEoyhsOjer04K/GR4tDxwtqCfCAwEX
         PjFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318792; x=1797923592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYnwFKogrT46SvVhSCDl9Ipk1nEYm80fioowDbNR7ZE=;
        b=I96JdVPvVpSNaxaq0cPJyFlflY6/b0kb8lFImG1WDc4T0DwLsnGLXdgnCbT+d3q4Vw
         xsZHPeRiD2msEb619mMVfVoVDe/o5RI7HuxFkUK4V3dcO1FyH8EIeYhdxB1KZXOVWQnF
         sVZhnmSxLZT8fjal9jAWtgbqBAlKqYbPfdoeAOKUffqYAPWY9HqbDUvQu4h7MHt7yWQK
         23pnaixgyth+rwgd7v7Hm5kNQb9rf7ZYI8GXX0tcriYa+wZzavyCsoi0i4raHHIELisy
         wQ83IVazBXSkviOsUNizduFlcHYf4aBK2DCBlg083hplZTYrtCd5hat9S1eiEaa67wqt
         D9PA==
X-Forwarded-Encrypted: i=1; AL+hErFouER6V5xBGluKR4s0UxOsdNwhDOEEW1QasgNQ/JCX4ushNi21S8X352szd1cif9MERMDiWtMxOj3ivVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5JUufhbBrupkjOhdvhQ2AlghS1EwZDD4TKg0DuVhQL4YpwF5v
	WfL596Eo9j7j/tN7DqiMzN2mwE/DjHOFV7c1AfRKAqr8FDlPqe6hzpQpFCUATC1jUbC9c5vQBzg
	xSVQmmkJol+LZVBpa9tO0F5zQSvI309J0R9nkeiHZ5mVwROM/nRb0t/XshRNtWUSGROc=
X-Gm-Gg: AZFdTZc5wZym5KxV+2Akd4NwizTdagFsNrYLVtCNXTvYX00KctQ+tuaUO1EZI5SeMrV
	JCASPT6TZh9X20ZzhMdz3Su3fLS66ok+U3d5zE+IHyU87zOZukfzeAKPicKgbs3GgF2Nd7H9EEA
	lhIzpbiARDZthIizqx/RhJAapm1fF3YpuJBAAXNyvoLdmzL9ovo6OV7aILmXxFTTL/w73kH6pvx
	vFEo6CbWmmsqTPh13ZJXBOqNdh7SMhKNkd+Qj1aWPC2WDJsGDzhgIfapbt9uFkkGjiAQoclm+WE
	9A3wXzOOWYM4QuBW9Qc9Jk9jHZS12qFJmd2jIbhXDVUFqYvzUwmGeiJKCmzqTE1BLFWyH6IY/Eq
	qKctBakpZ+vlw4UpotjxYXEAyRK5g9ErwiCdPX2ooH3zGHtFiLUnAEydzk/gSqSCq6R/ZmK9L2W
	Sa
X-Received: by 2002:a17:90b:3845:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b9312e7a60mr1523511a91.10.1797318792384;
        Mon, 14 Dec 2026 23:13:12 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b9312e7a60mr1523485a91.10.1797318791843;
        Mon, 14 Dec 2026 23:13:11 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:11 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:43 +0530
Subject: [PATCH v3 1/4] dt-bindings: display: bridge: Add Parade PS195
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
Message-Id: <20261215-mahua-hdmi-v3-1-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=4356;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eI0KnUMrg/Mk9bROtDsdoAxmbOl8ExLlhlZ9sOHMXmM=;
 b=3NdCOvWHj1Vtp6oS/TKTn3/pbw83FXJ77COHgnYfIq9PaN+9i+48SKvcyc6JYGxNjH4v+d+WL
 dO5YfK0z+ExBLizKV9QCU7khlp1OaukKGEXYIvkpAdad/u+oXZb9aFI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX75wdLVLb4dqe
 czvHNLmSk4T6gjQDyA7Gx/k6oxdu0aBzRQTbbM1GZaD4fL0MzItjlPp10yfQdMeNDoL/ABdduy6
 JuDT1ba2P91x1HBeswfG1wJ3Z8QqjP4=
X-Proofpoint-GUID: tQ7PrLbSCMjiT6FjPCwwMOYg8_EY8mtV
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20e889 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=e5mUnYsNAAAA:8 a=cm27Pg_UAAAA:8
 a=9e7qC0O8hlTshWeg44oA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXxpF10VgHbPy5
 5tjeRd8sb4eH1u3CDXMyCjwUQnIqL++P+WQYa7I5NbeSa+32ZDpoG2VTMiUi2qgC3+afyrz4uHp
 nvugu3wN7eLrK3fQO9tnhgqw+cY3wwRcUxsFDbbFJdW2GnVJQ7We3ZGHoNb9cj41Y/EmLzND1xC
 5Zy2rHzaFDckifSAjMTpUOGaEtgiOcbuL2mpdwFybrodw4U1/KCiiOkwZJ5d4n0EQWPNnhTgAdn
 01xV/adY59o3oL4G6qQDu7jm8oHc5bHDRxGSYDLDEpfzD9yUUUKSIYj0O3dHTeePZDvN5rLjK86
 goFlOgaULV4JJPt0xPp08OjjfBI8mNu/FiruVj493Q01X/5wKqMgcVg+HGqysYRzzbhr4uJmxYh
 nUTH0+F55MxTICKaAYVc6L9m/cYU+t05vLQsGkQ/JufJiXwaT0mJbjwk6/VfxNEUqnSsRN4NQ4W
 AzMj87WA+rkpiNF68Dw==
X-Proofpoint-ORIG-GUID: tQ7PrLbSCMjiT6FjPCwwMOYg8_EY8mtV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add bindings for the Parade PS195 DisplayPort to HDMI bridge, describing
its power supplies, optional reset GPIO and display ports.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 .../bindings/display/bridge/parade,ps195.yaml      | 111 +++++++++++++++++++++
 MAINTAINERS                                        |   6 ++
 2 files changed, 117 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml b/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
new file mode 100644
index 000000000000..b7484caf93b6
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
@@ -0,0 +1,111 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/parade,ps195.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Parade PS195 DisplayPort to HDMI protocol converter
+
+maintainers:
+  - Mahadevan P <mahadevan.p@oss.qualcomm.com>
+
+description:
+  The PS195 converts DisplayPort input to HDMI output. Firmware loaded from
+  an external SPI flash handles link training, EDID access and hotplug
+  detection. An I2C control interface provides access to the device registers.
+  Reset may be controlled by a GPIO or released by a board resistor-capacitor
+  network.
+
+properties:
+  compatible:
+    const: parade,ps195
+
+  reg:
+    description:
+      I2C address, selected by GPIO11. The address is 0x08 when GPIO11 is low
+      and 0x48 when it is high.
+    items:
+      - enum: [0x08, 0x48]
+
+  vdd09-supply:
+    description: 0.95 V core and analog supply.
+
+  vdd12-supply:
+    description: 1.2 V I/O supply.
+
+  vdd33-supply:
+    description: 3.3 V supply.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to the active-low RESETB input.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    unevaluatedProperties: false
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        unevaluatedProperties: false
+        description: DisplayPort input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        unevaluatedProperties: false
+        description: HDMI output.
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - vdd09-supply
+  - vdd12-supply
+  - vdd33-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        hdmi-bridge@8 {
+            compatible = "parade,ps195";
+            reg = <0x08>;
+
+            vdd09-supply = <&vreg_hdmi_0p95>;
+            vdd12-supply = <&vreg_hdmi_1p2>;
+            vdd33-supply = <&vreg_hdmi_3p3>;
+
+            reset-gpios = <&gpio 0 GPIO_ACTIVE_LOW>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    bridge_in: endpoint {
+                        remote-endpoint = <&dp_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    bridge_out: endpoint {
+                        remote-endpoint = <&hdmi_connector_in>;
+                    };
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 20f89db25d5d..150ba2a70fe6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8764,6 +8764,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/display/panel/olimex,lcd-olinuxino.yaml
 F:	drivers/gpu/drm/panel/panel-olimex-lcd-olinuxino.c
 
+DRM DRIVER FOR PARADE PS195 BRIDGE CHIP
+M:	Mahadevan P <mahadevan.p@oss.qualcomm.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
+
 DRM DRIVER FOR PARADE PS8640 BRIDGE CHIP
 R:	Douglas Anderson <dianders@chromium.org>
 F:	Documentation/devicetree/bindings/display/bridge/ps8640.yaml

-- 
2.34.1

