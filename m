Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324212;
	b=eg4CMcujazl+iZf7VqHW6hkfhuA7IhFAD66IZYxegemlqz9/frVaoGakz/QPAgTOfHGV
	 yojfWNGfyIJoaDAGzsYp/8d6iK7scS58r/kBerPUE27nQWJ2tAx9eYmbFmdLUqeGaL724
	 gusuUjkj5LqitJFGlOTjzDfZhGa9pVmkfiOI4nxfvcarvi5OSbjiWTjHLfsuGjBegDBjc
	 +fkc2ueKsQOmzpcDTeerSxw+IZpYyCq8V3nytjypmXvZ9pIVtFNMQOerqhyJ4qe03OWP+
	 lSNic5ShesIcEzf3g96vpX9NawQ/bUeWEghssgNj3M6IFXwj+IjWtXCqQOx8uF4ZOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
	b=5i2wSdKlmdNCOJ3zUYIuGmBT9G//GNB3AVx3Uy95zLIhL31QLptUuvymANQLl9T880bT
	 epNFtiMJT4GS5a/1AYOcNMEM0xybuF/FHO/1WqOxcAxZqZSzako+v10xx5TJZdIPg2uvg
	 qZDiTOyQYaAdEUR+4I5rKyhe1VwW1VBVZIGBOlHPd9dW3QC4hIo+x7dECd7Z7UOKwscdj
	 sj1dSRzdlVvkTiRn9W3Qrv2XtFvv+RLXdIYHPrzcLoui/SL6zyUle1bUza2bcbEIWqX/C
	 ilTzUp772BoTUrh9XPm9FUAnWLY2R3lUnAxpPMe833AOWTsn0mmoP8UQrIPYEgmLZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GV1tCyFa;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0ED606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GV1tCyFa
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b586179dso223878a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324212; x=1797929012; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=GV1tCyFavaE92qkU132KL0dRvm3q3+z53fOuciNBnugmcIQuk7cBDjU/UMOT84dI2Q
         51354/gP2AHKmY0YAhY4cj7Jlq8SxcSrWzZq+pxRtblU0CGJcKgLjqwwHw7D5ufKMufe
         ElP7STEy47Cp14zn2RgIuW5d8dkiyBeItazYlHbO/cZK28MU+SyAur84Qc52q2K3a90q
         vpH2ZlSDiK2Uyywpgc9D8tbw/y62MZh30KCUF6TcoYH3RspJgENVSMZlO3qrfdCp7IV5
         vYCWZl1s22yJfYaEymiqh6K56Ny8P9ayvQ5srQBYeF+z3Sgfj01TqG31cvGcvsxelPcb
         Rlag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324212; x=1797929012;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=HMiLGSx6F4k6JNsyAolkFGtYXVrbyttUlUJS6uJjPVxF3sgJzlEsfTy6EOB7ni/svp
         WKLW2HtXqqEYu0aydQsOg5SuZ0Mh4+fxgxizA6/vyWvJqvG7TjTRjxbqz4SrYwLGpKnw
         qzpS1OBq3vUr/BGHMV/H27Q8VZrgJSLXINasMRZpDZ1+SEXDuvtwoShdIH1ba6VAGjSD
         MliVgpzej1yqfytnLas9AlNgdVij5gdDPBdk/r0qcPEA8gVYzgNwhSwaBErCIVU9Z9zq
         772SL/WiahPfwoWzSelH29WN9QS35jwkM/y6fSuADFzkRMaeNbB1M/dqnB62/LIvh9+y
         rXgQ==
X-Forwarded-Encrypted: i=1; AL+hErEMM8v3VPSeGrgDaUg9r8L0DfSuYJ7BqoiUSJOEGcT+X9aZok6ExerKsry7jMovGodfbBhfoeGDyapgti0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIk1DeImRszSFsEEId9Sz82IsmGuYM9XPHW2JCEVhLwJZ4+NBn
	7yyptE1kBlQtRpziGdz7r6b6RIuaWztVfVIRAtPxtMLDI5bPPuG/hrMi
X-Gm-Gg: AZFdTZd1phGNbKox0MyuNWFTFjrKa5InTbyws6+qfvnpKtlhPVUaj8p9nfh/pYgVm0c
	X/4DIOoMOVNAuzKy7H8eB547j0BgBm+4exE+JHQW5YqQSjmP+Jw7Y7HFUSXllBP1QYFIqy8m8b+
	IQ9Gt8ioviiOHvX+Plrj8eqEmSltnpLOwUI44pUDNaWoc277BVGQZtOgjyvc+8od7IHsFKiWPON
	NQwvVv+0LUy57DCw2UwjZuxS1+34shNgX/Mh4g8EvntAiJD4NpDPlYnV98yL6owR1ktNFBXjM0F
	ARdlhkGL092gLpPRgKFqDrUQhJgPXeCzg7j75vMArVpiV73tbCJ9HH/UDkkqsJmWj8sg3KxSV4I
	MOD2pVJqXw9KOE7HdUCycTZoOT/pvEAyOxdQ335fruZAGXJslSvZe7uANZLCo9jBSUfgC364BF9
	Wi1ln59wsHlx8ZVRIDR8e1FKkT6jZfY1BIqFQvmGj29FDZEUFjA6bfpDQdKYv734XqHdiQCoKnI
	t38IKMHPpzx+GuhQq5/zIL20reswbL6NfHFyOAMTuyfvqyZtP6SgiHcVOLv0aI2SF3QaEUdUJEz
	eQ5Cy+85HfeFImtsqJOHDrOp8pTGN4juOA==
