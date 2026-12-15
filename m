Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343026;
	b=vzJf8a2VWlyOFEOBF8PFY2RIHfi11Nc+fbHPpdWH8jhMrlpymg/LNtTgIIgxeukWhr5R
	 Zg0v3nlTtgzvaAsppLCkmeiVMCoLmrU3NfuofuFqAej46Gu3Jo120JpJTMdeNVkyIhIWr
	 60E8HtoVI9RqhnvRNku6mxktkw38FhMlkqiAl9/mpXrdL5LiHJuo+KpUEEEwuW05b0ASF
	 MRHjQyRf69RiHkirOyNdR21NoQ6ZAVIxlhc2HNzTjNe1Up9giY+0FcHKAtfBsVD2p0a00
	 oZn+dC8uCTufkwBFBD29UsY7scV58jHIuCi9epoE0cUWiRhjBwGpggWFOsYjVkO/w/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
	b=z4c+/nPEi4hLjqeybLbLx8ha9nR7qwqBVv9DHq1VkHw88ddrSiUmqy5vcaVNtai3PlWE
	 ZrTlMSzZWQ7oV62htnemul+I4sG/HtTK9Y36eG6eaMNnoALYOP7e6LUC5u49RHoSzSjqk
	 CvOHkzDtkLnYWvK3T8IkndezwpsUgKB3k8j6fku5UyjBwvxN4z+D3KkzBDBMAYLc2B2W3
	 dHOzgAM9lBxNtRp7ee3vqOWw8k4aOHVFi9HOi1jwfvVLKVZbIfrU/trruTpewU8Sfy84A
	 UMHMcgzfGqd7OMYkg5D25ILyaEJr19+tmWuXhnevela0IDZdTS3Ef9v97TGzQVw0h6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="Hpb2AC/4";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E76606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E76606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Hpb2AC/4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7917425e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343024; x=1797947824; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=Hpb2AC/4Nalgwz09cnHjRvxJd9/3OqUxm0cKmiS5+UBpgRILhxyATZ3mYFufM7tUVQ
         rID3AoVBQ8UTxT4Ft5Rnqa/3BR17O0b9aFsRM4BkJxXlUMJ5TXPUzdSVjL7uCiMlmlT9
         Ge75L6dVL1Pb6d1tY5lG27oA8i0Dn0vhUTmYNSkCeX+Fsb9MmwePozczNH42Q97k09kj
         ps4wS1r/M3Jmco4g6xRq40D6ZsxYQzfEakqYgIo0Uh262I963a4mm6+rNRHOWFclYIPA
         ijguie/HalWm4GZhtiluXxPF+96E6kqXSd6lq5EbY5lwiCCT/teThWWKogT1IZ+3cSN2
         M+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343024; x=1797947824;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=jybTP2GBzGQog5YvqDWvrp9hyd/hLCBjWLhrrZWOVmi2NZ2WRxUMcE6vA8mhHgp8AJ
         UCqYJ6t9qSi5O5bTs7f8fQkJoCBzydEIuLSE6Jw8e8wduMNavBsJ0hi35Ot2hgTd8j6s
         QSBV9jtx+OcJbKE4hNxA2biF9kCm9eJUh9goOR9zl2DRM2Jb4JErgO2YgfeUnsQIQDan
         Zzij+QS4CjjBcmmuwiXuxhbyfGJRBI7TJ27Yz539r4V28bj1SphUZry2W6xtUMwFjSlz
         UfUxCcbuRpM/jtRRiwGPOrhHlYB16QhbsLkS5Xo9RcbwAbwo9jtCibCxIX3LS17dBHiu
         uhsQ==
X-Forwarded-Encrypted: i=1; AL+hErFI1mbmCAM7cZdGCFaRe7seMQaq1Wa/EJzgp81Y3aRl6soEmZeiXv2+6mSh2ytlScdHY3gDb7wEVSUDgWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRltJCmeJI9z4PcD2WtSTF4fyRvGUoxn5ccmRnjai9KQWtgSMm
	yQ3DtqvgJMVSAmbx314kRglhMHaD+hbm+QQ3UkOPGwcq99jufjq+5bL1w1VKNnQaWw==
