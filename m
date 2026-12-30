Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613145;
	b=CnxqfU9mMvO5uoa/jCGAPE+OpBtWD9pgmBV0d/B8JQrJ6Tvpyd12sdVmQcHs21eOPr5i
	 u1q2Y3lDchPdTbqo7+ajWknpielqfH9cW4tOqyv/cgQdPnRnetS5T8OC2b0cWuBy77oSk
	 rozdHF7RAoCSSEFzKc7j+jTLsrvrBwK8V3/+9VmGzExEkJuF/U9jKbje5EFFlsRtcjTI5
	 lplsA9aYI2q4DaYfbhJNFcL7LcQOZt4RoG/hJebiMFU2p5rHVS+nJyWOykkRBA566xHlY
	 lJvDAnsUbvMlcVwFpglx8tvrISXiTnNhEfCtlpsJkunY7vXNDI+XSNB9HouaZ4LYabQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
	b=T2s7ZW7mjSrb9ZX7wW6hs9ZwcnWAQ3HdI/680P4XNu0YdEelTHpaIT7OF/hoV7B5VNit
	 gLf65ivr/hpMuGIvfZlyrY1OcRUwfH84C3tYc5XNwQlmwppscJf+gJCohxyekquuh59Zg
	 DLFe6Br7KkQvH5x6c1GWkZIfSLcRy0JAs4qhgyEysbdbHTuo8wvKn9Pocd2H6TlrxrwN7
	 qaHzsk+XO1xRFKA9oAxGh0kNyOdBy1Nfd6Xh+YfhY5g1VanEOogxF/bH517wecOqTOyTh
	 nZH2tYPgikDcxhpo2I7shhLlFhB9CP+vctKnjpxptGEuyGD+kzPfiD4oILbwsQHtcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtoRUmUF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cytBVedP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0B4606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0B4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtoRUmUF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cytBVedP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aCBf1325349
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=; b=BtoRUmUFlIKQxyUj
	mlIKQy+mIVCMOTZ3QAiIaoUFtuDks1eGLiyEW1exkeEBKksX6pxwmldFy9m6bKUz
	yREmpQUtfEaxCDqx294Araie/BSy31o9MXbODIzkCQ3o7fWw4Zid/OA9u3PzsLns
	DwTEMpIDbUlvQ/q5/pzHeZ2g9GfGrSotsM3rMvkH35+f/Bh+/WiiuX5S9RdZT2a3
	V/UfMUlslDx8e5ZJWDdIQSXWKly7s0+0s/z1bSorwE7fihsuMK7d03JWsC0Wm0ez
	g/K9BFSSREtY5Ti7jhWDReozPWD6M2ZhF+HiHIpaLcD1Td9CI1mLHGTatbrxHry1
	vZ3wgw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm1rpe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f775b08b46so52010655ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613143; x=1799217943; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
        b=cytBVedPY0fkXX+jTENaM0Sc+AMPwCrUw8aXCB1Ihi37aOwI4VNHytQkSHMdKc4gZ7
         80kLsEiPfe0Wx2FP4us/0CFJTvHk5gcdkLAKpaAY8ItEGn3+Fi9u3qRei7P8STWU76Mv
         xFKe1yW20lU8yw7gugVYqI6OseBJwZjxNUmtes368ScDTP8+i7lh64kpFNFGHrXf/xbr
         ZDi+s33e6uWkYMBtDGG809iyYTNh0L3RpQbL6Eh/49D6joOFHp4j4NOn2U74JZhcZqdg
         Etl1IkPgg+KC/DoOIwnGtCHZorTmi+lJRe66TR4sVsvmjN0jmxuQOc4ZtHiRjKHhjo6W
         HaVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613143; x=1799217943;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
        b=M5j/Y8AYwx5Ef3zYirna1/FEvox2y0hDUpZAsuXEv3am8trtoKEohXp1wmVLYDJVtS
         xoBvB+K70WmTT8Ph9acYAb259yrdJ/a05iCL++Hk0WOkWbKrlZcdI9MGTeTuoDISrteG
         HH/MY4NGJwoWhuQdtnB9mJ7WgXXiaAHQprVH1CP0e5mJixRQbUbGfoawHRTl6tt5lGjz
         RsogLd1f0v6Y0L+aGZJXBoSqCbrP/QaF17jV9iw/5S0421RNJLiD1MMx36xvoNywJ/yO
         Mb9Rk/DZXPaaMK3BeCZm0fzMTudVp/jDfRfzM5UUUAH1lCKpTOwAazHA0uKQFl851mWC
         oepw==
X-Forwarded-Encrypted: i=1; AL+hErGcyktu7wzN2Cn9WhkR38NnupLj93777Ejb8FqE4FEN1fWDTW5EWUKpR7jGQhJhnBq4HwNUl+9nLLwFPj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwJJwQIpW2jtiVNAn3MAfl+c4YLSu7GuJBUXy+m/WGUPs5JGd7
	04vwjcj1Wx+Bxvs9ltB9UGPKV4YELDwy2+bZPZBO265UkaBzuCQvMpTffGARZ0AI2NHKLqosbSe
	UMkRplhbAGCfZS9lyt0IkwKnOUVSAr7gu5VlsmviJh95IIOnFsOaT+R3GYdBWmOY28Io=
