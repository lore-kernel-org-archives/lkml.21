Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647730;
	b=bgyS7L938+VuT9iquq02Gcg4pFelNpveikNHAaZnw3CaLOncq201v8tOiUxABLzh6B7D
	 pENN1kVJ4oWpw4dhfiPIPKlTJDIx/D6KRLWbOuV74jXJmJLwb+7usQxOTMc+vxChWEs0O
	 fkjiHYIKa/EW7kxQwqwuLgT+nY2Sky2nMHvT0ucLYkTYNlPnjCArrMqydgoJiY8QHygF9
	 MBgEoTLKWQbZ+wWgZQ5L2rsTfoUHz91RMJf75Y7rdy9u2XOq/S2gs27uh4nJ5YYvcA9yM
	 j+yxHCbAggGtWwtnvURzZ8fsGilD4ZOhI8+tLtzV7DIPPGh5wIqo5JptbLB1EkS5qfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
	b=REqkCsqWCk09vVnUPquzNcdUgRC+0RpQCtAGZbAhxDfFU6t02RU6uVrkfNzBWWTcKwbz
	 gWXmQk5Tll85Nn4CDQvsVMMLSwIg4wVrrdE7tpYC0amjbobVcRENQhfgV47JVaithg5/D
	 OdDNp82XSQrdz3zQvuWOg4C//ffvKwLFFhgwdVGyZ1ltBWy4fEdlQueqlu2CXfpiCfeoT
	 hK1tYyaM6qd9mE+4Krp/0fb/gzOhHAbebFgKDvW735xMRbxXbIUeV2pd6j0ErhBFdAQyp
	 skmoaRLplJ/gmMyJjf90jdMkucqmoTSzDbURzPhqGMyMxm+wTGwww214YfLNA4QQOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRjj+9ca;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2EE606A9A6
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2EE606A9A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRjj+9ca
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2538868b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647729; x=1797252529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=aRjj+9cabK9CLNiJdtg1YXF3E3jHdwYvMeyZ/9+B39HbWn0yafsnsP/UBG3AF0m6iF
         N9/6Q969vpueejWdbsW5JdyBN9GksXk8rwBTjJ6VkQiLVNo7vyWQiuPn1tWH2/CeXtqG
         IJu9vpbSJX3glFBp6iB2FA60m41fQqmnOqegZbwHdcF2OJAiT7OuSBf8AEIFNTeKASyN
         nCSfU2c5vOX6cNdyava6o7m4yHoYBd4iNkaRZwK3/ya19K8Wi+kfgPtmYI07p+XTJSNw
         YGfuVjvj0UwTBSERaOiXEufp4KFOhcswMibPiw8piU0FS8qjaHKhYC1IxB8yP+AhN7Dz
         9i9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647729; x=1797252529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=73/XvJ4L0rv5olN6sDZY55z2lGdblxrqbANaPhLs3qs=;
        b=jfiJj7QaaHGlWCgtAH3z9ExInToC8BoeBM3MLiRVoYJAhxOiUPDXAmZtUw9ulwiWy0
         8narIAdRnn9pGUCpKsBon/2ru2c1phSCPVfwMmAR9Vcgm0ymHLLMPwNSLdf6ILhawLpD
         YgyDVZPhtwmKP4uuzdjkJsjmfE6yeP6os+YSBbuSCIJRkbrn8AfCv6MhXREi3QtP38tO
         UvIB51IPm3IjQPVazFUiG2o1S6J3mbDSCo6mIimflXingqdygR/5M4iQIJo8b066h2hD
         Svy4rvMF7DEAJCY9FtHCfL9g/taDHQpAFDCDrvoFlQPS2/kBUEcF9Xl8d8m2ZwSMLwqM
         QW5A==
X-Forwarded-Encrypted: i=1; AL+hErHM8F8b9tjsKZrFeol4ikBnLgYvstHiF3Yvl2gk5/VgYX66s+6+NjnWonNmWLTjnVGRolqY1SH4ZR07jls=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nIYvJ3JbczE/pvhjrA8wI8Wd53dbnznnRYNgG4jisoalcFIW3
	CWNw7PLysE5oOjf/Cm2PpU+/82yKS33sz0oPM2R4aMwT11T3ELqxTL3U
X-Gm-Gg: AZFdTZd3GbyRD5ih+zEKyCvR/oC2iW32qeOGLTKi5CU9v5t9jBy89B2CVkDC4XdGi3e
	to0uitbqPng3BRMCpY7cMGDolozUeh3jyyMtYbESAr1ks/Ak+MhZByYvK4lq2wxAE4N6iSM1XJB
	q6o1WoMmCieAsqd79fxUviM3mVnd/XLJW1ig5GbqvbrV0Me7mId5FlnQDXbEox6OBelL01g9e4D
	FcKU0gagNXhBocaYSPyOKhEH+N0maOIKje7LGt6PXYm0pkROY11DYK/tBTYtYjI3Vnv5x+Ji0kA
	64rwRXCN7sIWCcA9FFlRmef5TAXuqFx/rEHnHs65VWAsdGCtMWgOYRzAdHdznSy2dXi7OAju+2s
	TOWlqaXRY4kXL7gcCHfIrgbI8DbZUEYRDxQhmERDfeETSj+wBlQDJXTIDOHjkNnrr9H3XzfvLGr
	kzDBucgRHtvnsG8MW/3ziYyATzQprqA6EIt8ycfkjnHNA0qa1vHYCHDA799BBTwK1RDJ5O/I9M5
	0k6kDbG7qtvQy7tInQJyN1rwPKHR9ZsoygZK5eDdkKJF3dN2KjRZ5Uug7nyoNb7QublNG62vPMN
	oC8BFf7LxdEhkWmGj+FPnp0ZDtnkuup4p12y/jA=
X-Received: by 2002:a05:6a00:174b:b0:886:84b:3e92 with SMTP id d2e1a72fcca58-8de2e9bc391mr9997544b3a.56.1796647729506;
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:49 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Mon,  7 Dec 2026 20:48:36 +0800
Message-ID: <20261207124838.434594-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207124838.434594-1-jerrysteve1101@gmail.com>
References: <20261207124838.434594-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
