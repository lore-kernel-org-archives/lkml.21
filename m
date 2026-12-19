Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663724;
	b=KNF4o+J3MuBsmmmQvh705iVcZgmj47GpsS8jU0mvvcPiTwYE2IFNGgXUt6VWrD1iOi8a
	 pzUak6w/kHckFXsbqKYxVUJnRs06Jkkd/MlIPr9eCFZPScDOc9sRnSuxOeWpH0KoYK5Cd
	 MdF4vH5BNsqg3Xx+2l6VTX2cQZFFO0aQoQ8i4zFSVsF0lISn6XBmslSjK+4FiOjt/yBDS
	 DcHUvCNvwMBQO57AkCk/VEZVEU0YqcK/8hkbYYkXAed05316bVnBu6QcIxxljQ1x7JVIu
	 xtFVza/lNu9W18l0WgQtOvKZbxQbkpyxUnchv+xXyUTmnhQ4RMOjVxme4zDvrD7iFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
	b=Lj6F+Wz2XM6nl16Jaf67664YmI20idDXeB9XOUAWp+NhMYUrWhYlWUqOtBmvQy5H2Vhh
	 PcIUjcw/ajjs5V/MbDQfaLr77/4vlgsvZxmlfQba+82lJteXwEJnhJXqvjfIla4YJz4Yg
	 V8DLGD78mbCp72q3jxcGQaJuhq8ALAfTV621zC5uXXT994Z4nUzBtDW1VN0i4BRxBIu6E
	 0gui3N/4xoE2ihKkGZIWCl9zsMX1jmYJxqxkkTEPHpxmKV+vxhRvikJ6M3kGhyItshFRl
	 RDfHtamCaFGfu2Jn+kZubb8IvdIEaSTcCvt0sUxvmdz2hSca6JUnKE6PJsRsTfO1tKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rgqfShmu;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A5760A262C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A5760A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rgqfShmu
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1269909b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663723; x=1798268523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=rgqfShmuneY4fPkzI3By1CpJ7/GtNegObBpJsACX+niNXoJg9rdSgYPV2cw9SK3TIf
         l1kUBPoJ/iH/LOcuu3lfFB2XBhJ7FryhMxoDr25+uCHx2gn+70OG4aCpiOmRPxEMpy/B
         MwZ1rsTojQvIcR20oU9ZnSJhjSfeMVWQPMAKOg+wZ/T05VpnATLFPFXKNTahUmTLIs+L
         0wszcvt8UkR1pq2w7CQCxOH6dC0OVReKJ60wwCPUJGSsUad8JrnxMWsvgEOoG5jHlRjU
         syw01Cdnw0EslfrufPHatoUvBhyvs/5eC5wNrUj4gMfyUNg1jVlynMiCT99834B2GGkT
         GAJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663723; x=1798268523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=ea97q2t7LYVRY8WDBQlxnvc9IWO97rRHeqMPc4jmZSN0Y3DWDy+nset1rChJJ2WQTw
         iTdjEUwiEJsPzocGKs3P+IgRuUeB/OWDf+4qFkjb09mzANTqkn+ueGK8d1REarQIIpcU
         VWQXPs5ZMtUmANHsHQzK6J98G/Cm/laGeEkzAXcZDcnC/0Aa6eNhQPdy/w0yJoMbR3/f
         2pWze1/TWko2SXfLOUB9R2APKOgJqj4paTvOmHrydxpf0NzgMp3fD6M8VHK1S/vuR2LW
         DK/x21MBlgHA56iuBsVCP/xModYmSK7+3kKdAcmScX5oNGDqAJlx9ctJ6kmqn3FpFtnL
         IcBg==
X-Forwarded-Encrypted: i=1; AL+hErHY8+ZOJTtJQMc6JBv9914rAUtFgf5/DE7jxlVufjzgXtykhVMrpvBOTHGmNXJIqkZCgs3qdLwkqFJ1Gy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX4swEcmijUCo9YqxWVr5yf8dNvFkLDo++8zbtNxpp20w3HlBT
	K44+Y3NCsHAPROAwqzJ24hU29CjjnxC5su9gzq8DBIUhVHkFztcVOXb5IXmQats8IMc=
