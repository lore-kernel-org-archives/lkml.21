Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938935;
	b=UsEIPLAG+YleSgfvLQmnVe0aY9PKP/BO4JstDq7IJ+k7zs6kl5oKyK6Siw+GLNTdwt0M
	 aJqzHVCrB66W1nnx1x5dbM9Xn0oMgS/qlLg5nPyNabGlRVFqdq9cZxU3Ae0pXcbUXSd8W
	 oaEukLyDmuhnKNgF5Yt+FoRvdg+V0ST8/ax0org0P/k0FqqNeisTdYTP9PoggjOVu5ocL
	 D4vBvBnbeFarej13hGzTUvzGENoC36QBMJZvV40UyxMDJXjWhnSELVTzYuFfR+PP5cwLH
	 Fmk/m1MCeksaYhyG/Q7vklnLARjRaB/2LYt4VQSts/bCjBrqaxt8/hg342hHdBe+Ggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
	b=2ald/Ooz7U740GFddM4Wj/65xs5sl0dD6K5bpA6eMufgprzHm07KFuNLaxLMVlZNtdFk
	 EGndLAUAPWyQf+C0O0jtjRPm9U5OF+Sheq4MIuAsBoyl82cfypSQ/wX0NBpJhcDTyAr7b
	 3DiXVCYsMpv/vimJYxadCGLz6fDsPvOkQUJ2ivf/Gp0ve+zbN0yzROfakPeA06jALNgpe
	 7zB6YOaUKvrOdCcVBSGS+PAFyXwRvIpkyb49nk5OlVl9NjZaREFUkZJKg5Pd43xDZ4M5W
	 5UZtRGXcdRRu4sxWWcoGULF0bn69WhsfdrmKM+1ofUu1472qVkuxKeF3xYcOGUUKrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E1A606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E1A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso304486f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=wvS3NyZCDL5RFd6yiF3Y5yhTaRUCNU1/EeW6rg+r263F1fVS6SwGgVk60A/82KUn09
         Sg4mmJ7Kp1vAqqrJOZ7+s7xkxVeNmX/RuDzbUDu52Bd2RoaPjx8IV9YaIvGaxvOlFcPj
         4fIhxbwVhpG5XZknZLgpv3GQGg5fIl4eyayuXRNuvb3P6CTRQ6LAtOUG0JOCKZGo9z1S
         qjJK6k2qC+2eJv0/6giUDF6/0+6jbj46BOGUjv2jd1O/+QaeDovTIniccIZ8OH7wpOli
         vwmM4r5HhULqe0PtRwOlGiHEXbcwA0NcDCXO3rm4M8APuYpjnGL4RcPgu0pNdhpFadJR
         CEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=Pu+/gYr1utqcMZqZNUDO8Lm2gAV8OF5E25ZdvJNt0Uzj0KtnOhsewymvwpx7c+J9jC
         XaTl30aSzbt84DbmU6Yj6BUhFRjaVUzm+YAWez4Um6IbALSO5Oo2nBB+XBzdf6quHmde
         oxcNaoqpBoQ/JA2yTcpK0an4hp7B7ghWJetAlzrP2U6rCYNR7n9atxuFp/yrlpZ0z1GI
         IyrSLeB//rqQcjL7vpj7AkXQr1CI+GxzohgwxyADPxuQO6HnjQqBkDu8oYGRXYN+IxgG
         qIqgct+ZKjD9MJAnblgLwERZ22KjfBcnUx++hVFNQLJrMU2vPnKCm80NlGaEqlAQjiCE
         7V2Q==
X-Gm-Message-State: AB4q+uFGspS6Fe3HuHhQ8LiGNxLCzKWspX1YE5CpW8TXsY+iwmuTHyj0
	CHsA/2RLNxpmhDVMjEIEvG2doTiGP0rFlAsvR2QTULCF5hNQOEw96mJm
