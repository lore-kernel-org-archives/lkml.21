Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798478977;
	b=qxMzl0gUWY/9NLzSztHfGwjlNC0r+lIcr3UK2kMB8E+GXGpaPb+EOyDwXoQ9knU9G+Bi
	 +tyGksVjpKQGJkUC5zqZeZwQ/FICOAZm8yussz4X7y233FE2GbKClzhquDit0TGXDcBpU
	 W5VZHaNbetod79H9uUZEHUDRhq7BgLixA4+SQP56an0e/hmO+FDGPxlZsvUkMiFKM2WLp
	 /WC+9FSUlRspNNBgXgCaX0eu9pniYxFTG8r9IzWFXFDCtx+MkqXypsI9jIqVu3u+MEGLn
	 Qyez8tX36p1nh8Zmz6+0gaDwbBzK01dMxQXLtAIbKOVCbxox2oZY/hGT7WDN5PbUgKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478977;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o/hvgD/Yu4OUdOLPJ/PUiFTtm+hI9tMKaphmwbLoFJA=;
	b=01pvbfrjcJ4HRIdKs3E5yr7RBlMWKdy1KBvXxnr9ppMNXkv4FMcDrEy66lpC4Ty18iBk
	 XigeB3KzUqhd7FOFMpwxXCBoN0pMqtEsws2qCPgrIlxTAmaaqTnaqu9yNb+pIt/2bZRQv
	 sBh0gnLHTJV09b2p/cPHlWC+V+GMedhc9hHNnhHnjs4k2j9P1nEgLxdia1dzxIdfVIL0W
	 zwkGJxl6gGxFLekZS9whh1POxEDmuTfrNtyzTimE/9+LhVWrqYAaFqtu5VE3V/1ag4FTr
	 Rls0LYCz+dvo0KciQyYfJaEk7pRLrUDQUPFV5Of6/xSZnMrDrCMdfqRxHuLeQpjBT2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKUM4AIf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B980606A31F;
	Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKUM4AIf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798478976;
	b=nPzqAK7MmPlQxahtO5QlEut9EYNH86gU1SMrILPavYQ8TD9Jv8TA8jluOocfUNZ/tXOy
	 hXcXirb2wFzrJCtz5cSkoVYdjRHPEwLmiINAXSRcgoI9SyM6tamHIyrAh5bZdXv4aoZf9
	 az9FxCOc6PYlBzv4eWy1/4yHp4Ltwhgkhuaki45voBV3zqWA9u52ds9CvhyZJvG4TEvFK
	 by35pAi3HemR9TX6OJ4B+aIQ5p4mot6CprZF6JArauCciBRrE5vhqU/kYnFXxpnG7vHt4
	 00+a/Nbjl76mO7vwLTr4mhzHlSFLUJ/xByHYWNOjDcmWQVHlGhZtzLhpQSZo7xUd76w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478976;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o/hvgD/Yu4OUdOLPJ/PUiFTtm+hI9tMKaphmwbLoFJA=;
	b=YL/lJ9sSJtv2bzA5Zsf9COmG+MBNDgWOTED17Tk/i3xWyL4c6yDPdQn7DYegOScLDzci
	 1RT0Cic4uw+wNEM1x0nUF0NhKkPBd26Bde7Csx53aKnr18L8nnmzyRmWcPKaGa9Cypf8S
	 2DTxYXtFzzfMedP9WZqFBjjyM0WzVBt9kjBNsGf9wwGYOFvx6/7yNKJh0GP+uawiigkME
	 B6/4c7XbFCvhpPtFXZk9Eekhjdi9hAPuJ/lnQfZ+yqMC6M84TQCuz+KINSuPp0T956iYW
	 zXe2LKS1ZXtHYUZT1pgzvP+8Ckkx33kl/Hvbkce4fVMVGW/8j5haUeoNMX572VOyK5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A5941F000DA;
	Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478976;
	bh=o/hvgD/Yu4OUdOLPJ/PUiFTtm+hI9tMKaphmwbLoFJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AKUM4AIffI56Rfr8qIay/82VnsJvMH6Fjt3tZSL0lM9cAIelhAForOGMPDCbX3fwo
	 MXkEg3ewGfpiNevsls3qWqasHBAAP/N+aMo2hj/IecbST+AeJfGi5PZVo3NXeWYZ/V
	 LQMzuh2B2AF2XT+lX4CcIhuyuZV9A93ApZsCWfXScKkDUOYFT6L3edx5iIjatxhI6M
	 JPKhz6kGhMcWWpU1CzMIQUFmVRsWsdAe4iR5YZYKWETLoyYjr5VymqaaHp4P//kdtL
	 i9/RSXmJ9WyhkYq3GBHEnFBACPkmcq/AW5mJdZT41fEnpXSfX5Qo1BuhgamCF+2mbT
	 vzmEPtkM/+OPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C94FC58412;
	Mon, 28 Dec 2026 17:29:35 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:38 +0100
