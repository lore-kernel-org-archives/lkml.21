Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807550;
	b=sR6CzlkhGLB9g6/DMIkiOBHOuUq0vHlrYBAv3ha5PxZnIOHpvS5gPMSZmfPNOxiMHg/w
	 rd28AxG0ZzvMkHpioOprEVrU1P0vOmj56HCNhb+SSC2h/ltltTz55X5besaTZxHNeIc4r
	 tkotMZNQ2lVd/LupraAKIVSZnUAt3Q39g6m7wsDSEBX+MyCf3Nn2jJQ3PoAHbivztgbiS
	 Om04cgSNv+MMQkHe2oHFyans1FzXOZtq54XuJgemsf9p+LBKf7evhpQr9Axseu9e2cq1P
	 SVOzzzeQMSDMro1VlU3p4PWRTBW21EiWKP1fXZ7DqRicmjhKSf/naYUUy/h7gXiCsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
	b=1WCKMEPoIMGXSN9qfrFkI8wS/nMwE2f1npCxOqaMXH8PFCIba/wuXq1O35NQkCCrSy/k
	 sA0fvg3JkXEfOhPMlhtjn+2jD2mMWAAwcYYQSwHc/0C7IG7Wj5wLjnPJumN3QJ1C48JhJ
	 bEcRWnl0mnXZTVp8/6WgycS8kmyBNU5dSiiCPfgZQ/wToq03XZnPu7fyY1B9bFLcUyt4q
	 3ufBPO8Dq266adSgcfYkup8bgLTvq5ih42azr2+1PsECzqHO7TSBCrdhe/JfYXhr/I7yD
	 Ho0yZWPvl3FTroOp3LqvuGEEMbDjHdU89bIBKIt26/QTK+BVVM8yYzAC9pNOx+j/4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XD7P5SpL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23959606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23959606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XD7P5SpL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so3638635e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796807547; x=1797412347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
        b=XD7P5SpLGoGM1rlvkqnPuayLg9YR9H2dDxy9EA3KkOtlL1LnH+LnszV1oXtEY6vLwV
         DUlslFYpa9XJ9QaWcrAWXcJpd+aMNVT5AvRNyctstnlI2wFdXaNnK7HNfLJubB8ZlLzB
         AiRrT7MVgL5aymAqYSAKOk+opElGPweEbPyLFraVejyDnAqo5+GZlGc1QibKLQ2AZfrj
         or4I2QrgLgt+B0IKMnPbSTCG2Dl75bkfmPU+vqmOLk0VgM/2IZhlgNqjrzX3PJnYEJol
         FWNDm4HanfusoY12ZFjnhuo6YyaZLpRPdfvTYs/L2GogJtgtAnh8bbUF8BrMQ/iD016r
         Pxvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807547; x=1797412347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lIOSQT8iEYrL5JRLLFM4YsF7wsb/NzzaXo7Ve+OtTSE=;
        b=TwJGNPDNqFuMiPrC5rGpJPw2izLv4kcgSwwj8x8cVXlmU1iwg7Q4NCAPqr4/n9gnNI
         jAhH0UsI16puobv3TtYdooQ14MEmeowpT9kRuhYYOwbTYAgmEM76DVsp9xD6Ayf6LcDs
         nu/tjQZXMth6DKPbJ20GEw2Y8hXlQprU3DTJ+ZR34EWVgx5wA1MU3PpGPS0UFo9yfdyC
         gqGIFgX4jdnDnmeHoDWCLhUh3OcSOKJNmE0m96WRb70ZMHM5D3xmkQsMPjT9bQN8p/Bt
         KgPw9uMXfmyldumPVmda10sSBn1M7JDwS9O+VrkiRk2zW8mwyB+nEL/ollbfe/ob+Ak9
         CdMg==
X-Forwarded-Encrypted: i=1; AL+hErE672/HzF2FR1cjbChCfxNzToikwP7cSG3OY4PcCL4DcGUoH9ZcNl8ie+pBm4MHGSa5looPdhNB5anqML4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/YJR4XGlBlyrTGK3Rwy7G4nu/FIdQeWto9o126Vf89W9i9wGQ
	JZarssxfse7ANit8Vqd8IsNyShuogF9WN0fPv1mGXsmCt4Rh+KnzNfK1wF9L6gzWxfc=
X-Gm-Gg: AZFdTZfJZcdrTsD33UlKUnDnth6XJJQOe9FIH/xbuGe9Y74PdLWTsvvsyWw49Waunij
	/sKg+UbTlV/gVLJ6lmC5G9pIcr7+QP5otruD2mx8lqA/TeQHUdnl5Bln8Lbuk8bsdtCLRpDhXbU
	YYCHdjnVyT0M6/sKbSWjuQs9Xj6C7Ng1pPx0ih8iNGCcrIVORu4MrUN33p36o2eX8mkgdVqdnHp
	iNnJjjnVodBaja61Ks8FThgwUXHPsSUAs3faApCWuOZ7UDQpIJT4ifjSSIyS1kQ03A6RUhzFUU0
	OpD7CEzSHqjCnfv5A2GhXWudC68pqlPpHgZeuk2WeSt5ybYkcqwrkIBfkBW8HZ1GFESHJFm9Dp1
	UCkdNLOWDBPnyrJ7xqgivVfv5Fd6qX8Llo2C1nH9pBgZDEEDQFIZhovPJ4SDZM65tlErRIzAw7k
	4H26pHNeUtT5/wOWsVagLplVpHHmV8UKjKMxCY2tCH9AAnhFtCU9vzHAvzs96qRPD36bxKwSAUn
	mcauGqY3gAO8hS+8h4Q+wB/0TCaRS4GLvLnZkrpc+OqdxIHDJpofBCqQ0NlgsmDCZf2hRAVcwXr
	e/wnWzJc8D/Wwz+KhhTh2vw4mlY05HtpQUAyNLeLNlYG4/1ylXSyw/fF71mSHlqKefmHdpXCfgo
	JLEpPruRIrA==
X-Received: by 2002:a05:600c:4e14:b0:4bc:5e8:80ed with SMTP id 5b1f17b1804b1-4bc0ed341b4mr38115245e9.25.1796807547596;
        Wed, 09 Dec 2026 01:12:27 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm20606485e9.1.2026.12.09.01.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:12:26 -0800 (PST)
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
	Frank Obergfell <frank.obergfell@bytesatwork.ch>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Date: Wed,  9 Dec 2026 10:12:13 +0100
Message-ID: <20261209091214.674690-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
References: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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

