Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485066;
	b=MfePfdHNtOqhzdILGxyPYrRd7Ng9QtHUjosWti/6patmgNs712zaRURE8m6NZ1L28EMv
	 5jF9YSsstY21IPMyy59zUqeRShyNQEZGvl3sSIQ1U6r42XayJsyfoCTEcs/q125ncC8Bj
	 SSfkNG9N1CyfUFVDIpIlzax6OqUl0RvFcuGdJwNIz0XdCodHLV4hA9Z3qm8tAOlB/cmLF
	 6PP0THRcUmGOCmLvHrQdqWQICq0rGoApTLIMOcgj8aLq3h36yefFoHRhJyhm2Ybesgoru
	 1WBNo6ClajfyvGTV01h26aHpZ55tTOBfZXQYAXiktWC0FYmmvR5gdnv4MqxDQGg4K7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
	b=WtY6DvOB4vNrypBza3VK4Dvh1qrWiYKTj8U0BVaZjn9SxNC1Mk97sdMfNbpxKPedR/0e
	 N2HurKsIWKsPnubWBwp/UW/C/+uhg8F8AoV5YWTPFGS6BOs07bo44DohuJwj9HJSGgiCA
	 eXrbGUulrq3FUvnl2BcCTyUphyNDkJVzUNBEuPvTYb9yDrfa94/mncisN0Kn7X79MwxIf
	 m4idatz7sdMTcvgc3y3Xt4u7+WWmd1WnjWXjbauDfi8UXWIlARxHXon/MwJ/4lJEpwaPo
	 yys028bnOIIy+6jurDQ11s6ptQYKDFyswps19GfwRMqtgIo++V753CcxsXwU9AO3qWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=tVhy4aef;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F302E606A33A
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F302E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=tVhy4aef
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e3b22e971so953234f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485064; x=1797089864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
        b=tVhy4aefhlxo6CQu7Bhy2BnBnJy312+jlyHKzSXV5gbzFg5oTpClfcqkdjmBt+eH7I
         FIKcGwR9lqX7PKpsuebhCJzHCDLcVjHj9Im6EfXFZuqokJfZPGdY4DNGJ9bdQPwCji6R
         zECGXcekdcDRtxd4bW051gZp+r+Vfbie6f62O0XcC7QtAsYOpM2A5CJHLXtOGGGyrV4M
         vXY48i6+1UwSJ+Xv03mHnQpJWWW/14Gga+vdTkC2ON+Dk1optKGbDns63eL6DFL1xSUZ
         aIcb0BKZFxGT8ykgKHjJeNHQNvuPVXuMjhSOJORGShC9XRetaV2NTr03Zx2LYFJpS0D9
         P6lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485064; x=1797089864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
        b=rqa0OHmG2haW91zsbeScs0/CXaYnskW/dqcBk7dpwbFGohgv/6SEc5cV5PYncyRrl4
         vg7qbUmUnTNlLrZrcgi+Cnpgk1PQkoWAkkejfSDjU8d6eu7AI8SP6rcQkxAekX1l9T+C
         MxzxQO6vVUvL6OGi4jbuYqcSgsejNqSa1SwSD+7Wxuwp+TkkFCCEySHVpyI1W8RiyW78
         gfA/e8FULeFohovt8evpLAp7t9QtSm5tH3Upg+VGRkzUWJNLhc1/AW2NvUC+7xPjIeUQ
         pdZ5G3+JsmCjAakrXLbNfOJ2947C5IEGh7kziGNQhZrFVR0v4cutGa/UcL/LKffRmUNO
         lGeg==
X-Forwarded-Encrypted: i=1; AL+hErGcKDGo8gOOd7ZLrdW010ggsObWoxF2xF698kA21CZgkwsZAH/bQEem4Pf45nYXdCZqKk+n3mPwy8XqIK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzugrh+qMD9mtj2EkDQlnNJTETzmmvb/J6AqJzuialyg+COqVA
	FIxovIP6JI4RGuevvoymOqEJNSm0yiybzXLCDnREuFqbdHw5F074ZOlEV/fEFOZS+g4=
X-Gm-Gg: AZFdTZd6CYqj5WYSPVB6mHXvftf6XIpP44KOOniDiJDJGQk+YinHvooKmYSMSQdyfSF
	8gcFGg2aHjE3W9hMFurHynkPuaZuPoDKvFmGE7lFDxSWuKlpHC7zBW2NzygexOiwyaWC/ui9lfr
	lx5+7HX0Sk4ylO6DNxb3ytAcDF6L1EBjb29rjQ7Z/Yt6pjYlXFEVhwh50zsNtTYC3TzFg5PssJu
	fUGaDMvKqPOEtSE8rGNig7xMrK/ruiXKULvMNcu8L4KrvigxXI1Cin4FnJfj1lLfJ0Zv01iVWgX
	HDsq5kPOe9wAZRdAx1P/c6isD43O5bLWk8p/NmmgJuMEdC0HFYxB9DWsG4zN+PdP1LqA/PzPXcZ
	WiFhvNvosQ4N60/ldxVzMhImJshZJAyG91XIrU5IzLxIzp8wWVNyQv92ZcFGax0/vqtV8jdfdBV
	uLuGCAW/JWVmGbhfkjj5pQ5/6XjnlNUduYN0o+AE4gz0ZvWUEoDzZQyUPMPyho7bM9hflQ2muUv
	/JJC6gPdP1mm7cTVaSB20Qkif+JvqNCkDjnHQ2u6wW3O6iOKB5zIr/sHXoXgnm/woCu3qT8ATlv
	E/PrONq2uPTYu9UU48/U8j5o5DRgPcdEabDv1FtC3Q7bovLh/Wf2e5+oXCtmqkE=
X-Received: by 2002:a05:6000:2907:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4d1e291c0ebmr10517996f8f.7.1796485064500;
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/7] dt-bindings: power: supply: axp20x-usb-power: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:21 +0100
Message-ID: <20261205153625.21329-5-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's USB power supply reports whether VBUS is present and the
input current limit, like the AXP717's; its registers differ, so it gets
its own compatible.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 .../supply/x-powers,axp20x-usb-power-supply.yaml     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
index 2ec036405..439b3ea6a 100644
--- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
+++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
@@ -25,6 +25,7 @@ properties:
           - x-powers,axp223-usb-power-supply
           - x-powers,axp717-usb-power-supply
           - x-powers,axp813-usb-power-supply
+          - x-powers,axp2101-usb-power-supply
       - items:
           - const: x-powers,axp803-usb-power-supply
           - const: x-powers,axp813-usb-power-supply
@@ -101,4 +102,15 @@ allOf:
           enum: [100000, 500000, 900000, 1500000, 2000000, 2500000,
                  3000000, 3500000, 4000000]
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - x-powers,axp2101-usb-power-supply
+    then:
+      properties:
+        input-current-limit-microamp:
+          enum: [100000, 500000, 900000, 1000000, 1500000, 2000000]
+
 additionalProperties: false
-- 
2.39.5

