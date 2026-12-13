Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156272;
	b=OXojglz78slQG5jM2YWtkXv8jQ7yJg5NT3Y3hbDecxg8gDQhyk0NYvWQxxoyOmKkcDfN
	 KGxsGnFMGiEaMdcTpxTAaUjtnTbHAQO8FQ6Xg4xCw8rHo3Pmn0+Wtm61nKSeNvIc8qb23
	 E1VroeW+Nxvp4wFw9J8kv/9EeaN3VsWMKnRWzUfHyfbvHkDr/WssnHOcsmurN7UWjEsma
	 VIp7nt25nVSmW/i36dDWwJUTH/TABq1e5FnkHZc0Gmw4B8prC/9NoQ8RY/SaOQz0r2BDV
	 wOvQWDyGdPl+inXGGhPu2eXdtHgOKaJvsAfrxn8Nd+MLkxxcFBX+VF+/13becqpLwCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156272;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
	b=jzmsQc4nj60FscsomaAGw/qQikHEeTvPqBmCqSsOAg/fmA0DJvwPTRZoK/0iWU2ZMS6G
	 A5Nc1iR559x9JzlU9kv/Nelcony8Wdmr+pcmt52BuoIz9knjmxGz7fiOr2gC1Ig3RPHAC
	 H3CjayOWAZ+woQXci9qJ4wtBNQIRVVETH5BvLcZwui2fN9arAEyuRedPM+BjdoetHLyqZ
	 D2B7Dj9uodCHKPUu2GS6x8SNxFEn02x9by7kCFDsR7a6jCbTBL19UboLjgDZCUkVd44Yv
	 ddiN30e6tcJ2uXTMNSUWpz2FXgMhnSCkxjTaDSvSTO8nYV9iaNciTqE3l0bATaffqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2CD60A2607
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2CD60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354355e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=zYiuHIJMPLL0p1TcncnwqomoZe03WA0nFnu3uxe6AM4Gv21rFzyd2Gl1VcPGTXieGm
         Y2/AjBxIM+EvK7atX8DaA+hBLWFzDJbHuZ4iqnQewxVRWM/bmdfQM54NPg+Bh83tVpxu
         rUoDS6rJ3a8m21foJk/Zhq57cwwbf+IfhlfWQM/pxUJCh9dPJXDziv3kc1lxSDQ6Hqjs
         L9auImcc4uFVDjofcGUEZask/dMqBxTlqdnDdW6/oLxjs/Hyo64m9L4KbM9VQpk53VHj
         6M+ypNPyys+vsicwaaBU/EUfOmFj03V/2Uy6uN0A6Dze3Z2y5mDg7z3sdNTaHTQUX/WZ
         k5aQ==
X-Forwarded-Encrypted: i=1; AL+hErFNdAmYUWIFAQ/C+jma0nHDY9HaqJRSI8MJhWQXSw365WPhdSnO79j9VNeWb/1WpRxVWYsAklopY0d7bQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MeG4uLZGOaoCJ9haDKdBKyjnSzmu8kY7f8i68JTfAhlIx7HGz
	BRB6o3uEPB4rt5MDFCT8BurHfopkGwnLVrdtluiNtTRnUFlBwjshDYBD
X-Gm-Gg: AZFdTZdS6hcixoGSaQIq02pl8MTvxF9xTx1RyYfBxmhIHd3U6o0VBU7q44ytkEzlTW9
	Q+sbwUWUgyAFO2pVDSJR33SRjPefsB38z/UAT4qjxfYMGhU91T+ZYYdu2hjP5/IB1g8ekns+LSV
	tFQn/zkak0JlPfekRyLdxn29HkAeUyty9e5noVI9nbSig3xWB5WPDpajQg5gep+wrg8+SZ3EaDL
	sChuksGqjQIY4QLdaU4n1cr21FGlpws3tneY1j06wP0wXUsDB4rM/X2JBlv8nOXXQ9QySP0UrxO
	atQwOdqHBdvb3gJYxmSVus063UCGzlblD7x6JU2M/SqyxJOeozuRFYRgymNL9RXAyDC7YICa3MK
	2cejzu6WeBRTCa2KGHM5Lygr4xtC83e38bmsBKDHt4YrYQbN3rXOVJTt6ym48qMTCECL0NQxPpm
	LG84Ujm5DikstS/dSAP78LKb1guDQcLNNffYoYXBXKl8ikxnP03H2f1rGD/x+DF+q4qmA7/pt2t
	qLqGuhDkSDor9+W/zd4xWHIrT2g71xl1+7bsLf+4WSJCjsSm+mtpKs+o6OhhBzmqWTjAwD2ta8Y
	T8ZvpJICgTzlqFst9qOPyvW1fIaQZYWdjoxwhbB0TjctwoJLpB0AxAJ28B0o7DnhAuxxrCX2f9V
	Iihm8KxAbtZzlggQpznfmUoYc
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1

