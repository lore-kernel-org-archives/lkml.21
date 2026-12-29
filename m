Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575991;
	b=Kf5uXj1b7lyl1WKldyA98WwW/wJq/y8mk6TxBn3UZxFseflVc8VvWXDpSL2ReOAvDNdp
	 z1elxRJIMA64EI3qQVPKcpKzzLLL3u8zVyMGy/vSyUcpmiJitxWweyYbBnOIypexWDb/Z
	 OBpfc6/8gdSkkY/YTno6rp4qFWfS2cN4sN5bh/J04InTlbgZ+72Wg6JO+gX03gtEUFakF
	 9KZmGECz1krmeqa3aWTgCGnK3KGDFxTGjFPXowFO/A4agAmYrZ2IO1FzRLqfCV/4eJ05O
	 zWj2pZ4zPXODXBY9+q6G24bgrmRiQdl6AlWW3+Wb8rMKff2bx2jKNwaJs40uQejc5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
	b=V8jhITeRLJ3tKTlQ5FYF5mBQ2mlB2rHa6HLX1juEjoZ3dH2oetYHwYVvLij7/58fQ9dU
	 BcakkwpqkkKtrapXeQYWBycZf2k/HonIRf1Mhvy0HlenmPm+yPqXbN/n8ie105qns05Hj
	 6p09OcR3LylsShLdGiuKOSjXQvj0CY+60454EVoQiMm3s0sJJPCMAUHlFbyswVvO8v6Th
	 EVTVL3Oj+mY6AxZbawRSQCo9POvnONvdUccroIk2XwZB5VQ+OLDoCAWOurFTAH5+qqEwH
	 0b5OiqHLBOXP6AWRYiocxArEXUpeJD+mXmp3oaCLU+0Vks74d1ah+O3xv3axTuiblNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BB5606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BB5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b098d8ce5so522467385a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575990; x=1799180790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=KN83N8zGqO8luoOrd4DTUisl+KAHRv5BX8roXlHMRnsmX+J+Eie39YjyEh4ncm2K4P
         dQb5x4P63y6GYVROFlhZ2QziZZAhpysNdmb9gAVrjSWPLWrlhXrFhC2G9EOEdBqkSTYj
         s+Jjh/hh94EL3FrcdZeXlKTjuVgcO0YSruxIxzW23niXeJYsXztfcMWqQGrl9S3n0Bq1
         98fkGzdSY42q4OHiMHxWCFY9GLMk/TS04lTj4yqrerly7dyu8CHyXoHPprHoKOePBpJd
         a12oXUox5x4EAvCCZJV3v/SfGepCYzbhK4hb5NAG0dEZj0UeH9oEcKtji4quOKutapDo
         I7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575990; x=1799180790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=i2+SttCAMQxBW8luAGyC1ofREEPuzMFpQ5p34rDCCqkFK7Y6lIA+AXwo9UgQgHL5X+
         CR/2BMtHe2B5MtnWjPvG3/UC4h/HvMdDBLPehUToCE3PChWOmNz+NCmdWIfNQIZRY2Lk
         127P4zwxndd5AoLNET36TG2CvqhRhBqspGGR0LR2SY4IfZ4GmjVNb2jtaQiPiclc5HSf
         TzXG8Pp8fdYETyiHKD5NYJtgtoKvcGCylOC4rFe85mfzrivzMdT/P6Lw7wu6M62bBVS3
         U0od9fWoTlZTZJ9Ln5lNhcZK7gUd3vJzxGd+aRQTzFeBySPhcqGTY6xFQIK3ZVsPybNv
         JtgA==
X-Forwarded-Encrypted: i=1; AL+hErETPTMP1RJoCWT6RmvWzJhoTwPcZAXfoSObkrvQnzR7OpSSiDM+b8A+yynhWrDH5t0lAT2yTzi3FkqEcag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVkpuidi9xtmQrL/Ko0l3k1uM6qNZrbuFL2hj9sNEyadp2fUme
	P/LuuIshH8ECgixRuuJYTqF4vzVgg0iH/vXzv1gUZ/IqNtbePFIvzqNq
X-Gm-Gg: AZFdTZeD5HruFYl+jBV6hVUQmBWwbQX+nW/FkYWE99auhIYB8+4TfFXcjDXo6C2WwYi
	VBZR7zTUH+OeA5TLiyHSDJe2l021XuHmggeU58BEPjWdIIG+DaChgHrSDvSik6Rt3t/wyGuBifq
	6147e4lRypqQxeCDgfVGcQgZUSKu1IPP5uzzYrRzQU+p19Nxp3TqVtTjLYnwD/bMIbwZby90YHK
	QVPtZyGb+h/RsjypBzLzKW+etu7zypWVvU4v5vK9VJ/67Hvh0As3N94yvDmQHuzsUIj1MZPXUp6
	8S7/sjIqW4V5nDxSETMMuzj/2bh3aBi075wfNWyU0E6C7i6+pii1dUmAyc68unp9kOqRM9FZyG4
	DQ/HhxB5dZWd1hBAEy8zsq1B38HQnJR7VafUsKh7zUPIfcj+T1xsLpE30YLg1Q8dCDPK8TBk2KW
	RuWC0z4TneApnBoKSuDawzE9+iPIC2y1fNQlcRIZr984X1M9NEsJqBUS7mi+QMgoAMwx0RhKV07
	0aqy6dAWDxzGSIL11rdlL7NYiQHko/J9cks+jz2ChxLk0eGabTCe5y/EHcWRsoEuVN9Pp/jyv52
	GfIn9hgM8v3WJxpX2mhWg8ncQtFcjgNpXZUBUw4R6k558Vol4oIRJhVjCX0E8C57c5JqZd4Lim8
	LhlsZmYDxt1KSuU4P4ptwIjTGlqbhdvZMXhPFq8bFcuORcrMkNNE/3kgW0STq
X-Received: by 2002:a05:620a:471e:b0:94c:92fd:38c8 with SMTP id af79cd13be357-9562ec8fb0cmr4923313785a.82.1798575990484;
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/6] pinctrl: samsung: Add gs301 and gs401 SoC support
Date: Tue, 29 Dec 2026 15:26:21 -0500
Message-ID: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds the pin controllers of Google Tensor G3 (GS301) and G4
(GS401), which have the same banks. The three controllers in gs401.dtsi
need the PMU support in patch 9 of the SoC series [1] to probe.

Testing: booted on a Pixel 9 Pro XL together with [1]. With my development
tree, which has the same callbacks, suspend-to-idle and suspend-to-RAM both
work.

Based on for-next of the Samsung pin controller tree.

Changes in v2:
- Rename zuma and zumapro to gs301 and gs401 (Krzysztof).
- Make gs301 the fallback of gs401, not the other way around.
- Store the wakeup interrupt numbers of gs101 in the bank data too, and
  remove the counter.
- Move the system core callbacks to their own patch, and skip saving and
  restoring the banks in the device callbacks when they are used.

[1] https://lore.kernel.org/all/20261229201955.731569-1-trijalsaha2012@gmail.com/

v1: https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/

Trijal Saha (6):
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
  pinctrl: samsung: Store the wakeup interrupt numbers in the bank data
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Support system sleep in the system core callbacks
  pinctrl: samsung: Add gs301 and gs401 SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 ++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 221 +++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  34 ++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |   6 +-
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  57 ++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  15 +-
 7 files changed, 352 insertions(+), 51 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

