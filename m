Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850971;
	b=sni+xFDW2WL+mbdjYzzogk5R+3sliLSVGkHzOdeow6roKVORQNHVWy7a7dfzyaT4XNim
	 cCwKjaN4ca7IT1ln3xxnNrHpvqecddLZUCcoRJYmPrg7+tSvZSJCJeQX244soH2ESi5NY
	 g0tsWHlnJ1lWKjuYPMPEfhsS8y6JCDTvGDQTUOc+RUh4NTSsC6ulgQDOpfgb8oo3Li2FH
	 EVw6LjUFM/hkHMFLE0/HNntGypiD9oDafwG89p48DXMV0jBDW7Rezb8ffg5xRDn7vx/a0
	 LTZsWr31HYZ0hxSeyA6agC1jc39vO0VQZUsX48p8kjAZk2KpWAU1cv8Nt7ObV2YhAVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
	b=A7MxcxDovFcMHJ7mFvzKEaq3IDFyFYdLWQonv3Dcl3CCtqIFW7k8AFvvzuo7HMJ6RBGr
	 qlQUHgtnkKRl+aHdGXB+MzBYjpHeywOJVymG7H8I4KPXMdWoN0wgzc8ER3VcXedigpmqB
	 y+L1XzwncR7XaJRtnBK13vXeIY6Of2BkO66OyDWHRITjhRUSwuI9T7x+yrUdasCI9x7Rt
	 L6eZfgEdvZYyq8AqvsBy37QYuM/XlHOI6y7P2pH9AOh2XtNhNSQUB0iZK2pP8SiUlGVeL
	 pEnKel9DOv5nk7Pb17Yzz9ogxvVCklgBlXQ5MJKijSRWPlJBFvihKBpxjz/BAwvbCNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn4D5Vrj;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C412606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C412606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn4D5Vrj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874781f6easo215264eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850970; x=1797455770; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
        b=Nn4D5VrjUgG3QmB6nkdDtKkTqYjICtVA5n8DSruyXHu3uVA6m2Dvl+b75xB7AM/4Np
         qv7qpA7t2tdemIFzEw1RYSV03yXrbXfcU+AktOAzMSxUjTdOGXOGpdcbk5wCM+20ULTG
         EnVdf29ueZGMpOK29waoXFKAvutoR/WY+uIE1BSG/rWA5Z2QcurLYtIarKFlKvEoH/5/
         8wiIXD/AZ34tfzvOjYw1PYxfbPDXwoJ6tHY2Qo6qECXdw557bZPbjNBKB3sGqG0bCa8e
         g91jvfWMK+L4pm3Gk6ObHKIwEIOkpS1uVCqqxEj1CxPe+iHj3La+yRpskQ0feFjiih7/
         qUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850970; x=1797455770;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
        b=vr0qoBRGsABFvOTaFWol5iqiDBoVbbw741PwheFwo94XJiQ0m3Jae3lddWSx0H8uIm
         vt8nTofCEhaDNCFJV6SIwO3QbNZL9mwZSjX5zylqYqCOLZaQeFJL9XQv1M7W9TvljndD
         VXXV4UtOIsHCFSSKhv7Jw3p3sKG3aJzyAcv7QbpvxseRr+U8KTFz0K/duv1TLe0LDWhZ
         0gzsrWvPuMKx1fQkoHd1NUW+lY5xzvQxl+JXQO0Nq2z4mZXsRbWMpiML+5TjeB+hIq52
         rSH8qlfAbcdj+rDSf5KRL9817Q/3ekustU/pGtmVsWNmfKksXGWsrWdC21gwMVZ2sJJ3
         yk1g==
X-Forwarded-Encrypted: i=1; AL+hErGh5Psuv5vvuZ3OJPJglPLRo3GEH9JRsE44uhGO3r7ZtJgKRoR2lKjjq4rWo5jiqA2bTxN/yTz43mHtaxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmsc6VkwFbXrHDdJ8tvQLi3hKs3QwMiGYLfFlymTe0RTiTooS3
	Um4up4npNwIUjH0fcPFvPJ3KptvtKPUSDLEgZlMg1xCAygdaL1Ovad7Q
