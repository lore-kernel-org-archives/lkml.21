Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315103;
	b=ucgT1f6liHuRJrMaSgI52kJYsyquyhirDYubnhZ9qKO2Atel6x5dBiYfQERdNoHHvyR9
	 VO29xOwJxDJ0gWYQaGa4CcbeJaSAQUmFT4kS5GZE7sY/6GUWZ070GT/BgvDrCUqQumbpC
	 iDqqcY9D/oZJcJ2I79rT+CkQvwQdkPsab9WQp2S6v1gvv6j7199eGmTxujJomEtBrY/w0
	 9B3DaF/fY146C4IH+6EQS9sE0rQY9fTsn+Y6oCCQx6NtblbCpiEUN/HKxk7Ab6vlh4ueN
	 mtRKc+V9QpwsV8af0uwuVoTvTgTyts1z9OuDGTW827EOxsbdjvxQLLqhN4j5PdHBDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
	b=TI78Vm5iqfjImGLsEF0xp7DoldYb9Aj6RuNjE4M8l5WCkPVfbajFWw9b7/vNlTjolIyb
	 AtPt8ArRUytMDGKPNyb7PrZ4RTLEFmU+cjPryNc6cJ656jOen0OUZkKBxwpvSV3RrJwSH
	 oWF5iTwcmahIFw/yntYk6O82Ubdyi+j3b7a7xukqWXKVn4vHaJp01xX/zLQvaShUJMaKQ
	 YqNxBA7AOG2Bwr+r3Z6ADiBl5l4aHOBeQ0ocHL3REWkgkvhJ5GxjS1u6IRywCWtQ4q7GT
	 li9XzPMBM8f6Z1oEqiTesY5xuZk9ehPZSqN90+8PGu3m8a/RpCMJmy1IlOnFRCf9hRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZsghw4o;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87491606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87491606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZsghw4o
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5ee2ad94713so8901570e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315101; x=1796919901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=pZsghw4o4oQ+/kkYobODXtoMzwLwUlTR7Gg00I4Rx5eMhfYr8EHzELqukwRGd0MAA/
         dA7AmAvqAQYeVCgKe7bdjMpfRrwVeBiFKxbplFlFEJ2x5oTFi5NQWnPPt5X6dC5AiBVz
         1b+gKnpaj5qkccQNn/y+2qcsC/qhLp4QZUjU8aLXy0rQTFlWr57rPGT3r9IjxamUzQeK
         CoGOp0TejRqO/0oqUHrh9sxAQCS37bq3yDAaHQ83k33h5muWLU4RHGCjW96ycZcGbD7j
         ef22gqz89K0bTHeTBdwcgaMkaWOrgM5EdXBRG1W9MYqtpa9D/KZ5SPXDPAUyYZDXAppG
         8IQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315101; x=1796919901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=s/9ZzuTXl8Q+gFi4mVVoxHm5XKt3Faj1L4DB2aGoaDBV3E8V1u7SRcV+dIlFaWbVtt
         N4UgIXaEVQh1V772i765UBCH5u5mJ/NYneO6kCRFaG9ZXqmLnwdLatdlE2rdhVhT5dKK
         6RcaqftgEu5cWB0PLGtMVKkmbbdxXswwmLEupwEWBF2fHnyuADY+kRnl+e5nW1fHwIEw
         9wNRYUtnUAxNnMSjJ/QqbxELb7nMXCNeW5u8y3qveBVDBX82ixQ2z2PunlCV5EIlZoaB
         m07E24hIdANtZ3hPJXQiz7T7BJzBIjFhaI5Fo0/UtEAR920HqMXWZ5XeuIUPSBGegZw5
         KY9g==
X-Forwarded-Encrypted: i=1; AL+hErFxD6K2Md4pP8n9ViNxdjJX4ytuQCy5SIcERUEkF+fT8JVsKa7CIUEwS1fGj+0WYFtK3cyP6p4MIFG/Nbk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TyEF9TZ9ZvMVDMZzRpcaZN9X2nzPCwWHDL7ghsB9GcqzhrN8m
	rIzgFBDlsPzqdNbzhzPOZT/0rCmSDw/fuF1g+m8Foei6H8zL8kZGZkqs
X-Gm-Gg: AZFdTZeyXiO+2KFh+KmQx0QHVnFL3WcRTky+0spnrYNreEZENLCUHkbXtliYIagETWj
	waHzpSk0R9lqmk6mVc9XSncXB+Bt/KV+0rzlayFJM83KVcQZiEnTFQqRDXFN1lVhEt3PzUrhqdL
	Z76Sb6bAlDY0JhKgUAcoUyk0HfR2pEw/Mas/PgmxrOba5ofdEMTVCE3Dl6lBPUvs0T/vHrMFPZT
	h7aHHeBIBJUYwPowz7EOAcw63Ghqa3tRjCu5dMrn5tr0Wp0RAC7opIDNQ1fw9gP4UU2esxzrysq
	b0kfKlfo0CPnVN+MjXcjYbGCzKRftn5pZzzdNz7LUfyoqo/+SxrN0dAXojEVOivBFxQxk4zKOTS
	Lgo22In87rjMhVYf5Y2wDKRY5hUONAZuQ9u7cE8AP8BsL5T/B1sL7G55X4kMX32qkk9DhfQdpNZ
	9gIS2X9DSKcmYFlr0k63nbKEZVx6Zw9zGgS88738TlVstQGussfBRoyJXRK8WCPLMRHQwbujQCf
	6JL2qlEKEMPIkhfeox4DiVaLpXSWVc8P2Z0tGMGL168i6yn8VxCQH9vn5KilchF/Ns67h9pSU+J
	YaXL8kt6/roVqizVZ3kifK1ibZbS0ABNGzXooZu38q4UZxaOqIZoWyfISX0QoKAXPXY9X6aleux
	aDzNl
X-Received: by 2002:a05:6122:d9e:b0:5f0:1733:a93e with SMTP id 71dfb90a1353d-5f01733b1d3mr1046910e0c.23.1796315101372;
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10287193e0c.10.2026.12.03.08.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 1/5] dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
Date: Thu,  3 Dec 2026 11:24:58 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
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

The Radxa Cubie A7A, A7S and A7Z are single board computers based on
the Allwinner A733 SoC.

Add their board compatibles to the Allwinner platform binding.

Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
---
Changes in v7:
- Use one items list with an enum for the three boards, as requested.
- Rewrite the commit message without the vendor link and add Andre's
  Reviewed-by, which was conditional on that.

 Documentation/devicetree/bindings/arm/sunxi.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7da84e2de748..cd97a0886dee 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -857,6 +857,14 @@ properties:
           - const: radxa,cubie-a5e
           - const: allwinner,sun55i-a527
 
+      - description: Radxa Cubie A7A, A7S and A7Z
+        items:
+          - enum:
+              - radxa,cubie-a7a
+              - radxa,cubie-a7s
+              - radxa,cubie-a7z
+          - const: allwinner,sun60i-a733
+
       - description: Remix Mini PC
         items:
           - const: jide,remix-mini-pc
-- 
2.53.0

