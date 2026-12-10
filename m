Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932475;
	b=4Vvd9TEWjbHBYPy7QfLe3wHsbTLz2ateNqNiKq4N7bruah2trwqNw3Od74Il6MvTvYG5
	 wYaL5/roj/RTyBWBr1dGeriI2g0P7KDKj61rqMKUgulBwOkKppUZxUJlWfXP/g0Zz3n/x
	 UHQbQ6oRYo175rgGTtknhnFtY/tluxwhYVXNVPW5QAzZDliQoink5wIwtUIddxRnmEaaK
	 IL86NeA+exH01pa7nLhGP1co01CP3Q/m0Bx7vt7ua77T7A+/slO7U9SyBA74QM04K5EfL
	 x03Dg3WQkz7fX6K9um1LE62I012XxPxtkmmuGB/7dqUBdGCgrkqyESe9zDvictcsPhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=keHTW1Fuu++zV4kfTTwxWY9jhM2Os3llv58DtBvkto8=;
	b=G97ERMnVXffzKa2MtGK4OxtxFVX6dPhfnuOVRymv/v2TwvBgnkGfmaBiu5Vm8tn6W8fT
	 XZsDrl67oyqP2b9izCA6JAa3hkEV41GHj9LxyITlYlaQYKxDhJ1SQFCMF8tuceFniHjD0
	 Svq5gzsmek9fXgUL9wzJAAgwqz4ze103wCVc+9Rlx+IK/nyMg7KQRV/5BjofCEhr0EbL9
	 Sa9yIQGMvW5UhjDTsZ6ROGRkHNp8tTFhR+5UVafEh4F76y6FVH/8qaIcgpW02pvDsmJ3p
	 WJfW83VJeHFnNfKG2aHa0QOFnPsOXWyMDkx6sqoqmIzuI6y8YFjiaJs1CdDSlVZE4+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQgEg4Ql;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD14B606A32E;
	Thu, 10 Dec 2026 19:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQgEg4Ql
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796932475;
	b=XeqRldL6rmOAL01In+RnugaGjfoGZkvHdgYa4jLmtjbgQ/kDXWwOeDmxrbkH/TSwb39y
	 o//e913g9AJf7X3sUa491BJkWS4nCwsKSt0nMJICrgzFfWirhtJ0Paf+ZKvwIREOYWPN1
	 Yemxe6666qSoGfZxmW/K1iKZxLj4610DwATmj2HRF3jgds37IINXsTUV2foQ+GHV1gy53
	 sm5fn46gXEzw11PT7KTwtq+vsC2a3VE8fW2O4N0dFF83YjUJW131Jq/YiRWaMvEZ2pv5M
	 AMlg/uYYOJbMbcn2r6zNA1Bf6WxKZZSd8nCYuLLJrgHSXSUFjZZL4sPucKpgnNw+ULA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=keHTW1Fuu++zV4kfTTwxWY9jhM2Os3llv58DtBvkto8=;
	b=nj2k9zFmXe9gzxL3tuI8shVbdF+E06nluSLBesLKz4CTJpqiVG5iFC4iLQTQ93t0WVMa
	 i7MDhHj5SkVaqed7WOdeU3T0ZoUhNbcIWCp7r1IxfCBoZPqtMBCQL5CgjVudWbN7OU2Kt
	 7pu1DQA5L08eodDkx5PvtgHOieFQsRqF9wsyucg1MyZh4YezvctibKTNqu2Nppy/wRaGO
	 C5Ccw+9Uw3t44ivb7/syL0oSCvRlNCycbpBcUBeANf+Jiigrhbtcq0C9lhJR+sNprj2n0
	 ycBGizVUWEnODExWEtn6m1s3+XB07uQi14uMR/ZJZBOgTFqg85WHDBhfZqIqKSOL35g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C233C1F00A12;
	Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932475;
	bh=keHTW1Fuu++zV4kfTTwxWY9jhM2Os3llv58DtBvkto8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CQgEg4QlsVsrdnYI3dbxbYwhQAbMhSYmlrTh2HkFFnMzyS8GDw1PVBdY3+wSUgPJu
	 k3Pz9E9M1z3YQQpTY2jTwuntgtD4+gou7XzMvdjTLK6ZgSvaWYb52SULpZRicsO5+C
	 Ue4bnj0HxjuIB/ycHIR8iNWEwNQXRWyqXUd1TNj8IVaXBGEGAccYL+jPf0WEHpwbwU
	 UXRG3bQv+Aiuhmae5snvxCVmpA0SOApq8cN39KFo6xe9wGP3Nvt9btYQnGXHO0t5hV
	 /vIEuG7O47YAfmnDxsU/ohtmfUswKsoNwFsTFMKjlYJus3YWLP2ATxGLnsIzSvT05p
	 /mxoMWmlwNIrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 533D8522A8;
	Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 22:54:34 +0300