X-Gm-Gg: AZFdTZde7g1b+xni/gIa8M6XPY6PnihQ1xSSrAdsJ6FAY2v6SrtUnFz9fgI1Oz9WkKr
	+3ogDfKM+gq/JaIPFHc+HTYOsm13eWUZMUXYHu4QT2VdozaBekYtGKRKOgSZpCuCNsq/PN4T8Fo
	LlE1lDiaMnDR4s+6/py+3tq4dyz3gWOwAQmOlQfLALRU6Sl2wHK5zb28TFqotRa6E6h8Jw5d1QM
	HqfTGCMDsDZOFvQ+hiSeltDRvH0InLcO2kRiJ0xCs/U7nmmZ/LqjcycFIe6McEhYR9Hkx7BGxu6
	GwbN9Zy3OSGyDfO1x5CTgTL3z6enwR1j0MN3d2VLcpbiLJbum2TCVIl7MvrO6j8xTC4A+RQhU1W
	a0Vn8CspJeY144a4xAIufFOMBbyCMuH8b1wZJAcYBKlgNFoTLn2ASBYl9JqDet1i84oJwCmS2Ov
	N8wJr3tDPYu9B6R0+Cj79sRQjisegGfyvpQwVzfWfsKHzRE3SrehjcFSmVVKU0Xi730m1h7fpm5
	BY/f6ClVcxATN/pG/pTrx+Bc6G4CWIkPJQpD4+Y1q/yZRoFdLRw92hE1py8htSLfhlZ7STknj7+
	Gd8pMHoZfp964cmUUY1UUlML8HvvmlGANzCxNjqUUUqhM671F/QFZ8iaX2Y3NkTSbYg0uy2VKIr
	Y6N+WIPG+W7UVOtQnO+FeBsfgB0KnjeOIG/8=
X-Received: by 2002:adf:e00c:0:10b0:4a6:4f35:336b with SMTP id ffacd0b85a97d-4effb7b5564mr2328570f8f.5.1797938932819;
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/6] Add xSPI support for Renesas RZ/G3L
Date: Tue, 22 Dec 2026 11:28:50 +0000
Message-Id: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPJeKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Yrigsz4oqp04xzdNEOTVMNUoyTDVHMDJaCGgqLUtMwKsGHRsbW
 1APdNtmBcAAAA
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1496;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=JcUdOX59YWvWqodxCR7FQ1IY3dd32gh98M2MSy60BYo=;
 b=GfUZeYwrP1JMkNGRnjL8rwjzpQW6BC74CRFvY9itPFeX1tP+dTzSv9nYgWYKtutbVcGqhJBa6
 F30uuGPypAZDPEFnMOjpjj11V7o0pIuDJ5F5YER4Q7xaadww+6USA5A
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds support for the xSPI controller on the Renesas RZ/G3L
SoC and enables the SPI NOR flash on the RZ/G3L SMARC SoM.

The xSPI IP is the same as on RZ/G3E, apart from its interrupts being
level-triggered, so RZ/G3E is used as the fallback compatible and no
memory driver change is needed. Clock and pin control support is
specific to RZ/G3L: the xSPI pins have their own I/O voltage (XSPI_POC)
and output enable (XSPI_OEN) registers.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (6):
      dt-bindings: memory: renesas,rzg3e-xspi: Document RZ/G3L support
      clk: renesas: r9a08g046: Add XSPI clocks and resets
      pinctrl: renesas: rzg2l: Add XSPI POC support for RZ/G3L
      pinctrl: renesas: rzg2l: Add XSPI output enable control for RZ/G3L
      arm64: dts: renesas: r9a08g046: Add XSPI node
      arm64: dts: renesas: rzg3l-smarc-som: Enable XSPI flash

 .../memory-controllers/renesas,rzg3e-xspi.yaml     |  87 ++++++-----
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  22 +++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  50 +++++++
 drivers/clk/renesas/r9a08g046-cpg.c                |  39 +++++
 drivers/pinctrl/renesas/pinctrl-rzg2l.c            | 164 ++++++++++++++++++++-
 5 files changed, 322 insertions(+), 40 deletions(-)
---
base-commit: bdbc0fc2b9e25ec827737a8a44bc2cc6091ee0fc
change-id: 20261222-xspi_rzg3l-f14e1e2b1e70

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

