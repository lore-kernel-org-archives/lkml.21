Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579878;
	b=Y+NH3nTXvCemKbX2xA4YyuqnxW+6q7oFzozNFppWSbfFgUJa1uBb1NFNtLuWnXae0uJG
	 vvVzZpVgRtjYCGETF+BkLg6XUEuGtuC6CE09cPVP471dh12dWeWW5ATfQQYjUNJKb3mFU
	 vCOpDY+sJ/+hCL4/Y6Z4RiLIHIbbtcw/IVnYmFtRjlUlg1GoPh7MRqmVgGW8V3F168mBJ
	 bOeKGjA8Ls1CDbPmZgxxUqkDcam6ooAOwzSQuSuv5dM6E8NbTncBYJ8vQfWrnw2CYE32c
	 ACN0KLtl8RGrBCbeC2b8d/g/PmhpBD881kgDoGnby11SldMnLq3Pz7m5vnphyThdTVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
	b=pGb3DpXoMAh9ziOO4RwaG3pGItQOcXk87k7TIh/fszSOfVe/in+MtMNp/Vzrj0r2yyuk
	 HzMXNnXsYOicVW1uTSbd8jZw9MO+yQOzzOy8KfFLyFw3AQ+bOth5nOtg8k0z0kTbWVTMg
	 BLC0SrJY+RKpqoEl5hVhpBVfogtUvrzitjVk1Azt+j4O6awMX7Pi0tZL0PgdHdW4JYUq5
	 8XMi6XImbPEoUXuccQqEa/CUvwySCxTbOBUcwPPwTTPK80JGODWJ38vJAulD6PQnzzWv+
	 BSo42vpPV6bg8hoMfZvXR6W3+y2VXZAOK7J81MgZPvq/Hxe3HJlE1RAwnlRI58LW4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dqDAxpPh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLoVUAv0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3E6606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3E6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dqDAxpPh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLoVUAv0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QN7I2637393
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=dqDAxpPhdS7TJ6JM
	J8t07/jeHh1GwyBox2oCk0s21xXlMxpC4zcKM7iaay8IY0xOU2pYNQ4oK39lxc8t
	iu9JgeoTTIBWYssXgBMZVnKklxb0kyj9qkHO/+2rpL7onCisELmi9FN/t/zWroeH
	INMPDc+IgxdRTzDpUR8jnUm7dIrKYFzdisSj+q691h0JE8zw8z27IjiLFujz1qDU
	jmh0JQQzZSDFfDvADfgLFcOfOmRedEhjjSmAoHuk9QVP43atmT2BzgIV3LnfrQot
	dy0awRBV5xlLzqNWZip4/bGCg1qCdQ8Rq2jJHbKsykc1Fvtrq3qFkg6TN5Vm/MPw
	h1DnZg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882frx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:44:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so25683105ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579875; x=1798184675; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=kLoVUAv0ypDccyQDEXeyRZLnzZolc+yIhxfI60tQMuza/ezJEEk7BFLIzoTVFgYIBm
         RLPCWw/1AI47Ea1S6zrsd7JoMkFgbgQ0CeKiLQd3eXSCnLLLEl4mUTjCcmb1fzANAajq
         16pY20h1r+U+XZPu4UtfwcvZKfgNSioHDuUID6fDNoU/iZa6oU0PL4n78Ro49iih5k3g
         JNGPL81aiKfxKhZSbpl1Be9woD1BfdJAw7OO2OtuZXlyj+kS9TR1CkwRfchRhdALaA+1
         eFhb9k14K5UosDYdLNviRlGXF6n2OHj59KolmsyhcXVwKq3+jTSR7MUPB3tQf6Xops1I
         WrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579875; x=1798184675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=OVqpoMgLp/t0atsIwkHhcl32E0MUSPj3dinnV74h3mAdi+4sf0BEvWWUBYQ+0Eq4zV
         aP5KLTTq/gETy9Q3Q5rKHxqCbDbJC9qoNuNVb/5Ne6HjTIGxKFDW40v4Kx2E+qEMmiQE
         ffBwYgqCIJKaNhExm/mH+/vUl3z7+ZuerjGWLjQyA/9N+lT033OzM9wW0lEIepILF8dg
         l6ioUPsBsvoRnGkjro2Y+0rehDT4bs1bMwVyDsPU4ruNMwyyvpM2osBbSQTv558lKdMy
         ztSyz6orLNDw70GCeW5ZwBomiu3ETMLROE+57mdCq4Ou1YsZZcGJHylUVhUrBAuaEs3+
         rL4w==
