Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423291;
	b=kNtaYGVhOgE5JZd6ZltFCGvui6E7XGBKS/A69Qujr0+74sZ3gG1J9bqUhx+EPAkkPFFH
	 BkQ3T8uE1hXKTu+L85YhkX9CUqU27KBOoPt5yht37u+Zts2bNC+IwXYIJY41iVGpzHHYU
	 dx/VpWFh3Qqfx6OUpqjtjHCXcwAHHkkZqqngL4PIizchLSQwhBvXlKauu5mqvbRa/9872
	 7Bt/cHr/tB1kFTT3Ax3wIcSFQ0KscMp5W+6pFVml98Nk7XrTvP0zaYHOdaG7mu2a85RHf
	 iFYQPxtKnFy6PU8vwq0WbE0ga/LK1tvtzbqmIMXNST7nbkcQ7nxhVVeInklk6vcgw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
	b=qBJeUkzpVm5DvLPaJkzhGEh25phnWoWYFlav5/jSPPu/24o85MRmPOiX3pCEnItggQS5
	 xSxUeyb9xP/Ycc06OeHJcd2CZNyng0E2L0gPPVjYymaPuLCyoxNcv2Z1ahVpSjfSG3NRc
	 rf0U82YoW8vFUfi2pvxmrheQIO3iqmhtcAtZDkjHtxkEp0ZfMmcp1K2kobYfKxTocunI8
	 7LKocRwAhvXTzI12vOFcgmdC0zciSuboIRMFUhVKn9KLrPwWZTXz6rymU1Mv6unpYA+Kn
	 t21vCs8w81TLI2bZJhG58dfS0isLbsaQ/o/DJHayxNsOjrcOtBB0UUc3ZQ2SaQUfdXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTXirXdn;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC99A606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC99A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTXirXdn
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86103aaac12so1500246a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423290; x=1797028090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
        b=MTXirXdnu15IacEt89pZbN1Lfyj81zmQIWaqUpFEkoTHfBPYmpfyeDMfy84K6j6k4s
         dPEn3OSsWapHLlPPcp/Gp/sKvvVj0W/NrGPz8e7Rol7y9SCAyXpWJKtC/9vCkkFV0nlF
         v4ZVHGoSe1M64JqBxBNBm8bfsPECuYkWBy4IHDOerM7TlTrXY9uM8d8gYLZsrhvDb1Ij
         HJdqbvSva1b1wFK7BEsuLuUrRp93ABXfKjxp9I7OgWGZGDvN3Q+n+ch/JbL37hFeHvib
         U9Iv5fFkPP1qLbyDS+yLYGgBLNSb5FmZeWjqC2tYDQyNtVQ39aAltwQLPsI1DLVA8ucK
         vXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423290; x=1797028090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
        b=n6DRgpUyU4Wn7IWWzvAa3BD1QhZTAJd5Qa5Tou93XvrllpD8RHkbey9KqBGt4MoPBt
         LwVRxsVfd3kYm9VHRbPYrAPNAKzWReZyQcTmOJpSFWfeT+yMbEnskp+73VaoHxA3gLk+
         T1ys0OisDliF8kw0+ERHsenVJiv6tChNs6B8lqH6Vdii4EbbclQIzHDwxj+maHLOZAA8
         rrkZvOQY0DSPKIyOBnEUS/mSM9FutQOeX0LGLctZqqHjb3vUrD5KlvHHDMcWHnvrB9pb
         PFC0VBvoydM1im+qM59NnKAzEIE3t7EkL9enBiveKSf0CE9xYu3Et/XDwxJhZQY/PAIM
         C9jQ==
X-Forwarded-Encrypted: i=1; AL+hErFUZRhfO9nVCbrRxFpDYARyqANr2Eq+LWx0Z7NECiOQSzFxiNvohKdMZgFG+47YLpIYyohUGDmOpe4yDdc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xRQhxcr7aC3Mk27CFaq35YPxYaFkSHxIXfs9PMBdjEeWakneR
	irR//0akpPNXv0pzseKG5aXUj4wKNYd+QTYwhJgGy6WCsA2SbcbapYHL
