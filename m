Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575993;
	b=oW3v/csEFT93WvLy5ducs3Ok8+mfwmVFpdSMo4l6mR3sayMXtscZDtjQhzBDylcTiB4/
	 aF3IfSOWDd/dXENlHKpZU+47DrRQUfo9OP2FsShB5gZcEd18bgLLfATCqwdLpbpLlEfh1
	 G8yawUPYDbgHxVblAjKiYheizkINJaHpowp5ayRm/Ygh/nDxGDStDrkqP0SOwnY66cGBv
	 4xzZ1KreQnP2/cU+ags92k8K1Po4zc+I25CTZjXmVJkQeWrnaHSEW4B1ISqpxkytVkKOp
	 Et5XEWM1G5VP4J6KsCvghMMop1+P4dqygrQdX/FXYM8I31/4+4KYeLMj/vihBzr2zOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
	b=ub6O1wa1rlteGyWq+epvybKlHEnYGLLUhGn7wChRRieYUlbTaauynbZ3yhd8a/cA2vqB
	 sBFQ0Ky73C+6BdgcVqRbMCqIbMVAs8U5YRAykgPxumccZ4AY7FOVFDY+Oo9yk/1Z5Nka/
	 Wz3Qw4JOFzMObutbkAGDP730CHbQcdcFsucSroZAB/GnKQgUKUaMLNP4816NfVAj4/zpH
	 rx3P+9F7XSVfSU0qS9RmRc15sPtmIaqemrGIUJAav53vUDTGbXfsomRGYy9Jwmh4XgSkN
	 cW4mteLrm6QSF1SE9Cs4JpcmLB4QSSPmk3J9R6rqyrbPXGrGSREfZf4P76fOIh3Gu9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB07606A693
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB07606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIneRKNr
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-924840cd914so55518506d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575992; x=1799180792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=dIneRKNrMDeDCYBpFf0zNNrFXA5hDggMDCQZUmPXQfQ/17km1p+e/rnsDaipa7eepn
         2koHEVYy3ZTzIWg6uGqBnXIu4PwR/u9cYpuI9NanKIHCIXdXlwU5CGCryoWygyBd0v/9
         d2oq/N+uOaIqCa4Ency3rnPJtWcjkcTk0FDC/9e26fY4pu+L3HrRqBjrsLruUlxMd4kZ
         Q9Z+RlnaOYAQW6I+CNRgpzmPbyOa+DmWlYmM0d3LDYbl9RszRSvx452Ql60WML2Zj2Nc
         au1bVZAGwinyquwjW8XSpNT71dzUL5S0w+tGUzpQvClYln+nIbOhW4iiTKj61iaBOvS9
         fQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575992; x=1799180792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=wYCCCqdemo8CWocAGuBHMQ9v4emGYzn+72a4H1pzkRAAP3uyup+VQ0joDrPwRmjb3M
         XIPvf0ntW1mzL0Alm0sEpkfBDxOQcJGSnzx4xOHtHGuGMhM015xZdYRGEMMPeCBRp1GZ
         e3jprbjHKdR5Id2cNIwqGMyhgjAHt/R/YYVrEN3hREDI+w3l/pDx6WNcwlAWbtnOykcC
         8n0cHxrMFzyIzPGqgp2axJLwGRl5TDgsj9CXcSkvnIvajcaR4barZj1oQy/nXYQcwJOV
         xEyTfB2XmaMrNs1Vn6ZlDbOhWlq8sOqL/3paS2ZHzA05J3UMw/JYLmgqSeBRQMY0zf1h
         7exQ==
X-Forwarded-Encrypted: i=1; AL+hErFX38hOZ1oaubFiOI8mylXGy5ffI/OubHcx3su4c0ZCUNr2jDPPy5KxbMr41UxanBLwH3LAthAGDuk0QHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWOkSJHbrZj+sKnZTuNFsqQOKCd5TDtfY29wrz/+25gtVdVYHn
	jmMMavoHmmXi0DFrOVpWIaZpSladBggOmnTwxHKUfPUOAVSVZgd9qkLo
