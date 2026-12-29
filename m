Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575816;
	b=pqz3YCLlZvW6eBvD5nj0WuacNMr60+vkPdRCJn78FfbjWABsFZC2ayI1Q5YfS0uyVTbU
	 hj8fRldiAH98rx8rhEKzcQrKAPkURz1C0Z9F1UPMqupsWA8P2ilcUtzTmZiMMT1HJt+JI
	 DaOUL55W7WtvbzzC1TEWjBuSxxk7kNHfV2uTvuXYC7OCXHX/cgpSvacqX2FR/yt8uqOdl
	 KxOpq4ZZ6vvXUiOHv5DnRaadGPCeLTELygCccWJHaeO0C4TvrClia4ImGgnRT+YV1HGKq
	 Bjpd00Bas6VKK6xt6eIHltFv4PNjdIr/YV6An7CZeGw6MQrtJrseUj+nIm4XwlH8vNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
	b=jPITi5pObRqkE8BolBMEvxRE3y+a9sDxQSLMuq3sl0H7DSevIC5+ZXzBfMfjYPyAgJH7
	 kmGW2cb/w5e2HONaR+7OxdCHU/lmnsEfvrvZNhHVHuG4uYWgx0kNn3RuQdOSno6b3kAFD
	 kpWIabCvORDA0r7DnPHsRfrttkvXmG7JbPkK+6QE7b0hx1acETn5Kir4x0RfDd0MGuhzI
	 jOF9Fv6Pdrg09lcGb3Gcdo+7pgUehAqYPFBQsKnDqJx5J+osXeYppa2oouc6S8WKPRFR5
	 N40pBT0sOjg7fFueb80xcnVRGXwKSQIXodqcrn+hf2MX69kj0EJi01csPL8B/b6LFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1279B606A698
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1279B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5624511ebc5so22124911cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575815; x=1799180615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=VFYIEiHqtQq53znwgU3hL3EzUV5D5u/RnOOI2p7KEEWFJ2fMzbVXjDuvQ3qweBSPdw
         8uUlUvvXWuJvTxag9AAWWAjBDQuf/EoRhMae0YxL6/fkRfzBZr0egLo1g8JCRW4w+RGk
         s3Uo/byJX10IWRC4s+1if8960Mo6PYKl3YZPeNKjmUZm3Gij20PPQ8Z0aZsTEU/Ui7j8
         uSGXaRwWzNRALMuULm55cX20gX6XZqTtpnKIE5/Pkd2XdyOJO/iBLW9/18P3rI7HdguD
         WAPQdFKRZ/5DON00vOZcOz9wED1QjZKthNlw5rqFKB1XjBcj5VAzElqhxFL+ITXXtYPk
         xPhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575815; x=1799180615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=fupz4wd4lZQ55epPX4S77OAcFbtnaFx5CP80hsmyfVrMzPVcubC2Waz5yXe74ZoVT2
         jFqwUfUgoWPf7/HU1l3x5Oa5F25Pg7knx53JdNUFW/grcoVeJR8sebreKeWcFouNArZK
         KbocJfTalDuy4+FssFzj/pmVPSh7EKBb5baNcnKIafCz1NzWBGL+ichei8J42Nekx4hX
         dR7emhhj218TCC8CNeI1VffXsBSwj/7edT2RqSird9Pwvw6fEcSFsPAlJ0jmT5jK4Z0q
         yFVLIpIa5ZWMbxKrZQFUOLVsvalMK7NqzQ8jzcMt+zq6LWNoox9Qcp3kJp+lzIgbAmud
         hg3Q==
X-Forwarded-Encrypted: i=1; AL+hErGgwRtBonJJzgcWgrCz8fjeM4q/2aLjq80nXf4ANNhep8itZulmf35TstLLczBLERUAl2hBQlGiUFNPbi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtQzkexdD/WNqyUFFcH351/D3WycSPeglxvHmiz4BrRz6k8cGQ
	i4EZ/3cx9MyZqOBbliNRvdQZUrd229SmE90A0+BHQHFiByb3HXDvS1uV
X-Gm-Gg: AZFdTZdVJo3LGznsBhKXpxEj4GjqGQzAqfo9Pn/O7d7f9UZB1YUDSZYvkwsfo8Z6YuY
	+l/ywylbi9MUdCr7gmeSM7CH478+uKmnXQ8nkG+FXnPStlu79C3iR5dGIKRYfO6HwtmQm8vI/ko
	To+pFzLpKebKa4TRcNFQ85KBlxFwj5obHnLMD2zTVsXU3zefMt+RFOiz/Nn2qqsHsl9GKIkFauP
	Bq6QfMkR1KYLZxb2GFQ9qia7kpV81jF99YZF0vcHtIb0EQHJl/rb40hxXO/LQXx4rfBC6gH83pk
	RGFfX4+2ySA7Ehukkdff54lRwgnVLWZFC4bJKnOttMAsAkcEJfLD99U555322uO2JcsT9LM+CPr
	bvgTPBUfMKo9NvnRQK/jNrHp7mCAYLQucPWKnTO+97rKOzYFS0YFeZu8ezEVBrmSdIWVOJJub0H
	i+9ehpBzpMN4bnsSGnvHZSmUjQuQTDS6s6gQVkeDq1ODnsqlw6zOWOb1TEAONMfRgf98vaTumKU
	TqpM8tWRRAanN145/+SvyyY4ZvpgpJqfERQ50fFKUcYduhVPICK1coVg2GVUh/OwHEiGEUjBwbC
	jsKKt55Wy97YOVo32/PRPEvJPezu5EftTY4GO9X0kAOrBsMCuyMuYqT+ay5axjaH43tdrSGQ4nT
	Z23t3Yr/ROjP1+wu0WXyitdRoa90FEpXA8YtOVuuZF3Mx8sGLtYXhkp6qziD7
X-Received: by 2002:a05:622b:289:10b0:560:7575:5385 with SMTP id d75a77b69052e-5608f504ae2mr321551941cf.71.1798575815120;
        Tue, 29 Dec 2026 12:23:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:34 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/12] dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:46 -0500
Message-ID: <20261229201955.731569-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Document the system registers of the APM and MISC blocks of Google Tensor
G3 (GS301) and Google Tensor G4 (GS401). MISC needs a bus clock.

The registers of these two blocks are the same on both SoCs, so gs401 uses
gs301 as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/soc/samsung/samsung,exynos-sysreg.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
index 845e0caba15a..deddc38e719a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
@@ -21,6 +21,8 @@ properties:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-apm-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos2200-cmgp-sysreg
               - samsung,exynos2200-peric0-sysreg
               - samsung,exynos2200-peric1-sysreg
@@ -50,6 +52,14 @@ properties:
               - tesla,fsd-fsys1-sysreg
               - tesla,fsd-peric-sysreg
           - const: syscon
+      - items:
+          - const: google,gs401-apm-sysreg
+          - const: google,gs301-apm-sysreg
+          - const: syscon
+      - items:
+          - const: google,gs401-misc-sysreg
+          - const: google,gs301-misc-sysreg
+          - const: syscon
       - items:
           - enum:
               - samsung,exynos5433-cam0-sysreg
@@ -104,6 +114,7 @@ allOf:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos850-cmgp-sysreg
               - samsung,exynos850-peri-sysreg
               - samsung,exynos850-sysreg
-- 
2.98.0

