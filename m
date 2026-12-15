Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369993;
	b=TTDfgkX8U7qz5Mgp0h6iJjQ1yCjl/hRa9TNx8dbzKC3Rx1lQs6WpT7xG9D00o8D9HpyS
	 yS6YsM/WZ/9T5bd81JhcBRxFe1em/UiUqTEhDiL59D+jPFNy/kX5FOYrtUTlA4tU6Kd+s
	 SqXyOvXsSqeUeGdIKmMa3BnCo1yvBMk3OaxvT4np0Y3Cd8o6HORm4qwocO13d2os0Z/rx
	 PXvwzhLDd6ENV5EsnHw42XBzkAbWR+7zUZ8wcxi8j24v3Y7FSr+u5eK15s2j2ERSvZO5o
	 +Sk0wBncFPBSUAPUZvNthqe9YF3b4kijfBxFYQicqto3oFI/eAhBzDOUam5CqGAYiVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
	b=t/JxR0qTWOWjLE7RHRdQv/n/wbkru24mRihoWmlt4DNST2Vk5B+euRcOb53cibBpEsmM
	 Y2kkHvvGhW3oe6HsY0JQYLkkRsWyeF23uvx8kxh+irgdchwAamQXZmzbrIZ88NUyBIEN6
	 QezteHT9W1wSn4M59AllJJfzGIZoegXubEH/JbeUgQ13FUPV6zSa1W/rFA1U2wRVT2Y77
	 Nj+E40m69qITCahxRCyJSOByY/2rYKVsLs/VNVQ5zRJjRiMr6ZTjN+7k+vkGWYzw+MQPc
	 bPAJ6H3Y/TBq7eowT5fULbwvGuvBSwJfiEweBYn6LWPSdO4oR3lwzMDeP563hW99N5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ptmH7g/d";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CD8606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CD8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ptmH7g/d
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1454314eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369992; x=1797974792; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
        b=ptmH7g/dy/LpO/vXfWC9PHa4s+t2gDoLKlg25UtCg6LMCkPPneTkf2hA1fj71qt03B
         qrx4SMRWSIhT7dIoPLpTQKr66KMzml4/Io0x7HKdktLyX0D7oE1Rj9kWtSQPkjVQnLFR
         bzpDmzlfCl0SNjkBEgi1BjqNMpvQZjRyJZtdckEenr9yuynnXCQcGJwHxayfmpOmVhgM
         CGbyhGDwGuJ4kdvidE4a8iSmKAugZiwkncm02etMClEyuAgYN9YibttdUHRQCPSrnk9d
         Npaxfj62JBMcJvH4CbZHxqtJhBnA6G/aHgtzES7UgfhEXICR12O07bsP1ZEfa9+G7570
         XAOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369992; x=1797974792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
        b=d8U8SnJKi//9iDP6F2pjUjA+fablQc93rIBrF67DHjnbvma9Duehq815guO0nZVQna
         uXdVOYAyzrItYOHLHFCl2r49H7M/i9OA4T01ygqbS8ENCUJpnOEQwhMsyRi0qSd1y0G4
         uhoogUY9dbNbnjnFOhw6jhOmf4w8NyT9zXXM7g3x2fzVBjSJeHTsuKg7IKNiJAoYNqLX
         ujIUUYv3CSgK52+hqmE+Q0nRNufTwq7OKnf6V3QvGEvNaUZ//iN34V/w/Mxv7aWGnAVc
         ilbxWhKeoF78PuYGSh5cogHYpfvp4JB3f0F059VaaRkFJWfpBQxgJKeqpOXPgGYNxLUN
         jK3g==
X-Forwarded-Encrypted: i=1; AL+hErGta4cf68vC37mzjcvySnyIppoj95+cmgUMJjb54o0a7+RX5Saev6qHWKCpAZzdYvjA5D524jCebokUQko=@vger.kernel.org
X-Gm-Message-State: AB4q+uFinxQUirAoAO6aaVNGiAzGJwzcfrp5jXW5KYIWYwPrZijWNlTx
	Wfv1DSBapjQcHAOm1J/UPA9VTLJVX4bRUCLSw+Rkt0zFhPZIAkrXfLyuNskmP8TNPf9VuEBuD+s
	dmTtvA1/gGH7q7g==
X-Received: from dycmc26-n1.prod.google.com ([2002:a05:693c:221a:10b0:387:48a0:a074])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:72cd:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a543485c7mr874693eec.30.1797369991663;
 Tue, 15 Dec 2026 13:26:31 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:39 +0000
In-Reply-To: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Message-ID: <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
Subject: [PATCH 2/2] spi: aspeed: Avoid 10x repeated reads per grid point
 during AST2600 2D sweep
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aspeed_spi_ast2600_calibrate() evaluates all 6 * 17 = 102 combinations of
HCLK cycle delay and DI input delay, calling aspeed_spi_check_reads() at
each grid point. Because aspeed_spi_check_reads() performs 10 consecutive
16 KiB memcpy_fromio() reads (160 KiB per point), a single HCLK divider
sweep reads up to 15.94 MiB (16.71 MB) from SPI NOR over AHB MMIO
synchronously during probe, adding hundreds of milliseconds to boot time.

