Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189452;
	b=yfbIJjsGE785kw/FcZf4d66RYkbK5z6fbj9qCDnEyGTTocrTlovwq4rrKiTElyzkgU7B
	 qY+wnV8ng2f4Rk3VUjm7bK/fUDhsKUsmpEyqgiKyQkxouLfax0JQ7PrRmre/l2ZhkPdV4
	 L6CM4ckOqwWd/CH0PXa3dG8fTtKxYaKnkqtx5O8wdjufIg7eLx2LbIoZSaU18qIpmffLa
	 393KeSNyYNW/8jEX3TKapcO48O0vpVFSrjCKwbBH91Wx9eJlAUlsOvnLOxzCysasjaHud
	 nhGCeE0UBqKOYtLfRdAg2cP0jKxvjtHXdbh94TIrz+QrBpxoxHbTj1uv3ki3Supt/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fNYq7A+Py9jkWeJ1C9mc/LVaURPyx8tnwAocksxhI2k=;
	b=S+aKEMh/oDEscmx/MUaooSYmNSm19ygb28mSgyrBYwG0dURNTGsQZlJGUccHNx8rAAGk
	 iaWfr5odOjfAHPMtJ75DiwpyqdgEICybw2+BNEt8woRnAdpY9+MwReigZiDES6gva/MSO
	 IxA66XOKvAUUadfSJlgP+aipSa10qo0P+J+j8B/1BplLNQVbJgnLhrqpgIZ9l+4eC/AEX
	 ETMIyxP6LgsJ1Sy2xWhC1+tVKslqWBx7+oMOnEMgXfCbdZx7cLANOto1BLgBvj+Gi08vO
	 D8PukFTdzNsJnu+C4gqaAoJJhKTEWQ/sty/QayO5WGrZECgtYWY4mxuLECGro6HlYXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jt1c7kp7;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8E1606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jt1c7kp7
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5ea60f6so22480c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189451; x=1797794251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNYq7A+Py9jkWeJ1C9mc/LVaURPyx8tnwAocksxhI2k=;
        b=Jt1c7kp7XARrPndUNgxOr4tTp76KDcK2Hno0gEe5wsxCgXZ0Anq85QGpuPcNhtCiHd
         +MvDZp6/YqdDyEJ4+BPWPU4tPoXT3BBOzNfo3j4Nftw15kqJL74Nz0O9+QNfZw4TTQX/
         mpM5LHiU+SFfP2sLQ9WudApqoWJhPEGLw2/goWKaYVzneQVNyoP6Sb59/eYx3HtMBTuD
         69gWNEYyGxkNi1kLKJcjEMogKjdul7xovgINaZOZRpbENk1vpcOY81JsDtoeQ8Ko2QHo
         8GBFjXu03S6p/VGz4lhEGRLpq87+bBJdE6CHeCA0/d6xKWMCi+dlILTECSL2Bwmurrli
         UNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189451; x=1797794251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNYq7A+Py9jkWeJ1C9mc/LVaURPyx8tnwAocksxhI2k=;
        b=xECQB7rEQSJM7lf++OdgwzQ6Q1hmo3jnCqXmL0EzSWrss+wrg6bkMPBFgrKj9amasu
         MST/ZnPzEZ2vxKqYmyC7I3MAufrIPo1BjsGvSEJntafNeYsEjv3Q52v5DqCW+/Wraw8C
         Z0VBvzg22Th0h/Wk1nrq6ZLVXMUD0joHTim8JVifnxKwiqS1Hb747dx5vwzJss8MgKZB
         NxEWRiUeYGKuMPzhogvpa2Bnjo/o9MXwMdxbbHtq2TkusBWy3pfbY36tUdxFTWM3qyv4
         XyHiZ+jKNBm+lryrKZiFAavlygOEMgmV3u7NNFToc+++jbk9I3obJJHTV5EhkPgxsABI
         W4PA==
X-Forwarded-Encrypted: i=1; AL+hErF2ER7bwHEnERmwM1gUl7P5iembKUbekzL3dj39xQIUce7XpBF9c+meJOy6Pnt1mragq/groNL+rCMPHyg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G0p0bm5XI4C4VqXXYHVQ/u/oMaFcKQpHPJAZjQslI9OQleALZ
	YnoHKaQbfiDVYZ40PtzhXCaQGOuVBmZirmLr1zM8/3Nd+7WMNikTMkCe
