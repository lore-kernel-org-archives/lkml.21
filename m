Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260033;
	b=5aftCspvuwyzW6gywBsANRnhYbDfQAa/QtdAPM6pSTag2NgZ8ylSlwmQrhVG09YBfJ2Y
	 U0hsPq+wlvFfL4r8yLumDhsN7yHosqK/qdIISZHynl4xbg0tNDlf7UZbB8EG7J2m519lT
	 TK1dYKzPNralLUVMb9FJrrZkVbkQzvDLxyYM+qaNO5W20lp3kOtUpHpP4Uejd0CvgQo4y
	 bELK0gEQp+vbJoi8fCcguZ6itiFSDhqegJPqn7W8SQzo6KfIKHjllgyCK9W6gHvmmHDcA
	 dVgCMt4ALaun7jY7uI4sz+a+vBtm8YqZuy2xw75nwaQQ1m7J5GB+hJzuajTBh2ZWNsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
	b=N0CoPz4xkJ+XXSnTKjxP9eupS8Gs7kmEp44JyYvYeVsU1b5XwOcCd0y5uihp0JF9HEpN
	 c1ct94HBV7IWtt1GKBec1PbT5qb2sxBALP0WNGw776502urUc7GdhoESiiHcncULFtBLw
	 1wmM6IfS6a54qVoaoxE+L+x5xEEsMtYF+xFzeQZOYISQg7oCmH4tJJtyjx3TxXFRsvei3
	 dLvMGAS84CMNtDrJVbjA6ZAcKzVGNUEaXDbywl7Doo25MGcnXvWBiBYvg/nsNO18uxK4s
	 cAi0A59lQY0hSwvs1jGcGbjpO/KKEdq+/XyTlWz6iWyjdUs5XDKy3Iu5gdd9/Vrrb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTKUYyEO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXgxXHh1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7DC606A69F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7DC606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTKUYyEO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXgxXHh1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrVH3671858
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=; b=lTKUYyEO23susl4r
	lQ+c2833d2D9UKEwhY7UJpreCY46LIfmXWmXnF+qXAmLbGDpbJwzwqELB/wdBgHZ
	5LaSf8fVp7cjVlMV2zbRwl5/rP8KBcW+tJ6IrhfNs+dIAF2s1PWXeTEavE0WBn9H
	OKNIiX35SjcVsDA0EzXrcoUnnnlXdQ5LrciY326doad0R0BxPHB/n6hYbwWtZtva
	+UTan7BKMKimO00IjEQzfic1Q17MowJkvc1DvtFO392yOKWCHcICsDnToyd2nphZ
	dxykHFoIihIdIe4s8hy+56AtxRuwskbSaaSoP52b1HZeY8Kd52UNdwBA3pcNJJSK
	68Ur8w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kru2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:51 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so3215476a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260030; x=1797864830; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=SXgxXHh1wuWgkttNNDRngE/bGQeElaQO6l//teWUqiJIVzNeTTGQ25en8V08WpWNxb
         fLBq0gb29EJ3MHzrJgWrY98lBRAT4FA9bqWeuU86gvHd3gCnh4uDzeGkUReOsQG/PWDx
         I9vdNa91KM+Xel34nYFBQ4vaR/hIocMePcetG5adhiPZSW3sbRmbxjBloJLog82brku5
         q4cAInHb6ADZr1XGvCvXK/OaH6SZ6wYRvkrXmCMWi2OECtP8ivyXpPfJUSAihIB1IQWI
         4JDVn6hESLNd95S3haHlJfS6weYTJXm8mNYKuq3XZHMsVYDYJWiI5wCF/KoOXlxwj7U1
         a8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260030; x=1797864830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=OJcmC7PMv2Bh1YirsKjf5SBtSurK7dFKwKZabrWNoswsMdAUufWuv8N70KC2gcupBy
         tUrPaRGlbFSmkgqYA6KSLetYYaXX/ZROuQ+irrjE5Jnj6epcPEil8UijqCwW+jn9kpdW
         zaNoRp0F2OGCZFKyVx6LtdWNXCUMDUCSJFA8KQpEaBDEARvuiPJYIOdxD1ZglzFlUFko
         qEvp7IUAuSzVNe1iM0ezzkmuIKL84i5qK5bdmSZFd6Po32eSg4W01f0826fP1QNbR57g
         6GNF+AZSkDJvosjdZVZD+F23lmPlSox5kUnxBg1ftw9NK8cYXK4OyYTyFXXNzt2u0Rxz
         s6ng==
X-Forwarded-Encrypted: i=1; AL+hErG4Q6b7fM1IClwhul+DZOfFQGE+Rl5yQl8dEvYy0RR/IYyf2XewUAvq8XFm8kjlNbqVAL4R3vyWV7Downo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH831TT+ZXHGy6x6JMq+6mPxD0DlEOUE2DAeeLrD+5TwyHPUCxx
	LnkZJ0pa8VChoTW37BY8DqQS7DEL10Pt9FitDPsbBHV+dSh+Za7DUMTJmPQ6+a0LaTG11RRd8wq
	Xm0trQwV0H7h/aSUw0ihCIP5ZlxCTQWZ44a2My7LzGkG3rz5lu3pGR/KpQMllQkegH+w=
