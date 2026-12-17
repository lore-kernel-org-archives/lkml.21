Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531297;
	b=2uh2cMB1/SgJOOLd6vlAAo9YDTx7XirpL9NR8ub2j7fEtl8axTouDQiOSIjOiDmq4qoa
	 lhY494QKhyJDLMfT2teIeDLSs2RWYIhbZVDxebdKOjAQ993GREzu3/sRlI2M+msSztcQ0
	 wuGaf81ftAlEz7Lg5/2h2b/68QZy5ou1v+POJFwaaanWTHjC7VzLKIfLwP0k+UPW8l5Fs
	 7VSsEiVDAjoA6dPTUr8hFnfSOTaSL2IOuWIMcwWVk4hrxo9ZfgT3t7wxRwM1n3rkR8w24
	 mVC+yriZncoCHRqm3t6FGQGbFty3+7qn/c+n5JpbZtfeRrhrqb0Vyud/4IDIjC4zh8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
	b=jKHcB2WL/Cq4v6vCelh7oxz38n6Ju/ly3xEETtG3lCkI8GLZodgf4SSIXWiROQDhctvE
	 gKGPpcNBOhB0F62UumoQdNHEx6MOwWhJEqIo4wF9DxFEzT6nvf8XB4ZhCv+u8PrUC1LLG
	 hBJvRINi0wm28Lv9u8jNMZjfDY7UFyBS6Jte4hkOa8/+bvgJOUQ8nkbxlnwwNWZ31e6YT
	 JN/jnpJTM4JdDTHcNSoIh85TJGXEbGE2W5YfWwZrLqqxyyDXXYeXzWMjBhoIe2IInlYlp
	 feWAePhIiExOIPIh1BYNlhKreJwjJYFji70Nu+mQ/dtDQyVTyITO1jf2n6R1VwNzbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iEEE0DlG;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19905606A6A7
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19905606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iEEE0DlG
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so1252551eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531295; x=1798136095; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
        b=iEEE0DlG6ThVsQ9+x+6Xc/Cbh243YFloWWGq+PISS+kiXDDUTCrIU+f0amA+ARhRwN
         VL23c/4oy43iDw7nEAECi5I8wHrrenVOfEF3hSbV5Jtb4z+N9zouN7f1AFFHR7Cfs7AD
         ud0HZX7jeAxTyn9wRrHefb9KrcFLhLO77St31CI8sk5wclQLIgQrMP9OoC1G0wxVkPGU
         93uHMIg1yuK35CQ9QeJOMVq0cLLRtsFhKc/rtvriyfsjSWWq2I8xq9MFhYELBl+CSkUY
         drBGbYqIhXvx+Es7L12mShQk6EKL6kMuRVdDTULsQTipEGc8IrXMNRQ71AAq/B3lYa+e
         /i6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531295; x=1798136095;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
        b=MjaJj6k5huInMHx1v7Nc9iOoTBEDgfoevs9es6IKQLUVWGoOFDRqR8CYHQXX9yp1vs
         Dx500Nn2n7wAPxHe98Phg4IvpGk2vEuDYTYxyqrlHZAKY8mkHJLpn/6OvIEtLnE/NL1g
         Q26eKg4B97oZh3ZQO91C0Kt8q0dz4psQnnsbcnT3lYg8x18O7OXWGGLj7YD4saMvozRq
         duenF2iVJeIzElDHRS0RfPvMF/1AZ9HavB/yr/giZmm12nhNSV8TBo/9UMMMheOPikQ0
         K6h+9v6P9XtDh+u/dc87nAI6g7HPHn2/97jp5cy+H4NYtYifnciRbAiaXyqmE+6FWqhc
         tidA==
