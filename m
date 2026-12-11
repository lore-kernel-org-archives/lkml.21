Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998295;
	b=GcOlMfKCWxaEae9xF3CzhPfLRg55HN5e5UVNJY9k+9vmDc56I1um7pHn05JQggbNbN6U
	 WLDdouIHG85t5tgWmx5LkK4ea3vCoXbkU5L/45QY5CzVLRN+oAc5y1W9EbN6Ggvo7Fmde
	 V2rgQaQORmz7jieqL/hV18ffKsrUvhtJUHOgga9W4YFQf0Rp0Go9MUB/JrrW6F8315e3/
	 Zem4uJx3rEBqEodKakXXH/UUSHtrPVJHLDVe5fh25MQxur935EA+uqUMfTrVTQMP+fPwL
	 xlzA5bfbdUjOrVambAATOB5T69QQyrWjjJFtc+NFrKEayu4rQ7HpCO85cbQVBXhvTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
	b=xh3p1m67YFJvQ4lnV9tuVi3nfoUcE8uYYsVm8hz6+PWmIoMb3A+LPHvl6X8nv0sYyCE7
	 +HLx006+/kBNQgACPHm43i1JkSmAp77szNqyfSQjqsrTzT7TTrY6Jj323CekD1skxm6e5
	 X+8l5XDk3jxgrEDil81yxv3DTbyE2MW0ZR2wYe8d09qrO7vgeDjKBzfzGNZMR9XRYGK4O
	 USTyrgiWAFy3cpCHWYOPltC0/k0H18hC+C66BkQFv9Lk4EdSA4sVWVT7Y4a+YMsf5w4ly
	 xS97Skneg2kI/LzxECHkNvQOOA3ADjAJ+EoWvqtrBmHDZ5P9RXmrQDRkBbfQAwdHqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JAAnZLAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cNp/DmRb";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3B8606A690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3B8606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JAAnZLAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNp/DmRb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqYQ904772
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=; b=JAAnZLAuRxcl66Uz
	JvoRVVbjlONQK6KPiERS7i1Y8yHAHNugz4e9uj0i/IbtSSYRsTIYQOL4BOIgxbMZ
	hM782hSg0LF/Sc5HTjV0t9Xg5cR2guAlXe8Co7beyMOPDoFZXJosIxK4FzW9/Zld
	0kf3ZA9USdRmXqXmv7r/d+wpRo/eju/SSDRT0CRYyEdwE3GitDNqrfYb0bxHGrpX
	2I126CUgUsce99CQYAM1cCCOxdf3I5KUgALWaMrXek0WieFWluGNFV0E5aZt0yfc
	Sjrn49oZ1BmEy21o+vcrqsAWkA8rMbnMg/lVuccYy5lzKx16EOohEq8xgiwhckOj
	olAFMg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaq47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4aaa152fbecso808449fac.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998293; x=1797603093; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=cNp/DmRbNeISmeoGtbLi49d4hQbDhHktJa1OpP5s8EgV0qBRKukG29SMc1fZNrxOfl
         x0rm585C80VcIi42Gg1OoX9GPR09bdOsH2QL2Gm/WjT2tWKUtsDDwnKxylpBO7eQ5ohE
         MA0umPTmShnk0FGpdzOnda2+0v+O3GlmG9LCH6puI1T1hkQ7jR6akTuuhg55wzJ9aPtL
         1yNKk7YWqNFrChRo3/+j4JJmuPQJnBkR5m0DvTOh0Xh5ZldpMJqOLlpwN4J1spvGxI7y
         jGA8tSvrnjQ69LEO1HCd0b0dKA2XuvGK24d7wj3BFyUJnRM8FfaYlu05d6T1GNiaMOn7
         sfTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998293; x=1797603093;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=oNj6XM+6Xa3w/ges4Vo1Icqpyqhr8tHkTM4ToAjlOp8Yqhk6nA7UrOqKadMbALAoLG
         udKKP3uHeW5xcoxCdDqDmvd8qqzTUGlPiAwwvPzGjRu+4Ftgro3uSRonmWNzKdvueoCQ
         esSpneXmyztBvnncP/s2pQvSYo0YtCgJwfq8A/EG/IahTLaiXgNeyu0PP1MMyOKTnDR1
         twvElH8V5/vKfuaPAVgBiqwwucGufwgdoL8QODwV/iJKV3wspSaG8bMgOub+hqeXIu87
         yBsTiAHhZilT9FryyXo6GKivg6lYQdR/RVX6A57TkiMe1nMvyyIYc4grVidJ7/Ui+CHC
         nKBg==