X-Gm-Gg: AZFdTZcP9PtyihJrMYDPlOEYJeFD+DRcU7EyS4hSu7xpwSoQ6uhClQaidAvmXElIZF4
	0O0qxhtynZQ9rWnX+gougaKnQdwgPnJLiiHI+TKaHovi8ecEBR/wvomt5mRWW0oSwpqyisMVayr
	t2kI/DaBfirPsDXVnsKgXZJo9po2By5/TvVzymxcvXt4Je/ly0Cv9xDQuY0WmerDybvRvbfQfeS
	kJEYsocrF71nX2c+xVVFT2GWVXngC9juUUjYg7r1L1hp6sXYCm1ngK9WBY/IeU5it5N2ZWZj77T
	YpAz3GQJnGwcXlXrpH2IcwpJxmqp3yYbZ2MvlvJRB6XmJQxIZCEWWIIHY3UKheLb0DMKhOmMI5Z
	JQmu1q080y/2VZk+aJ+TJipPNTb1ckXjep1JMNyHkXICQ7NxGKeo0gVpPIYwXfu9utq1DiM7azr
	PKL6c=
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189292a91.10.1797260030103;
        Mon, 14 Dec 2026 06:53:50 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189275a91.10.1797260029543;
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:10 +0530
Subject: [PATCH net-next v5 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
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
Message-Id: <20261214-shikra_ethernet-v5-3-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=4159;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QDbaADg9LeMsFRaIY35gyIuH3MBmbB25ZG36D0ZKYEM=;
 b=03MEYsQJrRuVlsxo52MaVsySnV3d+TDRmAOOQGqaflL7zSSUcYMgsT0sZEVQQBogGsm/+8S96
 o55cDUKlkBYD8q4DXXsJCeQutciP11UCh/tL1ac/LAKK5uze+6ojkcG
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXze5+Qb8OhgiQ
 /cN8Yjn0yRfE3HdRg/yXixwZMgmy2rSPzjHZ4hde7hA15i2YrWvYXwcNpzNRjZGAKZVvCLqaw4h
 6EvsdGrwI5XJpSbyg37a8qVys6wwzg3mJWt9QUSsgXl2BXeW8tY4kKqqjjWUdxX0cERyHDkfkRg
 43ysHWzhKOg297k0dzZ4zFyxk2K+CcKDHiql5vtz9K49QeFNSgNS3tRd/T8xtany0bXu83prMoo
 QjUMCkaEnWAU61FbFn5Hz8EzGXv/fT/l9txiFa7sr2c+NS5X/BWJ7dT6KJKYoRn+dWThwa0F6r5
 YJsgC2BI+lOjNXBjyUL0viUBuq3MA6GuMi43sfZ+M25nD3mMwZjjeVTLM5U3Fr7xEKq0FaYo4H9
 YGOzOCgHK9pRI6/sMCJF0gqSsI/uPIDbStGfMqu5mb+/0dPBrYtvPh/xhkio852F1LmRGmykcHc
 b7N6agvPTfv++5+qciw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2002ff cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=iZY8vWlYZPOy4iMPn4IA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: nNkqOli2dYOjw0nCsXLVYm8jLyvJFr7Z
X-Proofpoint-ORIG-GUID: nNkqOli2dYOjw0nCsXLVYm8jLyvJFr7Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5xTMAsQtMrPU
 2znpZoPOO96MvfLGI+qTb4+J0SyXB6bHdvp/31zzzBG7flTFFOOe0KACax6zv1mFcEmh82iPPi/
 QTcj4jHgvoSYGIEAdvFjgJ00HBze7BU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Shikra's EMAC requires two additional clocks for NOC interconnect
access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
are enabled.

The three clocks under the EMAC RCG gate DMA NOC access. They are outside
the interconnect provider's control.

Add qcom,shikra-ethqos to the compatible enum and use an if/else
block to constrain Shikra to exactly six clocks and require
operating-points-v2 and power-domains. Shikra's EMAC supports RGMII only.
Existing compatibles retain their four-clock layout.

Add the relevant compatible to the binding document for snps,dwmac as
well.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: simplify the Shikra clock-name constraints and explain EMAC clock
ownership of the DMA NOC access clocks.

v4: moved operating-points description to the top-level, and added
power-domains as a required property for Shikra.
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 44 ++++++++++++++++++++--
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..3dd2bda1af51 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -14,9 +14,6 @@ description:
   dwmmac based Qualcomm ethernet devices which support Gigabit
   ethernet (version v2.3.0 and onwards).
 
-allOf:
-  - $ref: snps,dwmac.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -32,6 +29,7 @@ properties:
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
+          - qcom,shikra-ethqos
           - qcom,sm8150-ethqos
 
   reg:
@@ -57,9 +55,11 @@ properties:
       - const: sfty
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: stmmaceth
       - const: pclk
@@ -67,6 +67,8 @@ properties:
       - enum:
           - rgmii
           - phyaux
+      - const: axi-noc
+      - const: pcie-tile-axi-noc
 
   iommus:
     maxItems: 1
@@ -81,6 +83,14 @@ properties:
       - const: cpu-mac
       - const: mac-mem
 
+  operating-points-v2:
+    description: |
+      For Shikra, the OPP table specifies the rates for the NOC access
+      clocks in "stmmaceth", "axi-noc", "pcie-tile-axi-noc" order.
+
+  opp-table:
+    type: object
+
   phys: true
 
   phy-names:
@@ -95,6 +105,32 @@ required:
   - clock-names
   - reg-names
 
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,shikra-ethqos
+    then:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          minItems: 6
+          contains:
+            const: rgmii
+      required:
+        - operating-points-v2
+        - power-domains
+    else:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 69d88a9b1925..6f52ed99c752 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -76,6 +76,7 @@ properties:
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
         - qcom,sc8280xp-ethqos
+        - qcom,shikra-ethqos
         - qcom,sm8150-ethqos
         - renesas,r9a06g032-gmac
         - renesas,r9a08g046-gbeth
@@ -569,6 +570,7 @@ allOf:
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos
                 - qcom,sc8280xp-ethqos
+                - qcom,shikra-ethqos
                 - qcom,sm8150-ethqos
                 - snps,dwmac-4.00
                 - snps,dwmac-4.10a

-- 
2.34.1

