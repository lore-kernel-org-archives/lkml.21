Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916893;
	b=5qumWD7uxwgt+UHf40S1UWUqa/4yrzEYMw6b1SUV6gY9yD+2hJoE0u/XCFsI+RW33otC
	 cwil7V7V6RffkpaUGGdJkNuZin5Rff4V7i3M06TpIsiSa76PGrAJV7jAgYNfe10jWSlP3
	 68uYHs5o0HYchv8kjyQ2Mt6Uu0p6sjJDyIKQjWWAou+nlLle7uKElmU9YXWxfA7e14l5J
	 ReGvGRoALefciCmsudesldknT76lTP41Rf9MXUGFUWumruScrbDtQtWa5hbcpmcpF+puS
	 /kyJmlwlE2E8XoZxdutziZUhTsVWKpVEAspX1lHUh8zSwi+zeOk8Xt9UIfAZKSuuaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
	b=ckfVUVSQP/skEr8p3DkUxkpoQt53ouwtHx+suEx+mEcC8l7sccapEz0imll0zko88UYd
	 AQBEiYS5IsrMipHCRM1+obXtEQPXzRLAdH6CxNjsedKwL+iVJutZF7M3YssafU/Hkd+P2
	 0iNqd+hde/XFkYdIn71CCuRl0OBA5MICx1qhw1o40hz60hIbC5I+g/quyLfjjGa89KWml
	 6E9RnnhCElHrClfR4TpQ96vJQqTdxne4aQABbvUuHJgVXjbx94MtkGLBfSNQE7f1OXwHm
	 uDHd8h5ucaU2ryXwlus9cqc5H48AdJ2vDQOgvT69VVB8IkVMimzIAlip+5htkgEDCzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n3Qh/8+0";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85281606A336
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85281606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Qh/8+0
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so7708299eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916893; x=1796521693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
        b=n3Qh/8+0G73sVCsSshnTlB3O8TTTUp9F6WmZNgeHGM9RpgpDPATQ9btN5jtNqYDFMk
         Vq0onOxGkH8Tdahuoz1JUlrOqxt+hWqoI450vxggg2ktAbQbR6Ru9gfMqD80+U6lweug
         yDtflf2lb1OEesg4Fi2ByQkeXxI/+HhK/QhJ/F22td4SX3rFKjeYNqdKL8L5Etxrv8fM
         nVcnR8a8oclWnr+U/UUw5huiosljbxuuwp3+RsTCT2YwqFzxm19t02uUVjEFLu/luhkg
         kWwvW11+2ki6Yn68EN/7HqpuAaNCAS0PDGqn2JAtihAPKomHzvs4TNXDLbqeTjaThiQs
         KfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916893; x=1796521693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
        b=nygqMlehCdyXzToY+olEbEnaVfizonBO/E+ufJGHHo89dDbM5XZepeXR6Uf932PG+8
         YTsJgBLNFm0rExNRQx7plYSPLvTYRzHbhHxbWeuP3s7W+uvSrvt43sFdtzZ7VaZgS1wU
         7R/2Xop3UZVr1hsntg/+/q3/hVEwiHB4w6KBaWOxm0EuphEKFc2meCb3w9CC91hTfOhd
         HfkYtMJI3cJPn7N+G5Hwm2gbkxKRF9ckcCNljt80oF4UlMFn1pjMDQxWsHNrXN55Gfia
         qz9IqZFrjFe7etR71QPw80euUn3s3rvgxErTTbjnae0fNHQbi87DZU1iNEcwxIZCKxeM
         6SDA==
X-Forwarded-Encrypted: i=1; AL+hErGPkY6kZCv0QCsN8UNNQ1uuCHiSkzwDLUGTCWDDoMGss8njCNej4X45ZWyshII90PrPZNa4Ye8x80GoNnA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jgzUVHtWsZyH/H/7TnVks/ntayt2tF0z5+63ouACXKBdCxcvE
	wGaUTGLTDQcDlHWNKN2hyqRAs1lMC4b5UZf1BhiFl2AGCBrUmDJaYWZM
