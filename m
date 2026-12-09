Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851024;
	b=x5GlqwN+qCylV15VrzJKin6VsEiJGTPunw438ZkT/ukNbFUGT4nfnfN7/vUz8YRCs7q6
	 T1xqKfqTxpfDTcHeTEgtzK0A6glQAJ5ex3ljQhAaH7c5ItRWAE7Yim1bsdEOiMvVmXarW
	 ZwUo19y511C1n3RYZkV2/z2ut7a1VaIbN0K3WaXVvKJsdkpCugrYDpVNV7cF7xlfmEbBN
	 /3aZPJzShAxuIUJzsd5NZJUgDjhrprqsj4HuATK1u+vM9TB3SNDTE1zsOwGfoh1H5y0I3
	 nR9PRmYXdKqyfUTytDs3ACbPXEpIzzpJF3dzEY8obZPh/Ack4NzC8etSsuOh7GYM6Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nsnz2/UwMHYzE+szgyGpMQ7JiGXAiPB5B7vyPk/fLl0=;
	b=DZIEGLJQbTZLiAelfEzc1DE6xV3HFLEtUjHFAfbbVeJtWyqiSxdN918lESuUp66Jpz1H
	 4OwPkk/v9IoUiigD/JxvgBtBNP/uLgvC89D/kh3qQB1QfpZBibQiecLM+fOuyZ/etGofv
	 xC0siPHtjrTgcLR3qIj3Yg5f5qAUOvBBEi0YmfGkAqE9bJ52abHgYw2Bkp+N+kNVfeBoz
	 7S8XEuDzLH0WGT2Ro8R1zcXv5wJzZn8A2nuZYbPyCL8scZSYOS4C9tffSEWJHdpFEDus2
	 kOUQ0r1pHCXUtEIgXCQjK7E4Jr5Bbg57Y1a+Rx+Lfe3kvtQjlxkfTEA2FJgf4KUNFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQcfMibK;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60168606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60168606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQcfMibK
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874e580e2cso284305eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851023; x=1797455823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nsnz2/UwMHYzE+szgyGpMQ7JiGXAiPB5B7vyPk/fLl0=;
        b=KQcfMibKzW1lkVJtqqre40t+Z+QBKjpBl+4ThF2KPkx2JCuHvLNY73MTv2szD2AsdG
         WBZeYCiNJ8bT+Yxm0nn0BEpfCYXdUkUTk6ve8vcr/nUljy5JzouPxRqXG/8f4HAqphNw
         34hcwTKcXRCwBpp6lj4DqGUdUzfSNTpEJiC/5aLg1X4qgL5+4fDszEp4L1sn5VETwBYT
         i9Yg8a0z7vU0luA10WihPmeUQhl5MbGUK10n8U448TlVNJx6KGmC8KC4Xayro6D1dYLV
         imojJ9Xt1kEZxOvlhpy94hSARAWUiLCc4Un/qvCqIUg9nN58CgL1arnGcemHKmRga/YN
         lqWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851023; x=1797455823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nsnz2/UwMHYzE+szgyGpMQ7JiGXAiPB5B7vyPk/fLl0=;
        b=ACchNFmy0cJufgnQQ0uRXaJt6wSHMDT3da0lAqd7rRTclkaA7GM8vl/D5gBYKMhUPo
         qWKGht83VrbsUrABMouvCIqKTwVVLRkewIabnopUdGgM7UO6q3DYcxjok712pAwdpoFQ
         WFcVhHeU2lcJIHYxmVMuyZncF5qzbfvZak9NWgU26RsUXAJTjQjC8S/ZADl38eadMXwk
         Sa1KnOa/9/XYTfIV4Q5x9T10ldZ8Qli9Hk+LFd/+YEYmM/A8yp8aosPw6h1F4YJ91pcJ
         pNFOwQDxAPEbzmx0J2sI4T/1fyaT6oG9ocByo0dR2dPq3nkLYWM4sTlE9SeftyM1sjCQ
         uTcw==
