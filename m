Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369987;
	b=QRimALBwIsGMxqOb9qje/qGsMmtm/8WMiM5j1dCvpZ/JsfST0TQiBnz71Ns4LP8BLTdm
	 HCKeLbnBkbGWqEDKgGEfOl0y36E8/np1fe1+EpltKkLUNWsblRNyiRSHI87ErGZHJeY5j
	 bxgR8flniT2XDN2Z5IFQixs8GXkecvzZBezhgZ5KRCcenHgE85zJBVQN91iyfntXWNpYp
	 dA5Q0ZPx1eGBmLkiaJAiFvd36AKxqfC8ZKeCjhMVW50oKdDlRAkXfKqbU7ylgS5mDJojQ
	 1spaSBYduhGKAjCimIeuD/YPz6Nvfy8tHk9VSDm0EidrPMvQP8CmCUN1orLAaMOeOvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
	b=rYzYhDI1SKth3PGa3qgMCTOQW31KTdkmFm0JJaXq7lgooeHMVobJoouzkFJauP5U3xpz
	 m+oK4JmYBd+ToxinyvekPGwH1MO/lotMMMOBANMUUQyRfyq/r0Pbjr4RTvk5bqe7C9n+b
	 IjtsuYtr/UvIWktYcTtMpx1jqxg+z9tTYs18mZZgPleIB9GXGgdVSNIzkXtqFUMCL8E2e
	 WHOkyiGVVTqeDqlXSnhxYqYYuiVmZFeqacD4LlCXXbtYB/3nWVLhUS7zzFd3JfZUFy9tf
	 LzRp01WARe8f4fMpswQ4vyfECwdrzy37TjvW0VFOdK8rhEyBlRxSeSUWBxLF6ehqPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCZdJUe;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BABA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BABA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCZdJUe
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a4824d836so2113467eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369986; x=1797974786; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=UiCZdJUeUdXnCvRoTUMhpYtbGg3EIxbJ4my/BcOmen90z6XSWFsIBqL2spm4iT/ZYC
         UMWyMupaR1/I/CutVGiBiOqCJ9Us2LrDldFvFsCxh8FdCgx2oqXsAVnpUWZt2OjngwKx
         znn60RRCpw/Fp1VO4Qd+4Y6WdqV+RM6hhVLuEwRKdglyfWdXRPOWoZT31FvvSRwFg2ty
         4rk4rPh5q6kPf3ovy01V+wJacGNSG5ifYupgSTDyXOy0SruZMFjRPgARrcGbY6FMl8KD
         5gNezaGkjGj62yqHyXKXWxE8oOYiXukKj/GbFKPH/VctM/I4FU8tsE9KAaH+jcx/CMOo
         cxpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369986; x=1797974786;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=jf+vThTSqx7930egNC8jCxyXIKodfst+Vlxf20/vX+QgYkKeCzmVEGB102ClSx00GQ
         rTmxOZeRF+E39bOoXCJK6B6dy8LR4UwM+elxp1wC8njkSf7Bsx4RmFXjCS3UUj6GddCT
         DXEGhcv4sHcRBEBeFT6ZebtkSqBmrpRCH1ff1rG1cVhQvlalQhxzvNV9KdJN3c2s6DHk
         tAE6BpoQtpMTxv7g7xLbSl2qz9sGV3d+jPWli49SDqY2YJ9NQN3R3x1Hel7x78VS4H6u
         mgI+BW0zehaq4OV99AUttRLNp+mCZx41G5qbwjBfgzWo+VBb/r+idNEr6FfiyvZLuKI4
         axNw==
X-Forwarded-Encrypted: i=1; AL+hErF/ODqGQ8mwNGEjIsovKrCWgM8f6kamuCHSC3AueKGMH2OyYh6/WxBciD9h5aDUEM8U3SXgFRPqI+cS28g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdj7HaTtFIKz3RfbQGtr3hHVbBJh6cDSVSioUTjEe0QZiGiJoF
	/sQk28ZO3C9k/XilnfQkUFksLQpb0V+kjmak5N4gnEsbXPLVxl5SF9LhOWGzg+YFwxPpuOuiLYj
	Fi+i8kCTlxlTvIw==
X-Received: from dybhj29.prod.google.com ([2002:a05:7301:281d:b0:386:b61f:b88e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2201:20b0:376:6530:248f with SMTP id 5a478bee46e88-38a546462d5mr566065eec.24.1797369986086;
 Tue, 15 Dec 2026 13:26:26 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:38 +0000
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
Message-ID: <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
Subject: [PATCH 1/2] spi: aspeed: Iterate HCLK dividers from fastest to
 slowest during calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aspeed_spi_do_calibration() currently sweeps HCLK dividers from slowest
(HCLK/5) to fastest (HCLK/hdiv_max) and runs data->calibrate() on every
divider below max_freq without stopping once a valid timing point is
found. Because each divider overwrites best_freq on success, the
calibration work performed on slower dividers is discarded whenever a
faster divider succeeds.

In addition, on AST2400/AST2500 (aspeed_spi_calibrate()), a subsequent
failing faster divider leaves its last failed sweep value in the timing
register after a slower divider already succeeded. On AST2600/AST2700
platforms where aspeed_spi_ast2600_calibrate() performs a full 2D
HCLK/DI delay sweep, calibrating every slower divider performs 2x-4x as
many calibration sweeps (1-3 redundant divider sweeps) during controller
probe and delays kernel boot unnecessarily.

Iterate from data->hdiv_max up to 5 (highest to lowest frequency) and
stop as soon as the highest valid SPI clock passes calibration. If a
faster divider fails calibration, the loop continues cleanly to the next
slower divider, preserving fallback behavior.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled (W=1 KCFLAGS="-Werror") for ARM64 & ARM32 (PM=y/n) and
  boot-tested backports on emulated AST2600/AST2700 QEMU targets; not yet
  tested on physical 50-100 MHz AST2600/AST2700 silicon (Step 8).
- Analysis and initial drafting assisted by an AI coding tool; reviewed
  and verified by the submitter (Documentation/process/generated-content.rst).

 drivers/spi/spi-aspeed-smc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index e9fd9f3b55..8c7bdf24e3 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

