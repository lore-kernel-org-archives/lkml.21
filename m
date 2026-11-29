Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916883;
	b=DYRQjaNgGkQDvG/VA1MsZ32tFv4vfEEk5E/TZXfCW5uNjvamk7Otw0C/z86eyCbV5bUM
	 w70zWPUO4SrxbGtC0HJOkemRQIgToYqXsX9ti3LEHbDaoRGYL9SxHmewkF0J69SqXNiKd
	 /xYrW2h0gHVjK7HsmaunnL6DMNakYg91V+Or+eRDs24R6UqgyTGqhq792jOvzLYSYpwCs
	 12aBx7hJ0whyXH64QXmIVn5K5lO73d5IdX4CSSxGz842Qj1gRuRkmxKseJsIducbJETo0
	 5dY4tOgJPIekmYlHcsjsPH5vLo6hK6FH9P1Hnr2w6GCiUcnN9yuPjGozQaVy+D0SEGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
	b=xCb8O8wft6Hi7qe5251Dyeo7TSEyycvNtGVjNP/S8SbXvxo9EDLbuFD1HxuJNNStXMqJ
	 uqOy3fgYRSXasSJiyhko637KduzCpxRb8d6Ze4iG1VO/aAkqQCLKQbALgYiq4nWxWTUjb
	 eNnDEb8/TQihnnbJw8niBdzIdlQ4ECsfoAdyUcLHWYaPyYFOpRNgz/5z7awYIJcKx8Jy9
	 nm9l7miq126idKiUNPUU8ApoywRUSsTlLd+R2hpo6U+qmuVitqhOGlHJDe/0z2WQKgM5J
	 PtijgiKdOZev/D4v2G64BpL9dwCWnutkFy6GTh7Nx7tkeL0JUlyxOru0EcCuqtzUbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1p1Sq7x;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C94606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C94606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1p1Sq7x
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so13041061eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916881; x=1796521681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=y1p1Sq7xt62CmQVs4C7UxQdb6GGFzztE0i96ly92xzeRmMvy5HPk6I/5IdyvzO8kkp
         xUnku2tN28sxwdQWVNnvmeh6CVLzVWG+lgr2zlJqObS4aeI/cl/ai85d4GS/2Y5dhs+W
         wFWwcAAS+JRT6btyfcouxWN4gubiqikGATSNlCB6SpIciHjmLNN9saiPtWlQhuS749cw
         CF0FoDiiRwHVbewmK0+XGJs+wqR9WcTIFW8HQ+PGWPOYCQYn+oYihs9Q1xB+XA/zOBq6
         o4UJ6kcoWYVnFq35exRhVsfumXVswnGOVwETFz20oFSi+FqIprEAt8u9jADpXaCipTKM
         56tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916881; x=1796521681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=Vd1UmoOi2H1t94vZYv5SIB+K9ChmwNZuVLQJnDjzrwvJBUXdvuTjMjcRxZJsINOnkZ
         EsYqZ5xk+xwmgpyAxBAp6leOCtZiFUJu7R9DPSJNvR4IwK8F711CtK1waOvbG+tC9Fi+
         4uH8fEfR7NKkNghsZwF0+/0AwX0JY8nSLOKqKfhAdOxtj6zwrLDq5EptpDwVqlYbrjdj
         83OOTVh+ij6EkGZhV5tI/IJ0WIeUzSiJQTB8D5qUswMpxJQYFQJnaE+BNOYsGUtxNBIp
         /PGI4mzz+PjEOCZql1xqawfq6x0ik3qHgx7eNB2bUITPTM1HUaz0qP/GA/tRmpF9M5zy
         24nw==
X-Forwarded-Encrypted: i=1; AL+hErEoUVTPxhqq6YMGoZ/8PCKBk+ThGzccQpGsJA+243x2eWtpdXQt4QT1NjBpbZGoQifLUAb/UO7OKziXkB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z84Hdt5nPH+8qb9kJeARvzZByuw/OKkqi5kBQTmk+x7efPkORXV
	F928YKcoKtdn48YpQMdQ1PQnsMf5sbJgzZZJlO8gagSX9IvZm7ruFY53KQLzTd8a