Subject: [PATCH v7 01/11] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Fix compatible matching in conditionals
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
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-1-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3578;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=zB7yeRWuO0tchvsy8bkqE1Sj20Tb20F0pOuCZUIdO/E=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnLK2nh3tuTlVh7NF/k261/L3/b9AjedRfHsUe53e5
 Vx5eDaio5SFQYyLQVZMkaV/ruWJd5ePnvm6Rz0FZg4rE8gQBi5OAZgIizIjw73/v5MieMtL29yL
 5M7tOf7q7t3ln+58VGjevyl3S/phEVlGhuPfKwTjC3+zzc8TjU8ymlPsI/8hUHA3b8UOvqz7+fp
 23AA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The conditional schemas select on "compatible" with a bare enum. On a
list such as:

  compatible = "amlogic,meson-gx-hhi-sysctrl", "syscon", "simple-mfd";

an enum applied to the whole array only matches single-entry lists, so
the if: blocks never match as intended and the per-variant constraints
are not applied reliably.

Wrap the enums in "contains" so that the conditions match on any entry
of the compatible list.

Doing so exposes the "phy" child node of "amlogic,meson-gx-hhi-sysctrl":
it was forbidden (phy: false), but some DT legitimately describe an
"amlogic,g12a-mipi-dphy-analog" PHY node under this system controller,
which resulted in dtbs_check warnings such as:

  system-controller@0 (amlogic,meson-gx-hhi-sysctrl): False schema does
  not allow {'compatible': ['amlogic,g12a-mipi-dphy-analog'],
  '#phy-cells': 0, ...}

Allow the phy child node for amlogic,meson-gx-hhi-sysctrl by referencing
the amlogic,g12a-mipi-dphy-analog binding instead of rejecting it.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Fixes: 4d023beb3998 ("dt-bindings: soc: amlogic: document System Control registers")
Fixes: 960a4140ade8 ("dt-bindings: soc: amlogic,meson-gx-hhi-sysctrl: Document the System Control registers found on early Meson SoC")
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 32 +++++++++++++---------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index f3a85c67ce8a..285edac4c082 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -40,8 +40,9 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-hhi-sysctrl
     then:
       properties:
         clock-controller:
@@ -53,9 +54,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-gx-hhi-sysctrl
-            - amlogic,meson-axg-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-gx-hhi-sysctrl
+              - amlogic,meson-axg-hhi-sysctrl
     then:
       properties:
         clock-controller:
@@ -67,9 +69,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-gx-ao-sysctrl
-            - amlogic,meson-axg-ao-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-gx-ao-sysctrl
+              - amlogic,meson-axg-ao-sysctrl
     then:
       properties:
         clock-controller:
@@ -81,17 +84,20 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-gx-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-gx-hhi-sysctrl
     then:
       properties:
-        phy: false
+        phy:
+          $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
 
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-axg-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-axg-hhi-sysctrl
     then:
       properties:
         phy:

-- 
2.56.1