X-Forwarded-Encrypted: i=1; AL+hErGp9mxGenAsI3NIGfHPCYiDHAWMZdnT11HcBXBVumwnOOMS5eo9GYUbdRrEePsiJkknligTdnENKG52ZmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA9njvQR6eNOfBv7/Yk7MKzGhJEU878yxdMm3pEV8/Dhx2s3Cn
	IKuf/nhcG9Da/L2H+GNOKUCfrAYtZjIx9LkhVMrqmuIckV1agxBL4GRdIp2jsxxPiuwlaJbr9bm
	Kbrs/58vsFkKCGrhihk3XlzooUkySOZInlwKOAvRX+u8dW4zW00y9LybHnxSC0S0ZSsM=
X-Gm-Gg: AZFdTZcLGCrU0qBhLXTeyf1Rkvld5BGNiG0sKMyUOkaagF+VYbExb9OX/mBj91U0vkH
	PprthrSWmPfqIkjbiLCE62NhSaSb4boSQCw5tn+7SUCBgAoE01XZAff1cGu3mbbl+Mchbw9jLLn
	5r17e1F479W0OLv58taFEY7wfXr4CNEqs33+hMsoMGqBg2UvIb34duxH+48cYaX1KEjLz8Vwh/1
	9vME1heHTSTClPH9I/KRBp+4YDYDPXyXic2UCAAVdsH1fn/v/T6l/sERi9dcZ71/NFJadZ9dO7N
	bx/QacRoWnUs1mgy8vGtc1kVzbXEPj0nH8KI5gd/OxANDPkFy9HXcmTjXTvOhpWxLBfW0uWZcq8
	1FmF/5RcTYtd+JzV6zYHEc9cF6M3wz6d/sE2Rq0vG+bz3FzOWHfh474071v+8+zOQLZkipi13jj
	KzMG+5B3w4W8NNucoG
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24151015ad.12.1797579874958;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24150765ad.12.1797579874481;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:51 +0800
Subject: [PATCH 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-1-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2777;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=I7z4nhoMv+PMqYh63j5xRxc9prI2qZHg9jnmw0aYa3U=;
 b=f37e6Yxm+wKENCqKpen96PGtlD1kZtGEExaXm026dI4IpL2rjTGhT+67tlap5XWtHyIi1q4As
 VVRV3FOdYZMBPrNlOR3NH3ctcWJh2KClTD6+tuL/kNrsIHfAbEm9G5K
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-ORIG-GUID: lJO-2XKOVnaXXCLu9eWh2iIfkr8RjUxR
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24e464 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX8xonaFamokqi
 Zo9orJd5HxVRzstVgbdVVxZmWUfe7Sbeb79O54CI6dr3AMkV9Vu78Jig+9+TDySGGAGnISRSVcr
 sHMt7aCZN7/kAo+4SyCb1k1X8i1Wq2ckD9MD+x9EeCMgxlaSevFNskbHWe76ZVuevFo6u+j867j
 OVdaLwtQ8S/FqioGEJjsRXQL5X8mSb7NiSEIojY2KHdfidCp2FWa4BAS7C5Yx2Okcuxzrpi4i9s
 GJqercNBlPzxkRqkaC1BEzT6UAdYBltkGnuk+pqNSO4roab2An7FS0kerkPziHlSCW6uTV7C3CW
 fNckekTj9JsVvYcBD28ZptixCRA89ru1llUBXN5+nx4Bm+pOhIbeIwNfT2qqU2hcLS7kLcM5dm6
 OHiSm7jS9yEcrZown4yfcbpE+gU7KD0MOFwNUWXjH7Gwpg/c0AVRwEFnl5aHZ21bZ0x9Hdr+NtH
 wVpb1HlBs+0yROeVcJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX39F6evI0C9y/
 e0WHq35jvMsxkE1NKgETWYQK+kiplGESqEEnd1CZJ8yBeeyfkkr5BC/0bQnFfYQv3KgjmnwAMWs
 RAhBCHopfpqZ3QFPt+CGdPolBA2l9Uo=
X-Proofpoint-GUID: lJO-2XKOVnaXXCLu9eWh2iIfkr8RjUxR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1011
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1

