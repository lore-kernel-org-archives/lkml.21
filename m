Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979294;
	b=f/gH8F6tzhMBF+hrhtpdbhCsO1fr8SdgluGr+4Gs8wV+OpMAzTuCBeMPpFZuXEo/aDCu
	 mpeewCw2zunTEW5/qdrXHaBAp2RR4JQ5jb7ApjVPd2hbvSpekG++1qjTI2ZIWn9Vj0S4o
	 d8MIr37Cyps0QpLcQdEFgSvm6VlEHbN24Q6T7R96tQXFoRbJY+ZZMe5jVv6aRXxZSJzKg
	 t/FDvNzDfjQtElKjmQvXN04mm9o9LeoC2Wh7NF3raLg73FROc3Qi2sRuzverlpqB8Gly2
	 CcKRyOeV2jB6uMCiwUaVmqJns04EJyuETJGKcf8Us+kK8UsSiwUPpJAt/QPS1RjgbuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979294;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W/XYCIN8fhq0+mcrtZle8D2yifv5ZpRKuAi1cAjVb4I=;
	b=4ud0kJ1xfABRuNkCtPEvhrOFz14ciMzIO32kuIBXPwsfHosf5zSAg3Iu+9Ndd3Qt0Pcq
	 Kd3HjPbK65du4rVFSp7dgqx50qqeO6eTMqG1MuJn0kEzxt4fJF6yctLq+ubVE/kAEg4Po
	 1YMwnHm2hFB5x6UYWidWlaRjD9NZRUbKGv2GXwND3VlK4iIWAQq52Spu+kKRrKaaiAkNu
	 srysMB4Ld9aCnv+GWqtdWKFXV9O8JskZeXOA9p679y15muq8ICv4ksG4W1HNIwACbD9ml
	 GM36d+x8r1fp1OF32UO+LFFuGVnmGmvEA0ZqL9ypd8/9oy+X8RHtfQkL7VQXU5ioMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZGfZk8nu;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DF4606A699;
	Fri, 11 Dec 2026 08:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DF4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZGfZk8nu
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D5047407A6;
	Fri, 11 Dec 2026 19:54:40 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796979280;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W/XYCIN8fhq0+mcrtZle8D2yifv5ZpRKuAi1cAjVb4I=;
	b=ZGfZk8nuL2X1wDMiHrPr/Q9uy8AU0UGheXba6udyNJ84TBEs+4HaL4R3+nwo50Pkr/L291
	67PAftgMbm6GG5Sdu+5AX43UsHCEPCPT8gtvbaYutD9qJ5BGm01NwxN7O14Th8z4s0JyIZ
	RutE34kIjfYn8inwVn0sVH6T6m7VWkXsyizC7qaC0OgCZHjhCftZCrPQixZqOl0BoewgXD
	EU7pbtJeJ7gUENQlRasebWDRz0i8Ifn2FXih4GRGfIsTj+GCGZwSNa8SJ7c7IFBHmzZTiG
	7cpbnbZA5N+hqaKAMbU8R3AoTrMUZMBR+Ib0g4XMYphJ7xQ6hr8KhbnyzqdqPg==
X-GPT-Reason: legitimate personal/professional correspondence;
	the email is a technical patch submission (Linux kernel style)
	regarding "dt-bindings: arm: sunxi" which is highly relevant to
	the personal/professional domain of the recipient; the sender "alastair@d-silva.org" perfectly
	matches the personal mailbox "alastair@d-silva.org" provided in
	the environment context; there are no phishing indicators, no urgent
	scare tactics, and the content is a standard technical contribution
	with a clear "Signed-off-by" and "Acked-by" (robh@kernel.org)
	structure.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 1/2] dt-bindings: arm: sunxi: Add Xunlong OrangePi 4 Pro
Date: Fri, 11 Dec 2026 19:54:29 +1100
Message-ID: <20261211085430.3084217-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211085430.3084217-1-alastair@d-silva.org>
References: <20261211085430.3084217-1-alastair@d-silva.org>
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

Document the Xunlong OrangePi 4 Pro board compatible.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index cd97a0886dee..51be4b6e5be9 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -1036,6 +1036,11 @@ properties:
           - const: xunlong,orangepi-4a
           - const: allwinner,sun55i-t527
 
+      - description: Xunlong OrangePi 4 Pro
+        items:
+          - const: xunlong,orangepi-4-pro
+          - const: allwinner,sun60i-a733
+
       - description: Xunlong OrangePi Lite
         items:
           - const: xunlong,orangepi-lite
-- 
2.53.0

