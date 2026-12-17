Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477643;
	b=TdpYVPbrKX6v5TBxPSmNPhX74xa10erx4chpvSiA+4xWQ5ZanhW7DRS7agL/0qjGFJYT
	 mLFJY909lTfvrjXwiNWG2i1ITlfcR2U+dS9vOErrYZX4dhwLShihFmwVs/YXxekfcVuLN
	 J/c2o5+Btt8qoTo1WZBzn+kXER3fHobWlpLc6jjtuVZYfxB/rBeOXD2ac2G2hDr0pMK5K
	 Z4HPf/UHRMPjNfhkK0H8eBYWZRSdU1WnBnDopkFmcFIUGmHVJT9ildT3Y3VCsIS1QAPOs
	 DL2msTgj9u/th0AvSuNnVXvRIQY3Y1wK50SbJcfm1LNOsY0Sow6Wb8dwDUf1ZzJD8WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477643;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Date:Message-Id:Content-Type:
	 Content-Transfer-Encoding:X-Original-From:References:To:Subject:
	 Mime-Version:X-Lms-Return-Path:Received:In-Reply-To;
	bh=qmcv1Nzx8DOOr1e6OR2nWrE4ZG6JVZfHEIEqoCAWDCM=;
	b=V9ubSNICT0RWpQPU+EQqMrglkksn+R6eHAHZvY6Kbc5gg0+qYvzMrGvUcxDfUbvUlJGo
	 Jj2MmlJ4jR6Xv1F+v40QbXZen+q2KXXn8m26D1ioDkwFfvuFT1B9aoY7p29hdO3PSGq20
	 luNR2xFd+jodi5DM+oarMfWFp69YEddouwKl50EsujekHUD+zzaS2Xb05d2R2+NCAVVYr
	 X3bkmMC3nBJh/bkUU7jQnTlCLRx83e51UnU+yl3VWDTa0knH1OCO41QYfguYnhrZhR4vr
	 Gf/1LDINuAXFmVdLiW+cQGXmS2d8x8OStrW0BBiNyFWa9nlxzKLbQpEmA2o8uxIJK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bedmex.com;
	spf=none smtp.mailfrom=bedmex.com;
	dkim=pass header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b="Yv/W5WrT";
	arc=none smtp.remote-ip=209.127.231.50
Received: from va-2-50.ptr.blmpb.com (va-2-50.ptr.blmpb.com [209.127.231.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BCA606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BCA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bedmex.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bedmex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=Yv/W5WrT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=bedmex-com.20200927.dkim.feishu.cn; t=1797477637;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=qmcv1Nzx8DOOr1e6OR2nWrE4ZG6JVZfHEIEqoCAWDCM=;
 b=Yv/W5WrTWFphIZ18WyBwrrZyX/37kyNDkLXSYnbI7kbTKYILHFaRS2q8r3OyeqedillOUW
 aGz1M+4UIQknfBui1bGqfytVuxR3hta4+y49KqHbUWTtgOjj52JK2gmE2xb8JzEy8JYt5o
 6+t2PIL3/bMWczKwRnsuZV/D7myT8fLReq1A6vLw6y33S2yjzZAitFjGMsRuCs68ADIe+U
 fHXTNkQC5K7UYK6dZfrqrB17/GewlMicVpB1l8LNOFRvL2uB/J4RJWXy4UxgtfYfM/+qGr
 SsiuBIPyMUkX2VvVgQta6y3nRoKJ1Ls3Q2zSHfBVilb0pM3mNSEErm6mMPyRZQ==
Cc: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>, 
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <zhirunliu@aicsemi.com>, 
	<dijiaxu@aicsemi.com>, <chunqiuliu@aicsemi.com>, <zilinwang@aicsemi.com>, 
	<cindywang@aicsemi.com>, <liheng.wei@bedmex.com>, 
	<yanli.yang@bedmex.com>
From: "Yanli Yang" <yanli.yang@bedmex.com>
Date: Thu, 17 Dec 2026 11:19:35 +0800
Message-Id: <6aa3bcf088f409c6d9f35dade3205d0bd62419df.1797474519.git.yanli.yang@bedmex.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-From: Yanli Yang <yanli.yang@bedmex.com>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
To: <linux-wireless@vger.kernel.org>
Subject: [PATCH wireless-next v6 1/3] dt-bindings: net: wireless: Add AIC8800D80 SDIO Wi-Fi
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b235503+3efc25+vger.kernel.org+yanli.yang@bedmex.com>
Received: from [127.0.1.1] ([36.141.79.164]) by smtp.feishu.cn with ESMTPS; Thu, 17 Dec 2026 11:20:34 +0800
In-Reply-To: <cover.1797474519.git.yanli.yang@bedmex.com>

From: Zhirun Liu <zhirunliu@aicsemi.com>

Document SDIO function 1 of the AIC8800D80 and AIC8800D80N Wi-Fi
controllers and add the aicsemi vendor prefix.

Describe the shared compatible and function number. Chip selection is
performed using SDIO vendor and device IDs; the supplies and enable
sequencing belong to the MMC host through vmmc-supply and mmc-pwrseq.

Limit the binding to the properties described here. Out-of-band wake
interrupts and device-wakeup GPIOs are not described by this binding.

Signed-off-by: Chunqiu Liu <chunqiuliu@aicsemi.com>
Signed-off-by: Zhirun Liu <zhirunliu@aicsemi.com>
Signed-off-by: Yanli Yang <yanli.yang@bedmex.com>
---
 .../net/wireless/aicsemi,aic8800d80-fmac.yaml | 50 +++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml b/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml
new file mode 100644
index 000000000000..e6c4039ac29d
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml
@@ -0,0 +1,50 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/aicsemi,aic8800d80-fmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AICSemi AIC8800D80 and AIC8800D80N SDIO Wi-Fi
+
+maintainers:
+  - Zhirun Liu <zhirunliu@aicsemi.com>
+  - Dijia Xu <dijiaxu@aicsemi.com>
+  - Chunqiu Liu <chunqiuliu@aicsemi.com>
+
+description:
+  The AIC8800D80 and AIC8800D80N are Wi-Fi and Bluetooth combo chips.
+  Wi-Fi is attached over SDIO and the chip variant is identified through
+  the SDIO vendor and device IDs. Both chips use the aicsemi,aic8800d80-fmac
+  compatible and the same device tree properties defined here.
+  The node describes SDIO function 1 and is a child of the MMC host
+  controller node. The chip supply and enable line are described on the
+  MMC host controller through vmmc-supply and mmc-pwrseq.
+
+allOf:
+  - $ref: ieee80211.yaml#
+
+properties:
+  compatible:
+    const: aicsemi,aic8800d80-fmac
+
+  reg:
+    description: SDIO function number of the Wi-Fi function
+    const: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "aicsemi,aic8800d80-fmac";
+            reg = <1>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..0248e8e5f7e4 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -76,6 +76,8 @@ patternProperties:
     description: Aeroflex Gaisler AB
   "^aesop,.*":
     description: AESOP Embedded Forum
+  "^aicsemi,.*":
+    description: AIC Semiconductor Co., Ltd.
   "^airoha,.*":
     description: Airoha
   "^al,.*":
