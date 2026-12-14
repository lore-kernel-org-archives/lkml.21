Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211269;
	b=kLj8FG7kGC6e2sNMTSTOHd6oUkxAIf+bt49ILJZ7Z0iyimjWTXziWynlPi+PmY7OVQDP
	 ibqPEgP2cnm6Jb2Tx0qxPFZaEgYIpuddpXL5rrD+3RqGU4VqHQFZy0dZuwqAjWwmlYZ9G
	 By5pPJoa1rpiA5kmUOYRa0a88ytqa3K/VFfuj0EZo9C8KtlFil0Ej+mTvjvSCSwp68YVx
	 eddblcyMeN0ZvcSAyMdrSTBkIA8oa74lewetjDS1EFnS3Wbann9o6Odf4A7I//qGsXkb+
	 vtfsJOnfjRWaX59BvDSuA+urWPuxToClSW5K5gMesQ3Ya+o8pp8UuSFxS4JR7MXBEww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211269;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=oJsys/ZSy1G47YO7RMOX+tMxBXZNpFQqPRZ3h5N1Ues6iwPwUYFmNNJDx+N+Qv8sCTtQ
	 ybqOKOinPaZh9nOnXTWjMLGz8PmjOTM/0C4LIhTPhCKIpo+RPGWAaei8JflsL4Bhe5Xhg
	 agh1Jsm/PO2woPK2gzkMjrJ0MJCTSIYewUp8uCDC4NwBNeZxPeUKqbttBtPRz4jkMY32A
	 vJq7De2+wNSpaFIheczBNQMtyxNrEUOEF6LpiMDvpE1qmRethg2HHSHQr7x/dQ2ApPWms
	 VyteCF9vNtX0bwo3cOy5hb/H18wCInUB3jDMH+mlQz0GzaT9DYUJYFDxtzXSZ3rwjMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUqOU7GM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449DD606A696
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUqOU7GM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797211268;
	b=baxcu8hEhkaAuQ7PXYz0VTpnuIclcoObTkYhLuvEiyelElCh7aPDoCSEpWmABJ70Id4A
	 LBTULakYwgpCAAiEj8jXe5N7GtKGPf9k6lS1EOFIOh+4379H50fz/HsLzUfaE5mA4qZwe
	 kqn/m2O7mU9c6KNQTFKwZmA7h5Y6RqG0WJmA2QAXgNLhOckMpJpwN91G/b8bnefly4Xc6
	 MfYjdwigKSx2GL4FNmaBVSctFZBfjtkTdm2jF7hDci+XeiDYv+gkUUC3Rq5LN6JIgEThK
	 M4RkygilT7CjkA81izuzTtV00bNZMAJZHXvVbUlsZNGVRivXBQo2QkpnAiONyJP8IXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=o9hvW/ExO9L+nymlZnlftfNgNNnU/FW6Hdsqsd3pks4w63uXON34UthBFDneqDVIDKVG
	 j/QO6JhMTyQf7DH/frWzIfUu6auRw/aiJZOgPetLYtZ8lhGdAUO0OM3mv/bhYiJL9XPAT
	 yjO/DVdXtCq9Fwp6C55HPPLK6i9+c9ZOFffQDcD0JqlWVed2PxNC2jfATGn0IeKWsQR+o
	 d6627gghiXaE5SQpjt504mil/JBYKVaaeBkbLRAyzNPdvIIV6/We/iA4rzePvmuQGM85s
	 ZCtf8XMsU1K6o/4qbhlHhjHfBWcZ6zrLugtSavtlvrIA7UhOiURADp8ih7oXEuJVP3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC7721F0156A;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211268;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MUqOU7GMpLEaAeVTHrAYrW1K2gJzkb9ZAJsvmHHnFlmPVibCxB7FpuSUl1zpJknk0
	 kEqU+MRZhLNPNz1u+GK5zJSnS0LvNtKvnKHSPtzPP781d3idxudWPtMkM3I6KBk0kd
	 gXcYLc9wKzuqhg8yH16BUSSKp8uTO6M4/eydMDkgZIzV70NA+sITzKDQjFFF8UaD8Y
	 G7fuuPWjxObK74yfLPgyaE3MO0puU+jVRGdnAPBKdyswq6c2xftTq8LkQ0DtcqSyPU
	 lE959VQYHxEJUpj5cHpqj1yc/Ut/nf6wbKo1KQxNnzhTvJ+v4q+RKOdsp7SeVjnvIG
	 iuVlkViBG74ag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 466B953830;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 09:21:04 +0800
Subject: [PATCH v8 3/6] dt-bindings: display/msm: dsi-controller: allow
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
Message-Id: <20261214-rcg-v7-v8-3-a404ce074255@163.com>
References: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
In-Reply-To: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797211264; l=3036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=osEsljddmLZVOafRj+KaQGwxCEDU6+kUndRGIuEA2Sw=;
 b=pSX87MZaSL3B3RhW9UNMx0LmRAu16nbm1kmU03XvKIQQQKgsHHru3B5lm47CfKySZVnW56J8w
 955zWhs+WXDCN127FE03elN4VbSDfzhj80AzpkFdq4n0pTkfRf/4+RY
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


