Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531298;
	b=An0MywpI+c4QF/o0vcKdfTql6Gw/cCywD+bEAKoTQ5PyBaeI8oMUVVUGqHE4uAWMNMnt
	 3cRh+mLD6eX6E7J4IHh1HLkVb39y8g3E5zvMl3gW62ESh7RNJ5N4N/R0pZ3Y/f3DsVRzX
	 Ogc8QmgtHoS+AtBfSG/iVXpq0ckCeNfzvlbE97nkBJKQK8vRmF9W7yDbdjudCuS5JdH8A
	 mGgHlWP9zx0dvabMhM5z/1n+a3x5HLrvT9EWzrpFhBUgEIlchnnBnfP+Jty4pAUpQfUPF
	 VMIm9one7pq91FIGmqr6V2rWluJktic3hwvpqPN1HIQEVSDrAl0NyoGboUaa3n5pcYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
	b=2lCjogQHYAHIbdO9wvwn0EXuVFnyYi1ar2fxdFMsUhngJX9C0ifEE/pwAQP+dJiTcyjd
	 wGoz5WMAo0HexDNyNsmXOsLCeYzgnrgbys9nUuD2M4c9Al+Ql5BntHF5do4U9hXWIU9CR
	 0yw1pKx8QIzQcTElAG91qiig1RcvCov3NXWmVNFPG0P7d72h5ZMaW3ZUu53W9TfUbME17
	 bB3vPlBYvuERzFTJrCpgGkjXWwxhjK3xaAcbISfZDlZOstuAk8+rdhy2WmYx5k/upexlv
	 HgA7Zkw9al/UGMWdIlgwWSofHJWKVapoVn7epIJrBulxXW3z1v65hK0GsSZhgObhJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N2wqHjKL;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B97606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B97606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N2wqHjKL
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-851f720d7afso612748a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531297; x=1798136097; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
        b=N2wqHjKLODhIUINYpUQB51Ot9d2mzaRYGjsORYfBJRDvIZV1brBRnx3iIvNlF+WEnJ
         BBt/xgn3JJ/OgvMiw/lDH0TlCywFA2UQ/4N9+dh9H8Mi2puKpNg//lT4FkPm4zo4PMwn
         PlaXNcZrXMZmLvUStVz0bn++tV0R+FCT4eNy/eLDN8tMPLJLthRJ/qGZm8AkSF3gKzEq
         jrrcKu17HAs7lu64Il4ZCeOx4a6vUmubZAHwzxf6w+KsmjVD4oD8YsWAmUavL62AWe5I
         ORIc6WciyIcvBkKHJZaXghfzvV/4ckCnj0P595w2s57FafGEKALPyScJl5St3Nf/v/Zl
         OoLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531297; x=1798136097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
        b=2QTZjBk8LYuHzPrLEZIkYANvOWzQC2IZBnHJ5vILRqT6+pAiqpW0k4sOXx9j9nrNIW
         R0vLTYZAvzXsCYJIT0nOJi4P2Jilnl+/2Is1RDDBFEKLAcQjTeoLuC+bw6CNlQcmIxzB
         KPRj782nMTEyxKFHM8iAIj86TnvFO2wFag/b7vnVtpuLR38Z8OVHKz+kQoOHXxKob5mT
         29wFG+JlZmnHp+NLISMqFxPns6FsduYnIjsowFv9/4s/IcewXUsp32HTlNUYx6oBeARG
         E8Q9W6GL/Hu6rFpsPHZKBoalPEStlrDA2HxdPereCh7jE3MTWw/yCDnAfML45jPRtNaa
         6BRg==
X-Forwarded-Encrypted: i=1; AL+hErHmPKlZLWHwa4KxgfOxBB1uaefwphTID9cp1X1rOZ4ca9l+lMZsyqrVH9uGjJcdvXCN9QLSutXJloOw8RM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzEE0dOcCVLkyZY9LRDoAUs/D2XoVDQpFa76qsPbTfjxwVnm1E
	/+KzihrBMlcFJDN5q2uF6/45ICH2Ii/Ftod/QLeqFlt9pM6Iet5Eg2B1b25hxSBXQ/sUYXb3gb9
	uGDgkipvuQhrHTg==
X-Received: from otgd2-n2.prod.google.com ([2002:a05:6830:70c2:20b0:865:81a4:64d8])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6830:b14:b0:863:6bf9:dde8 with SMTP id 46e09a7af769-86630498be4mr1886066a34.21.1797531297278;
 Thu, 17 Dec 2026 10:14:57 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:53 GMT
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
Message-ID: <1797531293.series_1_spi_aspeed.v2.02.elbadrym@google.com>
Subject: [PATCH v2 2/2] spi: aspeed: Avoid 10x repeated reads per grid point
 during AST2600 2D sweep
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

aspeed_spi_ast2600_calibrate() evaluates all 6 * 17 = 102 combinations of
HCLK cycle delay and DI input delay, calling aspeed_spi_check_reads() at
each grid point. Because aspeed_spi_check_reads() performs 10 consecutive
16 KiB memcpy_fromio() reads (160 KiB per point), a single HCLK divider
sweep reads up to 15.94 MiB from SPI NOR over AHB MMIO synchronously
during probe, taking seconds per flash on real hardware.

Factor out aspeed_spi_check_reads_n() taking a repetition count, keeping
aspeed_spi_check_reads() at 10 passes for AST2400/AST2500, and use a
single 16 KiB pass per point during the AST2600/AST2700 2D window scan.

Measured calibration time per flash on AST2600 EVB and AST2700 EVB
(200 MHz HCLK, combined with descending divider search):

  AST2700 EVB,  50 MHz: 2.72-2.81 s -> 0.23 s
  AST2700 EVB, 100 MHz: 3.67-3.75 s -> 0.38 s
  AST2600 EVB,  50 MHz: 2.02-2.18 s -> 0.19 s
  AST2600 EVB, 100 MHz: 3.12-3.26 s -> 0.15 s

Comparing 16 KiB x 10 against 16 KiB x 1 across 1020 grid points on both
boards showed only 1 differing point (which also varied between two
baseline boots) and identical selected timing midpoints in every case.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB
---
Changes in v2:
- Dropped the post-scan 10-pass verify-and-retry loop per Cooper's
  suggestion for simplicity.
- Added Cooper's AST2600/AST2700 EVB benchmark numbers and
  Reviewed-by / Tested-by tags.

 drivers/spi/spi-aspeed-smc.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index 8c7bdf24e..8f3be7802 100644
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
@@ -1514,7 +1521,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 
 		/* no DI input delay first  */
 		writel(fread_timing_val, TIMING_REG_AST2600(chip));
-		pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+		pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 		dev_dbg(aspi->dev,
 			"  * [%08x] %d HCLK delay, DI delay none : %s",
 			fread_timing_val, hcycle, pass ? "PASS" : "FAIL");
@@ -1530,7 +1537,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 			fread_timing_val |= delay_ns << (4 + shift);
 
 			writel(fread_timing_val, TIMING_REG_AST2600(chip));
-			pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+			pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 			dev_dbg(aspi->dev,
 				"  * [%08x] %d HCLK delay, DI delay %d.%dns : %s",
 				fread_timing_val, hcycle, (delay_ns + 1) / 2,
-- 
2.98.0.rc2.307.g244b56dba8-goog
