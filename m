Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742120;
	b=XRB7byDyL0cQj9FExF77K++Fd3+eULLnSQZNqxdEGz8wcMQnBcRd9yma+eNuQvXM2xb1
	 XXfD5O39w4/Bz1gaWPE++MhnkTVw+g9aerHjbUIVSuASO6hi9Ls58GyHWYD1sRnowzGAV
	 tKNmDMHnccY/Yu4AaiwUpexif7FEHVLxofuRD8SDdGThKMWG4obZh28web+d7mg/RmOwg
	 rejObXwRxK0rU5hB0gCgHlaHexlGCimB6W4iZAIpjuFuoaJ6G14mq9XLwrfTmIHQDNpgq
	 6eY6PDL6EP/Gg4IYqiCU7OqMmxIRz3EFlVzo2RUQrqRA3UUBcXAfDyM0k9jPZqZC+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
	b=1YPOEW5tdKZ16wTZV6rZm1RsrpnXUOQiEUqYzsvlOeKdxw8BPaqqbkXgKRD1fjdt6jYW
	 yvHKVuJ1qPIcEIrfsiEoYq0hl5Q/UY8Fb2GWy9t6hE/goUKOtCAXpzELM4PZ6SnAjVgrS
	 avRjXuW+BMzLVh+TqbYHNwrOzEhiSMnZLHno9N7jsbRgiwWIV2QrFg8zn8EcMZ7AjwZyW
	 Lt0KwrHo1A3eu+yaNTcpmKUQ8Ol2jv/H+YIXe1pLNlVyW0DpshdY4HnCTc7TdK4TKotwi
	 mE2+nVf+Pmubll69R8QbvX/sYRcE35SIrjGue4BxpmAVvq4kmlZwLfXbphlMFyFVuzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8ib9gw+;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874B1606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874B1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8ib9gw+
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1695547b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742120; x=1797346920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=m8ib9gw+w7YLhlkc7UwCM1Y4rC59yenU/7ws8hQWJiHSaXePDE+OLFCY6FDhcnGU8q
         x065WwRoirl3RMP57x59E8GGnMEJT4AWNKCRShrtIUV7VB2pgkw5uSRyggFW5OzcxpMd
         c2Ones+k9i2e8gbrRUWlWH8V7lciGUMbCz5f4PXPKDC9/4gcePnr9fjyjHJolcyaU/G+
         F0VW4fX6VBzYeIxFex70mFNhyF/Hjw0t57XfgowrWBLCrACcJXRWoYWXZPgAc5TYn33u
         G5oDHgt34Gh2+/vPeb15QYPHeak2gkGeAo4MgjoxvMlu6NNsheAKdwbeBgDDGSfF6NxX
         w+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742120; x=1797346920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=os2tVtdjVs50IBzaIUQpM7sqMWWsbzrAdNF9FoAhyoVnMPj26VqbJMsYPKMZvJJMaF
         7ahspyU6IH/j+BOa5INlCI9Np1MULsdujb77coyPVccvORGjwG+BNa4WoIHY51XY7ljI
         /0X2Z52jKytQS6QV0EgaDBI7eMIWaGokztbw0lzUtdf5g4pYF/w8o/T0NCp+i/wrpdre
         STwL7GzyijXw0TKImTNBfxvMnYQWDaW83IA3vFT1RG7/q6yTwnWFhLVc7gwS1BerD8tb
         /2bjH7DyLW97ZzUBWQgQMy1+02e9XfKYxNcQsG70E8mwLP/PoE2tIjgbB6dJkB3vkgAe
         EM8Q==
X-Forwarded-Encrypted: i=1; AL+hErGN1KZcUIql/xz4R426IeUISbepG+8L5xKCI548ByLCo7EL+x2rbjkGdXCqgDCnT7WgTmUOkLHhBu08D+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vZJHJT85JFK15czl4yGBDJRRZeJX1kwPUNt0nsumm11mG5cFZ
	a+VSpcYaJXG5DHg9vkwQ28B1QKY+KtYhYlJbkGoNELhj+qgvDnGWFXat
X-Gm-Gg: AZFdTZe3FNvWbHr959GBL5QdWwoh+vo98vCc2DBy5JXdBtfGk6k4kmn+nuB4vHkzbTj
	kI0jR8P4hcK6P9+AlwmEyEKUWLxCnFUclPtENeytTqbICy1bIycNJpXHifT17HumETKj07lkCWt
	PSoNYrjxsdkLn6MsWtgftdEEcE60By4dgn3uVvLsex9NXdtDqble9Ccqo1LdxHk1CuEnOsdj3Cj
	/IVni/iIbBhBX0jzX2cEGxDYXR2Lom0N42CNZg3F7XUFMlu4ODSwJz5WFCEaNOwZBadFDx7z8iI
	bIV+ijWNeWqs5E0vBVf4xGug5GkupXkNhUXHVzT2cbonpo7SkLhHjKWHmnBrccfJjdMTSlu48zx
	L8xPe43kmtZUGAUJh+mynjkSAKw3C14NkQ1jreoEEOLDdbbezes2pErBcfvkUR1A0C1mipHmdio
	WUVuNCSmtKEVjaKoAKHqwrGijNPR5XyQgFf/OLgTn5HjZFR+ldZThVfN/rSndNOzSEcJLNeuDNL
	Jiv1xwJsWfhjAGGlcyPyOW8jMbfIiEk5pLT30nNYbZpswhd0HDSXD200pbxfUg/Lx3Yf34gLXl/
	rfILU7PBL951m7+nsHERl5PJEZUACzc/x3hmIkW7AOzXKS2aI2HW4MeVTbhz8+YxeOVH/dWe7la
	F2bWghbWQpcVjPMYFl5EHnLPZqDwL1iIxYDC3jJA=
X-Received: by 2002:a05:6a00:420c:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8e2b3923191mr5470559b3a.16.1796742118332;
        Tue, 08 Dec 2026 07:01:58 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:57 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue,  8 Dec 2026 23:01:39 +0800
Message-ID: <20261208150146.591931-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a0193e01486b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1617,6 +1617,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
