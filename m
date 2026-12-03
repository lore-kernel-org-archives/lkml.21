Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302058;
	b=ggozKrN8f4GD5Lfu3ETpyAyx8N/7InE/OQMEFcd/yBTHBzH3TNpkZEY81H1A6c+hCell
	 rfUJTFQoOcUiwh+eWzddV0DnJvmcCWAAwM4Y354Gus4lcy+Fn5PCU+3S8OFdkx3//5ObC
	 VqO+hquawdHyY3D3KgHQ9A2ebzK2ctI2N4NhlTkvzujCJc9F3CV2v7QlKaumqvPrvJeMf
	 WsjLNOiNMFw10m5MQRn26i9oeV1Y2x8JYFh4uJWODGeC7uIsP8iBYcL5Tiv1/EVAXGnTc
	 AZQEUoQi4SOLwLhxJ5tZKCqVlYfK+iYBb6BOcdt7KKXKYv5KY3kKZhTby67z8iPBRWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
	b=jpGzSdDp+PitMgM6Bg3cEt8nk/zMmDCYdI2jXfrFrcrdo7LMigaLgvSlTLlI080QA0tM
	 ElHJaxdEB68U68vzBXwqrca0sMZ9BsJn/NSu/jGWM/or3h4KsqrgVfWd2e3xnY1pdrnjE
	 Pfucp3+y45BO6B7B6ep0WhsMyexGwTBnpFfh23glraQItjyB7bQKn/TyxG0uOloq6BUDN
	 tFge5z/ydJT5MlLdh0isq8nvIoYyoURGxWLRkcmZPPcYEHzBmKDghQ6blMfGybBVXugIx
	 SIVtUtjOVbgpP3EHVG1OQKoaaWdFHszUdzUzszErdRCsygUFws9cqiAX2Ns0dX1P0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbHilXLO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576E8606A33B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576E8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbHilXLO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so10114529f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302057; x=1796906857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=QbHilXLONQLjiuIJtGMvUGoYM8JIfj8qRYd+RenAxJpgbHyq167aP8oGbFy6msZ/6d
         NJOZK7rbuxYzptoDCYhDkD7eLYFH9yUFaUwMVzJxzBouRA3fADEM2hu5XpmXa6nDnRL4
         4DtWmEWegKA7Ktsp8G/zv3kwdaKSWpwC/4YZJgfrckwEwxceQgq/ZLxBo5555aEJIjYC
         lxD3xiC9Vs8r21J6dxyFen7s6A9Z4nYQqE8ovpkNPIIFuW8hlm2SHzEuGlVsnLHFTQMo
         BxT4H9n+J4n80J4yCOmC63x294VGhnURipyZmVOiqcSOMP/+qb88aYxF9+22hFCRRZ/E
         Pbvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302057; x=1796906857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=0uWs7dmPSL7auP+HUW7jGbPoPb+wuCaMBkPevvs21U/WninZu/iCdmQqph7y7agh+l
         3B8boNu30gI0ebC169h4QwIrUFBxH1X6cM0904Tq71SPItB3YwJxhkxG880Ow9Jb52GX
         1X0S5rIM9uuisZSKep82u7JEt5WfskyVKE8qxDKNw3J0MfAxT3uup2RUOakmP4VmK9pQ
         SZ15cFciK1VIuVcMsVL2DXhB2fTJ+MDZ9cpwJTWd4irDfHQ+GdldVdZgCUX9SkYiJorA
         MZQ7Nd6qxMgd/wUoajPbDU2cm06JL/aJcnTP7wMY1Pu8WdWY6xSvWYsvTSIngG+NimKH
         VXCg==
X-Forwarded-Encrypted: i=1; AL+hErGVd0Vnmft2iIrnv0f+4ojBIVerk4xcHy1iO11T6YETT3QDoEgWmo0yqvPW4INvaaIVyF1tgpgILjTDZ18=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gjch0OZjvxzDAuzZGUPE9pGRSeR8TFgKIP7AftwIjE6Lxso+q
	gmslvZFC/382kq9RCsI+boEhP6fOKJAzrsQ3BEeZfLO/WArGFt4kawEP
X-Gm-Gg: AZFdTZf0+344q/mX3Po4rvuFNailyonxNyQzT8p5boj0ekkNtW0nabXm7se+P4tjO/q
	XQoKDU97CoNz2B5rVNMe5H2RbQNYjq2vkqxBJS5evpHdN/YplQPpS/NBRXFuRG2q7ahcRI/8rA0
	weF4YcrY7FYOWGNmQ9vnnhe0nJk6KTye2W/XH0otPubvvsJeppRhfsv/zRLSOgSbng0AEDHiU7p
	hACkW8y4Xnl+HXSHSiTicwHeVZcKotatWtMoT9oLcXUwbo8ebjk7woBD34wvm28XcyZVIpZzyCB
	KI1+i62QDkuDP/IfR6tMet7RZNA28wiK0ztgcmcVDkCXYp+90E0lNBNF8NxgyIWbcVN+nfpNenh
	b9cKOJ0pw0r+WVymfkuqGEDctf7JC9A0f68CpN0UuVntr2Q5VYlj/tpJSQLEKS8ZQn9Jbm3aWRg
	9p8XOPGnJxfTO03trA6Uopro2PIwmVsnA8/rxoHLEBR2PwmF1psBtEAH/1GrZaLyfKLuUt8p2JP
	WxawacUOviVQ07kCzmZU4AeuNbaZJFaxonr38jmx4WyP5We6gn8JGqRjP7XpRnEjC0HIyx8kZDn
	NEYywX2wUHYE7gCHsBUfnUQz5XNB0x7kmy6i
X-Received: by 2002:a5d:6f0b:0:b0:4cf:fa10:2d31 with SMTP id ffacd0b85a97d-4cffa103183mr2668720f8f.25.1796302056597;
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 13:47:27 +0100
Message-ID: <20261203124733.2101884-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Add the master clock input. trivial-codec.yaml has no clocks, so move
the nau8810, nau8812 and nau8814 compatibles into a schema of their own.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 --
 2 files changed, 51 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml

diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
new file mode 100644
index 000000000000..285dc08ab289
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/nuvoton,nau8810.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NAU8810/NAU8812/NAU8814 audio CODEC
+
+maintainers:
+  - David Lin <CTLIN0@nuvoton.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    enum:
+      - nuvoton,nau8810
+      - nuvoton,nau8812
+      - nuvoton,nau8814
+
+  reg:
+    maxItems: 1
+
+  '#sound-dai-cells':
+    const: 0
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: mclk
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@1a {
+            #sound-dai-cells = <0>;
+            compatible = "nuvoton,nau8810";
+            reg = <0x1a>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..9fd2802bf391 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -27,9 +27,6 @@ properties:
       - dlg,da9055-codec
       # Nuvoton Technology Corporation NAU85L40 Audio CODEC
       - nuvoton,nau8540
-      - nuvoton,nau8810
-      - nuvoton,nau8812
-      - nuvoton,nau8814
       # NXP TFA9879 class-D audio amplifier
       - nxp,tfa9879
       - nxp,uda1342
-- 
2.56.0

