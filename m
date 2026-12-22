Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934725;
	b=GyQqojmI7YO7U9jpb6YU1pvSijayn2Ez+867mtousxxrMvLqN+E0rTSyDcKFYfZ+OQfF
	 1r1lR2GCzueFsGTKPx3jtCNnBUMvFxuLEDCnuksTnbew9ybc+1d6jsJoKoAWgGKSrDJY6
	 Fk1jTQjvgV+YO9M6AGo6sUomE/fgGuFjbiKk+3b4uLX+1SsfqAAO0nubtVfVkdiaa6E66
	 GUTESJY9DteKqsLkL5BSrEKSuFfg9KQyiWTpnclTaZAxapEdaCS/MoMOg4gMzJwPpcy3F
	 WUFIHqLAVQmiRDCB+mE+bgWpC6SQYFxc9cJD+Ck2fqh36cu7RV+NASHldZmrGI/qY9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
	b=4sY+4zzs4PO0d3uuPq57Jk9UuSf5esUvk0bSWZpR1UsI5fmmbGowEBD4iV7oRuVWEJif
	 +rliDCrTI9FtMXVA0g5IAVP5VvaTGKq75bW3MlJRjrsJtm4eIq6kMf+OLMYSerAEfBHhT
	 pyj0iwLLkAiA0hJVR1B3loDiHHwzAB9Yc2AryE2Ssrn/bHQCjPsmy2F/lVCFDZevzpreU
	 zQldKIk+xnfbz/9kf/j+qkjliCDw65oDQa1e3lqgDH2a0ae280LEbGHPvXYZtJDdK9epG
	 U3ULsfNt6ne5fnIEIIRtTFil4i1VgxCZt0beWTdKZGiGZn0qQ5wqfd7EKceYv5rTlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=HHZqeYeG;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A479606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A479606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=HHZqeYeG
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so414335a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797934724; x=1798539524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
        b=HHZqeYeGnSkLvzMby8TvuCQAR3zDuB76tsbRfUXNBgHTxUfti0YrLduLiv6yyuA/sb
         5WH6ZMmfUKWUoxVMfJ5fuj7abaTPnRmhTX1HO39HotVyBfNI81FVK4gaBTWZ8opSuJDJ
         0mHtLK7K7g94qTvu+sCZhzIlT0esQoT64E1If5/Pbyj4RjSj2p4HVx76rfbnmJ5B8EwD
         iz66wBqHBelD1ZyL+zS5iz4qywRDt6ncyT96lJJt4gjOt60xz/TU7DbW7tbClqE8r2ED
         HwKPG2JCJZMEDp0lDzmjs+n00BXnR84a9iCShQoYGx3VfIlD1ZqgauLtEo0jEB+VDk3p
         A7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934724; x=1798539524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
        b=dcLxOJLwmGrNNJyVKvlpjeyR/dLa5QOst0uuB8vZUlBpQphpEhhVBJ8Gxu6+HdkXeP
         UX8gXpo1QxAw4ryjTOekiQkfi5/wv7cbKeVDr769dQ6q4SyarDEOcAPWbYrgZp9MzULk
         LjgZx5wERvxGdjUHeNZ3nUOlUH9MZpBuGJ1NgkjO0aV1SorFc891jHvptTdv8rURF6d5
         KapfJx7C/hMKoQPTs1+dgoiLupZsFKAdAC7c5M78hbyl8TOZNfl+qt8ypgN83b+L9NW5
         Clp1Fs74BqCNdB5tKqLqGQSig92mJd3rPqlwk/LsGv0WYX26Uk5R8Cd8n6qTyS+ZZsT1
         bnqQ==
X-Forwarded-Encrypted: i=1; AL+hErGYb93r5P6SrstOvrUlJYYVIV31JL0IJx5lnI3JuQJpashsoaft817ZhPEmrTC1O+aJB2D5Ymof44Zooyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEejwJ0S3qN69GPL+8nai4xfJHaQq2AOFFosFgCU5P4L0cusQLQ
	HOzVRSRkIBWzvaHosSm0t7yVSXkLpMFA2Z00fD0pmyDL0W1Xg+qVI7T53M00TuFvdJI=