X-Gm-Gg: AZFdTZcQY2piJuy4d4AyparXqo5uQjEoz+eWQJzzkCFSXPYy41e/rSVvv6PxtmzOuEB
	85bU6/ZQQZg0jssCrtwORA3qbebyZluAhLkPML/G8YVpIU6Qk2t9Tt4eUP2VIVr6eIOFCkCLlwS
	TYWw9RlZAjQI17qz1q1KvzxhIJH3wAEhgnAjaWhY/CYWz9jkaIeEYMBHX6+suKRrO884Dw9TjH8
	ZuwU/m1opk8nFj6vob50U+YbLBNezwWh/XK8U/p55ZTlA5ESktAIpSxoLsCLgtRBV7XEu/GMpwQ
	5AdnzqpNGF3GGf6snRl9O1N74hgRPk4hKXZerRyigjFHqM03rWnkuKHhvSN0z2EdBbTJ6OiVAyI
	ZvoPlgxD4eMjWikl9R7+m8QYVxVq10bweY3Eb4Hr/Vpe6i+ASkn1d0qUjqfJhhzHmIBePnn2GHc
	m6BuLJM3KEamCmuIHK25VI6Wv0P4TIX6OdVlSHe3d6z5JT8dyBGy12xd5wfMexxTkB8nj50JbZS
	nXqOnbEgU9ZjBcOEMkrqw2SKkLjCKuhoAyTivua/f4wjOVn3hHODFzRf3HZXM/sLayQkiUD53yL
	gBLCIEiAVDQEDfD5Ld6jTr1EzW5tbTUODYXk
X-Received: by 2002:a05:600c:34c9:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bd9057596dmr23229815e9.1.1797343023791;
        Tue, 15 Dec 2026 05:57:03 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:03 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:04 +0100
Subject: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-umac-v3-1-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=VFaa/Xy8B8aRmXvyNvBJnj+osyfLKgrRHbfYJguuQqU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcLSxoFNxQb5Tz9Zq+Y+Dhe0rA43qZP5udgE
 fSbsHIdf6+JAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHCwAKCRBimpLMgN6T
 yz1KD/43lJLTNQvj+OvpsgHy31VOrpUS7ZxHAWB0gnGcRPTGD/LRVdG7JmPy8d1eWNw7neDi7cp
 79kIrwA6e2TcX/5AzPwurCFBMgyR+TNmebEne9r1+8ZST8N904SkA0QnG5q2eFO1onf2NbIxkWt
 7wgrA0W5DgMZKAvJu2h6FUhc5Qg/HPSGtbT6aMxgR2XXg1UVpbtM2oGj2QiEPsO9EaDmOXMrGW+
 SnvJpG9DBKEwaAUFMHQWjWtlGs/PXTISDmQBoxFAjeoOhC8cwi2txyux3v/7HK46bBOddhPPU5x
 RtrSo5YfpBhzB/CxcbBbd6zPO/BLEfmnM9py3yKER5oQt/lbdSTuRZdr2RSZ0qe4AKrnxISjbiP
 UdSiN/61kmY9WgX0Dw5wsuvN/KvYeYI+gqOk8gf8tDGyQEuei3XTLdTZtsvyeyZbBzhrO5jsi0/
 6uGinXI1E/BaDfHsZUgduOBRwLCV3C4Zxc3hi18ksjW218oaN0iLiaydXVj8kmTE/7OKHtWDeLD
 LsIN5HjTek7IdaKj44D/IdBFd69tevld8D9v7Uflbhb/yt6bV5RabedjDN4EQPyXjCAjejaRWHt
 YG+GRn0Td5QsY1/M0e6KvBAIoxZy3aRAMRhmYHgJ0Fz9yoSEsk7oOmql6H/q7nkkEXvGlXtp67d
 pdGIU9YljyvrXBQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
new file mode 100644
index 000000000000..715e26f8fe41
--- /dev/null
+++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP Reset controller
+
+maintainers:
+  - Michal Gorlas <michal.gorlas@9elements.com>
+
+description: |
+  Reset controller of the HPE GXP SoC. The register holds one reset
+  line per bit. A line is asserted while the bit is set.
+
+properties:
+  compatible:
+    const: hpe,gxp-reset
+
+  reg:
+    maxItems: 1
+
+  '#reset-cells':
+    const: 1
+    description: Bit number of the reset line.
+
+required:
+  - compatible
+  - reg
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    reset-controller@c00000c0 {
+        compatible = "hpe,gxp-reset";
+        reg = <0xc00000c0 0x4>;
+        #reset-cells = <1>;
+    };

-- 
2.56.0

