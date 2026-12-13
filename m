Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194055;
	b=ETuaXVUTdPJ9Y9QmkHdmn8IbyZ8K/waWY/FpcppqjbWBaXFyXB6cF4CPdaANRjMQRccJ
	 /KWKjy4flF+mJ0Levi3PeugB/IEg0gYhwafT+GuTq4YEaQw/35ueD/N/jYyarvud3xjFc
	 KN+FtUwMKS2R24LlsZhtI45HThRLl0W5Q2xMtV9s+Uy3QeK+sFWDr5r4SLFJoFlyUxZ6u
	 69wg40yyBmk4jAnUrbv7Au2ytpbj+qDGn86JM04pgv8+4uK5RFVZvPeBW3N2eYA58bXs3
	 4bnfRu9kMC8ydlpSV1BKAlYyLnvJjhspLWG3kBg37TfraapIt+zVdhwg3NfB7eRtiwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194055;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uBKy3QA8FGToFXyX/LPosfjblEmQaV3O3KvTKH722f4=;
	b=FbRPtRjhfbBDyzE/q9b5jQruiFrug0v0FSh5MNMjFeAeI5UeToMGV/QdRGcavz4sdcqC
	 zWcY1tLXN0J1Y7hrj4hwOSZlG0BtkWIvT/eZloDgDyIOia3UDoaKCsgMlZGljdsX2qlQg
	 Uv84MPKipzMaWcGwb1GE8gFKwq/oTdEb62VpuUvqHjHW9NaCgqBN1NUiPesvRCG9WrCpY
	 viuHugUAhXXp0tjyXlSb3EKRffIcG2i7zKDPglEPT/KfsRJqXYwZ6O0rebtH2dePPId8a
	 vjF9Wvzl74D8MYK3/Jv0aiaMZI2kILkykSpG8mCYUdiCrvZ+7mRswUhiAm2brr40Sog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vs8O9cHi;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF53606A334;
	Sun, 13 Dec 2026 20:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF53606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vs8O9cHi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uB
	Ky3QA8FGToFXyX/LPosfjblEmQaV3O3KvTKH722f4=; b=Vs8O9cHilGKwMu/Jyc
	vY7BYLWEmsKD+yn9FZ6qB/xU6tT1OJi72PLPUZPnmFcgRPIfFwClG6MQmEH1xkKP
	/1LhMlqfMDptYlesAQi2DknBNNqIb73t/LnRmg+KgSYhkRHD2aQM3QRDLSfaqH+Q
	uOg8nmQXQr2DIsqHCncFhQqeg=
Received: from localhost (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDHM6MqAR9rjPdoLg--.18971S2;
	Mon, 14 Dec 2026 04:33:47 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] dt-bindings: display/msm: dsi-controller: allow runtime reparenting
Date: Mon, 14 Dec 2026 04:33:45 +0800
Message-ID: <20261213203345.26526-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:QCgvCgDHM6MqAR9rjPdoLg--.18971S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1fKw4xZrW8uFWUAFyUGFg_yoW8Aw4Dpa
	1fJr18Jw4DtF15Z3sYq3W8Cw4fGr95tF12yrnrX343Xan0y3W8J34jkrykWFZxJFWxZayf
	WF17Wr9FgF97ZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUbTmhUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gvs8WsfASvnRwAA3C

The DSI hosts on sm8550, sm8650 and sar2130p take the PHY PLL clocks and
the DISPCC byte and pixel source clocks now, and reparent the source
clocks themselves after the PHY has been enabled.  Update the binding:
these compatibles have ten clocks and no longer require the
assigned-clock-parents properties.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 .../display/msm/dsi-controller-main.yaml      | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
index e4fd1cbbd..4b02b4628 100644
--- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
@@ -347,7 +347,6 @@ allOf:
               - qcom,milos-dsi-ctrl
               - qcom,msm8998-dsi-ctrl
               - qcom,sa8775p-dsi-ctrl
-              - qcom,sar2130p-dsi-ctrl
               - qcom,sc7180-dsi-ctrl
               - qcom,sc7280-dsi-ctrl
               - qcom,sc8180x-dsi-ctrl
@@ -362,8 +361,6 @@ allOf:
               - qcom,sm8250-dsi-ctrl
               - qcom,sm8350-dsi-ctrl
               - qcom,sm8450-dsi-ctrl
-              - qcom,sm8550-dsi-ctrl
-              - qcom,sm8650-dsi-ctrl
     then:
       properties:
         clocks:
@@ -381,6 +378,32 @@ allOf:
         - assigned-clocks
         - assigned-clock-parents
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sar2130p-dsi-ctrl
+              - qcom,sm8550-dsi-ctrl
+              - qcom,sm8650-dsi-ctrl
+    then:
+      properties:
+        clocks:
+          minItems: 10
+          maxItems: 10
+        clock-names:
+          items:
+            - const: byte
+            - const: byte_intf
+            - const: pixel
+            - const: core
+            - const: iface
+            - const: bus
+            - const: dsi_pll_pixel
+            - const: dsi_pll_byte
+            - const: byte_src
+            - const: pixel_src
+
   - if:
       properties:
         compatible:
-- 
2.56.1

