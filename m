Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624497;
	b=038yvgx09v2Z+xGj/u0otnTXvtF+S72a3SuPX6tJcqpGJj8/vXvYYfGjJNl3D2cYb2v7
	 EHYEBjwL8ctTLcD6zPvcgKC0bShmzMmGYHLU3Xydj1Fn/eW3Kwk6WtJp2kYu8z1xtJFeP
	 3ZWscoWvapi2d+/Twr47Fe5h9rB+w/6M+GbiEoRXIUcpn+31MbCGAi3ryZWeJOtl7EiWF
	 Y83puVNkhT3nlTb8RqzQBgmIi2DLc+DQhy3cNbPeq47fJIe8b1Qjn8lA9s8Koo4pTdAJU
	 ZhLEOJ96eho0C979Y2TKfZyTGeOKmmey3b8Ow04WBMhOxe/Fdobc5spWu76FgYB69Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
	b=Q4Zm0aUWqRmxSB/3izRZ9iKuhLozXfThg9l7F58itx5HVPDpGjLfIN83vVZ3axQ9txOV
	 wZ34jcWgc4+ewtG02GmKGv7u98MhrsG/2G7KCy3Hd+MCaFgqRJJQqGYslOZGe9nNl7yRg
	 BfhtTaLMjjhS7KIsdWJY2AX1W/0WDnvFFBHYMwAsGcn+Sir32IP0gYEZ+enYmsbq57wO1
	 lVS0VL9YsRtrtJLF3kwGERKVivoAiF5B1FO6sDkGMcjWYp3A/vlVXeDcYv3sKqm6ZhlBG
	 PVY3yPdAlZEP/sJ9MaAQOb6Dpw2AQFi1UovIhDMD7a2A33mk5HgrAwQpDx+IpOtz7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wb/xkYrW";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77974606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77974606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb/xkYrW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1230392f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624496; x=1798229296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=Wb/xkYrWqFvzPXkcZuemGUTil7fgChdfK17DEKMNwFlskhhB+w0NXyHrSMGEcxPssj
         DOZJNCcx26nK7YTzTo608VNJEhfcjSjJE5YqmkrR+aZeXTx1tuawOKiwCXTVaIqG9anG
         A4c4tqIbuz+sjJO7zNXDDPlfv2fgy08p1FdYfujTceN5gJlFkxYUf35Sdr48vkQRA3YM
         NUQTvtfvLpBggG1v/i1MSfw+dNwQVXvSRZO1LbRmy9nBdIx9M4TeDQiCIyXXkJGifUDu
         sdN6F9Tm3PD+6vE0Tn90OcyWPLL+djhT/ZuGESZjmWTyixhJRZMQ0TBuIuToDxlkaKnk
         ymrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624496; x=1798229296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwY6Zd/Bb03k6LOW8xA9MIlvwMU7Xf0fkLy6t7y6jDE=;
        b=izVuL1RAPn/G+JHFe0e4gQKXnnjli66fKGnGgV0c74nxfEU+yZRSf6UCY1Mz6FQCEZ
         K9J3Yt54WyLTRX3GEW1SO1aC/gyuW/9Zed/5lshWIt+ALb88Y1B4mxGEt1afxOFLQup0
         bKyBDr3bcZnMpCVXXx25aB/agvicTciMF8+vFS/QOmqWqCO7PQgs7+tEOEvK7FXJKLxE
         pfl42qzCTPo7DRb74LPTzePrjp1fDOsVV1llTJFPFpEG9Hanzly6SRUVYxiy536R+tSA
         8kuy8KZqlK2ppISDNY5l/G0H4WJfiHd+MMBkyDDynY4hZst869yJJLqGElBREHSWwfcu
         vfYA==
X-Forwarded-Encrypted: i=1; AL+hErHYz2REcwEJDBlUB144ix5Ypzto0XR+IIo9zW6+a2U8bUsWX9B477K5kuQPg8LU41IiAJtzBP+bi6cG4wU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu4JSiVX5vWE2u4Ecm6TbhqvaEaVq+4jhXI6nOEJ5svA9PElkp
	e1+i8c4Z+nonL2LuxiWqoGv13dnxxRedbIvAB+xItJu+wXM3/Ku3uMY0
X-Gm-Gg: AZFdTZe7fM/ZXgVERBRYzDmPC6SvT9gky800txIei1hemvBO9Q14l/a8USHWpoVjwLf
	L1i4x8iw5hutzsrahPbKAIcu8lOFRfDgkJbnTIVuQy0nmUGa3EUhHnPJhbGtrM4acgWGmb16M8G
	nKxe03a/U9FUB+6N6KxOXiFhGvIQEpkHgLCfn50Qi0oqxfKaf3E3WQW7OZig6T9j1KsG0Mb0yuA
	aef7rO3bicrNftx+g48PifCnH58nlxDm+TU0LPfgcDcskaI+M/mEPWVT5YO4POxYLwb4F6qf/ng
	E5iwi9CpVd4pCNyBJ0WLwTSieoHYIC9rjhEbqvhPN+7HqAi0qb21sef7GHLEQxpisVoJCzjG5b/
	3nfCgSI0N+yhdX9yM3fcg2VFIitdxRBBm8XGKxFuGNCeA0l9YEZ6GO2p2ThQr/zOQqBh3HVaObY
	y5hV5NowY1AsUOQA0KHjQbDdUc872Wi8bW2EsR+s4o6TMMwWknMyOv/FMuet4I1nDiDByBQjtjc
	cNaxbk5ChN/aPJ4Nrdi8VXja3NXGwCpmIXByKS9iBNeyXluCZP6F/HjDoJ4K35+xb2IuqF5wBcU
	iXEESPyxy0oobPsOfe/hBHfNvCGGhjrr/yEOTIgTun04691g4bCsz2xBNcX7MjYUGR4qxIlywM+
	0y20ZkmArPN9VvwwAYuJeYwRkXnf8a264mw==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr10087272f8f.23.1797624495809;
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:15 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:12 +0000
Subject: [PATCH v2 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261218-t2n_bringup-v2-3-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1170;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=1vbOyH66u8I4BCw6AIyL1wLvrLldJAIeVo4IvZgGCkY=;
 b=1o6vRXuJTZG0UbyPuexDLJVKG19/+RjODeyG2lChISIs8346jXKKCE+h/3X53bIgZqxvvsGJs
 183OSvvapOqBXVjs0biVX2gW2Q7p4V9dRjJYYzN+z1C5idTNImdJTQi
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

