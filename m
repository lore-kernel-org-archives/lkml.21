Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209397;
	b=gqOJspVkWe3nlHxLIxI/dH4QbAoQVAzH4m00gtgru5qKKTZGMgtNyfsgr7GzaJtwE63U
	 pH9/Nj8fluaE9B5DzMt59UQHvs/ZNLmzvJ85MRCSXqZ+Y3l5u2FCJq9E4/opgjBKHVf6n
	 F0SWn2jjRTfo5khk1zOHg9xyeCy/vyLcI/hmKSQoi0jGJaSpfzJ9UyLIr+Ht3Bz/CLzCw
	 DEwFi149T3siXZWTB1msbh44Y4SapZwofpKGj2qQB2gXjcRncW7FxjrHLD4+RDYfP8NOj
	 Gqm+cltkOQcLoidtScdT5NGxGhqkQecBXBUv2B2XdQGYB29Z5Jw4bOfW4jIVp74axMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209397;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=uzF0IZUlgwRNONb2uElff3FrM1CBK2FDD3Vqd7JrwqXQKYY6S26h7qroaZq5D9T8m2j7
	 3DtaUzpdV5wKm3etsu5icCfkfws54A9Gd92Ket7YZbWTc7M6e07lsMKT1ccUE3GqmSVXD
	 vhrBo3JiFGw+j1Pez3poGlYdu+dQtzeC4rpkhxlEZ6E2tDZdYAJhTHGMi2wDe92c6TeAn
	 M7DU50GTR0QBUKAmKdnINlmPwMI7lcGvgr6uMWzjqcy4St4ni0Xpj46crSzmJ+I4ELqca
	 7U+dzgGtlls4TbiffBDzvXIOQ6B0dBIbqWA3VfvsuRIdcJ+plAg3hWkF0fSFDiFxYNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhIrhy+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A558606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhIrhy+c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209397;
	b=UIlWhTOoRnyGNS159CmlN2mfheZ1hMmF1Z+0aFn2iCnLnUjl0++UmSCSs7JnDRTKMDQN
	 M8bzmnuW2AAiCxPuxC7APQH+D43Svlkq6pzk7UlmcMfoXpUZ5yk5Lt0FM2HVWjzDKysQ/
	 UPcJswxb1JrPxDCx49lm3woEcCFFeVcmvT/nQApAGDNTGv4Tw5aSRNxhLBokXVQpiWfAJ
	 gAypctMY+ZPNjF9AaRDv2BPeC7fq4JOlBXAmmxwmgEeXD3XoQojbOpWytol9j05BMUpU5
	 3dtkYv+L4JiDBCmoxwdFm15PSZdxewz3/2czU/x7c2tbkztkPGaUky0bCstLvBj5t1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209397;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=nhRWCQ1W3WrNMhcVUeONDRstdRacrrFk/fDudTWjblgpDGDc/zk//zQczWWyE1jmGu1y
	 V2gtXZOtD81KowaDdhOYY0umNFAZOou3RxBlZPjg2peo/v5jC1PJOkYZoEr7sJcflU7jC
	 sMk0da/1TzjbvqokUu1sn3DCqLAYLbxq33PsoWJ2jMe63jQt7OO13kcE45NQ2gH83EjQy
	 njkem/yObBQ2XWcTi8V0g60hS2V5QLTQP9Xry+ah7Pj764NpgioLIZivpivO4p3M+ZEP5
	 lT8zUThsVqDtSEzYGIQ1Op8ZWIHsSl99xghP/sD7zmrGsY5+TaXL9Byrxm+NGer1KzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DBF81F01566;
	Mon, 14 Dec 2026 00:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209397;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OhIrhy+c7PqUPFgeFP8qBvQVRYluD6VMZMOBJdfRSy7j8Qwc64RdYbdR51qyKpXox
	 6avM4btpHHRcXIqSnhJbFDb6ABWIEh1ihHqrqYX1FYIqeXojG+YeBbyKJrv3rfxyI/
	 oUyEdWkyALKX8wgFG8tvzUX975tHSNNZMafgtpUOUnqj3KC34LsgbUP05CBXxieii3
	 hHd1/E6gfsZOWR+pVSqzHPNKX+7cpynZaKRAEXUsGHC9pEe9gMA94PMUpl+jN40IWD
	 DUQrTuJRJvzB0pH/55150ZlHSKyvQK0cv5xToxJZhGe9f5Cgi/51bqqT3TJCtvVX0n
	 L3AvSBQFs8PtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1CB2537FB;
	Mon, 14 Dec 2026 00:49:55 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 08:49:54 +0800
Subject: [PATCH v7 3/6] dt-bindings: display/msm: dsi-controller: allow
 runtime reparenting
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
Message-Id: <20261214-rcg-v7-v7-3-b9e0a38adbf9@163.com>
References: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
In-Reply-To: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209393; l=3036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=osEsljddmLZVOafRj+KaQGwxCEDU6+kUndRGIuEA2Sw=;
 b=Ho35UzlUTc07R3jyWEAg2W9TG5Zk7FRUactu2P8Po4taGvy98BtKJeCCQ1d55z+VgzvR9+ODF
 8sQ/j1jcYOvD7E3rk4bhKQpaZ/KJicMkqwlHIpUGe1IhapA0Gu/rTe3
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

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
 .../bindings/display/msm/dsi-controller-main.yaml  | 45 ++++++++++++++++++++--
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


