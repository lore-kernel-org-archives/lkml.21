Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583340;
	b=Pdd7KF2wKYzslQOZz0dNAanqq1KUpaQN1TvwypK1V7xRVtGrMMhP7RtC/mGVLhWuW17O
	 c7cKczYzrK2MfJ4OL+VYOChoIxA5HfjVV7cCOsRgBbpRGcKh0oDojGMXSHm6CqgT9syjQ
	 hIcCSIzX37FgbJIO/5j5FY3h/lMrHSnklSqcb9aNZIm2LYSg/A+pnlUKAEE5elpDKsmwf
	 GVLS7N+OKK6yBHbM10gAhOWRsHyaCSpYJ2JWPiMX18+Uzni/yvUDSmB1zhr6BBqqjsNMX
	 rxZ7+4MCevWaNDfn7I9EcYqXfiPjmLAnxsWQODFPq4qCkHGk1E5Yk0WH1wMGWKnjfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
	b=pV2zD9rMPFfZdtHlHttRflvcFVLhe/YxutL6pinGoI8EGdFWLXNYsmpF3syDRXCKG3Kz
	 t5BpyYTEbWD7UG6EnTXd0lmoFUNQTMomdpxEfM8WgJcyOg8ZzXqN7BaK2c0vj0S3T15a7
	 YPQK5sw8m8vFy4arIxLXAcOMsBeAgV76fXsa5PgOe3BYqdo3KRWxxHNyyaCcfVo5IvbdR
	 IYV33ayUU5ZV/C2im10k0LIAKdV9jQfc6cgE6WERrcqgCoSFsY8Fjsh6gr0hsEdIcTc7V
	 DpggcRAwXr1h+2MSeKZIZZ82CzrLVI92+QB3DKi3jUM8SM/m/kDsPjcBmiU2InXlMWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=IaMVtbzQ;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4EF606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=IaMVtbzQ
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso799666a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797583339; x=1798188139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=IaMVtbzQrwP4Q3tvWld3eXfimuoe6PDeIjCXDLmIX2+Tk/LVIK6jdfcZPfxhzzeCE9
         1VhDnLa+xQl14IJ/XVxd+MlBNK7zG1m24uJk6SIShQSywvVubDFpg7L7j4PQj/bfgkrz
         6KujO0PUn4kfDzO37hulDzifaC9Cwp+zrbG5e6/hueRXx1fZR78SRCdgSU8noKwSPEeq
         NtrceYUfg1XvZvOFyM7AGkySd3vzw6eObswlsv0KEeSsN8yuGyZLFISgG4G/RRk93eNU
         vLs9kfuDIamzZKDtHv+tEGA8sehj8HbNDa2jmgiEEs1ousih3//WBoOyUpWIGzMeXwJU
         9/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583339; x=1798188139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=07LB9uw6wfBwhz1ilri7ZdJegfuGluzeWtAGT+thvCdociLb4M2dyeQG+ZWIkEuXCo
         XEOXSwUjzNKysXHsY/gXpWNOmeL9j0v0At1kfYeVBlnb0hy3xll1l/MATAOTSfYtwdyM
         T50ZIAJWNpmob1w/2EuI/xKkot7AtKFsykG3XkqWe+uL2Nad3E1EmsEXANbJtJ4X7JYA
         V8gwCoqrg7GQpPpaIRlCiILMCBKTyZA5jbq0qE8wopOhcTnjj1Pdg01PjYPSRqt9kYSd
         juI2CYEA69srNrA7GoVa0P6EbQevJVPy7WFz43Hs95rK3V3uDdl5JWoCoYzm/yr+vZP4
         icFw==
X-Forwarded-Encrypted: i=1; AL+hErGIZuAzFUUXnSJPy6iAfGLogl1uQFEjB/lA0Lgsozt+vYz3U+GDfkUJ1j3pZ7UsZ4uqNwjhePOT0JrqG1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkovPlTBlhXlyzI1tYEDijzOvpY26ZD0RKd6JfqzIjgM/U+BbU
	u4tkh2OO4O/t6BJd1SIM5W0eKZT0j4ibkBiZVRATjpOoyOF2o1Q86wWUHjhrAunaFq4=
X-Gm-Gg: AZFdTZcjAFoCe8hJecEKZjlCLlOe9KsVbWRiXhs9FWhUZ15BpURip7OASirxeihFopY
	tMQdKWQQYW9bErB2uSpS3gkYP6ZPbTH+ZVA/mIvQH0NHbozRWL6NSI3a8z0iTxTB4EXZiayaVw5
	GyCvCXff4hP0eGNn1kBy81wutgpqZ0kd3kRNbNPWqYECq26evXsH3POcPJn4nxE4cAkcbrxuMNl
	zP1SRQMGPJmRXeI6CYGcKF3uDtfJmEEACCQkrE53F/ZufjnoCY9Q7iSuMvWQJw6YeFpdcmgpfkS
	V0j+V0tdl+9o46PdmqR2g3ji26On75sgzooF+vBGrpxD50eZVZ9hebK1v8i9RbEebCzJ7Ke3Svh
	PnKFPpY6oiesQTCQ20pSCKghNf0uVFMY6jVSMgyOSd0gaSsRtqj7lAYk8c86rNTckUE7EzPrfx/
	FFMGXrcHhFND9Iknuc2ph2QKzE7HtMNHqgviVOSFaxl233QHioxbdtfnSmIzsNj8Nz6eK4V98HC
	76JDiQALdvr7jKmQUPNnAZGu35USGpQYlk8mgmOfEVIj4YWzLVPck6FADuCzF+ly+wWCoKAF4N/
	+b8nGu61bwkkaGzCAOTeIvQfrGiOKrzap0CLs7XbtYi1xPZ+JO36F5YarZ5YKrGlN8dmU1eBeX5
	nzNaL91Ko96GnNnkOrGtBmIfGE+rX3+qQ2sD/
X-Received: by 2002:a17:90a:616:b0:3b9:7106:285c with SMTP id 98e67ed59e1d1-3b971062986mr2751635a91.39.1797583338955;
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm20416895a91.13.2026.12.18.00.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: aspeed: Add dummy read after reset deassert
Date: Fri, 18 Dec 2026 08:42:15 +0000
Message-ID: <20261218084215.3874832-1-william@wkennington.com>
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
and aspeed_g6_reset_deassert() clear SCU reset bits via a posted APB
regmap write without reading back the SCU register. Immediate
peripheral AHB MMIO writes issued right after clk_prepare_enable() or
reset_control_deassert() can race with the in-flight posted SCU write
and be dropped while the IP block is still exiting reset.

Add a dummy regmap_read() of the readable reset control register after
each reset-clear write in clk-aspeed.c and clk-ast2600.c to ensure the
SCU reset deassertion completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/clk/aspeed/clk-aspeed.c  | 11 ++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..b3c658e74b578 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,15 @@ static int aspeed_clk_enable(struct clk_hw *hw)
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
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +298,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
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
index 5ae7b775812f5..4b7abb4237a3c 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,14 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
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
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +387,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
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
-- 
2.98.0.rc1.299.g237ac43ce3-goog

