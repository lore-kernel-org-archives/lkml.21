Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485067;
	b=ULqg1cye01e0HiComT+XlSgYUoc9eFlHnD3uVYVaZ13l74SOO+xVOakwnRyL5Qg9Y7FW
	 E3pThddCJpErH+CP7P4eKLatV938WdJwWFbxh8VVb2tvu+CTMW9egtiJz002qj7AyV7Wy
	 pFhLHJLAo/Qkzp3rG4yNgn8nE7bs2uG78nSzB6AHa9woqr6itqbpR7Bp4/tmSaHSTgB8e
	 DJiWOrk6n4FBT5kAEIyAZxA4NH5mIo3Oypn5t4VkyIh5RA+e1kJ22M1KChRsWz2zZm80F
	 H4ILEAYAws6H3rX0kOtl01aEDyT9jW3CAKw8QMEbGAYNa2GciCFQ63lzu02lhBGF+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
	b=Cgeg8loOTB5XYu+8lYydUviq2NHJu1T5yb6B/pJwzGv7JQWklHQt7us7ZcT26XXYT+58
	 QraBB6aJLFPPB/61NFXyw9LMi6/tV6KPQLcd3lYLrgJBujNwNx94WvKfu2+7k5cDv7SaJ
	 oBhBGrJaSc0cXnJH0LK33AdC/VAK75SV8hD9dMxk3ezyfnfbOMT2K5NIsJURLivjjvLCw
	 dIk8QcO8gSdNQj5xzbA9VrcTAz9q1mtR3sSv1RMBGrn4s7GX4+GYXyeEwW8uqYKL/JaD0
	 JZ2NkkHDTfIoRntiM9Ea1i8hJbcOuGNQRCvOMcbWLnkv8HdL6VqivJY/HHV6j0alDUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=pSjvMciJ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B8260A2601
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B8260A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=pSjvMciJ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1613178f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485066; x=1797089866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
        b=pSjvMciJrf1icRSprhDXJjsGGImcNJc446I0ii1IOlT8hSC/mZ58RXVUl/zgCwplD2
         f+bRwf0KgSrQVlZByCQm6cpAhLp6qyOG1dXO3C5Vp6ipxPwveoXsXnT6yHLvexbxZH+a
         vk/cNtGDiDN+yNmVorKnWTjlbi9i1zyb0v83WUk0SIInjDFidfxWjCQxjIXED3JIB2dq
         U8IW0aS4EQqOYx/0TsQxVjz/S6g/LCO/ttLqQDPMyYj3ofYMiEjAhYGEVXA3WvhUoH06
         /FKqorBhTg3nq3O33ltd7d2Dg+HiuxpKTYoRokxYaj2WhIt4WdpGEhvDTPrj/VL+tfTK
         A1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485066; x=1797089866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
        b=iA7jIzOfGsEe0ZXY+mahhCDwHbgWc9u9xgnq4PLuuJx4J2EKsWoyPksqmC87ZsK3ot
         4K01OzdpX9ZuDcFdZSlkKZL9R8myXq1ui8+N6tx7sgWSHbmbY2/9itLAxlkPEzsaxB73
         AxUmP7aeMkls36E5aWtNx63cyD8Q54VY33NnoocSjweiWugm3K3UaVKGmZT/xJrPb1MK
         5xgFGj+DAcZi1dFuou5khKscs1s3cwLlMhg6Lcfb235Av3yeWfzAkmFGHKiK9YVCF3N5
         tiqrtknXUfWZDK53WQ8nEx0GVCsrf1nkhPqIG01GcVmzn6Pb0G9nT9NAhYzDt9ZpHc/W
         BGmg==
X-Forwarded-Encrypted: i=1; AL+hErGXis+brcNQbpG3NUYAPae8GY0IUBXjl+tAW/R2mURiMgfD/E3WR0GimKcOVoCC1oXko6LSiEFaGs+MAt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF2IL2z/aHOTd2r6pVoFq6cvrMLPpoelXEXwv7LR1kMgSwx1A3
	aCm6R6mA89bE3g8sZhQzPnIRSTXwyi7w9mflMxZJTHDfNl/cissX9qAbms4ySrUX2+lMUXZjJ/H
	APlpIJGw=
X-Gm-Gg: AZFdTZdc6ByJh11txGOGM/43UyeWsEzHgQe95Ru/WnSvohYYpUnARqsC5I1PsWgm6dD
	gdQXJdD554d29MUkxJBm3gCoAu+UzGGAqn0d+mtEy2+Ys+R/Di+5ZSRc4/QhsnIX1gLNvJUJomk
	FZCAH3feOYijIuQiDYMGWXypsRKNkW3y8tv4EBsa28PGmVGJqQ+v9XdYr4SEU1s+iQ8A4JrCxc/
	npVUwyinRN8KrRw5ZvO/EacKmU8/Uvo632Lpii1pldQc2HBwQYocW91Y7yNoCoakOtxn3sZanCC
	xwETHvByMHU0n4GrHrb65iDnVBLArafpmsE4Ez7vQ4jMvPO64xw3aNrmrm3XgxQCGe2Y/kk1fL4
	SCZno+8Bm7Epw40odvngMlonO3sGEHY1C2CkLAiTCw6MJEGtCWCiOcMDt/yKNzRHwLIv0TLc1T6
	ppQS1Oj0ksydUEXWkQzID+qomWEsZnOhJd1ZADwBkldS8FC0n0wGetMrLCu1tXIw8Dq5d2MUfmh
	UXvu+RHT8OkYhtCXoiZnbUTp92NQ3Nhp/+CrG4pW2usPpvKrqcxOpFlOzw9wg3jpAKAyvbPofbZ
	V5wPD5pe6lq/AQx9JcFvBx0O4D7O1gcLRG1DQzPBqRds/baD/SCU0FYTL3Tme7Q=
X-Received: by 2002:a05:6000:290c:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4d1e8db79f9mr12327731f8f.17.1796485065846;
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/7] dt-bindings: power: supply: axp20x-battery: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:23 +0100
Message-ID: <20261205153625.21329-7-olivier@mgcrea.io>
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

The AXP2101's charger is programmed from the monitored battery and its
registers differ from the other models', so it gets its own compatible.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 .../power/supply/x-powers,axp20x-battery-power-supply.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
index a90d558e7..6a0a0c3f0 100644
--- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
+++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
@@ -21,6 +21,7 @@ properties:
       - const: x-powers,axp209-battery-power-supply
       - const: x-powers,axp221-battery-power-supply
       - const: x-powers,axp717-battery-power-supply
+      - const: x-powers,axp2101-battery-power-supply
       - items:
           - const: x-powers,axp803-battery-power-supply
           - const: x-powers,axp813-battery-power-supply
-- 
2.39.5