X-Forwarded-Encrypted: i=1; AL+hErFIckNV5O2W6hoEb15AjpuLmbILq28gtdkuKXyORxrh7wxavHIpPdyCrmZXgWNpVY0KrDYuVlGQZzTLU3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7epFOJKMpoBv9x6wcX78OFlzXvGMjfZVafTMbd9uuGtllnNS1
	J0J1So6zyU8L9s8+4AQOV2jgqAPf7Og6X0+KAZb0sgZ98yl1S9M0GzTT
X-Gm-Gg: AZFdTZcB2r/tY5u4ukTuFDQeXy1mab7XlFiVWnbuIHtz7ugfDxA6QmZ/quRu7MadqHt
	/BhIe55VXpWCad2hNm5V6kG0dRUPBvLRgsffxymq/o3b3+QOrG+G2GJ6TFrZJZda/X8T3guq0aB
	HkdW/Tx1afmw3NLHSv/ONd7fSkCeI0yOtCDLiGuLPS/eif1/vB5hB+tBbV73OSpXdmASwT9DnSR
	Q5BTjLJAWgyrDEsrZ5RVwlGcKXwr0tKmBO4AjeV9WfrgEKIHcHeGjJpD/36ajAfey2ksmY0RwRi
	psNJxk4AYtCqIioqP4NRU/SGl2QkBn3NgmeQrSlTiFOT3qULiMZaUJ5VAUjuVyhAUaukMQgq48a
	ahP5+AzjumztV0uDEoQrpDSZ98/5UftGSLtKABwxWrzBdMdr70kmgxRJicbKDP8MJn81+JeQrAb
	VlMKR5ljg3yu2m3s5Wz6w1/zT/e27nrYCw/HgcCe8BTfTG7aClYJFJeUpyTvijKZs31zoUacWD6
	ipHtqfePTsU25Mwgfx0wpGCHyNVO5yFz4aP1oeU0EgEIyOhBGWk4GYO4PHBpY9bwkzsCUzgSznP
	BGWj8JpBn+u30alNsB0Wh12dAcliL85Tn4IPImnS4w==
X-Received: by 2002:a05:693c:88c4:20b0:381:6297:8f99 with SMTP id 5a478bee46e88-389bcc30bc6mr4853857eec.2.1796851023527;
        Wed, 09 Dec 2026 13:17:03 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:03 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:12 +0530
Subject: [PATCH v2 5/8] dt-bindings: arm: omap: document missing OMAP3,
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
Message-Id: <20261210-ti-omap-dts-fix-v2-5-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=4346;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=FhkJw/sNFeEB0uIyobQHUthDpDwOyzAMls2bBrjwzXs=;
 b=R+xt6AYXwVCj5TectLU60lq2pCtcq5Tp0+xIrv/HuKbo0INt2xswrnRZKBAUMrrROAjAAJOj2
 j1vEobOpWUsCbVequb0ErQX/tGSgAZue+M7IivQ6CjBh8qs6mYo1lEW
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several in-tree OMAP3, AM3517, and OMAP5 devicetrees fail dtbs_check
root node validation because their compatible tuples are missing or
incomplete in omap.yaml.
- Add missing "ti,omap3" const to the Gumstix Overo block.
- Document the IGEP OMAP3630 boards.
- Document CompuLab (CM-T3530, CM-T3730, CM-T3517, CM-T54), TechNexion
  TAO3530 and Incostartec LILLY-A83X based platforms.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 56 +++++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index e0af554388669..86c68f118c5a8 100644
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
@@ -91,16 +114,40 @@ properties:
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
-              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517
+              - compulab,omap3-cm-t3517
               - teejet,mt_ventoux
               - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
               - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TMDSEVM3517)
           - const: ti,am3517
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI AM35
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3517
+          - const: compulab,omap3-cm-t3517
+          - const: ti,am3517
+          - const: ti,omap3
+
       - description: TI AM33 based platform
         items:
           - enum:
@@ -241,6 +288,13 @@ properties:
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

