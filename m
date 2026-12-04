Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345963;
	b=YI7v+7lRDQemMbvfnWEQy3B7eaH9BDuJ16aMyHsNR6+bA132MR9D6M9p5sYVaplNNCdI
	 tZI8yRQPFeyQCyd/09YJZHHgDTqEzDlk/nppaRz75bDVvgYHW2qglkUmBlgxw6NYxVAgK
	 cLCM7UyxSqzRuKuK/blTdwRYyesWosaMx4dWTRQt8vaNjxA3DolUhHEN+BKOoZf8fH3Mk
	 BqVwKUT5l2DNVag9BC+EI074nUTbtXWfBXoDj1i5OU+YsaAaax97WJ1rC2hlMO5mFhtOh
	 JRQjTwbn5rPyjK2GBCBImfXGBW+l4QAY5w25Kh7b+iRkyBKMA+B2MosybPiWXtMHzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
	b=aedh1n0nU49Goeg9GcoKugIUFOx0ZtmQ0UbyztopbTLTRNyrsKMzVubSN5HwiXOMUYpL
	 xTK8IxOpSs1pdz7zxvEKMKDMfoSW3DjKjPkdaxVOFKpQ3Ai+N1j1v/jsIeG4sLnkoNs/O
	 2EUO3gdJ93IOhB6f5iVNCIoDT5vUK5IsTENEwHT48m8o9h3CUqr8PODuQrL7GHsXTokXy
	 0OF+GvMwTmJl9jB8s2x97Z/dy0/N09xKtePF26gtZOgWP95F4EJ072sLTB8QU5BkrrBF/
	 pJvs9gsVOC+0ovj34iV/QBbEikrq6f4pn7Bw34//qoWhkOZR7HewWzn9/gqhKxd5WTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwMkuBq;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04675606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04675606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwMkuBq
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04e3bf46dso4218195ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345962; x=1796950762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=atwMkuBq11O25m45Ix+aV9bkXBKuMGaCk0550mOYblOI2ii/Dx0QBvM3G8KNgShaRN
         tTBI9dKAQMT0uNgzPl18aWHyzpZ9lPBgsQFHkbBxvMA8DX1HxOeprZ3BG9OrGD4DJxVt
         g+EFfvg7SkK0zANKpvt9dO+3ObZ54Ox5sHvwLG56bY4EmoeLzPbDbr+G/PkLZUQolJCz
         f40iiVNdbx1cWav6sYdULpiq/vxqQrxVoMqQFhPOU82pTJeX2Uu/o7RlranWT94eugBy
         45Y2iXZNfZZNofe1gxayupopOS8ib15JFRsIML6VbDHZQM2eVsSjryTG5NWFfmADS5ye
         lNLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345962; x=1796950762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=nnTYlYRzxgsp0jG36ukGrj09xXCjHaVFvGa8NVB0iBa8LJpSdOyG+CJIgeTAquM/O1
         uKaXDdlcVM0TtvubWlemsKyQcUc1OMMjiDey4G5oZ36ulJUDIQBWcrEWBWqG4KvD5D1w
         vZ2dLnCUoIV4yFDzsgWABlFhcfr1lmS+GUutbsEiOo263Moa8z75yby/2L1W8fKOLQwF
         CJlYYkraxgG8GBQTkVm87neZ7mSAaQ+w1YYtxZRTVW75hGVHQfwiW/Q0vhsQiBT65w+X
         Tr6s6R3Kc+Bh50JErqHJtol0HKUyuN1T7msXwoFDQ7MTtXNLNhuuF8EJmrMi/foCUeh0
         8OGg==
X-Forwarded-Encrypted: i=1; AL+hErGVAcOHM73Sf+6GphGfQMfSEvam31eGr7jbQ7WKD6g4DpALyIsAHtgocsCzce61jUyZJXse0gcq1eKqpL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PxCqfb02d2nx4n2IExb9SpgbTqAId8Osf+8HFlJmPUrPIJnTD
	C8pAHyvjS2nYZTuUyZhlTMUNUfXPH6RsOgQpmMT+QhoWMzMYrpXHATzJ
X-Gm-Gg: AZFdTZfRZeIyeGlAw4AwV2lNQlJfKK65Ngd6VaOW29tDaqjcFXkDJdsS68OLfmxbxOy
	ggbJBUNxj29Lznu9csIERQKFjJ6GgwrP6DqKnwQbg3OtJvn70+ihaR6sWxWtRG+fLDb+hXe5EdS
	McoOmQHUNUue2UcfItdrzC/7AnydJuUOMgQFWgJm6MC+6bdFwY3TOl3N2OQzVatSR2pV0gbxX1s
	72sshEnkLlVhaNjPIOzsUja4vdc68AtoXZXeCHHY25BlW3UbiXOO59wCca867yJ/tdWYIQxktJw
	8srT5WCjm+p2Pt74JzPCcn0URABe76oyiQ5DpUa18VdP0Ezm7jdYhFtrImvYZkfDrXFMcid+oRK
	O0EMq3X/SvSqmpeWpoMKjWh4V11WsIOnwYIkqf7hwG+SzLnbXvySPhqZtlm14Yl3bh64HqNO9iR
	iTc0fKtnnG1jFXFuh01vdmDweegmntnRyHbD5QqZbtYlr4hdoWIqIWNltxOXnPplnGCKXhzC0Au
	4vugajodcaMKL7UovvTQ4/lSkGBPUZvWEOJfAw885nbc7RjSnvIQx4AY8ATv8tnjMjBuho2hFSf
	6hbybTlkyVhS/RAld0ycBzYXZ46oe9IIUujpzw==
X-Received: by 2002:a17:902:ce08:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f1ba164a6fmr2643695ad.22.1796345962151;
        Thu, 03 Dec 2026 16:59:22 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:21 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Fri,  4 Dec 2026 08:58:57 +0800
Message-ID: <20261204005905.29740-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

