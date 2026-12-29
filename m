Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575995;
	b=cEb+AK93QMYD/E2dkYngrVqLv2S4Hv5m1CBlrT4pTloFIikBFNJNP831wGbY5MDkgakz
	 zc8qs2vTfxxK+77RU0UXMZBxFrODfqNZ3zCXrgkutU0SzXFabkgPNaZzx+MvaDvTwxfDO
	 xBEGpR28POs8XMXtTSHWt6P1nIc83U2HFTWCIp0X2PO5jN+6nAx5/KluRE8sU1LbWQmP4
	 IU+9G6Jn6p6l9i4C4qCrR6ldpseNmPcmSleommaaGPyvdZcfOHKxsM8fb9UNMUwOLYCfi
	 Hem20i6YTO0NpU9AsiUKHmCtGCQJtZKMo1MIwsUJ0OqN6pqr9O/HBaGPRA4gUTMixdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
	b=JbiBg2sN8nXCoFwayYYjTT0R6DRPrsbaNZGrC/o3bQgux7HoeZYvSDyw6Y0zkoWTz9rX
	 3oXbkSmzSg3Cnlc4NvQkVpO1D4i484QaT4RE25tWtKo0Ea9vGgkwl0fZszfSKvBb6vqTp
	 ePwMkJBWg02N/m+YUuiN5/6z56QsyM6NhsPzZNaLZhFPKxDWQo0ua2d8E4qlPrwSOwCar
	 F7reSC3Qgohvkok52qsP1HzY2D/PFBBAjlxJ0CP5u1nqf7lbxKYZGA+ib7pfAMcpco23O
	 cuu08Pn8DhrJlLf8iQXmon5m3MYilrSU5Ze9fVO/MDhefGL3LY9t1vw2KW9R0CVKlng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDF2606A6AB
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDF2606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92687ae2ee2so19959546d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575994; x=1799180794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=MdaubSzLNeBKbD2tOC2t4EfjvKacbXmCsnBpfIxOKAUg5k4uizJlii/WKi7KNwQN01
         Zq1FfqkLOc34LJ3/eYofDL4WRc0lxBqhi1PRMVYsm2UG0q3lTBHz2ECkWEfevpJ9Q9Jt
         Hvbw7Ckw2ysJT8qWd/UoOu4DUMb3rfUlFX6EeLJaelPeumFLnndRwOftNBV7wtIXs/OZ
         entCAmyrdaK3dPPsCnNYx8tmuxFMEXz5Xi2kAR+xT4vx/55337VnUbzH9Z8V5dlmOZCd
         JXc0S5xGecVGOiLM32t7cyirbh6sjX/2Dq+N+p1zgTBVuseU+5XyxStPWO3vftio2iwg
         NYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575994; x=1799180794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=1HQGO4NK/xoG6VRoBz295anYmbIDmZgcowaWDiZdKxfAbXFOPpZejv2TkDJpEdq+lO
         YTQ6zT1bqQXbdMU8zRA6QXjJnaAW4yiNxO7xgwjPY70fyyM6nLu7WdUMSLhvsLx+GcOl
         S1v7xrrd52sxCqHmpVtvWYznzFCxenkRhzfpemnJe/upLpeJdRftg27ZGMJyAtUOS3h2
         C8JGSHP/yCbOp+0HHXyt/TkrsT6eQSifc6GNETYvFVJ39xR/c/KflLSDRxE71U1pzdC5
         MI66vHzBUlmj1Rt2mqFq31xgy2QfX4x8in/E+cjxKYf8AgPI+e+V5AallHcJgEJyW56c
         yFkw==
X-Forwarded-Encrypted: i=1; AL+hErEXn2qYu28z0rZp6Kh3RFfSjqiUYJ5HF9pB6LVWV8oVult8Zw4a47BYt46AdzwgIevDGXaLrcBdxr7DEo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNLTJG3DMiXAP5oOUxLHvCsHx7So0veKidrGEKx01r7+AxA47+
	1KF/F7qvRsJAW1p6P18g5BWpQpWXOSeZMQb9cVfk/nz1mrw/6qZrJ0y3
X-Gm-Gg: AZFdTZfHmw313pv1/llO90bo5bPBvcIHV6+mzdW/XB6OC8KAIGOeEco/LEBZY5kuVbe
	ujDWRchm7Mn5EzaTxPlvCaoXVeP5+KyersdJrKqy6RTl3fDdf0uhvAd74XIg0etsQB9CuDOs847
	EM8zqZ0UE1c9ZZ+23zeJn/MTcJKtnoNMwmU7ae8jGTVk2a0yNyJ3r4koGVScmrZWdAR6S9Ai4D4
	pJPiaT/2J9zlzdwpI2FY8WpE+oThWhQmTZLMH7zWM9RsZycCx4/CCoJpX3Ll8TtfmuaPTKgkygu
	oGHA+9bQMt2ajlqFtiLBSq1L+Y/78j7iePYDdH2aFehh0iTO4b4BZq9GydMROvwvuoOS4pgV+WQ
	IvHkDCy77IUYAFhuLJUW66qP7X+bmxkIFHSlp2vNZlg8zPc7tfBeozwag4094GdvhPgRV7u7yhk
	SOP+4/e0ye0RkUmyRqcLE8KHVdEJmAMSizu1lLZruQGoFLG0g/sab3PZHt6bQpV52bcD3TmGo5k
	TEj0y66K4Y5c6hbkkU1ROfyKjUW5qSMMllBW+hKntnCP+UYtrETW9oEK4kNLh7Hsm9Ff1Th40NT
	Fkwdysnv9eP+4ZKV5YVk3HHdGYyj+wRhoHhlZWLkzEP2aSKb0EMN4gcW7x4wU6ZHy+cxlp7xsoF
	tFkRtSChMMgfbiKnb9tAO45T/tUhYvOee84wn96o7VfUb8gKGPns5MEj74IyS
X-Received: by 2002:a05:6214:cc5:b0:926:9247:afc5 with SMTP id 6a1803df08f44-9269247cbf3mr54606706d6.47.1798575993729;
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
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
Subject: [PATCH v2 2/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
Date: Tue, 29 Dec 2026 15:26:23 -0500
Message-ID: <20261229202627.735341-3-trijalsaha2012@gmail.com>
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

Like on gs101, more than one pin controller of Google Tensor G3 (GS301) has
external wakeup interrupts. Unlike on gs101, only two of the wakeup mask
registers can be written, so add a dedicated compatible for it.

The wakeup interrupts of Google Tensor G4 (GS401) have the same numbers, so
add "google,gs401-wakeup-eint" with "google,gs301-wakeup-eint" as the
fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..9b2b52ac717d 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,gs301-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,gs401-wakeup-eint
+          - const: google,gs301-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0