X-Gm-Gg: AZFdTZdMcFF7wBrMo08SvoeWBpgRSrlf3IO5WVekoD6dlies+wV+TRixcCaGHeLiAM+
	M0s4Xya7UZdnMAjMIODZE/CaxlVeOWrjbYJPMbb0mIyBTJfsnCNx1xkce1FhaAU3tkLRGHPrnY2
	sBy2umGTnciy5mQ8rXLLRBQ5Fg/Q0P6KtQoAHAGqWleX62wCweOYoFunDFY6/y/em8WzLHyBFaJ
	2fS5n9Bv8bekuBoBigIUwApugIHOuPoABhAnSKr4NdTTZuyWWEoVnZ47QRoDukLc4YfltN6C57O
	3yNYk8u/JaQZLnNzpL9XY3D++npTFpFxjflcGcDMMqTjCozxOmIx9QDtSgt2yMbIwDaM8Gtk/cX
	RJUhljBLwS3zCGB5a4oGtPwMDyuXn4KVEXEkjpXDAAHlhLP2nIxW5MtM03ZHYq7DOqYTAulgg6C
	1Y+hD0wQy85aGm5izPtgfjM6QBqo3on3ZSLzXllTB7PjjLe+C0xO6J80sLy9iYUVZIEdj08SQKh
	Te9L9MUFUxFXe/AWVd9BD3g0b79G/TUQQ299CIeWazOarpL42cjn81nk5xIa3Fkh3MoxqfFYjwR
	bw8SPXxTnGwVRExrC71DyClraekcsFFu9ZUJativoRlA3GeIuP/IZOg7CaGxMYyR7kQdoes7q1Y
	lYNbNukyrV/oCC2B2uos1Ss8VEX2oJw6ViEI=
X-Received: by 2002:a17:90b:3941:b0:3b9:b659:5621 with SMTP id 98e67ed59e1d1-3bbbb9d8990mr1248352a91.58.1797934724188;
        Tue, 22 Dec 2026 02:18:44 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm11781720a91.13.2026.12.22.02.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:43 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Stanley Chu <yschu@nuvoton.com>,
	Jim Liu <JJLIU0@nuvoton.com>,
	devicetree@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add nuvoton,disable-gfx
Date: Tue, 22 Dec 2026 10:18:42 +0000
Message-ID: <20261222101842.848164-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

Headless NPCM8xx platforms that do not use BMC graphics need firmware
(such as U-Boot) to lock the host-facing Graphics Core off via the GCR
Module Disable Lock Register (MDLR bit 3, GFXOFF) and skip selecting
GFX_PLL as the pixel clock source.

The host-facing Graphics Core has no BMC platform device node in
devicetree (nuvoton,npcm845-gfxi only describes the separate status
snooping block used by VCD), and MDLR is a GCR register. Document a
boolean nuvoton,disable-gfx property on nuvoton,npcm845-gcr so a single
firmware build can serve both graphics-enabled and headless boards via
their devicetrees.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Companion U-Boot patch: "board: nuvoton: arbel: Allow disabling
  GFX via devicetree" (sent to u-boot@lists.u-boot-project.org).
- YAML parsed cleanly with PyYAML and passed checkpatch.pl --strict
  (dt-validate is not installed on this host).

 .../soc/nuvoton/nuvoton,npcm-gcr.yaml         | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
index 9f6f009ec991..8ee3cc69d876 100644
--- a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
+++ b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
@@ -32,10 +32,28 @@ properties:
   reg:
     maxItems: 1
 
+  nuvoton,disable-gfx:
+    type: boolean
+    description:
+      Disable the host-facing BMC Graphics Core (GFX) via the GCR Module
+      Disable Lock Register (MDLR.GFXOFF) and skip GFX pixel clock setup
+      on headless boards that do not use BMC graphics.
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: nuvoton,npcm845-gcr
+    then:
+      properties:
+        nuvoton,disable-gfx: false
+
 additionalProperties:
   type: object
 
@@ -52,3 +70,9 @@ examples:
         idle-states = <2>;
       };
     };
+  - |
+    gcr: system-controller@f0800000 {
+      compatible = "nuvoton,npcm845-gcr", "syscon";
+      reg = <0xf0800000 0x1000>;
+      nuvoton,disable-gfx;
+    };
-- 
2.98.0.rc2.307.g244b56dba8-goog