Subject: [PATCH RFC 2/3] dt-bindings: display: Describe the Securifi
 Almond+ LCD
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
Message-Id: <20261210-b4-almondplus-drm-gpio-rfc-v1-2-fe9a4d2abd2f@gmail.com>
References: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
In-Reply-To: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796932472; l=3312;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=XJmV6RAEZHWhVZeA8RhgIV/ejLsUzCPuOgqq/qLnFBc=;
 b=AOYI/AZSwCrKNBmIDoVQ1wGAhGG0CXwLgXRZ8MYH7bt6tbANTN6PZCEQeG2E1VZTtJDToqrw2
 +nRFPkIqBxyDfXDn/ckctI+DA6bl8PfQzumyopre8jWpnyZqGUghs8h
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the 16-bit 8080-style GPIO bus, panel controls and backlight
of the ILI9488-based 480x320 display on the Almond+ router.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../display/panel/securifi,almondplus-panel.yaml   | 90 ++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/securifi,almondplus-panel.yaml b/Documentation/devicetree/bindings/display/panel/securifi,almondplus-panel.yaml
new file mode 100644
index 000000000000..383f36d7b84e
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/securifi,almondplus-panel.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/securifi,almondplus-panel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Securifi Almond+ LCD panel
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The Securifi Almond+ router has a 480 by 320 ILI9488-based LCD connected
+  to the Cortina GPIO controller by a 16-bit Intel 8080 style parallel bus.
+  Command and parameter transfers use D0 through D7. Pixel transfers
+  use all 16 lines.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: securifi,almondplus-panel
+
+  backlight: true
+
+  cs-gpios:
+    description: Active-low chip select.
+    maxItems: 1
+
+  data-gpios:
+    description: Parallel data lines ordered from D0 to D15.
+    minItems: 16
+    maxItems: 16
+
+  dc-gpios:
+    description: High for data and low for commands.
+    maxItems: 1
+
+  rd-gpios:
+    description: Active-low read strobe.
+    maxItems: 1
+
+  reset-gpios: true
+
+  wr-gpios:
+    description: Active-low write strobe.
+    maxItems: 1
+
+required:
+  - compatible
+  - backlight
+  - cs-gpios
+  - data-gpios
+  - dc-gpios
+  - rd-gpios
+  - reset-gpios
+  - wr-gpios
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    panel {
+        compatible = "securifi,almondplus-panel";
+        backlight = <&backlight>;
+        cs-gpios = <&gpio4 21 GPIO_ACTIVE_LOW>;
+        data-gpios = <&gpio4 0 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 1 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 2 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 3 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 4 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 5 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 6 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 7 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 8 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 9 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 10 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 11 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 12 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 13 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 14 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 15 GPIO_ACTIVE_HIGH>;
+        dc-gpios = <&gpio4 22 GPIO_ACTIVE_HIGH>;
+        rd-gpios = <&gpio4 23 GPIO_ACTIVE_LOW>;
+        reset-gpios = <&gpio4 20 GPIO_ACTIVE_LOW>;
+        wr-gpios = <&gpio4 18 GPIO_ACTIVE_LOW>;
+    };

-- 
2.53.0