X-Gm-Gg: AZFdTZc2GegAdsWlay1q5WDUXKn4Ulv6WGszflGEVkfHQdox0ZFG2Tn6Qwjj4b9E9IX
	WWE0Yj1uD+i+njj4OxT6rMDpN5bLznhIzNJhsn+Eypd4qkFqTCEekheOdGX+GiP5PqFANHAUmzh
	H5O5BE3JuE871bR8PLT+Xy2i6km/oRqqgm+2OfBGPTR0K7IsqaHkJbKymK0+c4Hj0K0Dnwm2aqy
	vGrUtm9eEt3LgSTmool+gh+Xp4AMkqy6nMQYH+vQPJSh4rfmoFpdQD4dKSeYR5ot3jZDsskIymx
	XBQCiaB/mGg6hXQZN0OuIdj8d7eyG5gyeWfpw3PXak3QJmIpyblwG1WhfusAgrkrF0hHSjLLAxH
	bq05z41Q20REM7phfQ3SJnCQbmoS6cjH3neGfKPpPKvezo72+k5QQuyH31Vshe1se42L0965PvC
	FQLSdSGihpD6k9il0nrZkaZdWEcuFQnyG1cYlslwtjC3RBCpdbZoXpkHc4WvVrbDxSkRFTR9rD/
	aV1SK9a8Oz1KCjwLzGDZSehqkY4yly+CBGVjZHosZys9NcuFZ2meQqO2VwTXgrVNmgc6Scb2j1Q
	hHpQEALp3F5ETw8hjKNYYFTxahhgFUMLTTuQpkpkcLQBvnzv9FshPpRA2omKB3QxxHO7rd8pZq8
	WbVIJ3UWmJaccVdzVU2d70HL65B/dxFd71Dc=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr685463a91.3.1797663723572;
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm1549924a91.6.2026.12.18.23.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: aspeed: Add dummy read after reset deassert and clock ungate
Date: Sat, 19 Dec 2026 07:02:02 +0000
Message-ID: <20261219070202.2229098-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

aspeed_clk_enable(), aspeed_reset_deassert(), aspeed_g6_clk_enable(),
aspeed_g6_reset_deassert(), and ast2700_clk_enable() clear SCU reset or
clock-stop bits via a posted write without reading back the SCU
register. Immediate peripheral MMIO writes issued right after
clk_prepare_enable() or reset_control_deassert() can race with the
in-flight posted SCU write across peripheral slaves and be dropped while
the IP block is still gated or exiting reset.

Add a dummy read of the readable SCU control register after each
reset-clear or clock-ungate write in clk-aspeed.c, clk-ast2600.c, and
clk-ast2700.c to ensure the SCU transfer completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Added clock-ungate readbacks for gates without an associated reset
  line (reset_idx < 0) in aspeed_clk_enable() and
  aspeed_g6_clk_enable().
- Added dummy readl(gate->reg) in ast2700_clk_enable() for AST2700.
- Paired with companion patch "reset: aspeed: Add dummy read after
  reset deassert" for drivers/reset/reset-aspeed.c.

v1: https://lore.kernel.org/linux-clk/20261218084215.3874832-1-william@wkennington.com/

 drivers/clk/aspeed/clk-aspeed.c  | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2700.c |  5 ++++-
 3 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..ecdd8b4eb967f 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,20 @@ static int aspeed_clk_enable(struct clk_hw *hw)
 	regmap_update_bits(gate->map, ASPEED_CLK_STOP_CTRL, clk, enval);
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 
 		/* Take IP out of reset */
 		regmap_update_bits(gate->map, ASPEED_RESET_CTRL, rst, 0);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, ASPEED_RESET_CTRL, &val);
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, ASPEED_CLK_STOP_CTRL, &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +303,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 reg = ASPEED_RESET_CTRL;
 	u32 bit = aspeed_resets[id];
+	u32 val;
+	int ret;
 
 	if (bit >= ASPEED_RESET2_OFFSET) {
 		bit -= ASPEED_RESET2_OFFSET;
 		reg = ASPEED_RESET_CTRL2;
 	}
 
-	return regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	ret = regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_reset_assert(struct reset_controller_dev *rcdev,
diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-ast2600.c
index 5ae7b775812f5..05d01d3498c1e 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,19 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
 	}
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 		/* Take IP out of reset */
 		regmap_write(gate->map, get_reset_reg(gate) + 0x4, rst);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, get_reset_reg(gate), &val);
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, get_clock_reg(gate), &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +392,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 rst = get_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
+	u32 val;
+	int ret;
 
 	/* Use set to clear register */
-	return regmap_write(ar->map, reg + 0x04, rst);
+	ret = regmap_write(ar->map, reg + 0x04, rst);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_g6_reset_assert(struct reset_controller_dev *rcdev,
diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188f..3fc5237ab52fb 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -798,8 +798,11 @@ static int ast2700_clk_enable(struct clk_hw *hw)
 	struct clk_gate *gate = to_clk_gate(hw);
 	u32 clk = BIT(gate->bit_idx);
 
-	if (readl(gate->reg) & clk)
+	if (readl(gate->reg) & clk) {
 		writel(clk, gate->reg + 0x04);
+		/* Dummy read to ensure the clock ungate transfer completes */
+		readl(gate->reg);
+	}
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

