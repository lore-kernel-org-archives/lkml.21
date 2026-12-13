Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199080;
	b=YCzt/pD5kfyT4GoyH3GszBX+OVGTBDcnZ0vfhL/xJr4zgtzdAcHXN9TqKEwOhN92juic
	 KWSItgEo3VvzySIp7IT/V4pnZHNTVhqAhVnovdY3b8XCIrQKNv//mPk/vrJHU3Whb71l8
	 3pxbrZ8hP/W3zGXXxoQb6sRNasqa8rlAE9miaxzoXnLqgMhpXBl0xiaZQu7HQ3LQ+XYyr
	 Qj/N9ApPypWlK/8J9uTy8io6RV3FhSVApQC4dTruOODw0DHtSAU9PsojlI3q86rqMhddS
	 Xa4rl0JfJ7sScYqHkDWLL8Ap42acxwyJn2XbJxvcdeQIQRJ1rl+gBoauhrgH4hqcQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199080;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xUvrkTSEladMZpgllogwd/ZzyvVpXzHdP9ta6IghtG0=;
	b=EWygkM65mBEUCNfbAA9v7t3KM/y5oY9+28xAWbLMwv01mNNIajSyOiGInOAcM4yjYyHJ
	 A6ywvhyf5gclrILgSREFczH87eXpbD1UuPsXXyJZKnbngcAo1u4nMnkUf8YITZyHsKkVa
	 EdhyrKeK/e36Oi67z17N3ej02JgKFVMnTce2x4I5yq6xDZW2gzeI0H1xc+U2WDMXNF3u2
	 zbVspUzRT35+SRM37sS0+VQpAET2DmN8tAtJKDiBBU27U4O2nGv8sTgimQSVIolenM/Cs
	 1zC9J2sIj0lsVcdLQhNj6KSCqiy7ksrLkuEA/cSpEj/AG16n3LJ7ln59LN3f4uTAgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mPKoAYxN;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3CF606A327;
	Sun, 13 Dec 2026 21:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3CF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mPKoAYxN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=xU
	vrkTSEladMZpgllogwd/ZzyvVpXzHdP9ta6IghtG0=; b=mPKoAYxNv59VJGuhvQ
	R0cPOCLpz94qqo05wOxp/2v6C+gFoulqKR5qi0Yg5RnmlHuCgp7vwtuF/O4Of16E
	GlBYrhfNx2Gyo/bxvfqI9JWqkVMQ0j5H6jHl2zy7XkehisG6rcIq9td/wh7EMXK1
	IwxMPRdeKGplP0/nG5NG+bPts=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAnBBDLFB9rej73OQ--.39815S2;
	Mon, 14 Dec 2026 05:57:32 +0800 (CST)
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
Subject: [PATCH v4] dt-bindings: display/msm: dsi-controller: allow runtime reparenting
Date: Mon, 14 Dec 2026 05:57:30 +0800
Message-ID: <20261213215730.31385-1-zy349931@163.com>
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
X-CM-TRANSID:_____wAnBBDLFB9rej73OQ--.39815S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw18tw1xZr4UKFW7uF4rXwb_yoW8Kr1Upa
	nxJFyrJw4Utr13Z3s5t3WkAw4Skrn5tF12yr17X3y3XanYy3W8Xa4ak3s5Way3JFWIvayf
	WF13Wr9FgF97ZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU1wZwUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6Qza32sfFMzTqQAA32

The DSI hosts on sm8550, sm8650 and sar2130p can take the DISPCC byte and
pixel source clocks plus the PHY PLL clocks, and reparent the source
clocks once the PHY has been enabled.  Add those clocks as optional
clocks for these compatibles.

Both forms stay valid: the legacy six-clock form with
assigned-clock-parents, and the new ten-clock form which does not need
them.  The clocks property accepts exactly one of the two counts, so a
partial list is rejected.

The assigned-clocks description still applies to the legacy form, so it
is left unchanged.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 .../display/msm/dsi-controller-main.yaml      | 45 +++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
index e4fd1cbbd..ab39e4c51 100644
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
@@ -381,6 +378,48 @@ allOf:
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
+      oneOf:
+        - properties:
+            clocks:
+              minItems: 6
+              maxItems: 6
+            clock-names:
+              items:
+                - const: byte
+                - const: byte_intf
+                - const: pixel
+                - const: core
+                - const: iface
+                - const: bus
+          required:
+            - assigned-clocks
+            - assigned-clock-parents
+        - properties:
+            clocks:
+              minItems: 10
+              maxItems: 10
+            clock-names:
+              items:
+                - const: byte
+                - const: byte_intf
+                - const: pixel
+                - const: core
+                - const: iface
+                - const: bus
+                - const: dsi_pll_pixel
+                - const: dsi_pll_byte
+                - const: byte_src
+                - const: pixel_src
+
   - if:
       properties:
         compatible:
-- 
2.56.1

