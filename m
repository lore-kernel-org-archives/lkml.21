Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916896;
	b=QlkNhzUqWzhH5Z3G6jAUsFhKXaytD3dqvYNxp1JNBlRMQ/3JwfoRd5Oja/HA5olxoPD4
	 R1zrzdhMeUmUfafJoH3uqjuvkEAyBzmswW2D7eqVWfApK910v5Qd+tbmkYRTsgSi8CeAN
	 3yztdOl0j0ZSA3Yc94HkGnATHe+/gGbVzbqdlywCUbndowTGYskeGO1D4wsjMEXvn9wWQ
	 8nkH+qAttkYb5a0D0492lRNldkvf6BXb/zxy76hfYnJ8ekkTH9HhVn9TbRLOR8deuXgG1
	 1Th9fYB7tzmt8voLOmsicRF/+JMi93czk42d5CWPR/bAjmZcOwPZgZPsF8QpvK98QyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
	b=olDRy/ZF+sNcuQY4A5UMZz7AaoUVaaz/D84PFmwz++0csbR+9wo+jm+xomqYzXzpvs1G
	 j/G4Qoih030+rbibdVV0hcHSRdM/mzgaiBXKIA3r8QmYpJwUPQ8CzPM3DMyG2TxBbB3ye
	 JvU8yDgC4MM+ug8tMiI0VXuFDqLVe/QJSi9aDp1CBahfVpfIYr6eNaMEAJ/zshW/fMrsV
	 dxD2LVcqZb+P4vbjNKHvYnVvYaD6fh9SGZ+tXFEmQd5lrRFuCPvrAoVeTonKce66/8ZOv
	 jNLLspB2f89Nq2MUlYFw5LWKBzjqmQxqXRd8bygfEjlF1I378BZcz30BLOps4AkaBHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YxEiZrt/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C13606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C13606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxEiZrt/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso8514798eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916895; x=1796521695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=YxEiZrt/dk02dhGh8dXHyQgGC6LHd9/nCNQOu2qpme1PzLmdYUqVgR7qy4y6hGWWqi
         SxgcdfJ3+w1MhF/Fzir2WOOmL2Enl5TzePIMl6VZUriVe48hfsmkKHAcyFjhBYfD8l+R
         3JtbmB2kzxjA4QVPCUjGqsOwLMzPNHddYK485j2XWsnUnzUEBCsh8OneVN6TY7iw42zU
         w6b1YcDdDCqf26zBrdCOu51AVpc2wJr3el4+x006vA/g2y/tM8S88kVd6Oobdn5+ct3a
         HGu7P9Z+7RT24OMlBusyxmFWK0uLY9C2KV6h2d5hZ+yZx0jPJM/YxDZDHbBivqGeP9xG
         Pu1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916895; x=1796521695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G82EvklR22dnZaUW7TBvHQfvJZ0TQEaBz4S0NIMhNw0=;
        b=PfgxGTKZPwCtDBkOZcW4kney6nKKPM2GuQDDHTYR4Mk8Ul7g47IjFQLUIU7EwR11Z6
         AAHFY2nzOt+BFgjMkp+AFlD7q9qTd2H84Yas2q6Pz7t3qNN6wiYXTwmaq4qCFOWTWqvk
         On38wQ8KGgXBMWoSeZemZN0+3/cV7KDRmMrivgb0tCo/0mxYGmc3GcL9qWk1MziD2D+W
         lmtSTGroMct5xPXb1gfuxRnVq579ZZhU1zPhYnEFxp3wcL4iwUv7TWCHr+iX8WXZz6AV
         cbMbasfueHJ7EezuK8gz0t4N6jXy8Vic/pVtCvpmS1Z1Sx/t8c6F14ddcOjXf2qGbbpP
         tuNA==
X-Forwarded-Encrypted: i=1; AL+hErEVJiQNnR7p94IDK8tByKP25qwWrmNy7hxCqPH4rHnF9MwRpY25Q2Q478l1HFQ9O2HTZBgg3Wj9KbQE0Sg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BjKDTon2kECqDH/HTsMq0YIf4O4eFzxJeuKRK1tnuwmwUG9/n
	P6aX5y3uMxCvA7cQd9Oej4dX5IrareHTKXxHhV5uCFElsyys94IT8qX3
X-Gm-Gg: AZFdTZd/MudPyp01On/0wBrEZwdv2Gz2GBlsN6ZeF+81iHPQFpEEJjABco9Nx2oexMh
	nONnM9phu22b8any5z91q0iZYc0mznT4CeQOCgzHC7RUjQMRPuoIeJZ9v46Xo+lwIAN8Lkw4pS2
	CIyOnveaODbq0BKTSK15QZqZ4pFrxJs7id9zEIDWsorhO655pUb3KF4V9fGP2wFsM/GxiIkQJB6
	/hc44HUTOq/AkUllG2/bVBYAjGtCBeY9DUQZcIp+kO4n5zUI07OATqt2wFNv5DGBTG6LpA8ZyyV
	bvEGAZcyuZViEeiPxXz7xDpt2uvm03q5ZMUKn3jP18OPcXRc6ulFnEQ62nVYLCDRKSE/UimSQiL
	zW/Iiotl69CO+sZhazebt/8DKfKkiPCGMIWUIJGiIVrvAUSZg8bCxWWaCkJMGo/TQUA/k9ArDnf
	iCZnaFf81UGcpbkXvCpNqzZ3BcdB4+3mrb3HB2onVRevrOh/uq4U8g+8XcHCgstrjp2ypi1VOF5
	0vJt94dDbhKgSJsW+gyJ1zi/7Vcfowqij45+M+sm+nplVMqn39hHyw+YEv9irgh5tqBThjSCzq6
	PEoHvgUQLnJAKywIzaEk5ivyBtuPTZaj3J6KH5t+ag==
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr21212141eec.15.1795916895248;
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:15 -0800 (PST)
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
Subject: [PATCH linux-next 13/33] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:25 +0900
Message-ID: <20261129014745.3375923-14-akkun11.open@gmail.com>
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.0

