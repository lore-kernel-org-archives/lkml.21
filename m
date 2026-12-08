Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738015;
	b=3swQeD9e5n3tCfSpda2V40r1oj84ugL8/c6e2yZwi3zzi3c73da50YD68CneUkvi+vXD
	 +bSllcIo356oEHrqNQKRHKZMNEOIIvaiT2ojQwGOgn1f4dLmSzUtQVgjl6k+PaQRROVj3
	 AnUN2vMPCEJhAp5eJeJq2EJtPGckb0hqeQY3Q74qtN9lJAilu0JDxToh+917SIFRH8QBg
	 5fMXeCmMeRMYI9DEgTPwQtl3BMEFK0KytGuqgDRW/X/qGP88Oj4ngeka22VGyBj/cBOfd
	 DnCU2hjbojb9Wubdltbbdac4QRIKLnd5Teq4GyS+3QSGwyNGZ/b+HADNCqa53DpjLIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
	b=NyNWiGr1W6a2Bd7XXoDPaKy2bgzkkn8xBQrsBKMklqdI1xhVDcyAbjctB8EAzVfSMyGj
	 kqAVSJYd8VNAbe2qz0dsFGgsGdCDKH9gqe2teMQbz1Vb2OKqDKAQIjPWtksOGGDtdn1rI
	 oFEW6S1XnExFEetUs9Ymbm2t14ImMSecK4cixQgrVsXH1XC4lnZSz4UTehGodDBjqqXa2
	 LHqphVej5JtHgc6ohlA2dFyTw2Hggtv0ws1FvwC/X7Jne0sVGU1I3D3AK6/Aorqs7ZpYL
	 7HD+ie0qeyFcGa/d12DMrLVRG7TNiZQNfN/4GLWWi9L2C3anSJP8ZNWCfMoAnqRv9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ru8AukLc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901BF606A68A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901BF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ru8AukLc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so26190465e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796738014; x=1797342814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=ru8AukLcfMqtSj486Bk15PQaOV0KBkRZioH0c4G9yKytvIi5QRPBKyCnQRD6NFmv0h
         G4V1uzHg8ZdS+iMRgrFBCGFFw0T0WKhD3n/tdzOQxFl5ujtLKlrDz5cihBbRkkrDd3ec
         PnnvWoUQl5tFhs2QFWfWtP9P1TaWUQ/qWC+ilztMXyLxW3pMYX5Sh4NFilBMoy60neFf
         JZyXZdzM1Rhie3P/825HsJf7x1HmC6JJnMeYYCK/MvLerz1RlpnPFJzMntkqwySt1TEg
         NKT2bdkQA8cVBWALyPZsZPT+1l0OZNQitUBfZgVpaxnIGrGzp6A05YdlTgVjOvDyrWl3
         Ra6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738014; x=1797342814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=sB6I/X5NpJZMin3fXHBI4/5WYY/+2CDCZc175C4ZbfMz5Stjo+6tUer6HHh9uIAw1p
         0DJ1pqGQ1Y7CFgEWLB62n5/LG4N5FixKTi1fjHbUNYINm5i2L4VlQzmzpH1UKocmtVGj
         VT+Z2Bc3xyaKeyxZdFl2Blp27nS2Zk1PWEPWfm/zFpn1l7z6DwOyCa395RZs2BmVG+4+
         GslNJYn2xlUd4VKX28+F5ZnkI8sOHYaObDpwSO+ZtTSTZwBldTElVhA4oCJrlpLWEOak
         Q5EDYUcTWw+o+0Opg2VPQ5MYid8qzoYDfS2LqxwZuI1dNAqVluOA77kbTq78qNyPSXoz
         pJ1g==
X-Forwarded-Encrypted: i=1; AL+hErEMzJNXBGtmnfn5+9rFeAYumeIb/pZN+fYxG5O+HZJPWEPGfN4CiSNw4dTkUpmgdYU/fqFJNW35psPndwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81ulCWPaknUx12nZbbbprpDPrbe8Z0CQm11uA75++CPePq0uea
	kyaloA/vrgedBalNrUV078YwXGl0o/TN8DLkX0nKMhmrRNg2wFK2fCcObQBBAsxgYVU=
X-Gm-Gg: AZFdTZeXq531zWUaYYGE3lQZbHCrE4hOFYt6WuP12Yq/ksGXemOn07IdJC6QiFtz4dy
	9+g5Xb3L0H12ZF0u6hnTwglliKxMcItU/QRHl7clvkhrD0imUYFWwXjnXGgdS6rnPE9l+PePR49
	Becb4XJn4CTzaHCYfeGRKmbjlP6AyqZh9NT1SvyOZ+bjzEwBI6Db7sWBkhZQTOHm/QlH4uyUwpZ
	7DJovo7a58VM7OIwn33FJdSun0b/f4AlqZsQOp/eP/x7gXDsqoUtZ5wWFppvXclNCd1D2ZKga9c
	KMY4rV4Cg33rY33QObK81z9VfTanj45mAyQFtno8sHowZlx93Rg4Ro3RQ9lhKygvyb4Zb1KQrPD
	BVCWSKNrpSMxfj+QHiT/2YgNob8MiJo+GpxacAyz5FxD6SbHajQ3S+KKilQI+88jNRVxb032EM8
	s1hAG2ZRlZuJz+osNVtqQaoQhtuGyWTp3Sj1bTa0E0kFHR6pBtRHTFapCTdqq0hdVNK2XxLtQnI
	tAdgBH7Xa6m2rb3ox0yoAOWGeYY4hGEd+hhpd+KBotIKUcgBp7NionE8G3X1UTddjGNWpWcWZs9
	JZUNJucR3R2vUFwdYHWTwAkFj3z+ljVNdjnJ5BL1Mgul0+irURrLcDOCtoy6ufmRMD6+06QJZ43
	RAXfY52qSTw==
X-Received: by 2002:a05:600c:4505:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bbeb8d54b0mr298537365e9.32.1796738014027;
        Tue, 08 Dec 2026 05:53:34 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm82158535e9.10.2026.12.08.05.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:33 -0800 (PST)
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
Subject: [PATCH v3 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Date: Tue,  8 Dec 2026 14:53:06 +0100
Message-ID: <20261208135307.595603-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
References: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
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

