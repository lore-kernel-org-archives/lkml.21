Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667969;
	b=mwCxZb1b72GIIM7BDTyRDOvm8Qdrq9iOs11tErtJ+CeH7YKj9D8CBILIL7sNf7rFHE9V
	 ZiQfASWfWI+Bh6kb50S6G4mRRK2zLaai0VcWfaGhUsCTa0lZHpyYoyjjbGnb5/nzNCGhs
	 PNzcLxsbi7OL+I78YGR4cXBsAjmB+MONFPe2h6oFzuxbSxAKgA8Iyhgn/h50UXrYn+Mk0
	 MJcn1vUtOtweLm1/XcbBGydVnVDxvNER82BahmOPCwGaIgxgIj4GAGqMaaKxOcZOZJqxY
	 9dcqwLhmU9t0di8WIpqshZ4cb/61PJ0IuSVDxVU9ArI2DMcLV0OJjI7XHQYtWeBp2TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
	b=fakwnOkHqmbp8AKmH1vnQLMeJ+D7Ixdd2ONhS9j5Dh4z+wZQJ5+QfwwS6l4UDut6T3Uo
	 j258CIocaD6iNvcj8E/HN78y8vua3IC2+xApHR/ajeH+kg5ImIGEDAv+jE2iVuGJJ3g4d
	 UQAkEVNTw+ho3S/vZxWr8hE22iBPazYdWRTLgoF6ujepipn1N5AffJxGz8GJ7HiRg+UHS
	 InnjkEdBtU6GS50xxz7DrMf+pOftPk4vYGwf+Jrw5CjjG/Y/Cq0QHvC8H3C9jVxDFKI34
	 9chZr8cS0sybCLX1aBbm4ubLsxiGAZrHkTvZTGyAsuFFCr5I/sPQ2ckHgQHhqX8VDnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x2u/qib9";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DE9606A695
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DE9606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2u/qib9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2306005f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667964; x=1797272764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=x2u/qib9MilSc9NW7t1uY8aytDifHeXet0VffpvnrnhLpcSW4/8VbQkek9ndVeegAB
         GHhUrBk89cdWX39SQHi8Q0lQYjWjUzasF5YNGH7VpAUCA3ZY4IaLKKaSoyGuXZEzmEcW
         NMiqj4rn3IvQudKc5Er1UscnoMGto1SkdKF4QJgYCr+37egJGzM78UoXVhjTa3l5o8iv
         ooQdknt4EexLUtRu8LmqWQJUhBble2iZwk218k01Q+908nADn8DL0B0ulZdh8dFOkEgE
         xDtBbVWM27G/ysZEeRTHip4UiRrTj91TnSPIThFm74cqWZEo/r0vEzHmUb3osLsg5b+T
         Kh0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667964; x=1797272764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnHqgX8K8uQ/DGbJ97JZEPbR+napb/0nX64A5JOBNeI=;
        b=aZMT6J/OpYQmTfH2JYXAf1QlLyXoMwJNGwzA8crDbuKGbgS+UImHrE0DD2cf9/TlE6
         uFGZ96xOBDtG5yL3UcWD8fMy9ZCz65K6/a7afnwJBdCLI6PUH0YE9pfnypXQIeWdExOB
         H1ex/v+ub0wj+r7+PuCPNh9FQi6e9wxZhhJEMZPuBpURFxRwXN3Eu+2QifJW+3rHtf6h
         NTyxK0ppsrWLY7fbCbgHLPgEcWjmxxO7TFabxV3UtLRjHQ/GSkRAjMjNBe9uP9FNHCdO
         PWIIpShPJGzn5eU2lEC4cNMp6uQZwtzzR3QyZp30Bz8jUu9La6wpWJxDBWowtd8HMsk3
         dBwQ==
X-Forwarded-Encrypted: i=1; AL+hErEWun7ZPteg9ZsddYXTziFYXk9uVNdysFv//uUT3FjrKTiobFJkKPGA3NMcuGqVvy1MpdWL3IizWqeq1LU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8dP2Sr7Qqb9+5oCXBrMtaYCOPRYz1HPO0s7WtTvOzFdGUvkCN
	U5tf2l3mfIlNNNKWbd01mpsqrNhhYuBBfwFn74Y+Fp5ZZO2OYdwnvqfO
X-Gm-Gg: AZFdTZeW3RMbvq73+2TShnFpNyGGLu15Jc1dieNXdxF5DJoX7rbVzrdQ6lk6Rc+MpN+
	PPradVaiegwv1Q3ErK+lg5kDXsmDReT78UqzmmUeNKISJepb9I9Y83CJUj4KPOirbf5uXHXAhQ2
	NsOJQCEJ4ifmm0XwXsOtDfjMclDFlH1EkXgsB4dUcNRYDyAUbhCVgFUdw9P4uIOpfw6bwyJbo67
	GCkPfU6q70aMZVoEk/YoB01KIkJHWoCaj537CjKPHoW4s/7NPZXM2Kapa9QGiykCbUBkLJbqMsc
	eR7YbLRrWHcLKF2ov8p52JDDrZsHXM+VRyajKtDc5AVlpPche3MklmIQRDamb/EbORSHS0TNvkk
	G6RRvP92B9RKEzBK+tOKjJBJA8ECNLg4rrxOhlmm7YK0YD4kJ6oVsAXU+KZQdAU4nrB4jhFqiE1
	IXnJyNuJ0qJ6d8dpr6p9/NjPKzWXCSqB8kd0ZvqkqP6xpf1RkUAHxUpErzgJ1Ez9yI6ynCtGSLi
	FnkjnJ1ORu3iHSiwkwWsHQ1+B62E8fIMEzVg4WnSTHbJ2j0uGZMgaOooeqWwayE3ITNVi7KgjgO
	FKaaE2ofev24G2pFZGRc9kS9HHdfJQPn1VCt6LB+0/pzA8XKaANTeeM/wkSp6uNyCoVwFd3CLkv
	ZJjWbUaChjzoQWDxvgTYBZGncxI2RK16wZwCFXn1ePaBCAoHLC2hd0Y0=
X-Received: by 2002:a05:6000:18a4:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4d1e9b20868mr23059982f8f.19.1796667964177;
        Mon, 07 Dec 2026 10:26:04 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:03 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 02/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Mon,  7 Dec 2026 19:25:45 +0100
Message-ID: <1bd4a9d500af8dd169bfb6258039fcdea66d996c.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Document new VAR-SOM-6UL configurations on the already supported
Concerto carrier while retaining its legacy compatible. Add
VAR-SOM-6UL variants on Symphony and DART-6UL variants on
VAR-6ULCustomBoard.

The new compatibles identify the SoM storage, wireless and audio
options followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

v4->v5:
 - Collect Krzysztof Kozlowski's Reviewed-by; no binding changes.

v3->v4:
 - Split the board binding by SoC, extend the existing VAR-SOM-6UL
   entry with new Concerto and Symphony variants, and add DART-6UL.
 - Drop the redundant -board suffix from the new carrier compatibles
   and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 39 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 6683116c9402..526e45ceaf5f 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -837,9 +837,46 @@ properties:
           - const: phytec,imx6ull-pcl063        # PHYTEC phyCORE-i.MX 6ULL
           - const: fsl,imx6ull
 
+      - description: i.MX6ULL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ull
+          - const: fsl,imx6ull
+
       - description: i.MX6ULL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+          - enum:
+              - variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+              - variscite,var-som-imx6ull-emmc-sd-card-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-symphony
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ull # Variscite VAR-SOM-6UL SoM (6ULL variant)
           - const: fsl,imx6ull
 
-- 
2.47.3

