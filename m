Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343949;
	b=YFIFFyveZnWW6OypnUydtEaA/2wBQigx/Cb4EGLb9vKU7HlyNPDVka7jIb4PYIRAelEw
	 W0z0a3wkT5xcHpG0x6r5sui9IjbsMJMOydgWSFfdt4mWtUEt3gskSL2Gi63M8ZGNX15Hb
	 A7xxcET1hkpZGyfrvAa2o5DhfmmNRqx0wJPahueKowZ5JPsj4vEAoxJwHZvAlp0VrniTq
	 zbOAuPLxf2VjlgrhiAFyVDFsDbcd8OQREJa76d+jmgEUnJM038gDwwY0FtGnP7R+sMVpK
	 uONssV6sU3EymkUL7T+zI8/0yzmZdeVtV+P4ivUyy9UKxe9MVZQfWTXXhZlWd9t8ymQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=Pnt8UfkT8qciq7hxAKGIm8/JEz8pUmeob5Cit8wvyHfyn3S1LqRezjJiWBqH612JJUzJ
	 cPUJKajhlZOrfBSHxbUuuMZ48SeK6URO/G6PSigfsH+4aJ+aiOkdqdoBZgE2bkPLb9bCB
	 QN0LpKzV2uR1UZaI6DjvN7UAA/9Dl50TtWsc4qUFsgrQUMD7dosDXOYSfQSEMvEs/MMVB
	 jxYvgvdENg7AsD871jQKYgUG+76DSY6pRV3a+ZKMqo5aK/Q8oZvbEa9K+UH65EAP7eALh
	 SegnmmO7MFCnJwdGP4S5QKaB4zGfYVmp+EYSf03cYXrBEdb0kKLVWkEluwPxoKAsYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHqBGRC2;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87507606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87507606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHqBGRC2
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso493952a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343949; x=1797948749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=OHqBGRC20L3tSAGVauu5cS38AjtjHM6xev4XbLUTi9snRs4WLK+sv1Tjwe/rjHlOTQ
         HlknmVY18bMwJbM30hqjpD8jIr54p3jyZtnYUynj5eq6IZVse1rk9AiWUiXm+sQ+AgvC
         eyR+mZeY1+nOuklAiQ+jAiRxvmr+A85/OHOieupPdUoOLCO+IRiQJSy3eraRfBmxoMPJ
         3LNgVa+QT7j0TrkmPJb4/JJCePREWL5LwCkThTAe9WLOdCJRdBhN0jEOrfC+eOuyxZxp
         2T7ruRbffIjNLFFc4m1Wc3iMx3MnB0cQcwX9AKUn0FPCLOVY+nK4R6TAHVixnlHMzZQ3
         /33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343949; x=1797948749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=CnnryRhaLOLMH5F2PYjeC/qLUyhNhZuX/CtKILcb8ljZNfYbVZo2MiZ6Ct+nYCExOf
         AxiPtBSotz+N4jyjZ+FnyqTAqcjO3eOrZRy/5qIgz6j/ffjA/BPUpegMp4cRqU0tj+HP
         gjGDszOthli1tY0HXRib4uhZy/WyQ6bNJhtU8tTK88m0p7mw6ZF/SuUQJeXteGnQTedE
         ROsI7xRmsppMFXSKNWMiqjTZdmtNpluSbc8hAmC1Bj8IHp/JD1+9VqDsPGRfQiyy4r6x
         uCSKz7GZZZrXjeNbcRIyTSOUeUACOn/5WGHCZvQaQ1BjmKK/kicEy3vMdrPMbT9QoUaV
         TXjg==
X-Forwarded-Encrypted: i=1; AL+hErFBN1NKqXDxycT+ldUXveJw4F+8OLUikqqIzN+gavH+j/C+A6BqBTjG4McRqpVx5fGZ4J1nuc0r4NuNSzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcWB9Zsf70M7HS7uYxLxeJde/LA+49QFE6dmPjK4bZI6G9vqJV
	mU/nrV/WfULd6VfhoI/cMSGNH5HcqOj71RENze7R9GKdRJrauKXRIB+s
X-Gm-Gg: AZFdTZf6VE7V2rJMuYrX9Lk0EDUF1I1IucTRPM+M/CJXVcLyZQ8XrxBxhNCP0zUNyTZ
	pm7ktF7fRRd61A2W3MALnIUu+4qyYXJeO10BxXUOtTgXImPK7nfwuOqMqn8KC8d8qXRg/GndAR0
	HvdBf8B69W/LyJrL6HRMAyLnsGkiM+DmT/4GfRUElUtEb8mXl50Z8P46qgwybkxWjpx5lK7PMEI
	96yf/fVpK7u6twKp/fjQKcGglgR/EHCH56ViS2lxLT37fvJIDUtfqW3r1zvRG7Sd55FQ/U8Mxyf
	hZbR6WXUCwWNjMjmGAYhCKGqZ+HWmSBcCpE506GgQm+hP+yzPNrhi1K9uV/kM9dYIFTXGRAje5g
	YKWpbRcgki68nTf8W4+ycJVQJN9EQgUDcj2wRCPxfwdjx1WtRk+5rrwDMN9dRXY8e7VIvHuueZs
	FkR3AK7NBFZlihd1x+6foglYNiNiQV6c8DbLf65jMAitEQ48rvOev6SbJhcCbc1afFRXPIv9vDx
	ddpsDDAeQ8Lh+dKkMmiC8bZXqCjdr0KKDjrjePFhNnWHLI78ju/fHXaR9alyiwSTdIGJHLWXl9t
	O73+tZn+xV7mWhNEGFcoBDji5X5uRBFQFKGkpuWkoWr+2KYTZo4pXfAihbWqa08CDyreboKNWgI
	b/b8=
X-Received: by 2002:a17:90b:180d:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8e9fe1df4mr8714703a91.13.1797343948599;
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue, 15 Dec 2026 22:12:02 +0800
Message-ID: <20261215141210.617139-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