X-Forwarded-Encrypted: i=1; AL+hErGtAIpXgc+20cqboMBi5bcs03ln1J1Cx8NeziXfBVrjAbPBh/GFi54+RuP6qFxcYmqS8vkAGSU/p8qpTlk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fAEhrPzu1smU7vCnI5NtkbJhFaMkELxzQ1t1Kb4SHysauhN0D
	ZmTh3Kc+LyITwVwXWb7sslses2tClf4TfZaL/+xqflX75m+qZy8Ii2GXPw4LuUlt/+TyhyP3QmO
	6rqA5gcC88NlSSj1VtqB1jxjYs2yb9fRrjllAUoPzTXGz3fpIz8cZUiphFSq/1ZkrAZM=
X-Gm-Gg: AZFdTZd+GLMACLX0fnpLSlyB47GQZMU1VTDszczKkXDJ989hlJCrBzlGYPQ6n43fco3
	SptbbiXTy2h2dm5ZbcCXb/emkx6GleXKMzddmrp3OC0RnGf2FCaqfdZPC2Cd3xX6gKdrVmJ7mz3
	w/5FgyS10DWidYNIMU/fxlLUw6FfFeUA+rFBo5adWohgDFgnsq8Z4lhEbTjTdWFPer+haWYq6/Q
	zdDlLn4fk+X1vsqDKWkVtBd75s0bMJ8XXxSwGBKM3fqXrr1kF47b+YzU2hNi4qNejV/PkdJ32GS
	C8OhB4VDFOhDUl3RySGItFWMqC3GV5QeK5OZiMa89eyuu1w2OzpKQSBur7mSk7T+SEid6rJMbHZ
	4bINA/KjeE3TmD6Klj63orsIlyl/esw1ymT4EdubgN0tptOIt5VnGzekJ3TS7u+nXZyWUA7wk88
	QqD42EHFN1xUH6OiAB
X-Received: by 2002:a05:6808:2396:b0:4e5:c2b4:33a3 with SMTP id 5614622812f47-57fc6357056mr3109084b6e.45.1796998292692;
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
X-Received: by 2002:a05:6808:2396:b0:4e5:c2b4:33a3 with SMTP id 5614622812f47-57fc6357056mr3109061b6e.45.1796998292328;
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dedcbsm1028328b6e.8.2026.12.11.06.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 06:11:21 -0800
Subject: [PATCH net-next 1/2] dt-bindings: net: add Qualcomm IPQ5210 AHB
 MDIO controller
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
Message-Id: <20261211-qcom_ipq5210_ahb_mdio-v1-1-74e61b918ae2@oss.qualcomm.com>
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com, Luo Jie <jie.luo@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998289; l=3833;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=ouBhNYgtCxQKeRLKTAns8VcOBvTPKa0fUgoprsz01Hs=;
 b=QqxjTieIYRT+73UMTb32yFfHWep8UuSTa5RYVUgbzkw9hKhWQiXpBy8jFFVy1oA7i0Q0TIu8e
 laEbs9bSvgKAvjiBldWq4cWkQR/JXwcAORDfPrjkswbDHrk1RrL8tgF
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX405u0O7By8xH
 KRXSRYZDoQbh6FNfQvKeJT1Oz0LFmALm6SyxOFGo0971+rhkK2/F+rwhq+sO2QmnlH67JpmvQjs
 H4wajt2ULNaOO4DDnW09hv+mYT8ztX4=
