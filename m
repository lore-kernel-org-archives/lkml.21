Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575812;
	b=dM6eogO6OyiwVW0tkNNor4PIbLVlhVW8whvnP9cBt+MlaRoNUG6A6sggYIIAUe/wB/4K
	 2eH/M54WzgUJ0Bab/bfuU9F5Oer+asqw1BYTjPVwMUkGk6J+juKkP8BUT6gbkSNczBj42
	 GkRioBY10GZZDq79vDwr+jtnoMMiclMQTx1SdryCixbR7b8dfBZ7h8UXaRdzCPlcMCgob
	 xWp0EMUhBdDJiYi1lqeVAolMurlXGqOtyzeBnAaEdcXKFsix0z0Cn+X+42ypPm7w+75H2
	 Q0ZJ+/mkdfKuFmzdgVOfNV+gqlpmK+CYKxgnXmPK3b+bzIVd6uGdhZ1El6ytTpn3gyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
	b=VPzu6JtWg2LsR1ov74Tg/vHyGd/zCdcOo7EZ81tn6qitZL62/TwnP9ZHU7QnD9BZ4jyQ
	 l4fbgAjGiJNpLiBT/GdJLiWnahmByj9Ys6bBVZlYDia20Muwhcr3nq7TCfedmFW1V2uzF
	 r2JBkyfb/gJynzu0sE4Av2y+DYDF/DrD18ohxlHzPXHM3sJKkk9gY318mLPcYyibcRnjh
	 iQnrcDYHBg/2qkj+No4XRLE571ga8XIlac5TkDI+GIgHGDBbOw6otMxYVxAkawIBYpvRT
	 zHAhYEptJIumc5MCUd9DxafhF/AxFz96y3+qMxOUocP8O+0uBjsILQDzhksOKJ1JfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECF7606A695
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECF7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55eba406428so76061961cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575811; x=1799180611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=m1iUlu74DqXY+ReA0cXYXqbh4urJUeIhdCA7rkiYjFvBKkQuS9oleXMcBFFl710wrS
         yIEzHP9/Jqb4Up5MxObSX0Cxa1JosNgiSb9otTXDoxu4NtaiRzDh5FathLXCCsqv67B/
         Th8PROhCLqRSasbcI0KVxJW37U1ctsg5+My/DZjfOU+YzO4CHu12xjGuc7v/1UMZm/zN
         0hrAjdiutoxiBinzQo+Skkuhzl+jQ+w2Df6ffawQ3MOIHWmqbwQR/bLtsPb5Dx2aTHpD
         SOLgkzLs8XAGVh5oiWSMLIZkvHw1Byqiaw+KWH/SaGN1qcQ91IHn349vJW0Cl7Ne8D3W
         Stfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575811; x=1799180611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=Z4xD3B+LBGIyjeB2i/oG9lPqmcdvgoZXtrgW2I+skxzkuUZDPIU8ZWxgSpIz33dDHc
         s86/PH39tT7TBb9SJtMCRJISeL+JRueDFvzmeqp/WzfPMzkg4M/Lnfe+RkHc9hS6Xx1Z
         t6VL40ZB8nj2/mLNH2EqD5ciJxXhgGgEi1uFFz6Pla+W7hDeT8bRmpeuXJLG2iotKJ4F
         N90yFnuy85rlQyE4XmlThG+2ULbMb8euy1Oy8/ij5o61Qb4zDbza4/oLIK4Pnayp/zgX
         R39QNOriVc/hlIUPClaEZBreHIoydn7UzPiVRZKJ3PVCeae4DLSdMeKVbBhSWRJZOCKA
         j2Qw==
X-Forwarded-Encrypted: i=1; AL+hErFjdLVmZeXJTE+4hLhKxFGhnTRIKAYy0lZrHmSSIKCd3OONXiOPnNvD5EPWeq1GX3aiAjucxj50LMJ/Jz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHynMPfn1pi4nAo4k00TcnWaqE4LujWy1Ek8vdyz0hUZpplOFOe
	62MJEaAiPvyt2Rm5H9xvizVc3cFkN/jrcpSNiiTEJiG+Ohum4LAqq8ha
X-Gm-Gg: AZFdTZe+iJUg+PCiHFGtzno1s1psc4C2I+yPJWXqtKc5x680Aq45PSPvgjcRSAR6Aaq
	h/QdlXkbADoJZ5UcodJN+vL5yp2EqQ2q4y6nPf5NDarRezKbUHzj9Ecz7xvjlsDYCEHaHB6zrZ8
	PEPkKFxM0QxoPE/hONLz5ta6L2UWU5n4EhNbiTNVzATaN8n/JFAF2exqkmTrYJ9Xe8HKUcAf2dv
	zQusz+WSF8O6yDmd2y9p4qHzL628vY86yz/MzGWADcwocYqANUtD6oAv47A+oO6BqKZP7TSH9y9
	YVrc8HfA/T95dCzllbIyrA9+XS04vlrvBpH7uk+A4pIrmjsSccBZ/oIc2Au5dXKizLaz+kYaVF6
	5TX2hbdeJrndmj8s9gjZmo5V7695koKIfflylaTTMj4BChH6/7TbNsgtLOvQ/+fYcgWzpRBgEaC
	6Go9t+bNWzaxwj1ikyEjlCUXJvy2JJ3XSnGZLtVjCjB3sGSTdRgbtGcIUSvwkp3L4dA1UVy5XhP
	Q5LZRWAaPzF3lXcQ3TmUusWXOA21qz8mdMHETX6N0BamASJ/nypODXMUE+WsOnjbaoknI/AZzGc
	R9S+qpIV4kWyx+ONFPf3zD372hYumS+w1aseuZv2gNv4ViJvIYm5HVtWB+I5kFWFIE72sisEvP8
	XqgUdV/EY0W8qjoK02Uqd4U+EVvWz972p9vVKBb8QuvqDrJjwo0b6DwnNsRRM
X-Received: by 2002:a05:622a:1654:b0:55d:3721:872c with SMTP id d75a77b69052e-5608f50605fmr445885341cf.72.1798575810726;
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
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
Subject: [PATCH 01/12] dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:44 -0500
Message-ID: <20261229201955.731569-2-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) share the PMU
interface and the register layout, so gs401 uses gs301 as the fallback.
Firmware handles the writes, as on gs101, but some register offsets differ
from gs101.

Allow the same reboot modes as on gs101. The new PMUs do not have the
google,pmu-intr-gen-syscon phandle, which is only required on gs101.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/soc/samsung/exynos-pmu.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..3e51812d123a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -14,6 +14,10 @@ properties:
     oneOf:
       - enum:
           - google,gs101-pmu
+          - google,gs301-pmu
+      - items:
+          - const: google,gs401-pmu
+          - const: google,gs301-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -196,6 +200,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pmu
+              - google,gs301-pmu
     then:
       properties:
         reboot-mode:
@@ -204,6 +209,12 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: google,gs101-pmu
+    then:
       required:
         - google,pmu-intr-gen-syscon
     else:
-- 
2.98.0

