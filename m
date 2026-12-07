Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647734;
	b=SQwzP4oMg9OZm+LWwd/kHSC1CLwqQZBrjH5mjO2O1+BpiJUe0LgEkNHQM505sUGQk5jN
	 Q4Nf27HAfEbtfLtfM3JYiupwazLeJipEXRa+5MSgtuYtFHz64Mae/2fhWjiGmktFspV0I
	 dnVvAOcy+zdryLvnZH0yBI65/hrn9xEpUympHTR8/z4AR/mT+QypaDLCZgFqGBZOe1edJ
	 XTYGzo+B28JehN9S2SX9nwXbiwzKj/RO0td3XGEEm3EOClcdtcnbC7KJilmNNaAWuueIv
	 ae/TQJ1yJrWB0KYmUXERV/cBB/9Pz1NPpgWTYbqXVwx6EoLwyRVmguB5JbI5SdIfENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
	b=223h33jB+vQCGkoFMzyg9TSrn7RnAIX8onniAJ4v7N4hll1MaoxzgL+y/Vvvg06bOI2V
	 YVBCah2Wr9fjJ5yoINzHGaNQvry/DRTKzK5cQ200OESoivExKePnH/wPKRAxu1xf+cNJM
	 XXrd5pKfmOx0cDorQjfruhW6Ti4RNE7bg105YFI37yIWlOwD4Cw1acZ9rPjAxBj9ed98V
	 X4WkKQq0KYeShTlH5U2IJ4nibGgypD22G0nkxPwJVAD9ve/oXWOiClG3f1H8lx4scZ95t
	 C5LH2e2PRG2N7Dnb4Y83oEuj23OQd6pECdS/H423+1vpAfEEmmy++UdRzcqivwSiFBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiiMsUJd;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D7606A9B7
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372D7606A9B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiiMsUJd
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so368603b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647733; x=1797252533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=hiiMsUJdbcWC+Opg7rvdm0st5M2jkeu5UC/UT1PbUascLS9IMO4ivG1+Idg1hBZ/yZ
         0XNkgKjIZWRalBUmXqRqHxu4q2r919lt3NgUqXqC1H7NGLUtF5sOS3MZV6rayhYGLK/t
         mwyc7ol89Mm1FclI/UcAl80wEKs1u/J/KgJnyo78HEiIWPt2IHsBIMVAH3fL8vpX+kg0
         aGJ+0veAWuT5jWlKQoYoEhpJxRSwmmzABtwEVFZ0RMdzs22nI71+Fdc8gB03A4lzH8/V
         2OENZs78yy3eswNnjBTlYQmA5LueOS6bkWz2pYFflAHuEIe8VbI9Pg6ztIdAilFy01LG
         nxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647733; x=1797252533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=RjmzOTd0wrQycicNueNjEDLugwfmxM1dF4faPuZo1isDVwUf0Pt8ANSYxYbOXvHMW5
         VNTracTGspUZaE507ijEzZH8cGgf5ouryfBokas2BTjr9ODo5j+WOHabhRhQ7lxqmb0V
         YhArM6HwwunY5X4rkyLB6+h02BwV+dMeR9t3elAQziE9TVBglPE3+SKnX7MLPgDgP4QT
         sp6sp+t5SQ0teBC3UdDQ1E1JXplpqspfpw3cu2ElL/NngPPi8FB5ciG2xWYsvv/zts+X
         4PMYxD6M6q4Cd9f04T17Dk/ca9Q4JYw1B3meLgVlAGuxTqBI9XHKs6FAxgXUAWMsxb2D
         whfg==
X-Forwarded-Encrypted: i=1; AL+hErG8+9OwCeD3jl/QChR/SmNVh+9ZbptupZFyy/VL77adOvZA+rjj8MV+NrIGCv5Sz+ji0ZxOwwgdkVcWhlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoDeuYiTgswxhLoUFfC5db9W5DofOwxtFo5RibGDqe65GcuKPv
	xsXuJccqF+KR0il+4xvAR0XPB37vPyXzwR9mWV9i/iD5MpMkuVIGANhV
X-Gm-Gg: AZFdTZfz8b9yOHYQ3fwdf9wtttrtEo5qHbW6vkR310Rp/EB5WSyS0iL+WmltG5nJ6yp
	PouoqKIPAwyIfzDxjwMNUzvoEFYtbhLbysWzlnlIdmzt3OJy+fjjHPQFaFINDOSibyuBDl8D9M1
	bGWDVAmOHOMlECmTJO7k4vTHF2FuolB7/+AqbIAIqvRwAiHzzF25HCJQJPstIlyfohUSHjRw7nC
	7dXK/rtGXfgeel1+DgDENna7Vh2F747I+cNnAEWeR5bmsBHi7BwrdFpyj41dXWJzJA0Qs65zI8n
	L4PBAzxM3Idu1FPx7FIyxg1zpROY6T6IWnKojwsedA2cME7/X5ksx9/I+GkkBwBwslzoZGU7w3c
	ApmmJacluuKUWNezGFgyQxmMSAtXQWyzFpBgp/u3JguZAidBj/3irdvACMVhNXZBFQ8LrcmWvzF
	ToRS+CoAPyqmyVcD43M1me3MY1U9bhiuzfaJPMPVH9hGT59a+PMb1xgxto9fnLVoul0BQ+v0cBR
	Zo+9bKnr9jJIecZ4mR6vJZEnkooOJ+KPfoNAORxFiLTxYvsmzoKCGa+68lZLeR4hysnbcxJmGOz
	IEHLrcBfomt300bwX/rT7eSg4D0GSEWbLOYgcm4=
X-Received: by 2002:a17:90b:1d09:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b5e06c5da5mr10175228a91.67.1796647733033;
        Mon, 07 Dec 2026 04:48:53 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:52 -0800 (PST)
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
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Mon,  7 Dec 2026 20:48:37 +0800
Message-ID: <20261207124838.434594-3-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
