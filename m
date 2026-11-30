Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068812;
	b=3paFvI8Ue+hi2ESHXbDTWzOTj3I/N0wI7K9FgkYEzdZjnNxp07jArhK9NjRv3/6T+cEi
	 iv4L+Mjg3qUrx0Qe4w3/ZUVIgyJSb/6UMjqQWYSbBMTgQqrx9pKzpjKjve9XDPTgDUz5f
	 ZSNQxDRKAX2965+Z6ucv6D6GwV5yQYT1/5nEXUQ7TJKD83gNbOZ1VE95V++J0DWSbqZSL
	 Tdq+C/D12Z1NL6f8DXRjmQHz5NdoDRyi5YLM0QfQgcCQt1DRWv0F2QkPZpxV2Qg963RO3
	 BQTl4pLNuUMydSnL3tyL6Wb8zr8n77r5fI9rA/z1njOgeNhs09ZJbTGq4m0jquRhhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	b=mBKvfS8NAdJDfuF9iLHIiZqjEZGw4j6QaYBEAz0K5b0QryW8H1ovgrO0I04xaPAnsUMa
	 Zu+fOZDgynekGWmRFRfpGXXd0xBLMvvO1RYkyKBSJJ/EVvOkIUxzb+KMzljD4M3AA5s1M
	 vVno1AusT7huTIkC+L2VBN0vuTBkfY/stY38KUpmuSMhxiqWy4iZ6fhv+taJ4QOKXBzca
	 bkos9FjQWmhpfFdKElgMObIb4pfj0IjYKWeQjeRdL9vnMLxf/JgKanOkHT6Ms+YA8nYF4
	 4e6ZCFIb35zUg8tsQya4sMGI7VAKadwlU6L74KoiDakN2M6xLUKK964ftZfbMDP87kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqszEv56;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7AC606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7AC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqszEv56
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8486039f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068807; x=1796673607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=WqszEv566C638XE1zA/MQcLv2Fbf4JFxjWLKx7zXJtjLBZioMjr8SsJqQoZZRzoDRX
         2ZhkNwHPCZecStVdgo2gFmUEU0zgmIOdAmNWGKNwcX/yxvRXZTRRhhjwGtw8N0ydziIx
         Yv9o6fgjKbJbOxdBh245B6ovah5aLe22ThbxlCieCvcxSZkHoVP/RVPyFAOEwmujcR4q
         X4Ojk1rbNuYzRN3hxMJ5cDD3YPLA7/u6VCJ8yPyhkHHniBySN5eK750oQQgm+1yRdIs8
         n21RCQIhaHeFUTA7/YWnZmsw9jkXmgN/n0avZma2qQiXtJPdJ88IjDNdqkfbc6+riV3f
         0HuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068807; x=1796673607;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=Y3AgYEyGtg5GIEDxQGs/jLrmP4PqlCiP8AvZqX3hrrkQMVZoNMgfs9wLUShXFDLn4Q
         61jycbHbEMHHeglev9AlawR+2laqVVCMe8/ezJ3BBRZVVvwb8lb/y94wx36+AqQdlDtX
         jU9QGsOmS2uK0DmaAUPk42UTKiSeX6JGeF+uVHL8WQDxk6jrJHGxEdo2zXOcUQ0lFL5p
         HSXC+FOd5C7CxM6+7DV5xz4E8OeP++QInvcDl7AueGm8d71CROwXSgnh2RUQtKvpoYhv
         kWJHuPKFjgzuHIOARLwu65GOsodbNVzOlwMkcUCRHcvoAOw8GkLbg28j7Y0qzsjm2RqD
         M+OA==
X-Forwarded-Encrypted: i=1; AL+hErE5RMAtV7RLMI8e46Pylj1DHxR2ZtxOrmCKIP7RLWD8mG37/fTCT0mnld3Js/Sn74ZtoYiI9qvmof7+0N0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qEIVSwkNZj/wHAeSWUQ3oppwGamOJFZp2ISKULAaHGWfDyTt3
	x2C1mzIfGTBQNu4HVc6STLntmCeGxoSEuQGMw1yEpX0tMPzT5bliF2Ib
X-Gm-Gg: AZFdTZdF0y/Nf92HffQWFoEtjC+j0CRGncTePvN22NmA8OF4SponTadPeukpnjJQwhs
	lVc5c1/G3U8+LCV/iw0/LeTIR5UGnMJD+zOXq+WlFPe+B40RgUO0KysKIDGsGCqzDGyhryhNXt1
	anLDd1J5nYoQAQk+QvxxrsHA2FNdvdofNKOOtZZYYGRJxomD3Fdt6gTe8n0CjSYTbWISX1tdRii
	snQ5Hx07mvnXc8derP2IGr/7Z5q78Qq0JUtH7wjft+ypm/SY+/UjUNnjCUy2SUvmGdZZ8ESdjK1
	M9ArPfVA22K1tzrctsnXEgBN/Zk9672nCn78E6Uj+0Fty/u2uGEI6uwGP5x1lLNL6yS2i9hyii8
	lsf07p7wwU9po/eAUNXDj+cnStHlQAXkG2OfXG/280RQXpykffXInrLfbrHcsoic5KN4NAxanRo
	uWz5YIY1SbfAz5Erp941WRpKD8k7ncmLDbsOUePSfBOOw1QTxNd71tPVGWm12rKOtfhxdhRzwVb
	iH5KT2fWo5yMAn5TGKskETpB77bctELh83UPv4PEc+LQ/ZPzhPis4qMw4LnU9JsG+4VFRC3EG83
	E+5u4Xvfx/0BjKACPx5WmaUftDSfHQ/Sj6IduoWSH/xR0bxJGrmA8UqsISROD/1BTW41UW9h9AW
	+ssXsK9GzMavW74EpaUl3P3+73dL4SBnjc0OeKwenyODeuiiZcrwyT0n7jWk6mAotWD935+bA93
	UXF8ob
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr68620413f8f.28.1796068806381;
        Mon, 30 Nov 2026 12:00:06 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm66626491f8f.51.2026.11.30.12.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:00:06 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v12 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Mon, 30 Nov 2026 14:59:56 -0500
Message-ID: <20261130195959.3425224-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the vendor prefix for WatchGuard Technologies, Inc.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..898bb9396454 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1891,6 +1891,8 @@ patternProperties:
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
     description: Wandbord (Technexion)
+  "^watchguard,.*":
+    description: WatchGuard Technologies, Inc.
   "^waveshare,.*":
     description: Waveshare Electronics
   "^wd,.*":
-- 
2.53.0