X-Gm-Gg: AZFdTZf9aHC4F5O/+eG/6uV5Oa+VObVvxrfWiWgvMF5WXtNZoNlx+XEkec3X+NQxxry
	gTcsi5TtpddwQ0JZkpQZ3UA9TJZizPVNRPiWIy7GMlmzLTMq14bLET16TbN/Ul5/oqrmMnQ4fop
	FLczEGJADtuPLEuTHDlVBL+LQxClQk+umciVo2nrXqMQ2/VKVqk0qXV3ov6d4pJ93nys0FbuTiB
	fTTekjWiZi4QrR4znCFP46VOoH5Ou/VbZ35uCpZTSipG7hDAuQkfqXAJqK1Rbze7tIsIzuwa2ta
	XOkyE8j0Oh3oBEuGNE2idYzoft2/gjJ9Wgb+UBcmB8fqhrFEta75ovyaB7/xyMkdSWP9Nejp+uA
	qIqx7kWVoFctBE64cw5hkSWAxLpBE+xMh2cWSHjFy/CwYKblSs+xmf52FU55HCwBnQrL1pQ8RgA
	dqQQz04jRsetNoeI/y2DUPOanmqVdHfbIkgpv1SYQ3uCeh7vd7ZzEnROnxnOx7okMKo+zU+rQHd
	XzZMdQDEVqmfwqy+GE4TpHh+L2qw5e6WZU7E8Snky+MWpA/0umzh0cPMALm+qALkj7ZVp22fN2m
	sJHPNBie1zR1hTgulXTyspRlvgV0b/X99sK4zNPvCVdJsaEb3fAyNFk3DOgEtjnuj5ITQ8aAJyN
	9jVJbFjKZdO9/+ZN7jbudH6Eo2dL54MU1HuKttZ4OJ9Q7wRSgoQNh+Y+70sbknXLj4KtAVkhwGp
	kpouvFdVNkZ9N1n2cthpJJNO0yP78NvzEs1y9+TtfVPfv4ju7WS/KKcf0=
X-Received: by 2002:a05:6830:3d8f:b0:862:ba03:74ff with SMTP id 46e09a7af769-863ec0d5da3mr5616031a34.8.1796423289803;
        Fri, 04 Dec 2026 14:28:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3380060a34.3.2026.12.04.14.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:02 -0700
Subject: [PATCH v4 2/2] mtd: rawnand: serialize bad-block marker writes
 during BBT recovery
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-2-8478be1637dd@gmail.com>
References: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
In-Reply-To: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

When erasing or writing a flash-based BBT fails, write_bbt() marks the
failed block bad before trying another reserved block. The erase and
write helpers release the NAND locks before returning, but
mark_bbt_block_bad() calls nand_markbad_bbm() without acquiring them.

A BBT update triggered by a bad-block marking request can therefore
issue the recovery marker commands concurrently with other NAND I/O or
while the chip is suspended. The chip selection and shared page/OOB
buffers are not protected on this path.

Take the chip and controller locks around the recovery marker write,
as nand_block_markbad_lowlevel() already does for normal marker writes.
Expose the raw NAND lock helpers through the internal header for this
cross-file use.

Fixes: 10ffd570f117 ("mtd: nand_bbt: scan for next free bbt block if writing bbt fails")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/internals.h | 2 ++
 drivers/mtd/nand/raw/nand_base.c | 4 ++--
 drivers/mtd/nand/raw/nand_bbt.c  | 2 ++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/internals.h b/drivers/mtd/nand/raw/internals.h
index b8b29341b88c..2668f527e637 100644
--- a/drivers/mtd/nand/raw/internals.h
+++ b/drivers/mtd/nand/raw/internals.h
@@ -81,6 +81,8 @@ extern const struct nand_manufacturer_ops toshiba_nand_manuf_ops;
 extern const struct mtd_pairing_scheme dist3_pairing_scheme;
 
 /* Core functions */
+void nand_get_device(struct nand_chip *chip);
+void nand_release_device(struct nand_chip *chip);
 const struct nand_manufacturer_desc *nand_get_manufacturer_desc(u8 id);
 int nand_bbm_get_next_page(struct nand_chip *chip, int page);
 int nand_markbad_bbm(struct nand_chip *chip, loff_t ofs);
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 5c877e2536e4..886512cf87bc 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -207,7 +207,7 @@ EXPORT_SYMBOL_GPL(nand_deselect_target);
  *
  * Release chip lock and wake up anyone waiting on the device.
  */
-static void nand_release_device(struct nand_chip *chip)
+void nand_release_device(struct nand_chip *chip)
 {
 	/* Release the controller and the chip */
 	mutex_unlock(&chip->controller->lock);
@@ -336,7 +336,7 @@ static int nand_isbad_bbm(struct nand_chip *chip, loff_t ofs)
  *
  * Lock the device and its controller for exclusive access
  */
-static void nand_get_device(struct nand_chip *chip)
+void nand_get_device(struct nand_chip *chip)
 {
 	/* Wait until the device is resumed. */
 	while (1) {
diff --git a/drivers/mtd/nand/raw/nand_bbt.c b/drivers/mtd/nand/raw/nand_bbt.c
index a18e10284b9f..a56597dfcea0 100644
--- a/drivers/mtd/nand/raw/nand_bbt.c
+++ b/drivers/mtd/nand/raw/nand_bbt.c
@@ -721,10 +721,12 @@ static void mark_bbt_block_bad(struct nand_chip *this,
 	loff_t to;
 	int res;
 
+	nand_get_device(this);
 	bbt_mark_entry(this, block, BBT_BLOCK_WORN);
 
 	to = (loff_t)block << this->bbt_erase_shift;
 	res = nand_markbad_bbm(this, to);
+	nand_release_device(this);
 	if (res)
 		pr_warn("error %d while marking block %d bad\n",
 			res, block);

-- 
2.53.0

