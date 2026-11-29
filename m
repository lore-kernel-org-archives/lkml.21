Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916863;
	b=kD7Ker/uLYnAUfDb5PrT9G/1q/2TdmKdGDgiBBd6MunCbpkhIFS0Pt3mASBhUJFrnyrc
	 yma4Lkq4GgGSpTcjQZujBwZX2S103rbK0dhJH3PrBmW3G4ThnTzQSSOCCyoB+hIG7VTBS
	 7pD0712PKUhCkdJ/9ZNn1qw9IFoHOuzPge16Mf2lZ7NDasayhEXeYG9GUPSKXMj8LW1cA
	 5445kjLb9Hes9YgHNn3lNJicJ8iwl0L1mf0f3DZf8/0l9oE1qmdSKO+ziLtHNPmOWUYfg
	 sRKKXbr+jro5skDTs1zunmNEsDz9B3R3My6nV8948T6upt4+KhICf1fbu7qwZUAG51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
	b=cHW4RCZpkezFo/pPI/u8kM5xI+KZ32I6eQt5RgCtTOtN1O6MWVNH5Fd9rmUF9dKPhV+q
	 vpA5lRg03/kpSq9CFzV8zIwAx9o1pz16N22YFeW7ltTUhWJOyziAEVSHXMCTHfsE/hoBr
	 0AJWct1KM/07cVFymupIegEkqIcgcgNGeFbKPUd5p3kxGIuZoxkIb6Qa22bQ8mJbd6UqC
	 yuD8c+ZdRbkSeM0bvxlC79qJyr2kiEd90Lqt11vjIuvO+arkozszoWs/g/LoLmd2p20NJ
	 67iHE05myDxh8uLJZ5rtX4v9OVwKGh/Mqo+JOam0HJ6TTEmpBWpURhsTJigGfx68tOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ynG7lU/y";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A6B606A326
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A6B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynG7lU/y
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so8727103eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916862; x=1796521662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=ynG7lU/yhj3UyGpUweg9/wWLvU+8wx6IZU1s2QDJNYcyvFqjJ5r6FHfBGfAHM5zIoL
         UkQK4NQwgd4GFlh2nJXhcxRYpgA3wdH9IDFDWiPoD79WSEiHoMyv8WKAe3DMgneiz9Ip
         kdWGvMRqwT+cY/Ie3ziH7VR+/8k8LvRcTzjO/ye1ES7eMeT4NFbhjDg6AJhqJBFeU9uL
         xE2G5mGsy96tzYJLBf9ofmq8a/RQKsBMkSWKJBoPlXu8nIKHX6eaCM4UYpzVPxZBPN96
         OCaaK99kRkcWoZ9TMocJ9O/mLD5A8PCbz3NLwkIIXuBtSSSbuUtG19456hgFWuCHIMQ3
         K+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916862; x=1796521662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=VThCbU6PIvfuZYCfD4a1XkHgVI1Mst/YAntwELmeOTL/biaFQHawM9d2zFf6ZpZwf6
         pjTBmWBN52FjnjtH10uR+xR8NZCNOVilXcKCUElE8V3TsAx0//hFonadRbv/f0Aem7ei
         fRXbmd7F1DHIi+oM2mGozCDbiTEc4+acbr4nIhJvTrRH9B21Qo6wilASHDNXp/VLl6mi
         bf+7qs/22byhO+RJTcWo6kQjFfJiEKROiJ/Q4fidAliooXBQsKzppyRx2jL+MigLowaA
         1MZo2QO65rKol899l9czEoj3b6tVkU8MROJNkxua3UfsPzxHelPSgAFzbEdgFBdthmJX
         1h3Q==
X-Forwarded-Encrypted: i=1; AL+hErGWHOH5KA301pLhxAELKsIeuA1xSKveiz35P2jdw5nNouQ2UXkSlLus9DxjMxlnF8vlYx4Ys76IlW7WLYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z85kTungAERQu9x22cVgX4b63EdBE882897mogqymaSZSXBRBZ2
	NHAN4zOitd8xQaATrPF8Wj42/BcUYaS/6/9XpIFkbGJ0OYB42vuI66+C
X-Gm-Gg: AZFdTZfTZ8sbLfJFrL+5e5/YiEgBRsSiqjPNZ8bp+21NUi+fOy+IW5SfR1t+aM8RWAw
	Mtk1YnaQR4jXTdiWFqP3NJWPfenoN3RENG6FageWaDJ8nzez9eBSlsdsx+ii8+OHC1gyRw3ufRt
	Z8SgmLtlo6Q9wkynmCsVMmQ9yImH7e1hy4xGbMMdKJj838Ses3RPRXXuTuIUDMNf12LBUY70//d
	WIFufH3MGtq4yD1QZ3c/HqUpDNC94cvr0188jG8SIjxVWhmCU2cYqMHCijYmlEmeU3DH3fgpD/X
	hXVrhkP+MpKtM6dPbz5oWpx+nkPczoz9hb/8YJoWsxHC+FKFjoa8nYkUNp8CvmxzECRGA5TK/Ut
	AztVjkmT29UGDZEViCZEP/cikpmKuPsECXBxnE6uYVN0SWowGD7z7Op+2/pt5SLovo+ENskreN9
	TLsN/k+/lEDhNtet17nor/L+dnHCQn7cCT6ehijyUrQdbnjDnwGYHDlESW+GXlSy0Ww0qKVEWwL
	KRixcG+/W2Eu6d1foXm4TMRCoHswK/TcWFCBzpsURhOWHxpKm1TNIno5BDoJYNHVSYxGSJzTUYr
	5Ezk9vTlJxP8vbccJiH046Ej3wwxR67HsAO1rl7LDw==
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13533988eec.26.1795916861926;
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 01/33] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Sun, 29 Nov 2026 10:47:13 +0900
Message-ID: <20261129014745.3375923-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.0