X-Gm-Gg: AZFdTZdXeRczLdmwHEg+xnLyXYsOqsRS0INS3uhObWfVc/lZSYzF0Q5x/a4S2u84ElZ
	JHKE/NXF1y6y0dG0INlYvuZLy3mb7Xz5lW+w4jyehNYmX/OWwd6LP9zb8YHjPxgsgeye/lBrShR
	jSh7kcNjMjgUTFFac8dH6Xyy0cuhJ4+k6O5Jrsx4KjEcKnd+pRyLR95I+D4kXlyKyNNoQL0h9Ry
	AWlbmaVOEt3FtAEZPSnf7zb53u7UPYtAO6N0BOtkylggTusJXa28NTgHSSNXslH3REYZvcViSCg
	pSNwtnkya6sWdVZGgyGPklKEayithoRAck8d+q4eqrkyIrfsSDV2uLCDjZ9QImcBDjHCHGMyTTT
	DWNP6fTESU/xDhuK8AaJXiH9JUbmqKbRhfqSSRvXpQnkpU/pLo5wo4lLzUYa8m2yW6o6X3HkjtY
	EiX/UQofNFwUffaXteNhWlEMnoLXNoUH3bSp4j/VeprmShV1EhMlOAHRNsZ2oKAtLecV/SAYc2a
	4KsMmGbvsXFKP1UdC9u4GAtVfZPgvT6wNZgpA3xwC8wyBxAcYYnr8gVC+otud3CZaoMTgl5/jH2
	l7iPmCpcfX8XbmWYMtmsmJlhZTOHZnkcLW/CZNHOpg==
X-Received: by 2002:a05:7301:c00f:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389c3b9d136mr3724977eec.2.1796850969948;
        Wed, 09 Dec 2026 13:16:09 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:09 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Subject: [PATCH v2 0/8] ARM: dts: ti: omap: fix dtbs_check warnings for
 omap binding
Date: Thu, 10 Dec 2026 02:45:07 +0530
Message-Id: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQrCMBBFr1Jm7UgmLcW48h7SRWySdsA2JQlBK
 bm7sbhz+R7893eINrCNcG12CDZzZL9WkKcGxlmvk0U2lUEK2RMJhYnRL3pDkyI6fqHuW23Imla
 qC9TVFmzVR/E+VJ45Jh/ex0Gmr/21iP5amVAgKSGlIee6R3ebFs3P8+gXGEopH5aVBDeuAAAA
X-Change-ID: 20261109-ti-omap-dts-fix-a63ad1ed3298
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2837;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=tlisH8xlVTtaUYFs7UiFRlFeR6/0Tn0tQNLmbdEbQGE=;
 b=czIqa7dTgz39mP1VadPGbfEW/R4gvCm5AY80V3gviPHn4/KU1QRhOc0VzNu7qhgE4NJyPPkO6
 YuNXvhdDKcGDC5Ebi1Zwlq4+iH+yRXMvcaZ8nUCHsw2iGoJpH7+GWIC
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several existing in-tree boards and SoM variants were never added to
omap.yaml.

Patches 3-5 document the missing compatibles to omap.yaml.
Patches 7-8 remove redundant fallback compatibles from
omap4-panda-es.dts and OMAP3430 devicetrees.

am335x-nano.dts and am335x-pdu001.dts only specify the SoC compatible
"ti,am33xx", causing dtbs_check warnings. Add board specific
"newflow,am335x-nanobone" for the Newflow NanoBone and "eets,pdu001" for
the EETS PDU001.
Patch 1 adds vendor prefixes "eets" and "newflow".
Patch 2 add new compatible "eets,pdu001" and "newflow,am335x-nanobone"
in omap binding.
Patches 6 add board-specific compatibles to am335x-nano.dts and am335x-pdu001.dts.

---
Changes in v2:
- Add "eets,pdu001" and "newflow,am335x-nanobone" compatibles in
  separate patch with corrected commit msg.
- Link to v1: https://lore.kernel.org/r/20261111-ti-omap-dts-fix-v1-0-19022d1ff4b4@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>
To: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
To: Roger Quadros <rogerq@kernel.org>
To: Tony Lindgren <tony@atomide.com>
To: Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-omap@vger.kernel.org

---
Bhargav Joshi (8):
      dt-bindings: vendor-prefixes: add eets and newflow
      dt-bindings: arm: ti: omap: add EETS PDU001 and Newflow NanoBone
      dt-bindings: arm: omap: document missing AM33xx boards and SoMs
      dt-bindings: arm: omap: document BeagleBone family board compatibles
      dt-bindings: arm: omap: document missing OMAP3, AM35, and OMAP5 boards
      ARM: dts: ti: omap: am335x: add board compatibles for nano and pdu001
      ARM: dts: ti: omap: omap4-panda-es: drop redundant fallback compatibles
      ARM: dts: ti: omap: omap3: drop redundant ti,omap34xx compatible

 Documentation/devicetree/bindings/arm/ti/omap.yaml | 107 ++++++++++++++++++++-
 .../devicetree/bindings/vendor-prefixes.yaml       |   4 +
 arch/arm/boot/dts/ti/omap/am335x-nano.dts          |   2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts        |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts       |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts         |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-ha.dts             |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts      |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-thunder.dts        |   3 +-
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts       |   2 +-
 10 files changed, 122 insertions(+), 9 deletions(-)
---
base-commit: 65f4ccf74634be22d5e57d7159d667845e354c42
change-id: 20261109-ti-omap-dts-fix-a63ad1ed3298

Best regards,
--  
Bhargav

