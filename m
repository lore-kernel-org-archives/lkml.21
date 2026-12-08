Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772199;
	b=A1S/NZiyVkEG47IEaT8G8v3N59VbNHGZGFWp+X/gGTn7W5GWvZ0tsUT/zr6/Oa8P3Ud0
	 /0FYWXCqlQdv2wEJjeQtxdqrYg4OLantVuKk/1ItD2n/+BWzzKgRMOy+eKGg0KUG4A9cC
	 zklikqHjlIpC8warH4WPNK9JreSSDV+7YI9Zom32gdekGOeIk1e4fme5dle0Db6HNYw6w
	 GtiRfuDmpY3OFvZhYcrsFqX0GCEPMoQhxts3X3THWwHwJaON91a4tTe6222y+h8F8G0bS
	 Tmx+hFFoNlE6Sta9vmfOGWJ25jfhPshkKN27UIQJMW5oOdRDCQKnNAeZYhjanxA1E2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=aqYWGZ4XUH4bQeQqX+regjaVJtE2NES5d8KN/nIRB/+ObYSgK5Nzmly9tRaGD6LJ3uc3
	 Ig/G2XmWydhIB6sz0BU1k9xdIVranhUM6JaDMJslQl72u8RPd87m1dgTwT5LSgXxUs897
	 J1QrgnaQEWpaSDMP8tvSOQP1dwOfCKQ9To8yxco4TgGYneh8DzgUc+0FaoZAYvoKZiLVo
	 MwFQ1Eqh94TfE2mGNbasQNzg0Gz2bhLl6xNUWptM/yKSsJxwAkUzE2mLg0+dY90yFWI6M
	 YwZDucEr0Wu/7C39Wu+onh/2UATp5WA6Alv65mBbaczBA93YJUiQWCYtjzvM74HGWyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rKtMWX/8";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8FD606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8FD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKtMWX/8
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2382bf051so155963b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772198; x=1797376998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=rKtMWX/86dxY0I9Cjm9DD8ufSFK4HtKP/Yih4GQCfvwM6s6ywYXK+qhxv05GJsZ0Y7
         V6R6HiIgWWjDjJtwla7BELeLT5IJzVEFh5MFanT/AY2dAPxDOmojR6a53cE7BmG+nzyI
         SL6LizKQw6jSaOmi0zNHc9JvEXkkaH85qkaiGswev6kYF+OefnuTnFKHWS/0hJhKgulm
         pvWB7ClDnAc75dDHNGOPpdsqMDKX74prOeBU/pzmbmD9k8nj1dAtbLg76XwFFJ2K3SQi
         j8G78nH5VMEdBPY7fn9xrCWd4YCOZ5w4Zj3LaScEMH9gxFJZNOHz/U07/pYNNvvzzzrc
         iDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772198; x=1797376998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=IICOFWNV2RAVpx0FSUQorGQJLsRTKsvYr3XdsUL7ly/C9CKVkD/QKrPvnCA4CJv1cW
         U2+FrGzJEgt2G+i8h9/em/OQNqukMx5xSVX2LjSzREJ3zoVRo5koXx27Mnk4VbnDIyLs
         G9nALsXMfjBqPuO9esJMJXqEUQ/AZ09h73Drfq+RSSO3sdCYfT9XFbLMs/NrTDbr6c44
         K9xVNl1qIOjneLAXN+iKgjGZ/RJ/K5tUtpnLTQMmGuMzrOHENTUWSFTAF0BATc3Apw+S
         r8e39KiMN32iFkvqrns0eqnENI17ZQqPkfEI7hmhlQtbkWajFCl0inStqj4uQU6pvyVg
         8Ahg==
X-Gm-Message-State: AB4q+uFIx/Lhegv7omAJOYNl8HDYHKkp8Jbo8+j74/tHkSyDUp+4eAmw
	EmzBpCizW/ifc9xcKS2kNeK8MW8BBX/5+2xxneaUVT2lW6MbCbntsxUj
X-Gm-Gg: AZFdTZe483Jg+RycJDAiVc7eV9W/H4IVzATEzKRhcI3BTtl+YvCIeqhMxVh8HciFeT7
	uwlVAw5CBtnFkJNCYB/lZxGvV+6cbXrnKwfQhXWhYKJpxRp1dE/RsQWQeUajtmblk/tia5aYOpF
	gbWYjUUkpQSql3iKU8rpvpJimCsukRbKQrA4aOMgPSx5bwDZmz4ZW2OE1ZWP5Pbv07V/+geK6Uz
	irQXR6idbgDcqfvsGnyKxQBsRxyI7+eOeacMJcy/3zrFCA3TE6F8LXFmljkNCQDPs2lJgVTFOtb
	3n68OV9Sio+O0uBJISh0FaXVRbBUry3SDUl4k4OWYDnR+8n9EWwZsaYQ0blxaRTPbG/rSV4R/pT
	4cqDvC2wsfuRT0gEjNYiWsCBdvZoa7qBTiKz878QHnGs/J8iXhvUAy5npV3mKeUe9nxobn3oQvF
	k18cL9a6XTTfbxkJxaPORmxPsEvAlfPHhwTLEKUNg4Y15xunN0Lwe+r6lsnKZcdAlOQ9i3fy1U7
	rvX8fAUGPZJTTQA0WmQemegbbXzUeZR3KBVM14FPzT1WPQnZB8rCPji1ySs70PfgLeOs0MNYr7L
	uf5GHCeWVizbqFSwEh4J96HnRUoCzv6lB0sIWpi0xN6IwTMbVHWVxrXXwCChGcnV4FUwFgehatZ
	zvRzhFm3wjcKOF1D3oTKzt71yy056pVyi48v/8PYPqimmTLZ6ZPvZkzQomgwPyXNluAq2LyE+z0
	gBCPc=
X-Received: by 2002:a05:6a00:2e86:b0:89d:ec58:ce47 with SMTP id d2e1a72fcca58-8e50088fb48mr1139533b3a.55.1796772198048;
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v6 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:05 -0800
Message-ID: <20261208232309.156415-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

ATH79_CLK_END counts the clocks in the dt-bindings header, which means
it has to change whenever a clock is added, but it is not part of the
ABI. Size the clock table from the IDs that the clock code uses
instead, so the define can be dropped from the header.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index d72e4e4dff97..5c366965831e 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,13 +25,15 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-static struct clk *clks[ATH79_CLK_END];
+#define ATH79_CLK_NUM	(ATH79_CLK_MDIO + 1)
+
+static struct clk *clks[ATH79_CLK_NUM];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
 	.clk_num = ARRAY_SIZE(clks),
 };
 
-static const char * const clk_names[ATH79_CLK_END] = {
+static const char * const clk_names[ATH79_CLK_NUM] = {
 	[ATH79_CLK_CPU] = "cpu",
 	[ATH79_CLK_DDR] = "ddr",
 	[ATH79_CLK_AHB] = "ahb",
-- 
2.56.1

