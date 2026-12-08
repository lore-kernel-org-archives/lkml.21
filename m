Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723228;
	b=xU3/Tq6E0zxDUKI50XpTPgVyFvhb4DP5Jlw1VWlIL057Hfa0Imq3cR3+INSZgQrDKPLO
	 IUi3wRqbGPOffrCsQDqZAOL3rguWD74FPu66taTV27n8nVbdIsg4Bz4n9oKXgWkegoxbW
	 RvcCGiUi4kQ7a2AakwL/NjN9gqjSRGrJYZJ58/B8wZDkXugbsTPSouQeB+ImMRmSLIgUD
	 HOs/OsGtI0iRV/CaV3aBZH7dEL45V7T2xyudF766MZJkEq4P9rZGTxGi7sw37y6lHGbS4
	 UUdHulb3l3TxdPyP43xhb4d/vqX+0zi7C6TCx4kC661JD0jbeyMRgck6iLGGu0YRLOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
	b=vETKf9tWg64nGOt0zHwJQ70149keFwNykaHaS7BdTcXWB5QZDoNEWzq9nWb4fSMgp6Fd
	 QZ8SYAzgCcbDPQ4K6pzmY3L9wSJHBlHscAytuFhPlcD2WVYg7/d3aVvUVOdCFO0sNoLTJ
	 38/jC8FF5i3CacLk0AzEO2G2gE8qdj24ikC0Ayh0eslNxjpK2JcMWnC52bU9kEwkwo/2+
	 0nBq+cSNmMIPla7R0nps8wZd3mFbpls0aky0YdlQZ4O8mhtZabNgVDOXwdeLRaw9pcNk3
	 YwRsusXJJ19OLrxiTdwE32w6j4/9yJroKom92fSh7CDcw9FSzWtQfml5LlhhmblU+xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LuZDgOal;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253DA606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253DA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LuZDgOal
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso27287145e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796723226; x=1797328026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=LuZDgOalpTh/Gf9X/8pZdmYAogJE0KWz4YagHR9J63bNGfUj4j97oMRtiVvo3vpe1z
         O1Xsl1+e2uN++c8/9UZj4MoYdZkDNvJ+XG6okssJf4BqsJ/jkoO2k73GOOef2PEqNhS4
         +NdLe3fYuxyny5pSvvcOILNp6Lun4EO7bcwA04qYJ56KKM5WVyGKWGxMxkdAW8KHODbK
         luvpe37ifwsOhCaEY5lrpasqMBZPyjdcOqlOCmMt++HqymlAv/6CCYf51H//ODRliKpF
         /m2qwQ/ffKOg96FZ2XTEb6GjUKTLEncW6t4Ok+2OFhK13szi3cP3hyXR/ngcx/g8MXrs
         Vuvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723226; x=1797328026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=xBjS1iw71z0ru1Nlc5voVB8ttTveNAaurfjgRxJ+YEQMZklxZj6v6SrNczuMQIJg2p
         IEaHete0YvgfOP+RulSZNFcIAMSnR0uft8kMuAFQ+6izgahYzVsbgxNXtlzK2k+jP6WZ
         hWgCMnU/MoC5kW3A2AcPXNub9PYpKlv6fLPXi2W7CwJiteRGxsV9TYRTr4qCHnIoXL9D
         NQ7Au1Ct9wtFlIVQ961CwYVhjKcpT19R4kcBR1KbP/4QwWQyP0Vat9g74NkvSZS9FUII
         15Yo2wu3WvuFdmjIrsf4c0sMPdFsO4kkGfkG12uzQgDiigXu+mzjofO/jQ2eMuxmnYzj
         81mg==
X-Forwarded-Encrypted: i=1; AL+hErGIvadNlgOBYYys/cY17un2DQ/6KyuTNrnk+rvg1q2uhsOlETlrK7syoJcov3kGiXJ2lWctKY13t4zga5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5qUou1CDTmKrrgwhWFf2EKL6gY+iyHOCI84i+jBTSJyx6QQS8
	p/4EpZbJjS6tnKZeNhEa8fghFR8rfnel9YiB/y5ttT4tXzNJziWnsStOxrN/FxFW5tY=
X-Gm-Gg: AZFdTZdJ8viadRqJqaA2ogzQ9mKVLsLsjwOW0YeZAtTIn++kG+sY2gTa9W9I47ZyFgv
	eZga739QEHV9OQZbaqrul2G0tKcYDr52BlX4zU3gClgHrdWE/LqhgnmahK1LX0D6hdpr9rm6k0b
	86VqdsMvzCPPgz9/NuHGo69qqtmtfVwHJ1abDUqWloxx3FXOS7AcH7BmVTPPxU7/Ap9Z4K47wIx
	iGhdqXd93IYf2dpk3DQsgnt818gmzt84PrKyPdpDGsvLen72Dycf0+tiBVdFeMCZ9cLRLMpTbLl
	rPtNnRpzVR6BxbOJ9AvemcTRplcxhwJRGn+m8klZp/X4Abm6jghqi4hoJjvnvpIRc6w2rBiJjC0
	2IJ3gGthnl2zLOqBV7h9Y0MeBPigBzsi3C1eSBFSxl2DIk4WC6aYEh9QNOawVII0K0ip6DrUfeQ
	cS4HaZh9yl5591bqRrM1EGH+X+nGQ1v0R7+Ax1KWYPtAYFoo4f2A1ZImT8YHJnXe91Qa89rWVMU
	vfEWGf41hMpn5EKXtEau4qO/w/q2skgY2ORJsGbsT3qrGyESvhctFCcxQ7hHf/Cj8z/xa86FNqx
	yxaN35VRUQ5KsQJOLnoZb5t/1yALOFsHtFxn/1RGFJvl+NwwsujQV8qZM6qmlGHrLfsc6CY1Bc4
	KYr7nYvR8tg==
X-Received: by 2002:a05:600c:8b01:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bbeb8bcf62mr283652485e9.11.1796723226679;
        Tue, 08 Dec 2026 01:47:06 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm22726205e9.1.2026.12.08.01.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:47:06 -0800 (PST)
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
Subject: [PATCH 1/2] dt-bindings: arm: ti: Add byteENGINE K3 am625
Date: Tue,  8 Dec 2026 10:46:51 +0100
Message-ID: <20261208094652.524712-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
References: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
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