X-Gm-Gg: AZFdTZeTMSfehcj7TcXSQDZ37m+P0bvN0S6oeAYOg0OwXcKQdrx01WNaHqWxbhM+4Az
	cmJYSp6wcq9aOB9isrL9bQUBq4gu+ubg2lCy4DnCguc3oWs6uEUnuLnnODrOhCfWT50sLOCdBX2
	U7T2yOagL5z0NfJrK9Aq2kaDLlfOmxMwKpQHjPWDW6SIMUhB5RuJ3r5Z51dEGdo44akUB58yLUL
	MYuWPEr3UktOPinzv86Ichk6GRF1oJ0Onwl+cWigXv6tTO3lWwdztd9weWnGYlCzJ9m7Pj0ja12
	lS8L2lKsmkT3oY7/cI/Kx1gTh4tLDzw0FbXd9yRkx5NVinCB1f9EDr+ZNe23msZh+KkaaY2RFNL
	SNzFPeqBbabUvgqDVGmMZX7VqVgWULE9C2hVtALlaD68I57bWgjKdV2N4CkMdHQtEH+eoQZKi9L
	uAjbQFDDBsEN0UN6jRDoQ=
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id d9443c01a7336-2f7722cca5bmr219069535ad.32.1798613143136;
        Tue, 29 Dec 2026 22:45:43 -0800 (PST)
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id d9443c01a7336-2f7722cca5bmr219069285ad.32.1798613142630;
        Tue, 29 Dec 2026 22:45:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm168282515ad.44.2026.12.29.22.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:45:42 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:15:30 +0530
Subject: [PATCH v3 1/2] dt-bindings: display: panel: Add Novatek NT37802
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
Message-Id: <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
References: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jayant Shekhar <jshekhar@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613132; l=2780;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=dB9IBb6B35eiudQ1RbNUyGtbIWcN1TpVxFZExaQbgR8=;
 b=N/yh8NyLpNWOfSe3hV+3zfMOvpvvuoYonK8eceKynfn+9IC891tYpULlac1Xo+3qV6wPZYXpg
 SSuWnxDahsAB848fZ4SKlarVZCKe8zAqlOlEosMAyvk4uLy6QW2TBe8
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX0Rw4JMdbG6Jq
 udxsQuQhaiyoPPjgs3zHDE7/lArxGt3jFkfabnwNEM6Q0228woHR5v1L3AMisnpLSPyfIXIOI3v
 q/YHD11fmxnCMZ39cS17/Ey3EPi0oAc=
X-Proofpoint-ORIG-GUID: WQU5uatT88O0kH15E_S__d9rBQt1vZG-
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34a898 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=4LWvrIubDFmFlJ2n6vYA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: WQU5uatT88O0kH15E_S__d9rBQt1vZG-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX83lDFoe/ITq1
 NjtOMPKsNG15aID2Y/3LR6IQSzWrBv6Alkei7R04cbbvqbXh3cItW+yDKc5g+P8VIjkuRVxItDw
 qwm+kUBZ1CLJ/1W/chiYuUoER7rTM0TDBeM/opJNd4xlBKqRYbHcV2XHygVUuQNEBqv44DGfGq1
 sq2+6ZGv7kHu7qRCKQ8NFbojKVO8ULE7+ICoOjPyfvqaOp3DrHHTuRaAVU+B8scsJrzR5FSQEXj
 vllKVTQiFdvS7bxZP2BbY1WirKcOj3gqgMDv3gMK5N8f/RqOaaYqxk0/cYDS+8Lo/Nql35HlRcq
 WKV+2BiutdmkFG82SX7fyc2z8ji5a0R/tq0NWmGL5py30MdjU6KN9Rx8JI8/qIThEq0DATTRIhJ
 XGgWXWe9bdSSkF7Enjcg9NUojYUFxVU30bqTSMpc4Y2AThnJ3kP0+CL9ae0mwWu78CuFXXmIFs2
 NRgChwh7ox967D7KwGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300026

Document the Novatek NT37802 AMOLED DSI command-mode panel.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/panel/novatek,nt37801.yaml    | 49 ++++++++++++++++++++--
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
index ff7afe5467b6..571bc5887877 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
@@ -4,26 +4,30 @@
 $id: http://devicetree.org/schemas/display/panel/novatek,nt37801.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Novatek NT37801 AMOLED DSI Panel
+title: Novatek NT37801 and NT37802 AMOLED DSI Panels
 
 maintainers:
   - Krzysztof Kozlowski <krzk@kernel.org>
 
 description:
-  Naming is inconclusive and different sources claim this is either Novatek
-  NT37801 or NT37810 AMOLED DSI Panel.
+  Naming is inconclusive and different sources claim the NT37801 panel is
+  either Novatek NT37801 or NT37810. The NT37802 panel uses the same common
+  DSI interface and regulator supplies, and additionally requires EXVDD.
 
 allOf:
   - $ref: panel-common.yaml#
 
 properties:
   compatible:
-    const: novatek,nt37801
+    enum:
+      - novatek,nt37801
+      - novatek,nt37802
 
   reg:
     maxItems: 1
     description: DSI virtual channel
 
+  exvdd-supply: true
   vci-supply: true
   vdd-supply: true
   vddio-supply: true
@@ -40,6 +44,18 @@ required:
 
 additionalProperties: false
 
+if:
+  properties:
+    compatible:
+      contains:
+        const: novatek,nt37802
+then:
+  required:
+    - exvdd-supply
+else:
+  properties:
+    exvdd-supply: false
+
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
@@ -58,6 +74,31 @@ examples:
 
             reset-gpios = <&tlmm 98 GPIO_ACTIVE_LOW>;
 
+            port {
+                endpoint {
+                    remote-endpoint = <&dsi0_out>;
+                };
+            };
+        };
+    };
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "novatek,nt37802";
+            reg = <0>;
+
+            vci-supply = <&vreg_l13b_3p0>;
+            vdd-supply = <&vreg_l11b_1p2>;
+            vddio-supply = <&vreg_l12b_1p8>;
+            exvdd-supply = <&display_panel_vdd>;
+
+            reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
             port {
                 endpoint {
                     remote-endpoint = <&dsi0_out>;

-- 
2.43.0