X-Proofpoint-GUID: GRuTfKKo7L9yvIWHAPBJ2C6E8-fBAO1x
X-Proofpoint-ORIG-GUID: GRuTfKKo7L9yvIWHAPBJ2C6E8-fBAO1x
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c0495 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZmQNSAdwoy7qap7d36IA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6bpn02ovHMH7
 bKWj19OuOcsub0T2P8YbfjXxor85bWg3DrIv7XUzpTduYM1z5QvZDK2IthfmbX+H2LZO3SJ3m8K
 3b/N46HUJvWfTZwGWl55+c8UihFDvf5ZYm6aB1HSXFdbWG1WX2DEUycU3X5vYxcbO+F0gGG/QEB
 MPk92gdghxp2AK3+w3WcgSSwim/tHHhVwFZOyYnXKba0p16cnUcqAc+4Zb4ZQqm9hj8xtg6bzHk
 cnvWuBMAf+sJ9OYobYVcICk6n5Ye35hLoW3IoWkk6Hzmf/JA103f7pOqtZh5yIeZ0uUcTTWyF/A
 ikdrIOZakt+PVCgqnFDUkAEEt9WS52WoDKBrCyFHMCR9ScvdYRAAcK15AEbk2HdYEfbaVuacCBM
 RYslGoIdwIzLNYGQOQJ+Un+fZQtxL00zOo6iHZsmN0+GrA/CZezN4aOL2XAc5XvByxndc9T9fkl
 X1IxmaHunWpBFkIx3Nw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The IPQ5210 SoC integrates an Ethernet PHY whose MMD registers
(PMA/PMD, PCS, AN and Vendor2) are not accessed over a real MDC/MDIO
bus; they are mapped into an AHB register window. Add a binding for
the controller that exposes this window as a Clause 45 MDIO bus. The
window gives access to exactly one PHY and does not decode a PHY
address, so the bus is limited to a single Clause 45 PHY at address 0.

The controller takes the AHB clock and the AHB reset for register
access, plus the system clock and the system reset. The AHB register
window itself is not accessible until the system clock is running and
the system reset is deasserted, so they are resources of the
controller's register access path and are described on the MDIO node
rather than on the PHY node.

There is no MDC clock and no preamble, so clock-frequency and
suppress-preamble do not apply.

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
new file mode 100644
index 000000000000..d1e531d5e847
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/qcom,ipq5210-mdio-ahb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ5210 AHB MDIO Controller
+
+maintainers:
+  - Luo Jie <jie.luo@oss.qualcomm.com>
+
+description:
+  The IPQ5210 SoC integrates an Ethernet PHY whose MMD register banks (PMA/PMD,
+  PCS, AN and Vendor2) are mapped into an AHB register window instead of being
+  accessed over a real MDC/MDIO bus. This controller exposes that window as a
+  Clause 45 MDIO bus. The window gives access to exactly one PHY and does not
+  decode a PHY address, so the bus has a single Clause 45 PHY at address 0.
+
+allOf:
+  - $ref: mdio.yaml#
+
+properties:
+  compatible:
+    const: qcom,ipq5210-mdio-ahb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AHB clock for register access
+      - description: System clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  resets:
+    items:
+      - description: AHB reset for register access
+      - description: System reset
+
+  reset-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  clock-frequency: false
+
+  suppress-preamble: false
+
+patternProperties:
+  '@[0-9a-f]+$':
+    type: object
+
+    properties:
+      compatible:
+        contains:
+          const: ethernet-phy-ieee802.3-c45
+
+      reg:
+        const: 0
+
+    required:
+      - compatible
+      - reg
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+    #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
+
+    mdio@1400000 {
+        compatible = "qcom,ipq5210-mdio-ahb";
+        reg = <0x01400000 0x200000>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        clocks = <&gcc GCC_MDIO_GEPHY_AHB_CLK>,
+                 <&gcc GCC_GEPHY_SYS_CLK>;
+        clock-names = "ahb", "sys";
+        resets = <&gcc GCC_MDIO_GEPHY_AHB_ARES>,
+                 <&gcc GCC_GEPHY_SYS_ARES>;
+        reset-names = "ahb", "sys";
+
+        ethernet-phy@0 {
+            compatible = "ethernet-phy-ieee802.3-c45";
+            reg = <0>;
+        };
+    };

-- 
2.43.0

