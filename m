Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343955;
	b=HzodM5gBQTobBOuJvemaiXwS4P9PT6/yvcPdSJy9ELeIR1mPsMPtutgTZsn3aI/P4xxB
	 UUVGv2MhHlf2seilzzwuO2KeB2eGda6IkFubQ/90nhbZfutd2TpYXSjSSeFie8f2Gf+G2
	 qIxSBlj2q60ljXUrvz0WweIuJx7A7+jZIjjiiSMxazXuWB7JIPCDn4I5g5gY5mcKezEiB
	 fFMWiWxtKpfSAssoGM1u8BDQLi8xlkahBshvyvtT3y0Qcq7M98+ML1SUWmsqEksqNkMCZ
	 od7wc7VMz1QLSOij7ZsRq5zh6+qAmYcR0xrry0xcB58AT7yQicLbJOFPXBo8Y2o+7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
	b=yiiFs3ZX8o1q3w3EzJOsPGhFGkPYZBpuzGkC44mkn3xVQuFRCX5FMPZQWL51FY5XSA/u
	 0+LAC/EqxSw3jLOj9xS+3spMzTXEVN8z/wcthKGY0mYulIJ36DU0RCv1oZaLG7rjOoSYJ
	 9aAA8RBmhLritKdJprXiPNAFEW6DFOmmdrK53oBGcZMbLANA+Bd071zhsoV+3bljx1bfw
	 08DYgcl6iP6+onT577GUws2mAZGnvdjficGS4rmDq16e9RKj4K851QIC0dNuyN47mgPVn
	 RiEFvD0/2EZpRul+Lni5zQ7XPE+LRpKDtKbXWioqLJeRQc2YRIHkSOu5w3dnFYs8HNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZUWvt5K;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95273606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95273606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZUWvt5K
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b92bf1fcc6so390374a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343955; x=1797948755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=FZUWvt5KB6zxxGUU9u95pYqtEgy/cBMFYeG+eCysJoRw4lareRyJ3RU+pNxbDSFpB2
         uW+rSppD2+/wiPbuHXlIroEkhiclapVA2PvS2N9SVaNmzZvFX2sTOZ2Z/9izZEOwHYk6
         /ONrOVruxQteKp1XpV6dzNJDQP+HiGSJqe82xV12x8Jly0W0v8Gs8NGFQevdx/2EfmSf
         GQglPte3Gf1ZZifBt78jskfyzjmCM+ROczCjuvRPySGq0Lndj8B1+PrGUCeMIZiHYoRe
         P3Lz1j9qwpKlYQC9REi7MKXSsorCtnqG+G6qLsucXE0qFimzERY4bOzz02HjtDlE2Lmp
         TKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343955; x=1797948755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=cELO5BqQVi77oSSZMt35qrUMGK/IfrIZFUEamzgevrzryaKE/liJOcKPG2D3OiSr+Y
         qxPLy92biiVV/iXZzvhUJ8NB0f8T9f0wfZzZOUrhGZ+vil+MqL+8med7A6D+8kCL8MXJ
         CSV1C1uWTFoJnWolvrUdSbuRnzbceGYPHc41TDd7eM2NjaScthHIwA4j5i6h1Y1hKvC4
         XvqemPoLCDQNg73RZt7QHJbavO6E2yRG4D9EIBu3q7VS6sQrKaRpGd2CDwYtpbUuMG1B
         5KoV/v5Dn/JegJYmfpQHt3QnPG527o1RkrgzJny1FMk9m9/a27ubHMnEISTSi0pPbGbv
         93BQ==
X-Forwarded-Encrypted: i=1; AL+hErEjX5UrLkn+jGckOxCmyIseWoa0Yd8iiOx8kDdsND2bHQ47RuF2jh/XmirPPsIphBW1zIWEJI2C0lFCe8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uErz1jK0FC5/8KhlGDwcWeceMsBl16/uYaLAvzR9gws20bxCONn
	xkEisc8v8bq8XBglt4n3LibpgIWFgtoDAlw0vDR3CFz7ZsD7Vd5PvP1q
X-Gm-Gg: AZFdTZeUI6qwrGaOUO21e3LPoJVHN6uDhhRpaWdsMJsG2Hlg3k/qmoB+cxZq41AkAb0
	ahiGjKzgW6lGDmtiQ/4WIzFS9F9W7QpmCxuDVglRfjKejuNEL+kIx/8dJrEwQzKzPEjm49HQFdY
	jpqeNkDqb40C9Jb26s/vzHfCmGUL3Bk5Y1msm+W6E7IvpwI2z+Fl7fw0E9JEVm0xbZlqKEylFES
	BTUC+2mk+GPd26W9Ncrtt44hYh4dHmrHTrngmUGgb8fT9IW8TZVQ5r3yvH93z9Ohlfaq4Axn8Au
	TeOIqpb5BvqKCyXRzlKA4nQ9ar1o6h4Sc8Mm3e4dA5T4BJuQDSYzTBirlSbUSCoIsiCuFnJpnPN
	5ubXvO9c8YqE42s+f7J1M/gpeLva7OovxyQDGnA7tZcDEUn7zhofySznoSoBFpLXpY18EiFtkTt
	RQQe6uS7VBD9Cer4CM6phgAlaAP6+ZAtcp8bUnoZiPZNKdempqQAtUB7mUiKnCg9eehabV64KHH
	48QKaafcZg9WBVkLGfdkHNn7h0U5b8o4ehqogN3CGyMajG5hL6ElQlfciw0E6w7K7fo/vKRNdD1
	T4yusrjkPui8Kv3+xOjitb/h1TFiT4jCuMev3EYprzJ5Uo49f4MujJ/KRW/rz4NHEE5nPJtgls8
	diw==
X-Received: by 2002:a17:90b:558b:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b8e9fd4f9emr8135917a91.34.1797343954806;
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:03 +0800
Message-ID: <20261215141210.617139-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
southchip,sc8886 and southchip,sc8886s compatibles and document their
OTG voltage ranges, 3.00-20.80 V and 3.00-24.00 V respectively, which
are wider than the BQ25703A's, with separate const conditions so each
part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..fe24d72b0687 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,8 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +63,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +81,58 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