X-Received: by 2002:a17:90b:33c4:b0:3b3:fe38:d8d4 with SMTP id 98e67ed59e1d1-3b9319c79b3mr1291557a91.34.1797324211548;
        Tue, 15 Dec 2026 00:43:31 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5970afsm1282313b3a.44.2026.12.15.00.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:31 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:26 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 1/3] mtd: spinand: gigadevice: fix GD5F1GM9 ECC status
 handling
Message-ID: <ayD9riw5oC2iPZoY@gigadevice>
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>

On GD5F1GM9, status register C0h only reflects the ECC status of the
last page read, while the upper nibble of command 7Ch reports the
accumulated maximum ECC status across all pages in a continuous read.
Filtering on C0h first silently misses errors on earlier pages when the
last page has no bitflips.

In addition, the 4-bit value returned by 7Ch is an encoded status
(ECCS1, ECCS0, ECCSE1, ECCSE0) rather than a raw bitflip count
(00xx=0, 0100=1..4, 0101..0111=5..7, 11xx=8, 10xx=uncorrectable).
Treating it as a raw count misreported uncorrectable errors as 8
corrected bitflips.

Always query 7Ch in continuous read mode and decode the 4-bit ECC
status code according to the datasheet.

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 54 ++++++++++++++++++++++++++-----
 1 file changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index 990f2d271d78..ed0243abac98 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -32,6 +32,12 @@
 #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
 #define GD_ECCSR_ACCUMULATED(eccsr)	FIELD_GET(GENMASK(7, 4), eccsr)
 
+#define GD_ECCSR_STATUS_MASK		GENMASK(3, 2)
+#define GD_ECCSR_NO_BITFLIPS		0
+#define GD_ECCSR_1_7_BITFLIPS		1
+#define GD_ECCSR_UNCOR_ERROR		2
+#define GD_ECCSR_8_BITFLIPS		3
+
 struct gigadevice_priv {
 	bool continuous_read;
 };
@@ -97,12 +103,48 @@ static int gd5fxgm9_get_eccsr(struct spinand_device *spinand, u8 *eccsr)
 	return 0;
 }
 
+static int gd5fxgm9_decode_eccsr(u8 eccsr)
+{
+	switch (FIELD_GET(GD_ECCSR_STATUS_MASK, eccsr)) {
+	case GD_ECCSR_NO_BITFLIPS:
+		return 0;
+
+	case GD_ECCSR_1_7_BITFLIPS:
+		/*
+		 * 4..7 bits are flipped (1..4 cannot be distinguished, so
+		 * 0100b reports the maximum of 4).
+		 */
+		return eccsr;
+
+	case GD_ECCSR_8_BITFLIPS:
+		return 8;
+
+	case GD_ECCSR_UNCOR_ERROR:
+		return -EBADMSG;
+
+	default:
+		return -EINVAL;
+	}
+}
+
 static int gd5fxgm9_ecc_get_status(struct spinand_device *spinand, u8 status)
 {
-	struct nand_device *nand = spinand_to_nand(spinand);
-	u8 eccsr;
+	struct gigadevice_priv *priv = spinand->priv;
 	int ret;
 
+	/*
+	 * In continuous read mode, status register C0h only reflects the last
+	 * page read. Always query 7Ch to get the accumulated max ECC status
+	 * across all pages read in the continuous transfer.
+	 */
+	if (priv->continuous_read) {
+		ret = gd5fxgm9_get_eccsr(spinand, spinand->scratchbuf);
+		if (ret)
+			return ret;
+
+		return gd5fxgm9_decode_eccsr(*spinand->scratchbuf);
+	}
+
 	switch (status & STATUS_ECC_MASK) {
 	case STATUS_ECC_NO_BITFLIPS:
 		return 0;
@@ -110,13 +152,9 @@ static int gd5fxgm9_ecc_get_status(struct spinand_device *spinand, u8 status)
 	case GD5FXGQ4XA_STATUS_ECC_1_7_BITFLIPS:
 		ret = gd5fxgm9_get_eccsr(spinand, spinand->scratchbuf);
 		if (ret)
-			return nanddev_get_ecc_conf(nand)->strength;
-
-		eccsr = *spinand->scratchbuf;
-		if (WARN_ON(!eccsr || eccsr > nanddev_get_ecc_conf(nand)->strength))
-			return nanddev_get_ecc_conf(nand)->strength;
+			return ret;
 
-		return eccsr;
+		return gd5fxgm9_decode_eccsr(*spinand->scratchbuf);
 
 	case GD5FXGQ4XA_STATUS_ECC_8_BITFLIPS:
 		return 8;
-- 
2.34.1

