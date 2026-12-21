Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860700;
	b=Y90DsotdbeQYhTP54QqZq/sSel2LPbkicnBceLrnUhpfn5wi484OEgdU4N6hu2z7h7pl
	 O0L1lhKa5spet0mjno0yLlsjenoIROnsd7y4eMkzvTtgneBNW5/scUB7Xs+d489B6zHxJ
	 25mkZruwOImtJW7oZrU1uOHI8qtET+QTptK9iNL/TQ2A7tMhFlprFKG40uFmAJyAPQFHC
	 QrR2gFIDSZCI2kMX5xMsNoE+kkYv+/YU8GMX3ANigLFfnlQOT28KWVbHwX+gYxiG7tvn9
	 GyL32wIYEkmbznAd2ppTfIdx8Syb+oxwuFvp/XBIcHXS89nyNv4yQda8lgeNH0oVN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
	b=uDBlKFpAgRzRxBrqB8OZTVt91YhxMsr/Tx4m2SFSq9PGvIYhvwMfTIFDrCHETgYICAh5
	 B9vWULEcEJOmlGvZioH0Z7g2aGZLIs99LkQeXQLe3YdwIqI85lnl0LolChqdPC4+aSfQt
	 NOc3NoTCs0SiaTFAVjFdXmJUoNL+Blu4LhkLO8TNCHgLUYszn65y3+WzrUqKFFmXxYqEx
	 6dwUEclBgI7MKuu2rCdv6oQOKPssxaf1IHgmi9gGbhYHquDWnpga9CgnteBE33RYJvmsf
	 qfrpeskQxzxLisxiB3ovYuAGbVUXY75kjXM0VCl0HvMt77CFMHPq/0ssgJi341fyazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5OiNptt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E53A606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E53A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5OiNptt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10323235eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860698; x=1798465498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=W5OiNptt2Mc7bGJ5vZprFlSB116ZRWENE23EytucQL/ldey1VePrd94FuDKeSb+3gu
         Me5lsZSd6G4lt1A56bOuoFQ2Q0Sd+tuxYkucAdz01RUAvHvWlrLo0vGcBLIPYlHHMoed
         AxHGyGmvpZPtBvEtNTlPd+ugoxgIL7nxyIRnylC0k/S+NXud+ygHNJRQEVDakUcuBWrK
         P7RSJnc+jonKE0NhDfshTiXWjkcREopup27+LFjBdaDcG/lYLeMryUfcjdry52q6+eU9
         oO8M2j3RKIBuz1i8+22c1VIA9di66dypcASEGywKTXcEsTwZfcdnQBqO48Fl2PPY7nhX
         LhGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860698; x=1798465498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=ZG2Jvj5FrVfPlT7L03HNCGXln1BWyO85L5vOkbHhsN0J8K/9jw/bi1aU6RNJk32PoH
         vIQpqQEGkGFPkwuDwYWBA5LG8wtjK+z8pqUTxGr2VBrGQylpWkTHKepwgB966pSGnWAa
         OhfktJz1wNU3jNyyNWsq7PZAnRt1PpiIiazO4X7loGMF/CNe+9aR38ro3Pj3q3XbONh2
         sjLiD5R4ljMFpqdfCmIJZPcS3BXTKN/j4Ud2/n9Ns1QH9rRBZRlLCmHiUO/dU5HlqsEj
         HC5T/vHzU5nNxV/EoXyBcunzMph6TCuBq4yCGTQE4vj+IsDpwRVCmm0L8S3VWtdG+aST
         2Vxg==
X-Forwarded-Encrypted: i=1; AL+hErG6lorfHrbpHYI9YVFQTVloXnQ0mlMnr/yZ5Fe4il6ai3owZXGLGuaOUWDKoKkOA+Npg49m05oVTEtHvNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqi/0h0hW12diPn4iElmKSKfX7+iF8KI6PiSP8yHVOJtBPYsf
	fllp8Riak/x/ZfduzGTrHXuiCUVRJ5jp3x5jsuRiOOS7xPfAMR6DLGZd
X-Gm-Gg: AZFdTZd4fqlW5bf12+8AeopAkYCwW7MzKGDi6CqEDImYD0kbumVzLsWnepntyT6VUrP
	+7390bJY8pMmQSywWY65gIDqc75/C/XkZ3fIrMqACfvvEIOTpkY/bymOehT2qFmVL26zhdt2VCV
	YsqZYqgGxUtPG9UGCS5nDHPpEX/YFaPleL27O6PJW9/Q2w90rCnuOqsIa1CQzUGD7LX5uzfGXZA
	cA0QQaPPQPu8+Pnsst6pSsoLiO5I0SGAp3P/HHDwu9CcWyH0HLQ/PScp1TS0drPanNmqODKmCka
	aW/hl1EcVqB/xWqaVsmMa7/rCURwDrlDkHiv0W0TyKHtNAqoMaoKkFpOdR1btsazBLxo5TOzlMQ
	+lIXMrDxdjTBVnh4I9aKeT+bkgGGrb+AkI4b1eF5uQ+IhIrBKwBjDrDRDAInP4AE2jexlhsc5fX
	MuuzfVmrQNLJcMLEIyzGtJjCq4rWVTPcl8kfuR8xPvW0uYPJu4RRvWG8mN1gu3dOaYzt7X1jfqs
	/vrcELSnF2sC1mI/xJkQjFSbA9rhF5OKTfi7jz5x1r+wJNy3USX3ImyUbyvMjaIpXHlVQ/BxO6J
	CrkVYU2szeUr3nqBoSVoS7C7R6IbAd4inajRe+gdWBvc3u6DglQXdXDfcfrNmg==
X-Received: by 2002:a05:7300:2149:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a9cfa7b94mr11634106eec.20.1797860697682;
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 09/18] clk: mediatek: mt7988: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:53 +0900
Message-ID: <20261221134402.3672780-10-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

The infracfg mux descriptors reference parent-name arrays marked
__initconst. Although CCF copies the names during clock registration,
the descriptors are retained and may be used again if the provider is
probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: 4b4719437d85 ("clk: mediatek: add drivers for MT7988 SoC")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7988-infracfg.c | 37 +++++++++++++---------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7988-infracfg.c b/drivers/clk/mediatek/clk-mt7988-infracfg.c
index 13ffa9d88e24..938cd65e96b4 100644
--- a/drivers/clk/mediatek/clk-mt7988-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7988-infracfg.c
@@ -21,36 +21,43 @@
 
 static DEFINE_SPINLOCK(mt7988_clk_lock);
 
-static const char *const infra_mux_uart0_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart0_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart1_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart1_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart2_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart2_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_spi0_parents[] __initconst = { "i2c_sel", "spi_sel" };
+static const char *const infra_mux_spi0_parents[] = {
+	"i2c_sel", "spi_sel"
+};
 
-static const char *const infra_mux_spi1_parents[] __initconst = { "i2c_sel", "spim_mst_sel" };
+static const char *const infra_mux_spi1_parents[] = {
+	"i2c_sel", "spim_mst_sel"
+};
 
-static const char *const infra_pwm_bck_parents[] __initconst = { "top_rtc_32p7k",
-								 "csw_infra_f26m_sel", "sysaxi_sel",
-								 "pwm_sel" };
+static const char *const infra_pwm_bck_parents[] = {
+	"top_rtc_32p7k", "csw_infra_f26m_sel", "sysaxi_sel", "pwm_sel"
+};
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p1_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p2_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p3_sel"
 };
 
-- 
2.56.1

