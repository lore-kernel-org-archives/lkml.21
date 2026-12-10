Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933839;
	b=qbpGToopqVow6HVML4LKsMAmYXjmZfjVZ0yL3KaR8qMJGwolxArPUeiHUG9UjzMb9rJ6
	 bxLiHZkBjHLBgyMWOofgV91MxyHvpMR5DmwrC6Zg6+TJo1X3QrmrqImgqWZ3gsM4GXcN2
	 Qh6FY9pLB2p7mVdRHnBR5ds/XLBagevinwXWkci2+pJFN3bRps2c5vMVqaidFswYAC4Um
	 i/OLWKQOHfFWJ3JlFlt945TDjvMBbbs1oqYe7cYMayB5kaF7BhPyS1+vc0o1SmWrsfqJ0
	 4N/mR3NU6XtHth6fil++JgYRhzHuba5Wf4I9JwK7E/iPZ0lsXnSOlaFrFMxchfUWujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=Bj+PH7E7NMYR8xAOFlpVVAnX39mFm4utXzHYDYlQ+mfgc7exZ+Ono9HL9Ca6uNQSgIMR
	 T7l9RRaeIfgM1iO4kakEG7PHKMvAePBDn9Uw6HEWZcdEbAHHOLml56MDgjUjifaXKWqOO
	 RnMrmj4dPupDwoJARnjPaKVQ2xliSSEheHhAg2Gee5glcdKe3o3RjCue/jfWxIAcEEVn9
	 MmvETOx/bjY4DQdc+GXmSkhtU2MX80dSQh3jmsBu6khnKxwGYhZV2dTZvIUgupRe9ciNg
	 Kj0zfCVAFYT88chiuyOdm4aJFXPIELsEjHt0IHSjmFlsw36qhVaEtzU47twrcFZAQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE14606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE14606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso512119c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933838; x=1797538638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=WdDL53pTEOrxjMH50I+kFnpQhGcsxKT4ZpEseK73NSaBd5bg1dN8FJeiyaxvTgQ54n
         KsLAVjmPbohaw1v3J4itDuezHQUvogOkVwg33upkd/sxxsyurCVlT3fZ8l+VxO3C0I6b
         NuJus3I3voISf92/q4A3iWkWgMGVn3HiqE2Zr/mB8Nc2b3MZb+UXk4YcRW4LdF/q7mJk
         m629E7FcA/VRbV4hR3NH6ebBvC9NBYoGboo/HSGS4LzdKqAdQMAQlPY7yx1BJ4l1DiQY
         6WtuBkuzf2Lju2lf9AXvE0QSI4Y8M0mh40upyXWOhfj6x7/rgz/HIoNZr0KBpFts08Id
         ZP6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933838; x=1797538638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=bMbV+yo1QL4iA4gdQuk89veEexxb27SnNAyHG+D+7ziUojHwX/kKLx79Knn0OWPT+u
         nW/mcM3zuf7F+2t/6ByJVWZjbbiZtP2L39xJI6nBX5acHsFnKf59Emv3KJ0DJDpbdxak
         neYjnblp3Rzt02SmTwQOnQuSFDgQWe6ucAGCYVCqbsrQalYS32RFsiSG+xwcBIl334+H
         ATBIHIgvqb4CpiG03MjVvtasha634Ig4jdEP7iQ0osW3fn40Kk1xCbsWDdGvcxmZkoBC
         eu9otgZlfcEvPhT5PEH0Lq79gsaS5bQvLeMxM49KLGgdTBocTVFDyqpRyI1imTN7G8TI
         6mCQ==
X-Gm-Message-State: APuU4Z91ShC2qK158FLMrIkGr1IvuCKrZedjMRR9JYc8wYjGp6jMIxQy
	j+WKtUP84G/mxJF27yv+kQmn2kb/ifjAPz3v80pDEv51HqGBHZoHcNNCidBF0jQy
X-Gm-Gg: AZFdTZdSw5fHfRFRRhw0PUA3FaxuRy3iFhdzyiQTVVuYijZeqmdwkZRK1SrL/K+b17o
	rfFsRDzynNuWCMjGTc8hhdKi2G4gjrAa4XJdH3GB4SJfB/F8Ocd5OzZqKNf/jmEIfIxyK9yAEVi
	rCUDDFh+b5ZIUy3xiVAbGTqpum+M8jSCvN0845dPGlfesKgkzWM/XOSQh9irG1iXc567hwTaeHc
	6WqH3PuYjuV1yT4lG8CCH5tfolZL9T2hfWCumCMFbtJYrbt6lye3krluvo1OpC4OFwDkJjRUQPU
	edR1Iy4SI06M7q/b+EPiBsiFjINnuIeoZvcU02IzZi1WE9n/vOZbszmRql3Urd+OvJoh6mgAnSW
	3p8gNIv064C2glXZzkqeZtcVi43vSl75wuWdBNqmjhO3fZrj+P2IhdDZ2ISfzeajL1aKOrbghs8
	Zryjzj8XBMMfEzKmRyOvGx5arCEbPr4+anU2Of5Jcxk5aH7QLW3+JqMvNEH+5dHnYv7FGy6DIeh
	LxuA8g80sCdsmCpLPP93/5Ghy/PBQJR3N2+UQ3FBr0bNDND1X2ut4YMqUiitn7C0hK23RZ3GIbi
	02BstcBcoXvTiPtrjYxJ1cpR5lg/WwJTaJM99X6/MGZ6XAFOPAoieGUliMAQyaZwEZSZi1BR2J8
	1DYNVBdT2CoQmL9wP9I8rDeS8hkTDv/w9hiRSvYcC6D3mNxthVO2F0B7WwD+ff0H8d9nGGNCsG3
	GP0rA=
X-Received: by 2002:a05:7022:ec4:b0:1ac:91b6:8dfd with SMTP id a92af1059eb24-1b614df3eefmr784097c88.31.1796933837819;
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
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
Subject: [PATCH v7 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:44 -0800
Message-ID: <20261210201648.76083-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

