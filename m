Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222618;
	b=j9YTi2OH1HcevwHJaMWNaGxOX7Ob1V9BwL6S6H6fSqrbcTpw5ROJNYo91+BHq17I1hgW
	 Wm6lwqqYeh3JdhQeUWdA0gPDzjy1Az58Bg6OvFqyqWSkB5LCPA94YmgtJw76bQx5h3lW+
	 rlaKkJ4ceCX2HxWhQRk+ECUYgwR1OZXoyTswjzNR3dcThlfusSeuA/q3qg+fxApD8C8Sr
	 B8TsK3bz0MYi+fmAp22mZmxr/Fnq7tfmaTG4Y81BwjNEMwideximB9RUDM64vlU9bE0nR
	 cjDOs6Jfzwfr17tfahUP0aotXmtVPLjkbr+a3ThOWgLz0U4ayocD8fwcoghnPqGzyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
	b=X13lpglCGyxdTBTM0EsrtcdBrBrCDZRGK7nhZWeYNvnvG9aaetWND+B7ataRuF57rM+B
	 4G7hQmOzwz67enSHlxS+iXgaBMm2Ji1YyfoiF1ZVVPbJExmHKnDCEgM0x/+ewdYlVw3gS
	 y3j9yirFtD3XgagDip4bgBrrJXCKfsf9SGk+JVp/xBwekrX4Kv9w3oQs7T6GWNjE3M+T5
	 f6tKzAfDpvOeHAcRGo0110P5ns7r+kl/4twNhcvLIR7GEezd1Q9lNhpXjLTfHeRCDvrej
	 ninivCgwRXMC7TCNaeBfgdYAXb4TbhH6aWTXa4A1fVUxN9sY5Lu7VhAmdlmhyp4Arkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESamB4DY;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE74606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE74606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESamB4DY
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so8470416e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222617; x=1796827417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
        b=ESamB4DYfwUErwxoj3CsdR6/b+280C20yi4bgJlvuZjN8Dcxf+zT12KjHbMQV95oRI
         HckVvHrty4OjP8YlFHmcnJpAVAhFyxY9ub/C1Keka8OmhzR5OLVGC23+c2+nI0TTE90I
         2tGeoXzmPqohf1ST7ZU6+UEL/YJc5z/Y58tw9WhnzUsmvQAu7aQbrS7pmGwM4u6YBUT6
         m35cqMaybRQ+bP3a3KjToL0j5pgB9vccELlBIn4XSqiMdOAJrPu4sfPlO6/rgqeD3pBZ
         CZuvx4QzfCO4NcmC6ULRszj6N1t6l+n92Ub30eod2oiJ1dN7yKp7Q4oL2NpYgXeVjVDC
         fuWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222617; x=1796827417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2q5rZ2pLb/h6wjidkLZuid95ttDVJZA6ShD+OLAarM8=;
        b=PEa1lLuNelzZ+nDz30aYFg9HdJTRJtxOSIXEqnIWyfxYtcS/+e1fDZ+Lp/WGBoCWM/
         AX5mdzNUVcjOVoSbxAA9KSlJia87WqtccxViWfMx5J44yTU1cjyz/ZKc2h+NBUVMGpBs
         x5vGwMNPA+zRFfNTdGuZILSOD4kGb1YspoQ+l+DdddnK9c6ft/YpJHZ10nO3nxbN/i6N
         Mazypo299MS5X2ahDWDzrVh3Z1AvOpNc32OC/yaNN+aXVe1/YLeUVCEEI9GIvy8rQk0J
         ca9QiYt6SnbbEtF8ikvA5/xBt0I9n0aP4lAqdP57Ta0Ve7QBnia4kelp3p1mhHz1EZRm
         r8uA==
X-Forwarded-Encrypted: i=1; AL+hErGma5PubP0BXVE6DvihiV/Psy75TzL+/t/oZjYQnNpOkqqZwYsxQaDHgtH7H7h6KxDbywDfy3/3zQhL3WY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x/MYNytlEOjoovuoBggkvrm4fOtQ01Ygcro/0WqNWP5DAMJJ/
	IDgBdvNi29zvLBVHozVTIIPE5rZEorQltpBICSVn4vXlV19ovmMIiyyl