X-Gm-Gg: AZFdTZcTDSpvb9uI3a8PeFNeHc2XBJEz5nOVe9vJexsTj2sEY6niUp3CfA9lbosUPGC
	yTDG22oXqby5IHFdSLYwMgcylC2m8J8J/ZtSzmvH9WwqUXu+HHSkD1F63mTRqjV8dJreUD6/UAf
	5wX4WW8i0kaYe02+mS4hUxTpHJNY3AJjmaVwvseoTkITsJptFi0P2D315dUxl0E7fR4ok3kWaFh
	Onmr0zRV3Top0Le4m+6ROhMsMpq9zvmfp8NgLqsvG4Y0kI2IR5lfTHunO4iNL2x64W+P1lgK/F6
	G3zPPfcEue7VM0CDlgzHronenZ+8bEvpUX+jKn3JrCeUernZBnrQshRdWf9dk0q0qIhvsXT2eKD
	HbnfND9UvpKK3X/ULasjfuR3uvSB28XQL/W5RgtVAL95i/cph2I2zTh9K6jMkz5Jym/b4k+frcC
	uEUlR0DGMAQVrjC+6MPPbyNlTozVgslMLxVxIpE5AWr2fLRmID8VYsIniO7T533tpA+ypgAX6rE
	soJwnjf3YfP86ozUVRKcD2T/UHQZTFzR1+I2YheTPME1NtHY8cfkSbRajUQql1+w6HS1/o4rDFP
	y3h2W19pn8GKsBnSKSY/Lp4ze+FtTCVW1lXrFGx6LuSr008d+essTtJqpGtRKQU0PY9Y5ZXBJux
	ZpVzTb09AJZCJ5VB1uur8LbRjreT4nCqhfIBAtG6XyH98IVp9IDxJieItfcUQ
X-Received: by 2002:a05:6214:234f:b0:926:6023:3350 with SMTP id 6a1803df08f44-926602336e3mr275722616d6.43.1798575992122;
        Tue, 29 Dec 2026 12:26:32 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:31 -0800 (PST)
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
Subject: [PATCH v2 1/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
Date: Tue, 29 Dec 2026 15:26:22 -0500
Message-ID: <20261229202627.735341-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

Add the "google,gs301-pinctrl" compatible for Google Tensor G3 (GS301) to
the dt-schema bindings documentation. Like on gs101, the registers are only
accessible while the bus clock runs, so the clock is required.

The pin controllers of Google Tensor G4 (GS401) have the same banks, so add
"google,gs401-pinctrl" with "google,gs301-pinctrl" as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..af82bdeea5d3 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
@@ -34,35 +34,40 @@ properties:
     pattern: "^pinctrl(@.*)?"
 
   compatible:
-    enum:
-      - axis,artpec8-pinctrl
-      - axis,artpec9-pinctrl
-      - google,gs101-pinctrl
-      - samsung,s3c64xx-pinctrl
-      - samsung,s5pv210-pinctrl
-      - samsung,exynos2200-pinctrl
-      - samsung,exynos3250-pinctrl
-      - samsung,exynos4210-pinctrl
-      - samsung,exynos4x12-pinctrl
-      - samsung,exynos5250-pinctrl
-      - samsung,exynos5260-pinctrl
-      - samsung,exynos5410-pinctrl
-      - samsung,exynos5420-pinctrl
-      - samsung,exynos5433-pinctrl
-      - samsung,exynos5515-pinctrl
-      - samsung,exynos7-pinctrl
-      - samsung,exynos7870-pinctrl
-      - samsung,exynos7885-pinctrl
-      - samsung,exynos850-pinctrl
-      - samsung,exynos8855-pinctrl
-      - samsung,exynos8890-pinctrl
-      - samsung,exynos8895-pinctrl
-      - samsung,exynos9610-pinctrl
-      - samsung,exynos9810-pinctrl
-      - samsung,exynos990-pinctrl
-      - samsung,exynosautov9-pinctrl
-      - samsung,exynosautov920-pinctrl
-      - tesla,fsd-pinctrl
+    oneOf:
+      - enum:
+          - axis,artpec8-pinctrl
+          - axis,artpec9-pinctrl
+          - google,gs101-pinctrl
+          - google,gs301-pinctrl
+          - samsung,s3c64xx-pinctrl
+          - samsung,s5pv210-pinctrl
+          - samsung,exynos2200-pinctrl
+          - samsung,exynos3250-pinctrl
+          - samsung,exynos4210-pinctrl
+          - samsung,exynos4x12-pinctrl
+          - samsung,exynos5250-pinctrl
+          - samsung,exynos5260-pinctrl
+          - samsung,exynos5410-pinctrl
+          - samsung,exynos5420-pinctrl
+          - samsung,exynos5433-pinctrl
+          - samsung,exynos5515-pinctrl
+          - samsung,exynos7-pinctrl
+          - samsung,exynos7870-pinctrl
+          - samsung,exynos7885-pinctrl
+          - samsung,exynos850-pinctrl
+          - samsung,exynos8855-pinctrl
+          - samsung,exynos8890-pinctrl
+          - samsung,exynos8895-pinctrl
+          - samsung,exynos9610-pinctrl
+          - samsung,exynos9810-pinctrl
+          - samsung,exynos990-pinctrl
+          - samsung,exynosautov9-pinctrl
+          - samsung,exynosautov920-pinctrl
+          - tesla,fsd-pinctrl
+      - items:
+          - const: google,gs401-pinctrl
+          - const: google,gs301-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,gs301-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:
-- 
2.98.0