X-Gm-Gg: AZFdTZfHmnggS9ldVioSczMIR4rVVD+DPBx2TTSqmHflXBqin/cpBQpyct7ck7wSSHH
	Z58H/6dCKOW1XI02/Xxpf7rGK0KYcHclVgdtVIPw+185m/b7KW137J+G3yKmVgpv+tmSoeYBrOh
	gXZKK7W66E5ogIxw+InPpvBm0roupUZKlxoZOuTRFUxLVE0SvkFrVvBtwdJrD86SDSJEoVlyvv6
	UzeuAyKJG1Tuj/rzC3KhJXBMqm865dWtPSvltIsZWsGHovndvvAQ31MfWh9g9qW5I/QgK1NUlJp
	u5F85OYFZdKNDqt4TzUToSMBQq/O7PshC+SuMGXsdAyIQNGF/6tSf8YLuMV72g82cfwb7jwUwJv
	LLW0L0WtxejgV7YZH798pdNvskosyXOshSDwVow77RFUX1VvD4lWnByOANHIzsQ7+tC9je8cjW7
	NKcEWAVy6skVh2f//Yu2ieVBkiqzLFYVP1xson1xBDpuXyb7ZOHq8XwODT4rcKWKptLaseZ9vqR
	oNZrKZHyqf0nBLhE6wBXtD06Vyn5oWtt9xKE29E9vfFVN1xiGR8MFWmagCHVFP22glalwuCXpC/
	F/YJX0/75MvK6WGctQumLyPzzV4zCQ67U8svOWjvyQ==
X-Received: by 2002:a05:693c:6010:b0:385:849b:7899 with SMTP id 5a478bee46e88-385849b7adamr33590617eec.4.1795916881308;
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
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
Subject: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock descriptors alive
Date: Sun, 29 Nov 2026 10:47:20 +0900
Message-ID: <20261129014745.3375923-9-akkun11.open@gmail.com>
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

The MT8516 clock provider uses the common probe/remove helpers.
Its remove path walks the clock descriptor arrays to unregister the
clocks, so these arrays must remain available after init memory has
been freed.

Fixes: b8390192f275 ("clk: mediatek: mt8516: Convert to platform driver and simple probe")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8516.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt8516.c b/drivers/clk/mediatek/clk-mt8516.c
index b64674559878..7933a0ad5140 100644
--- a/drivers/clk/mediatek/clk-mt8516.c
+++ b/drivers/clk/mediatek/clk-mt8516.c
@@ -20,13 +20,13 @@
 
 static DEFINE_SPINLOCK(mt8516_clk_lock);
 
-static const struct mtk_fixed_clk fixed_clks[] __initconst = {
+static const struct mtk_fixed_clk fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK_NULL, "clk_null", NULL, 0),
 	FIXED_CLK(CLK_TOP_I2S_INFRA_BCK, "i2s_infra_bck", "clk_null", 26000000),
 	FIXED_CLK(CLK_TOP_MEMPLL, "mempll", "clk26m", 800000000),
 };
 
-static const struct mtk_fixed_factor top_divs[] __initconst = {
+static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_DMPLL, "dmpll_ck", "mempll", 1, 1),
 	FACTOR(CLK_TOP_MAINPLL_D2, "mainpll_d2", "mainpll", 1, 2),
 	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
@@ -360,7 +360,7 @@ static const char * const nfiecc_parents[] __initconst = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
@@ -453,7 +453,7 @@ static const char * const ifr_i2c0_parents[] __initconst = {
 	"rg_i2c"
 };
 
-static const struct mtk_composite ifr_muxes[] __initconst = {
+static const struct mtk_composite ifr_muxes[] = {
 	MUX(CLK_IFR_MUX1_SEL, "ifr_mux1_sel", ifr_mux1_parents, 0x000,
 		2, 2),
 	MUX(CLK_IFR_ETH_25M_SEL, "ifr_eth_25m_sel", ifr_eth_25m_parents, 0x080,
-- 
2.56.0

