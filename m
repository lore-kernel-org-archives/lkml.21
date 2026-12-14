Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227960;
	b=PsXYX9yvqrXyVxu8yzMEBLugPLwo7lZkWLYAGAtci6qhOVkl2bGR7x/PWUitxHUZ+ip5
	 P+J4gSSSpOrgSbtXE5WGAJMq0HEu8D78FhB9kbiABVgSrtT+UEhjrjhlOga4OmFdrKzT+
	 fy9gdwMeOuZYCQvMsM9dS37TvR8A7vfb3XKBRek6wtw/0uQW9irSbYp6106ud2n7nnyBk
	 DUz39v4m773eWu2X4txlxdi2zVarzkrlS2A8Az7e+3jiRDsQl2mD6MK9MGzQwlrPwxJSY
	 xbnoW++Oi124+H9oUW7qLnlllIiz89cZbuFh4y98HhwjL1eahkofG+pT8ZdSGxc6THQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=RijVkI5wSGgK5N/p1bD6n2LBEofH0e3sE4K97fgKrNDRuNDENVlJ7wf4oUo/JMFoRUfB
	 pP0ic2mdMZmb8DiG+hhO7g8DlEWDHWyZYUDJBWYOtq36/6XnhldneZRPdHPafWHlydbVT
	 9Hb1lHTRpN53Na7dUIWfsSX7E1Q9Ko/zSpKk61KKAIyibYqBGqdSHBUKi40i9giokvUr3
	 vSRnL8QP/ZsB17u7eI3YkZOwP+GRg3ZJ1Q04+2XI8uyEraIvAKyHNCgQdQ9VOtjND0d8r
	 Uxwi+BvwMcNm4ty0AQELL/Z/6HqrtjY6yqZClHJVePmGZj6U0mlFSErJn1sJDaUjNYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMZGmQmG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5402606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMZGmQmG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797227960;
	b=T4jzaGo2mPifON33727V1tPdktz2PA3dqEucbUdnNdpZhsUnx6wecv50mzWQ+wIV5KK8
	 Kr5fREesVCtE8bklQLIUPNVB/O5dfk8eN5DX0IdVIXzAAf6N0di/JcW2QtygLh2jL3/qj
	 CFKDG/Impl0Q6jVfHNGu1baBgjwt9ditBXJVi4OCvc4dHntF9HDn+789/Z8QiiMZRUS+a
	 ZYdGhjPtYaIiaGwafz5N9eQ9XMEVhjdvFraot8l88TFvdydQk20QP3WpZ3mFFLjELwg3s
	 WH9yqxaVuEWedqXU447Saqodc6V8vxMNWRvbWexZxysmp0/3PTMpr4G6FlF/dSeUMKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797227960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=OWpFG6NJLYC56fBTC7mIRn72RvUJSfHQrvoqqTV6g0d5lg9Ro0cbRRqZgDgzHXf50jwk
	 pMJSPxgvg5hxKSl8fp4rpF4SzT8J6/ijrQcHzUikWA9/jup4v+OBtXb1JnkBR5PjcHueQ
	 xlHrPH5ZX2mLrxEQukNxU9mJrLO6zhCkK33PAV55GmPBuIoE1DLMfWSfIzlLlBkkGvQun
	 SlMhAyRE2jTkQtI4r/p5rIpYk9daEtVpcA6jIYl0GOFr4i5ca0CR0/f6+9lQh7mJ6Wa7w
	 SQEgU+HW0/3DacxjgYjqaoIbYggaLL/yGzNxuXJJ/wg0Z8K8Z1ypv+eigHvz22u876Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C403F1F01566;
	Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227960;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lMZGmQmGj4mQgJ8UgrgB+0KyjcErRSo6BZQ9Gc2yXdDVFqF4rY7JjO/sOBlAuMKtC
	 JlzhZ/c6yzoN884xCnOvbehhWkuwGk2A1CwY/KOloYrsHZDL1rM5spnvs2VeJ/ZX0R
	 FkSTCMgVivj1j+JSyq9dbv8fFjQQqkTMcv3nHnBs/OC3v+dw5QmKFYj/XvFvJhJXaA
	 lHGj3XicMFXbeyOMh20rjZclQJnpWgZSeLhJs6SVL8nw1topCJQJMoMsjnS9UXCZFz
	 MO5ypsJ4N7HkO3w9LHu0VV7qdQ3xDBWsSakZRoEz1IgCC3eacOaf8Okcgsf0nQr8vV
	 qXAjzsARuykXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D381539A0;
	Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 13:59:10 +0800
Subject: [PATCH v10 4/7] dt-bindings: display/msm: dsi-controller: allow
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
Message-Id: <20261214-rcg-v7-v10-4-72ee59d0d5c1@163.com>
References: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
In-Reply-To: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227956; l=3036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=osEsljddmLZVOafRj+KaQGwxCEDU6+kUndRGIuEA2Sw=;
 b=XgIGRPpVEWoI7R+mhbdx8j/0HjkmkGI0LmhFdKHRRRQzdhqcSlfzhepnS3kkCvhc7r1mLy1ld
 vn49GCUOiToDRxHMbmzD3hl6f5ScJfaZIma+zkIuR3UBXa0QbMl5dLV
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