X-Forwarded-Encrypted: i=1; AL+hErEGwAERbPqTR8GOVGpgN5VA/CMAzbUSG3R04AvJeC3i2gDpkURquhZQ1PunvA/rBk6eR6KrcrjPMiO1idU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfoHoCSQTiqXXLa+N7YwYAlmpu861njCEeOdVNliHvxMDcChi4
	sv7CeUE+WDZ2bgRP11kyI1F2IZJbtb5fK0veHIg8iJUSifcLZXRMYyxayP/nV8mXa9c05XudF3M
	/s1ezeE9QjRyzxg==
X-Received: from dli21-n2.prod.google.com ([2002:a05:7022:295:20b0:1b7:716d:d4a9])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6da0:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a71e5709bmr3666232eec.0.1797531294822;
 Thu, 17 Dec 2026 10:14:54 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:52 GMT
In-Reply-To: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Message-ID: <1797531292.series_1_spi_aspeed.v2.01.elbadrym@google.com>
Subject: [PATCH v2 1/2] spi: aspeed: Iterate HCLK dividers from fastest to
 slowest during calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, 
	"=?UTF-8?Q?C=C3=A9dric_Le_Goater?=" <clg@kaod.org>, Mark Brown <broonie@kernel.org>, 
	Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aspeed_spi_do_calibration() currently sweeps HCLK dividers from slowest
(HCLK/5) to fastest (HCLK/hdiv_max) and runs data->calibrate() on every
divider below max_freq without stopping once a valid timing point is
found. Because each passing divider overwrites best_freq, calibration
performed on slower dividers is discarded whenever a faster divider
succeeds.

In addition, both aspeed_spi_calibrate() and
aspeed_spi_ast2600_calibrate() initialize fread_timing_val to 0 and write
the entire timing compensation register on every trial. If a slower
divider passes and a subsequent faster divider fails, the faster
divider's sweep clears the timing field that was just calibrated for the
slower divider, leaving the slower divider active with a zero timing
field (for example, on an AST2700 EVB at 200 MHz HCLK with
spi-max-frequency = 100 MHz, HCLK/3 passes with 0x9c and HCLK/2 fails,
leaving ctl 0x406c0e41 (HCLK/3) with timing 0x000000fd instead of
0x00009c00). This affects AST2400, AST2500, AST2600, and AST2700 alike.

Iterate from data->hdiv_max up to 5 (highest to lowest frequency) and
stop as soon as the highest valid SPI clock passes calibration. If a
faster divider fails calibration, the loop continues cleanly to the next
slower divider, preserving fallback behavior and avoiding redundant
sweeps.

Fixes: eeaec1ea05c0 ("spi: aspeed: Calibrate read timings")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB
---
Changes in v2:
- Refined commit message to note clearing of the slower divider's
  calibrated field across AST2400-AST2700 (including Cooper's AST2700 EVB
  example).
- Added Fixes: eeaec1ea05c0 and Cooper's Reviewed-by / Tested-by tags.

 drivers/spi/spi-aspeed-smc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index e9fd9f3b5..8c7bdf24e 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1408,8 +1408,8 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 			     golden_buf, 0x100);
 #endif
 
-	/* Now we iterate the HCLK dividers until we find our breaking point */
-	for (i = 5; i > data->hdiv_max - 1; i--) {
+	/* Iterate from fastest to slowest HCLK divider and stop at first pass */
+	for (i = data->hdiv_max; i <= 5; i++) {
 		u32 tv, freq;
 
 		freq = ahb_freq / i;
@@ -1420,11 +1420,12 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 		tv = chip->ctl_val[ASPEED_SPI_READ] | ASPEED_SPI_HCLK_DIV(i);
 		writel(tv, chip->ctl);
 		dev_dbg(aspi->dev, "Trying HCLK/%d [%08x] ...", i, tv);
+		exec_calib = true;
 		rc = data->calibrate(chip, i, golden_buf, test_buf);
-		if (rc == 0)
+		if (rc == 0) {
 			best_freq = freq;
-
-		exec_calib = true;
+			break;
+		}
 	}
 
 end_calib:
-- 
2.98.0.rc2.307.g244b56dba8-goog
