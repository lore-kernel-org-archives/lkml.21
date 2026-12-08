Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735308;
	b=LIh7V9QzBFoCQTMeCRG/JO4Cda8Oe6y2yghTg+PpOBD/dtIwWhmeg9osxroYE/mV+OZc
	 PrfFLYb2GhO1EmLkRQ2jAbDaGDQIlwyxda27OyVQFiOf0G7C8UjCjELn56Dlsz5vgIQM8
	 3oPlW5ZOR7mJ0nXUMZLL3XvC6z8q6DmZvb/263Ad5zeBE/JK1G4ZQf14zXDFgRM2Nhv6/
	 H+gKPUEIbF1tyYjqjYitlt+LOU9Kb+2J9ul+UMcjqOYPiHgu/1fEFltCKoW0l2OB8zxGl
	 gSaH+UN94QSnlm9P63klg8w+d37e0JbY3zoeOnJcobr1WS0c9RB+YjgoTwXbVYuOa1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
	b=EcXyprM4MDQpBM3nJS9b8FXyj61IOCGnIRs/YJ4fjf/oNEBcHoUByyX4tl/XJDN5J/Hd
	 nGiZeFE/fScmkDzbVSylI0aTg0p0mqG6GlGjthrBh7vNAHoXqzImmnWk6nN0/+tPnh2hR
	 2mzH0nAm8DZIQdVNtM3M3IzOu9RrBJ69/kgOkICBUigGXl8TVeHmz+dabJwK2ndyS2sCg
	 l2FK5k/KkeqykuexL+yyZyt32Sy6aPY3cxOmDQC7jhK0yrmSzLaVgrhRDFQvL35sXfpWs
	 KEMSvtp9BATm9VfmrlQQBtXISPFeLWB0fP+NIT7uWM0KNIIx6NUbScZrCJQqusWyynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fixbT41g;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55112606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55112606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fixbT41g
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so34991765e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796735306; x=1797340106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=fixbT41gaKLPHzRdCzhsQTBEZ9/7W/qyonlGus34fPFlVhFmbKLHn0EB+lV5jWNJqn
         TRrBAz/OgkhrJHeC3Zj/edQmYQa8I72O5alY8SS6bHuSovYfPwXkoDWpToc7JZlJmmM7
         6aGPEuu/5Uo1Nti1Ah1O1nGqA5hxCprTunXgbELKdI2ssXXUr8EOBfzasMlJBp3XGEq2
         ZiJxVzmo2BCJsxA1LHzjyStXLzrWQcJueVjbelELTYA+HNTW1/t4knx9Ulel+0i5pI4y
         byJbmmR/KVUgAcNfYyu9nS3V6p7/3l/TEsrRgmwCgJ1hh4b4Og+k//kkK9Y0Qygy0sFh
         ts1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735306; x=1797340106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=PEx0/INRuFilvCWoBbBKIBWkjtIXf4twsWgm9XziyPI/+pSgBDJnodS6CDP6Fkfb4l
         1+L84tYBs5hR+pDvyJmFZvdksnVveQU3yBudABVeFkEmd1lM7leuN+57wptgFsRgDhaU
         Xos9ptHPVQMJoHUy3TqCZMTYzuE5w/ADcbJcP2JWCZFhLzOWhLjAxZqk+6GKMyLdFYiw
         ehqo8kCD0sqEFuTrGFOUgotTFokbsa1wxKhOQiEXiWVAglM+3VpjcGL/o/ybh8yeeoJr
         NoPlaDVsQkqTySAkoeMK4t8MIY99ckbzA4r9Cy3aVrN1njFhEYa6dkukKrtSnJbtB+IW
         mbew==
X-Forwarded-Encrypted: i=1; AL+hErE2LeYWR1RE1D8ZPelO5yw1/wv+wqkQBJyr5BY+j9no3XbKFcs12VviKYqSbNGy768uROTzIyD8qoypbGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Bwgs1Ytuq6a4JhbM7m4leUDDB+MC+sVIy6ih93dt0qd85CrT
	DpXqNadKrdDJ4evbjzPHsv7OpMz476lJrSUU9qxFRocxinCkanrHKHAm/qR5eUSXDDk=
X-Gm-Gg: AZFdTZeSjvPGkhDgCu2rYoTqwvtiCChTL0UMjdOf5y9wZTMNNAK8cwoWrFxRZightR5
	Ah6x3VWy9c9uW7yJwAvV/5vvnfkWoWrvKb1kqLyZ7qafMwVJEDsV5TzHCh8fN3YAS+QcQLx/HBN
	1gOFCoBj0Ry0adhtHYyPcErEjaDAtVaZiKoOHRwE0zu5gtV5nwCqSUdSXwYFmi9hOpfm6vV+e/z
	5GTl39uhuo6mv7Y1qOnOIcjLLmcKUK2mFgY/UpfuzYzTjBzFShJFaMtRdTHqy/hj+3GKjTtQyCo
	CDwrG2IrwV/zNBaYyqCn7y7BIl2uxTkftfAHQRtnLnMNOtItF8mLnRBnV+KqaSOxwlUwM4/1Dqh
	K78hMFNhO2UseDSieAGzSBWlrrrMi3YxyVXC7jA9DVkFLg+iPjX+cyiS1O4l//n2mE7paeoYLjM
	GZvf9Igd9xZZBjdIs5Syq64YTJzb3AjDN20l7tiODCKlKrV+HpLmwXJ/+mDGS63yD6o6HkrmDDK
	wqlloRWushYDMs4F0pH/uyNH8HMIkyZ9VO4SUrBDcAqW/wTncuKMIYWIOoSHPwQQLj4SMjCSORk
	VlVZTg9yddiYp0di3qvmT3bYqRXFobQqjoVlLjD/DXePCakwwl3I0VW/iM5zbVLH1tWcSPwd5GG
	UGNndBx5ZIQ==
X-Received: by 2002:a05:600c:698e:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc078e3aeemr43136975e9.34.1796735305614;
        Tue, 08 Dec 2026 05:08:25 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm45182975e9.0.2026.12.08.05.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:08:25 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 1/2] dt-bindings: arm: ti: Add byteENGINE K3 am625
Date: Tue,  8 Dec 2026 14:07:56 +0100
Message-ID: <20261208130757.559408-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
References: <20261208130757.559408-1-frank.obergfell@bytesatwork.ch>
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

Document the vendor prefix for bytesatwork AG and add the compatible
strings for the byteENGINE-am625 System on Module (SoM) on the
byteDEVKIT-am625 carrier board.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml       | 7 +++++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..1ad83660225e 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -50,6 +50,13 @@ properties:
               - ti,am62p5-sk
           - const: ti,am62p5
 
+      - description: K3 boards with bytesatwork byteENGINE and byteDEVKIT
+        items:
+          - enum:
+              - bytesatwork,bytedevkit-am625
+          - const: bytesatwork,byteengine-am625
+          - const: ti,am625
+
       - description: K3 AM625 SoC PHYTEC phyBOARD-Lyra
         items:
           - const: phytec,am625-phyboard-lyra-rdk
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..b88083c1b0ad 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -285,6 +285,8 @@ patternProperties:
     description: B&R Industrial Automation GmbH
   "^bytedance,.*":
     description: ByteDance Ltd.
+  "^bytesatwork,.*":
+    description: bytesatwork AG
   "^calamp,.*":
     description: CalAmp Corp.
   "^calao,.*":
-- 
2.47.3

