Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695075;
	b=yoEaJNCFOfIT8ymNwu9zmLBgFOhTCRAOlLamFGhemLntzzy2+CIwe17Vutv+njW8VCkp
	 D88I9TNtCjNQXaqV7iEM4rX2Z51zArIr3wbERurrBKCR5WM0LO5gZdY8Rc5h3iRMa69YB
	 dnmQQVLaSQy+WjVoHatIn6I9idcHKuiy1RfeeO1OwkIXc2YYCSr8TN1k1arSTtt3YMHGb
	 3QHu1l5mHaBG21fgyiAYZ8TBJYIe8MbR6hZbNiYoyop8ShZbeQmGc9VaHzceE9PUGLUvL
	 BrQWtYroQ79nG5fruzlnaO26Sc6YtZdSfxWyAW9PV0N+XVcz/cM/ifnvFB4q43wtelQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695075;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5SIbCKLbo1w8YGh5oVXw76cVvhxNyrnILNLSA5WrO0o=;
	b=cjkWYXO7m2T1MGsG9a3Zf/IFXntiwgNwSY0jtdsv2qhxJYmv1LP4BRSJOxseUao+7lkQ
	 BnDOgLHIu+Bk/SlCiZeV6sGvaGFZyZ1TD+T+sAURh8AJtBbPHrFRvSVmICvBCFIrEXwK6
	 7lZBuxURjiJLnJGsPAiwtV3ZrUnY43j5CgfIOuZbVrjFSD6Qb/pxJ+OO8bkGk8cui8YPj
	 fqjiQhCuxl1ZMMp/dsNgcHhvOwTNB5L6YMTFr8np94Ts7NooeDVOafh5wAX01Nu+JSlsn
	 tdPAYgmnW2ICOyLQYZMbFli8oKRcJHU50PwpkPhQDqCnXn8svYwE1bNI7TEDN1AO4nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF930606A684;
	Tue,  8 Dec 2026 01:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF930606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Tue, 8 Dec
 2026 09:57:44 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 8 Dec 2026 09:57:44 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Date: Tue, 8 Dec 2026 09:57:45 +0800
Subject: [PATCH RESEND net-next v7 2/7] dt-bindings: net: ftgmac100: Add
 AST2700 compatible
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
Message-ID: <20261208-support_ast2700-v7-2-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
In-Reply-To: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Po-Yu Chuang
	<ratbert@faraday-tech.com>, Eric Dumazet <edumazet@kernel.org>, "Heiner
 Kallweit" <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "Eric
 Dumazet" <edumazet@kernel.org>
CC: <netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Jacky Chou <jacky_chou@aspeedtech.com>,
	"Conor Dooley" <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796695064; l=2882;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=z/jDVnt1v+IO45QABPbJWPByU6w41vsX/US31ZBKHIw=;
 b=ljVL3RFRoIdtQK6EI8850HNjmvOWXeES2TCCwnvZHNe4tug/BDbIoTQQFaVWZq0n/BNnve+7D
 8udBW3IlNHICBnPyRl2gS9EY6wOu6RuZoh7KENlW5eabzZTvuppl5p1
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=

Add AST2700 to the FTGMAC100 compatible list and document that its
RMII RCLK gate matches the earlier Aspeed SoCs. Allow the reset line
for AST2700 as it follows the same reset requirements as AST2600.

Require exactly one of "phy-mode" or "use-ncsi" in the device tree
when the AST2700 compatible is used. The driver only enforces
"phy-mode" when NC-SI is not in use: ftgmac100_probe_dt() takes the
NC-SI path before ftgmac100_mii_probe(), where the AST2700 phy-mode
check lives, is ever reached. Requiring "phy-mode" unconditionally
would have rejected the valid use-ncsi configuration shown in this
file's own first example.

Add aspeed,ast2700-mac as a standalone compatible, consistent with
the other Aspeed compatibles.

Extend the per-compatible clocks/clock-names validation to also cover
AST2700, since it shares the same one-or-two-clock layout as
AST2500/2600.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
 .../devicetree/bindings/net/faraday,ftgmac100.yaml      | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
index 9d352e3686aa..95f4993939cf 100644
--- a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
+++ b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
@@ -16,6 +16,7 @@ properties:
       - aspeed,ast2400-mac
       - aspeed,ast2500-mac
       - aspeed,ast2600-mac
+      - aspeed,ast2700-mac
 
   reg:
     maxItems: 1
@@ -27,7 +28,7 @@ properties:
     minItems: 1
     items:
       - description: MAC IP clock
-      - description: RMII RCLK gate for AST2500/2600
+      - description: RMII RCLK gate for AST2500/2600/2700
 
   resets:
     maxItems: 1
@@ -79,12 +80,24 @@ allOf:
           contains:
             enum:
               - aspeed,ast2600-mac
+              - aspeed,ast2700-mac
     then:
       properties:
         resets: true
     else:
       properties:
         resets: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: aspeed,ast2700-mac
+    then:
+      oneOf:
+        - required:
+            - phy-mode
+        - required:
+            - use-ncsi
   - if:
       properties:
         compatible:
@@ -105,6 +118,7 @@ allOf:
             enum:
               - aspeed,ast2500-mac
               - aspeed,ast2600-mac
+              - aspeed,ast2700-mac
     then:
       properties:
         clocks:
@@ -124,6 +138,7 @@ allOf:
                 - aspeed,ast2400-mac
                 - aspeed,ast2500-mac
                 - aspeed,ast2600-mac
+                - aspeed,ast2700-mac
     then:
       properties:
         clocks: false

-- 
2.34.1