X-Gm-Gg: AZFdTZdf6H9LyR537efM6ZySvCWUJgOAeB9IW/rdnEsVIWCD1RtU1d3jWmjElarB2Xc
	gwmSmITBgS1No55S4i6YOi3x1got2xUUhJoxCxwZtYlFvxfNT82LvQkX6VmnvJlkRJYssT7Awvu
	YL1Sj2apVoEerVlu+e4svFrA67/Pj6hZ5ip91P6wbzOO3wOmiSSAvCqMeDnDREQrbVTYYu23Avc
	dMlsmBYN5w8lPaDjz0dCNdHYT1PLKnS+02364oGxdQ+rozN+uyGodC+N+qO5i92j1g/S/1CsDeU
	CwsdvU3pS2BbbHFHfBApv3aJ0dCKF41KJbO2CuoWWgKf2WNouwiKZ3IG/MGPFjUrIF0TLhNdncA
	Jzb4WhLT0B10UvCPypHzw8ebk6msATr7DZJK3ow5ehTXx31QREWLZh6dt/dGrH66eRjiSAW02fe
	arCjLA6PY2jT7mqFPWTdWAQi6Y5o4ikC5hx1yzBKRM/8k1wGOd/RmoynsXrUe0se5zlQqKR29Qj
	fqszbL74j59RlqkOUDzeomfJLgmeD25M/io+IR4bIMEAE/If+M7FpedXwq4wA1ypmWnHWorRSz6
	TnTyHOFNM+4k7CxvFIRQzB+KUZa1d9VUAfYJiyV2ohBSWVTjpNg1xVRIlQB1k0y/Q3E7
X-Received: by 2002:a05:6512:1084:b0:5c1:ace0:73f6 with SMTP id 2adb3069b0e04-5c1bc7c1fcbmr15356056e87.12.1796222616661;
        Wed, 02 Dec 2026 06:43:36 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:36 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch
Subject: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
Date: Wed,  2 Dec 2026 17:43:25 +0300
Message-ID: <20261202144329.3167956-3-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

Document the optional "leds" node supported by the DAP8211R PHY.

The PHY exposes three configurable LED outputs, each of which can be
assigned a color, a function and a default trigger.

Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
---
 .../bindings/net/dptel,dap8211r.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
index 4cd0f9730d95..fa379a6c515b 100644
--- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
+++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
@@ -20,6 +20,7 @@ description: |
     - IEEE 802.3az-2010 Energy Efficient Ethernet
     - IEEE 1588 SyncE support
     - Internal packet generator and checker for link diagnostics
+    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
 
 allOf:
   - $ref: ethernet-phy.yaml#
@@ -45,10 +46,34 @@ properties:
     maximum: 2250
     default: 1950
 
+  leds:
+    type: object
+
+    properties:
+      '#address-cells':
+        const: 1
+      '#size-cells':
+        const: 0
+
+    patternProperties:
+      '^led@[0-2]$':
+        type: object
+        $ref: /schemas/leds/common.yaml#
+
+        properties:
+          reg:
+            maximum: 2
+
+        unevaluatedProperties: false
+
+    additionalProperties: false
+
 unevaluatedProperties: false
 
 examples:
   - |
+    #include <dt-bindings/leds/common.h>
+
     mdio {
         #address-cells = <1>;
         #size-cells = <0>;
@@ -58,5 +83,24 @@ examples:
             reg = <1>;
             rx-internal-delay-ps = <1950>;
             tx-internal-delay-ps = <1950>;
+
+            leds {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@0 {
+                    reg = <0>;
+                    color = <LED_COLOR_ID_GREEN>;
+                    function = LED_FUNCTION_LAN;
+                    linux,default-trigger = "netdev";
+                };
+
+                led@1 {
+                    reg = <1>;
+                    color = <LED_COLOR_ID_AMBER>;
+                    function = LED_FUNCTION_LAN;
+                    linux,default-trigger = "netdev";
+                };
+            };
         };
     };
-- 
2.43.0