X-Gm-Gg: AZFdTZcVuR45uaZuqzJKtWnyIiEfZvFHOw+VdDiPeAU2Ve4wp1Hr3Z59ms+fs/rJGgD
	U2FuZbOA1Iym4nP3Hys14PYF06rsf8n7w5QqBLrEGDq/3CPha/WH7q9v3rN2qphEMGA8E4F/8PE
	pjQT4+inGOtRTAtOFxlOm9KyIY8GpHA9wxRJqrk66zLZkRetOfQ2PtWf4a2duDvB8cQzeiJMI4Z
	4kRSZNRrcWv3zfWvyeQmfZ3rDal+0yBf47Qgj/i2E2+V6yEqXy1reCcYW4yY7MAP7ZWSBRbNLtx
	mUeMLRYB9hFRIprJNvSvwNtmqeZN/VUM7I+NxaSuYNCm16p7CIbXkJvKfm1Byk59htPChRBtZ3B
	RBaeuT8bwCnhtH6STiRvTF6vn+go1ML5BdQNV/LDizqf0nCzRAmmF6ZZ6A/KoftbOy5vGii+nXJ
	K4HzfcbFpiDwO4PdlIvpjlPfIvJSAwH9C+faO1K+AiWJh+Dq4GMMt0Iqq7ERynRQWHDTeq6D+V7
	guz8iW1j6jO2ym5tfo4L2g6RnxsdA0zsOtYj3LZUKQWfIj4utQB3YaKvGuqIHgiVA1fn/RkFaql
	kJwh8VG3ci/OXbiX9u6/cbCQk7UP2wNQNS1eqSzefQ==
X-Received: by 2002:a05:693c:42c2:b0:386:bc8f:b603 with SMTP id 5a478bee46e88-386bc8fbce1mr17126222eec.38.1795916892547;
        Sat, 28 Nov 2026 17:48:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:12 -0800 (PST)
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
Subject: [PATCH linux-next 12/33] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:24 +0900
Message-ID: <20261129014745.3375923-13-akkun11.open@gmail.com>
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

Migrating the MT6797 topckgen, infracfg and apmixedsys clock drivers to
the common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: 2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6797.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6797.c b/drivers/clk/mediatek/clk-mt6797.c
index 1934420375e8..feffb90e1026 100644
--- a/drivers/clk/mediatek/clk-mt6797.c
+++ b/drivers/clk/mediatek/clk-mt6797.c
@@ -21,6 +21,11 @@
 
 static DEFINE_SPINLOCK(mt6797_clk_lock);
 
+static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MUX_MEM, "topck_mux_mem_dummy"),
+};
+
 static const struct mtk_fixed_factor top_fixed_divs[] = {
 	FACTOR(CLK_TOP_SYSPLL_CK, "syspll_ck", "mainpll", 1, 1),
 	FACTOR(CLK_TOP_SYSPLL_D2, "syspll_d2", "mainpll", 1, 2),
@@ -380,6 +385,8 @@ static const struct mtk_composite top_muxes[] = {
 };
 
 static const struct mtk_clk_desc topckgen_desc = {
+	.clks = top_clks,
+	.num_clks = ARRAY_SIZE(top_clks),
 	.factor_clks = top_fixed_divs,
 	.num_factor_clks = ARRAY_SIZE(top_fixed_divs),
 	.composite_clks = top_muxes,
@@ -427,6 +434,7 @@ static const struct mtk_gate_regs infra2_cg_regs = {
  * We mark them as critical as otherwise the system will hang after boot.
  */
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG0(CLK_INFRA_PMIC_TMR, "infra_pmic_tmr", "ulposc", 0),
 	GATE_ICG0(CLK_INFRA_PMIC_AP, "infra_pmic_ap", "pmicspi_sel", 1),
 	GATE_ICG0(CLK_INFRA_PMIC_MD, "infra_pmic_md", "pmicspi_sel", 2),
@@ -584,7 +592,13 @@ static const struct mtk_pll_data plls[] = {
 	    0x2B4, 4, 0x2BC, 0x2B8, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.0

