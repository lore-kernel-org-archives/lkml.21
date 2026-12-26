Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304333;
	b=bTiZxrEgNr41z0p5zArdyp8d2op0y3AiOO+EXNbUCxuZYgEKpboq39eemdG0te+v2sgb
	 k0r6pvcvymWNr7oMLgc5RQ8tZX7UeEfr5hwsXadlsZW1R15ybP2fuA8D8xaYZaA4OT4w9
	 OKLEJgholThTzec4kexFh+0/LBf9TygaWqEW7GMW7CVKcKWfCxylsOthQSiu5gA8oo2GP
	 FlhXmxITsZRHDJU1SZcwOKNiIuwEgk5nmyhXXxvd7xpFqLYprko0B2vFF0MYaVtR8e5Ul
	 HO1mBMsToPlHwlJGkGV9lAX5GNi0y8kbIzlDOMYK6I4+ZAUjg1cloU2wKu9/uGi9VEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
	b=XIMY/IHOM12S6gj+xU0xYGZMCa/nJA6b+ZZEe7ysf5jgihs+gjHZsht5DkS0uFeoiPBB
	 R5xpWZJY4gIY+CiLePXQEv2Rr5R8nN4RTF6fwy5Jt61s7QRzysLMgOEQJ59syIEeZYhw+
	 Pmr25IvQpkBzHRCjZ5SI9VuPOWPlqpb3CaxEQnUFLtZWqIEv1pIIxjkKkQywOiOu15/I+
	 z6/+qUcDmUPuQ2lxBgiVW3wvRzZeTb94rBwMjYFHQJHbKYZFIVqHXrL7Zj9L6md8yBWnR
	 82lFTHy1nnVzV9yk2eqNTFvlJF0B7DQ6WnkEe+3OqGVVOMkEU1yuDUP2DezLujanGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91773606A338
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91773606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka2BS35B
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-953020da262so639260585a.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304332; x=1798909132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=Ka2BS35B+CKSiTybPMDP6xJpGpHj8tAHBkhiZ7fVGA/AHEXG9L0CNxZ505KDYshOaq
         4XbOFSS4IENyNMuvVOKpbaV4tH467mqu3mknwjoGi3vXJmvZJd37/u0O+pFfwGPcMp5C
         lHlZFuNag/ZEKpnVlgwAUCvu3lvZ5sqs1zBNHorQQO9SEz2yJuBrrG2L1JJOsd+nDraK
         +9xCxi3Iyo7VklUs6SgJnrCemnAJy4A+KvnCsynk6+p/V7NRo+SLl7bSFXZS3xicRhEy
         GSm5UWqQl7nWftlWe5NxfxJ79w1Rk25sjGZqEFMdvNNM3KLN30VYpVb96XQGHtAGr+tV
         GSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304332; x=1798909132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ag29rOB30ETcNNJlIQANcrm8VfgMDFePsmnGu6ZEWjo=;
        b=QKKP6WhHkZi7VKI67cHl6HMq3ij7bMRia1FtWSAy7Md43N8Kxjukdc9n1KudneMp+B
         nHt3hLdlS5J3Rq0ZT8rAX6mmN3Q3homaKb+c+ZwdNb0KbApQYkiaIoMKl29m5p5FMXs1
         fw/TueqpVkMkEZ9Ude6RVrGp8n+VB4nYZ1n9U9REy9bEfv6fPH9aEniIlBegERNs//mm
         +7OfDqEdFMq6QYR0rEGVfqKRMdGtIF9PhUOkbdaJFKZXJ58mFI5ZEgdn7vSdUflrauF1
         WZGmYbSDU/Q2AEJqW6hQcYIi8iuiExALs9aAVI44MYhG9COmaeSST8U5wm53bH+39Xi3
         9VIg==
X-Forwarded-Encrypted: i=1; AL+hErF+usGr+ywh9bD41dQuywECUdPRTcmsGf6j8OwOVPwQsdemAWWSE01FpX+ZBczTSt9cATNZ8xRkG8QXzlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uELFOAyimZVR4txd4VUeCp0wirkDnRd/dUWgLzJgYXyMismXKUP
	zOSkqs0eo49xiNFGdyumeBelGp0Fk6G+w0wrCTYiQAPtqBEqIiEzI6gW
X-Gm-Gg: AZFdTZcnKFi161gQ3SKBghgO2Q/PsEVIPfMMGlR4Y01zqr/ixXiLK+EOgr0QLg6uMc0
	COUmgeafJ+O/oXWd+6Mo4PJ/IpgKhskfEDzsFtI0T+a/BGrgM+W0ojXof+Q/SYoaRKUdB3LRu80
	5YmB5bfSUc8DtXe7W9h1uYTU2keejc18sD9E11Ae7OqvS1t/+BfMJIOJS/llfj7CogxhS/6JkGn
	Fo6Fpu+k51WBfNlXVipzhBjCq7l2V0fSLXfC2RFJ0Hb09kMPAe637dvrce6W46z+4cOoFWtdmOp
	sz622bsb1jBPW2mtjsVdZul81ylVkIAJ0g0zxxLztnWfD4E7wC6HNZKBYaZHS4m/KAf/oLa5RiA
	ODXGn3RWBbjyOQ8/kjO+wMawf+hO2SicDzdbfgo7qXy+C67Hd1s0G0ns1r3IFWKsZvGSGh07mr3
	msMKlxvmQL09N5nuCK3q0H29rVCVVtAuNp50IJSb8ynSAY/Yt4w5tcPqI6tJnKp7wKL3DKFm4b0
	kzgFCyTcBjgXzzz4+Ap1Nhpr3mbIL4jikO2mNOx23tWWvpkq73BJ53hoVP64BRfzhPZo6jhIWud
	HIi+rz+ENeo15B1JxfbwjRdDAJrzmN4INJMnMYr0HSN7KiCPS4KuOP+xBATjxNbvRL6jHsmhMo4
	aWSITAWqt9OmSPqNMA/HmDQaQu81sNOlwTrAta4xd/MkC31EVHZFb0Ge2Bh/vO7NuqjD30k/Ou1
	vyD+n7pu8RFD92Vx7ZjzAnJdjRMkiK4EQFWxdhf+zSuqyRFljkQb3PThkleORr1wY1kXAW+lXQu
	G0=
X-Received: by 2002:a05:620a:298d:b0:952:e017:382c with SMTP id af79cd13be357-9562a7bddd8mr2726463085a.26.1798304332597;
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:52 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl compatibles
Date: Sat, 26 Dec 2026 11:58:37 -0500
Message-ID: <20261226165841.95848-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
documentation. Like on gs101, the registers are only accessible while the
bus clock runs, so the clock is required.

The pin controllers of zuma (Google Tensor G3) have the same banks, so add
"google,zuma-pinctrl" with the one of zumapro as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..b2c2587d5971 100644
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
+          - google,zumapro-pinctrl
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
+          - const: google,zuma-pinctrl
+          - const: google,zumapro-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,zumapro-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:

base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

