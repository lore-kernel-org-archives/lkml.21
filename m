Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467403;
	b=N1GS4WAVu9WWaEQBXDIajgnYvReZRJteE61z6ro+evsfguMLuLLnHOHv4M8Rm7q7muEP
	 r5t7LLNo6ZQk9KFc5OdLgle3+t9UbYAs8yBT/60Bgs1wQtAhfZKClJGoL3vc0Pvs6xiJs
	 l4FaAk1BRW6xtfGBwdkcupZF8RYbI+XIoZbMWXnb/zBbSI2SaqsiF0+oQSFYom6pbVanR
	 NQ9/MlWsSgxKOchI2PKxy7eBygTazuf/xvuBw3MZJ5rlWLIJFe4RiJwnGcbvTNBhdcVeK
	 6mm9rRmJBAAdUiUp1K/JR+koSaFhyUKt6hg0vxeLxoGT3BdHXNLQUFr99eA7KNIL+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
	b=O8XY1OFmUQNJkiTvOwNyknhTjvTa0RJCp5+j231Gy7trdMyX4Gz4SvMx+JHtUZX6RmIt
	 FviP7gH4A0nz9B6C2YSvTRgAuxd/ixBX3ik/5GdMo8BSsMNkRi4wrlycIiMECMszi2Da9
	 wKk4LBPorKyEubqIllx6SdFUyS3HNoZCINTw/RgOsWcxm/Vl51e5aoXJnn0SVwBnB2UNh
	 xjnHbFRVBUkoFP6h0LVQT29iTzWMe+fw2EM4VINbv8hpbpx7NlCHgtN7QDtVACWxhXG3m
	 2zFQzukG7PZR3hM73ea1U3zYVcGjP1PpK12HA+ruFDHkojIq0Ku20939XU5Gpo4xGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C50606A327
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1361355e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467401; x=1798072201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=RnWkDVCCLkR9Q10KUbB8HwW/SbSHeq5/ev5ZTUTnvwpcQAz+iI9+enCLJHvYzokMKJ
         a57Q8sW/zZ9LucCsNkv/8k+Ur+oD5LeZf1zrpVKOLMR4eCgzZMUdKPaUzRe/y9llIrBO
         kT//4wOlQmcw/nhos7rpS7x+VqkUlBAXQqX582aUiB7WlWpw/0LYp6jZxzfT0b8lzmOQ
         J7ft5TnHLmparfV2LTIZAT6LCWD7u3ncmSaJAT+dofXt4wuTLmO/+IEVryn4eZ0Jlp9l
         kzQiH7viPyr6s+11Z6Hle4sy+cDgYcP/RGfo0+msJJvrOnmKOUXARIeviPCOu7ijNCzb
         YQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467401; x=1798072201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=g3RcxMcnSk7/D2YxE8Hl3BobJxjiD8ZpdYpUV4tvExfHlaHfbDH2EdnY9a7sSn+RXk
         66z2YAhNTgMJzAkX7sYiyZhWyVr3wiIIJYscnfdl5iitojn/szEp8aImD/fChufqCNVF
         4m2KzzxENMboDj3IMx9oO6QkkuZWqZKQhTIZfiWdWggc1BJOqYBCg/ac3m1TgbXozPng
         LaSONjoLTf3KMfDUOP45J+3qwB8TD1gV3Bmb7Sub1zZMBytSiWsOICbJMQEzu98Aot+G
         17s3KgseU5BInCE+irowU07ziAoOnHLH068MWk4wifn/x39bwLYEU5Ea7bxnORT3/s22
         3RxQ==
X-Forwarded-Encrypted: i=1; AL+hErEQCU4o2Z/hhOdUTVfutU/joY+mTY99gpnpDWG7vV+7Tp6kib7xD+MH/Df5vc+rsNdII9Rfu7PxSHMiSiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcHp5HsRRqWziG4y4BhA6AK3DANw0AEzUseBkqr4w14uGUudlF
	ec89u40RfbpP/WayDZIYgmhS4zFSEUh7gMIAT2sTdvQ2SWgS0Q1DgAYt
X-Gm-Gg: AZFdTZc3oE6Epxo6ozPkEKubdBIefOiOgqHonkjk07KbRSMboVlRyMV0ZK5xE5l5z0O
	KT+5Z3VjX2gRb10xpyELcq/2MEFNaZuBv1jf2sdnCiHkiAmgIPMZRd6L8dUDlWwTOEbF5e4X4lD
	9V2wx5297W9UfvXdgbgpIgmdGIxBsq1QM1fiQ8Ysndgcggfu9j+2oorEUu6wZK77y+bYkRP9gYJ
	uVr/xmRPjg3uX7GycgcWEwLilumlPspND4hxL0uHD2WfDZabQ8BP2ShMcKIXxYU38myqRHXRn/z
	KkuTrCwSSJMTBk8I23Fszp1uFKyw8OXvXWuBvJ5aW8e1h/q6zdIVwUnR6Np2Ke+FGECZvbIH9OB
	ZQsqlf2Wv7eTqlWztK2uKEiBEhkGN8trKwW5zM9dFsPTH6/oXPQNTi1vKkFPkO+Sq+xfi3egSg0
	vckn7u/KIszPDNtpkuMjzj94pxhOVQlFhsYHeg1XR6wFNpAgsfjgD1nIahmIvSg0nYY41Fb26Wf
	7+N+rZ5pspUU40+WaKoqVI6uaGXf7eOQzLkn/7c7a/WRut4qygESAWmEh1e8sdM30nM9d0wxCwK
	jgnCKd4XnZYYj1igFQDdBCJ+gWtQ0bnAk6+RyDOXKWiNtwy6Ol9ODs8bkRINwzKWfhCNfBqCiwO
	JsNMDWaSXtBxmYmzhKOsM/SZWjz0LP+G9Juc6ZW/urnCWlBfDz2XM1fLq
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr2570655e9.23.1797467401494;
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm234991625e9.4.2026.12.16.16.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v5] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:29:41 +0100
Message-ID: <20261217002944.2283070-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

Changes in v5:
 - Fix the accidental reversion of v3 change

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..25536859e5dd 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -25,7 +25,9 @@ properties:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
       - items:
-          - const: samsung,exynos990-dwusb3
+          - enum:
+              - samsung,exynos7885-dwusb3
+              - samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
 
   '#address-cells':
-- 
2.56.1

