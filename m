Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676138;
	b=BHqHKpOz1VjUjn3Nz/shOLa/Vv/00RJkrFUW7QMM3G5KDtk9zdkLq9mCHTGW2TjTObWN
	 FuWDJBWPJFoR81lKW4FvE7PWEgjAO7LVCj3CRV2PTU1XR0PV9Wnjn4sS7X6Q0/VNiZXyU
	 lK4hjl9xvfD75oMi+C4OY0R1cv/gX1Rgsw2PvwAst4YQ+O/KLPhE7kGjayuiZ4vbUaHkp
	 0EAy9Wc1SKQM+ICyloHXt3TLxpa4gaet34lME9ye8Ulhgcb5ti7LDEATWagDyNYYqxcFd
	 /vimaOMC7glcN2oK5kIg1A5uNRgJcu7YkTPKZYuoDPy0yusP5wbuwEHNjpqIe0i6zxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=HsI30OPl1iHwgp7bZh0SU/jFPI4be4QnZzrlKs+93zNwnqR6ob8caSFacvdKim6AUiKp
	 VmTNSVLnRLLCtDq3CMdO+dnzN9y4Elj8UbUKj/a0A2bIDW1/05HgtM9uX7TRtsSFSdekz
	 xfIaz1qEgBRrVr+GYkOJD2OMZj6S8ho/g5cnwz36/iO0dvKpW2VTeeozUamX8YaXZGpT3
	 1L31IQr/J4CbwaQR0H9fXnldys15cn9tTS5Mh/bvNWr24uG8kpEVMsRNPnwn18jCOTuO/
	 WjxMVlquCQBpWJumAXJBE50uy6zyJOn7mjGAqM8gSWLIvFZ6JX8DwpcbPsSZ9JiG0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F87C60A260A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F87C60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0918f9e6cso15432045ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676136; x=1797280936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=to5VSLRlSIYQcZVDGHT18oLwNvgF5vL2P7U3CtU89t8JK3V7jlaEY+254OZCkCaWp6
         96fydov7bnIszq5DtY94WBMH3VqdCpqhQvysrV9hbKMsqmgm0aIAS9jjJfoSsXGwIiYp
         2F1WvjoLv+M2/70z/fdZ2w2H28ymzG80IONfewv3nrnyQPLdfXckkj/3dJXM5XJbJKzT
         s8CUhUjUWNJbM8N5Pk2uVCUNspO0cev49kOKRDmf7NPun/MfE0N3UEryzfM6Ozo+zcZ2
         quNZ43d7K70xcUC96s+qhsI2ybfUtUbzBO6W1O+LELARaahFuSPPw5l2dmtyFr+cskiy
         1GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676136; x=1797280936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=CkkOoz7BgsuKIRWRnSKhopN1gmvga5jUUy6rTXx8G4JnI00kYIbM0gaUss7f2rrTeH
         PgxwLakC7L4yQq7Hesg/DD07Cn1zCx0tC0RyvTquY7hHEsOnRYcj9KD6n8l5WaYCxxTI
         rZmjU04QqqLmQUY35WGAkh974ljPD/6E88CHUTp/WF3gH68vS9gmsamLZe02SNilGFYX
         bzfnkTmOxf7PM59Ka91aqb+15lP9/trCBX52id4t6XvZafteHdb5GZDS5jBDZF682WwN
         uqXhfg9/fD5rlNoerpK1bhE+su6GS5e/6NrH33rPIuceYmJtLMRIK5HoFBnkb3PW1ogW
         htYg==
X-Gm-Message-State: AB4q+uHD+DgmRvGZG+QHL4rjqJahUKQez3YvMemfmXRNxwSD2DlYjYEy
	YNdTWyYNc8gcVe6ilLL07kNU0LOQHnWi/iE5C7GOWHmPre8+Ktfc2LgA
X-Gm-Gg: AZFdTZdv5oRXta/+TNccwxMGsGGXdb0dK9guAyTZgR/BH17Ucmrvs35GFqzAAygLY8K
	WEe1lfhVj9v21BtvjHPBxmwatjHAYPuSmFno2hlzP0uimXbJhINQtGl6SEeWwfWDBRnujBfFTvZ
	OEzmV9lHLO877gp/ClKSqvkVJanOKDdBG88oszMvs98/ZJ2QhcGU4BmqF96K1B1FYxvBIWQpSOy
	qfpxmUlYGe8nH9odZlgtI0jwiSJW334RVEqI3II3t3t3kT9JXKDmrRA9FUifcryn3C5QTKBYvKj
	z5NFfbkxKCRHCqjc0V468wrGeQdwhz8k6wOR0R1KGfJ2hsir/JcfNKMeCMOxBY3S+WHpaqv6UdJ
	btI+MFmWIri6k3Y7q4NnN5fWqR56g10CXpouyk5cAvRvBVbZIcRRbpUYiHXzAGZBGBLl6EZP5qB
	58F5KR8VlcAW26J3pagUu71hIfNq1rknwat+KwjowYeyt3DFd96J/+QMrY8gni2D4souZ5zz5Qh
	fadZafgHT56qRZkjD76scPbmgqFCfoyren4lUNDy2TWopabCFjFoPu8Q2v9j7jRCBNy37Lly2NI
	s4plx/gABgQhJaqhH+vghL/Hb8q2ke4qhQyeBb5aoPaUhfU1Yq7b9i7tqKymHaUhrhUVXTEnBzb
	njypiEL/ibE6hcw/eFsQAokkW7ShdNvcT/q8Waolf4O8RXZU659rpWabGZlLVDNFBUMiGULE2Nl
	Wxjg==
X-Received: by 2002:a17:902:d2cc:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f1ba12c05dmr102631055ad.35.1796676136412;
        Mon, 07 Dec 2026 12:42:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:15 -0800 (PST)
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
Subject: [PATCH v5 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:03 -0800
Message-ID: <20261207204207.55818-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