X-Gm-Gg: AZFdTZcoE6ACufWfZMxRgdraXBr/Y0rSEfSg25PMnvWiQo3TcGD0BfEbQ6iqMu71xhn
	nt2CLvg6SWZOtEyzo7MDF7iilYAhh3/5LNbWsUDyYu1T/2CnrtJbcqXWqYL8GV0oD0uJkHZ1kW1
	d8VNyxAshnWVtZYLYttOcClMzW6pEq1obDyxblmzBGG8r0KvRBssB7skv7OIJ3esVXK+Q/c05mz
	7wpReACgd4wOyFb5fqMjgVfVLMND/vKkaAkJt4AbagiJED1enZ4jYzhbfGozJqsBqADgpnHjauN
	DM4J6KRB7n5ttXH1CnTSInQ2h+bjAUZqCHGttYKnAqO9FwARoTyb1T9zdqSeyz01zPnL1qmA3B2
	sEgunf663Z3AS6LoD12lfiNOl6W+m56Mq3Kn2W2HxWbqaeaT2SKdXefp9KuZthxZjIwgmG65ZI8
	6ObZ2cHPucIs5XIZ8r7TXek+ncvkVm+qW/yQQp/T7uW49O0grLlBVuD9Ho6UFi8Xds6+ik6pu87
	dMlQ3EoMa2I5iUtuZujvaxtVflp69r6iB2FOHtS0KmRYZ0wP9dGMeAO8IC5PPLbkuxJTlnfxKOc
	cMzyODzaEbiGEgybLc6dkOI6NvW7FOX52mBIUUN7Qw==
X-Received: by 2002:a05:701a:cc90:20b0:1b6:2ee6:b65a with SMTP id a92af1059eb24-1b62ee6bc05mr3886166c88.1.1797189450494;
        Sun, 13 Dec 2026 11:17:30 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:28 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:46 +0530
Subject: [PATCH v3 5/9] dt-bindings: arm: omap: document missing OMAP3,
 AM35, and OMAP5 boards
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
Message-Id: <20261214-ti-omap-dts-fix-v3-5-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=3934;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=3AY37YeKolp1nPARx7Cghnn1PtzAcL6f27+BgJrvLbM=;
 b=gZKt+QlH3CsGQcHGqRS2gScz+fxQgWDZxKHTRNvtFZ24ER3W3CyMWzsquvUl1n120WZCS0vKk
 hmgcSsdqu9BCaqFtCb/kQObSU96BU8mkUs3SFTAYVdzjQ9bTImsYs40
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several in-tree OMAP3, AM3517, and OMAP5 devicetrees fail dtbs_check
root node validation because their compatible tuples are missing or
incomplete in omap.yaml.
- Add missing "ti,omap3" const to the Gumstix Overo block.
- Document the IGEP OMAP3630 boards.
- Document CompuLab (SBC-T3530, SBC-T3730, CM-T3517, SBC-T54),
  TechNexion TAO3530 and Incostartec LILLY-A83X based platforms.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index e0af554388669..0a6047f1f85b9 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -50,6 +50,24 @@ properties:
           - const: ti,omap3430
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI OMAP3430
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3530
+          - const: compulab,omap3-cm-t3530
+          - const: ti,omap3430
+          - const: ti,omap3
+
+      - description: TechNexion TAO3530 boards based on TI OMAP3430
+        items:
+          - enum:
+              - headacoustics,omap3-ha
+              - headacoustics,omap3-ha-lcd
+              - technexion,omap3-thunder
+          - const: technexion,omap3-tao3530
+          - const: ti,omap3430
+          - const: ti,omap3
+
       - description: Early BeagleBoard revisions A to B4 with a timer quirk
         items:
           - const: ti,omap3-beagle-ab4
@@ -72,6 +90,7 @@ properties:
           - enum:
               - ti,omap3430
               - ti,omap3630
+          - const: ti,omap3
 
       - description: TI OMAP3630 SoC based platforms
         items:
@@ -79,6 +98,10 @@ properties:
               - amazon,omap3-echo             # Amazon Echo (first generation)
               - compulab,omap3-cm-t3730
               - goldelico,gta04
+              - isee,omap3-igep0020
+              - isee,omap3-igep0020-rev-f
+              - isee,omap3-igep0030
+              - isee,omap3-igep0030-rev-g
               - lg,omap3-sniper               # LG Optimus Black
               - logicpd,dm3730-som-lv-devkit  # LogicPD Zoom DM3730 SOM-LV Development Kit
               - logicpd,dm3730-torpedo-devkit # LogicPD Zoom DM3730 Torpedo + Wireless Development Kit
@@ -91,10 +114,27 @@ properties:
           - const: ti,omap3630
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI OMAP3630
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3730
+          - const: compulab,omap3-cm-t3730
+          - const: ti,omap3630
+          - const: ti,omap3
+
+      - description: Incostartec board variants based on TI OMAP3630
+        items:
+          - enum:
+              - incostartec,omap3-lilly-dbb056
+          - const: incostartec,omap3-lilly-a83x
+          - const: ti,omap3630
+          - const: ti,omap3
+
       - description: TI AM35 SoC based platforms
         items:
           - enum:
               - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517
+              - compulab,omap3-cm-t3517
               - teejet,mt_ventoux
               - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
               - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TMDSEVM3517)
@@ -241,6 +281,13 @@ properties:
               - ti,omap5-uevm
           - const: ti,omap5
 
+      - description: Compulab board variants based on TI OMAP5
+        items:
+          - enum:
+              - compulab,omap5-sbc-t54
+          - const: compulab,omap5-cm-t54
+          - const: ti,omap5
+
 additionalProperties: true
 
 ...

-- 
2.56.1