Factor out aspeed_spi_check_reads_n() taking a repetition count. Use a
single 16 KiB verification pass per point during the 102-point 2D window
scan to map passing intervals, then verify the chosen midpoint with the
full 10-pass aspeed_spi_check_reads() check before accepting the timing
setting (~1.75 MiB total per divider, an ~89% reduction per divider and
94.5%-97.3% when combined with descending divider search).

If the chosen midpoint fails the 10-pass verification (for example due to
a transient single-pass false positive skewing a passing interval), clear
that entry from calib_res[][] and re-select the next best passing window
instead of prematurely discarding the entire HCLK divider. If no 10-pass
verified midpoint exists, restore TIMING_REG_AST2600(chip) to its
pre-calibration value before returning -1.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled (W=1 KCFLAGS="-Werror") for ARM64 & ARM32 (PM=y/n),
  validated calibration/retry invariants via ASan/UBSan host tests, and
  boot-tested backport on emulated AST2700 50 MHz QEMU target; not yet
  tested on physical 50-100 MHz AST2600/AST2700 silicon (Step 8).
- Analysis and initial drafting assisted by an AI coding tool; reviewed
  and verified by the submitter (Documentation/process/generated-content.rst).

 drivers/spi/spi-aspeed-smc.c | 54 +++++++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index 8c7bdf24e3..183b7ccb15 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1142,12 +1142,13 @@ static u32 aspeed_spi_segment_ast2700_reg(struct aspeed_spi *aspi,
 
 #define CALIBRATE_BUF_SIZE SZ_16K
 
-static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
-				   const u8 *golden_buf, u8 *test_buf)
+static bool aspeed_spi_check_reads_n(struct aspeed_spi_chip *chip,
+				     const u8 *golden_buf, u8 *test_buf,
+				     unsigned int count)
 {
-	int i;
+	unsigned int i;
 
-	for (i = 0; i < 10; i++) {
+	for (i = 0; i < count; i++) {
 		memcpy_fromio(test_buf, chip->ahb_base, CALIBRATE_BUF_SIZE);
 		if (memcmp(test_buf, golden_buf, CALIBRATE_BUF_SIZE) != 0) {
 #if defined(VERBOSE_DEBUG)
@@ -1160,6 +1161,12 @@ static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
 	return true;
 }
 
+static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
+				   const u8 *golden_buf, u8 *test_buf)
+{
+	return aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 10);
+}
+
 #define FREAD_TPASS(i)	(((i) / 2) | (((i) & 1) ? 0 : 8))
 
 /*
@@ -1502,6 +1509,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 	int delay_ns;
 	u32 shift = (hdiv - 2) << 3;
 	u32 mask = ~(0xffu << shift);
+	u32 orig_timing_val = readl(TIMING_REG_AST2600(chip));
 	u32 fread_timing_val = 0;
 	u8 calib_res[6][17] = {0};
 	u32 calib_point;
@@ -1514,7 +1522,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 
 		/* no DI input delay first  */
 		writel(fread_timing_val, TIMING_REG_AST2600(chip));
-		pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+		pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 		dev_dbg(aspi->dev,
 			"  * [%08x] %d HCLK delay, DI delay none : %s",
 			fread_timing_val, hcycle, pass ? "PASS" : "FAIL");
@@ -1530,7 +1538,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 			fread_timing_val |= delay_ns << (4 + shift);
 
 			writel(fread_timing_val, TIMING_REG_AST2600(chip));
-			pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+			pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 			dev_dbg(aspi->dev,
 				"  * [%08x] %d HCLK delay, DI delay %d.%dns : %s",
 				fread_timing_val, hcycle, (delay_ns + 1) / 2,
@@ -1541,22 +1549,30 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 		}
 	}
 
-	calib_point = aspeed_spi_ast2600_optimized_timing(6, 17, &calib_res[0][0]);
-	/* No good setting for this frequency */
-	if (calib_point == 0)
-		return -1;
-
-	hcycle = calib_point / 17;
-	delay_ns = calib_point % 17;
-
-	fread_timing_val = (TIMING_DELAY_DI | hcycle | (delay_ns << 4)) << shift;
+	while ((calib_point = aspeed_spi_ast2600_optimized_timing(6, 17,
+								  &calib_res[0][0])) != 0) {
+		hcycle = calib_point / 17;
+		delay_ns = calib_point % 17;
 
-	dev_dbg(aspi->dev, "timing val: %08x, final hcycle: %d, delay_ns: %d\n",
-		fread_timing_val, hcycle, delay_ns);
+		fread_timing_val = (TIMING_DELAY_DI | hcycle | (delay_ns << 4)) << shift;
+		writel(fread_timing_val, TIMING_REG_AST2600(chip));
+		if (aspeed_spi_check_reads(chip, golden_buf, test_buf)) {
+			dev_dbg(aspi->dev, "timing val: %08x, final hcycle: %d, delay_ns: %d\n",
+				fread_timing_val, hcycle, delay_ns);
+			return 0;
+		}
 
-	writel(fread_timing_val, TIMING_REG_AST2600(chip));
+		/*
+		 * Reject an unstable midpoint and retry selection on the
+		 * remaining passing intervals before discarding this divider.
+		 * Column 0 records no-DI delay, so DI delay d maps to d + 1.
+		 */
+		calib_res[hcycle][delay_ns + 1] = 0;
+	}
 
-	return 0;
+	/* No good setting for this frequency; restore prior timing register */
+	writel(orig_timing_val, TIMING_REG_AST2600(chip));
+	return -1;
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

