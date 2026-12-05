Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485064;
	b=h+WcmsF+lYzMS7sIvMP+S4jWoSn4ntXsisuew6Fn++7Es+zmpcHeOU2amEXqeIJ1jwTL
	 +7XFjRXp79TK8Aq8NA/hWOTo/x8P1psTddfP6SFWMjnfnONwe1Ul38I1txr+LQFZIhTT+
	 JGuoh4B7x3JbncS4LXJnTaaozt1+kA5P7HZYSgGnY5iXRf9usX7nCarHjzNq9Cw0KirEs
	 ux+W+TlqkCU83gljROfeXf++TeVFxVKVGm8ug+J0dU7IzujRIeyeChpBJQZ9LrdmTrKMa
	 84s6kAL8sQvbXeDF4etc0Y1JyasBVn6oNS21BB0E7r5QhreqK+uXHwJe7KCitvMoXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
	b=iMZRupohfnytLykIK/0a59pIEs1XkKI94dwdBmvqUYIg+n6tg1IsSDwo+7sRCfYFTwWV
	 Ss55WSwzvRyl+0y1oZFHfg7+YllQT/3COEqjl0c2qDij9AtYsqkX8sOBU8d8uDgkOk+ep
	 M/I2gE28lzMd56zRyG/GKy2f5P82IitnPWD1rgZFCprgEJf9dAK2BnHesecPp467R9sHq
	 djaV+NE8z7SRzq4MVYlY6wK1POgpXyZc/lCde30pXxXbcq9H+gJIyA6rwaihumxGomgq+
	 AVA1SGx28FjSFB4b677bL5TXUtSOoR1AiIOrb8iOmQqlY8G3WztrPCZbMXfgEitz0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b="f/ab8e4U";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F66606A336
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F66606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=f/ab8e4U
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1613160f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485062; x=1797089862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
        b=f/ab8e4UPQCuOOM+dP2mP8S34maXIV+eleo8uokA2qIhYbmcBfED61dxDGeJLF6jmP
         +ExuEC7k+MmJWE+vwsslKFY5yD8tl5OdHpXJ/XCElgHg+7SkJFjceQSR9Ey3BkFlbqow
         FVqE89Zudge9a6g0OvTa1NypsuF57SoAHCnpbYPAj4o+MOEe7/TEcBxIigg/1bONyW59
         ztgzC+81cVfsiXVQUF69qGY9BKHNfIE/BNijXF/ycoFfeW2zQvrnrMaACr3hk52ZZaAj
         329fdxUVDfEqOVHq0ZcH/VYA+vAYp/9TF3XyBQUGCmir2n7wtc68TdRPLvq16HVwhqM6
         lcmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485062; x=1797089862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
        b=BkJgkq3a9GesYRnYNjF8nyVP+EKv6Tt+pboS58c4A9aheX31+IAo98j250R685MsxT
         d/8qrSTYUa0GJKG/9V4gCcAM9g3MhuUgIrXHEuqNoZF/MPQidIzs18DToHuKpazKvGRy
         0xg+joKZMiFSGt6g1nBBFzpeds/OhjRNxw06n3456SgC0zkwa5Gck27FsKBbMfap0JmB
         dfMh5pBpYD3kEzOMIc40BsvN/oUbGEQBk8/aqzdHT+Svvh2RQU+itgHZBZ/L//pO3+oy
         1ga7+d3eBOb1XyU28+BZGGhspyNXuWO7OYIko+qQ3sAZFlFKQG93gchbC9VRoZIDxJeu
         WCDA==
X-Forwarded-Encrypted: i=1; AL+hErF2GUKwYOtsLldfvQ+XEZcInZZCbbitNKLhdCKxLr1dBY4ldJ9W6Q267KQs+poS64HX2bBAUNhVJ9yJw/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL7puRtlMgKXZpmAhd+3qiIGw63JL081F4/ipORM3B3dSOU/SI
	VdsPu9oh3o9lrCXfu5X7vasLDTfJ3hNx6jGU0C+vJvBANEiRnT8dNKpjeUlB/xMSRI0=
X-Gm-Gg: AZFdTZcxUf31V12nDHkKhDR9FR4ZdMUXCNsdSDMYq5T/tRjHgcAOYd1SMVR1jHyqBBk
	lVFfDiz64nIkn0sZ7xX34IiWvKz/zBGLPs6EQhQ4tavCMKR3CqusMrX0Fsrmppgasl9H/eprZ35
	Op+yI3KQx8dbzO5tnrppnK/soTlxko6NJ3VSFN+OS2sCukT0Q3PFFnHukzsHMmPA9nIap+CrK3X
	otjlu2UYBpu/H6mfim27sWGPpMZXWVQc48s46a1r5LKah++BzhmQWU6SDwLrm0xGhJaAb2Efrew
	IbEULzNff8DrcdLdzz1fjNkovSbSQqmzADpxmCFD8zoJy+L9KdQmg292QvjCKNsBMWTom+zjKtl
	F9VlA0R++NqrDE2ByOfpsUVbhAmO4Ouxe6/vyc/XQkE46cNLanlncH6/HlxmmyYlRKgtcaW7UJ2
	h3lt9f+flHeWXSqLEexsX8yVJja1j3LSnrRiMo3LyF/b1Kh3hCoi/s77KIKbkwnguf4WS2mo3aR
	WUVrIGsVCjunDeh3jBRY56LS7ShglkbcQSc5nBHMNDBLXbzCbUqMgY4jeHiYO4Ab2eoGdg0H/F1
	z5tMR4I708EqGrE+gpjGw3eYaraGVJ+suIdIWD2xql3xR5rF7/XtvRQVoU+gFmM=
X-Received: by 2002:a05:6000:3c5:b0:4a4:368:409d with SMTP id ffacd0b85a97d-4d1e291c322mr10599300f8f.3.1796485062466;
        Sat, 05 Dec 2026 07:37:42 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:42 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/7] dt-bindings: mfd: x-powers,axp152: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:18 +0100
Message-ID: <20261205153625.21329-2-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's interrupt line is optional, as for the AXP313A and the
AXP15060: the driver then registers only the regulators. It has no DCDC
frequency setting.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
index 45f015d63..024de5553 100644
--- a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
+++ b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
@@ -69,6 +69,7 @@ allOf:
             contains:
               enum:
                 - x-powers,axp15060
+                - x-powers,axp2101
                 - x-powers,axp305
                 - x-powers,axp313a
                 - x-powers,axp323
@@ -85,6 +86,7 @@ allOf:
               - x-powers,axp313a
               - x-powers,axp323
               - x-powers,axp15060
+              - x-powers,axp2101
               - x-powers,axp717
 
     then:
@@ -108,6 +110,7 @@ properties:
           - x-powers,axp806
           - x-powers,axp809
           - x-powers,axp813
+          - x-powers,axp2101
           - x-powers,axp15060
       - items:
           - const: x-powers,axp228
-- 
2.39.5

