Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271960;
	b=aHaT1mVUUi37ostAzEN7KRaRfJx8Wrlv4XL7JPkn48XxRmrfw7JeMMOee/jnzi+meVPi
	 0iv8wqvxMoacRBhRMTHkf32ObJlAfsdi2JyNx35UriyIlD5hK8oX9m2gw4j7d1EUoIL6g
	 F4r8vLaD5gcU0kAcBZyUDot2o7+4UVhO+B4BE0joZER+Mdb1U6OcsgiKPZLoGU9RksZkv
	 oOuXL5voXNrYU/Fjf8IVGrcObvz2Ge0fAnPol/LMa3nKEWnoLqPdGQd4yZ42uGP7rcUrU
	 cA8Kk+6eXNapS1o++CXwrElC/yICzCFyBwoJQWrSMuVeIorelUG8NLa4f+PzGedsd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
	b=ApwQYtSVaLYX0oJ8Tc6wO4k9eZ0rMZkRsSGv/jn7/eVgPumFoKupsqhuXZMBNNyOoP6Y
	 Z7hIvx3MGJ52y/vXXwJlWInv4SokFWvMwI5OVRD6E+Q3IoNAqhon6yH/nYEXhpOYUM4xP
	 DER2uBoinQUxjOIljnfmfz1tFqCKNayn37octt8Nglxs0AFuB59Dz2kTMYTEsJmvv5/bt
	 lI9tnbq2tAWbJWcBxlVv8TP0xu6INq/EHTzrWzj9cvWMx0ebhUkWYwZdSLvdxHgKUv4bD
	 zuQCxHOVNu9n40kGWMXHhVehrWFpogEc5uQRvFcaiJtdDXuvTfK8jtPjwAqefnMw0Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KGk3/ctk";
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A874F606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A874F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KGk3/ctk
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso1777639c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271959; x=1797876759; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
        b=KGk3/ctkAZsB0d+fB9OGVjjOq54DBN7Fdiwz5YYwVEcB2gcOSEWMaZGjsu0ePxBvgv
         aRPV9spvlpJ7sL9MdzuAWDKXRS/onfHZ3Qb2XwgrFOj415SYqR3g6PyVz5Rg9C+4Mr6D
         LL+1k3sSfboGP+Ez2v8ug+Lp6Bf8NfyzMkc5l0IMQ1H47irhIPKDkYPq1MJ4fp9wCkxN
         Y8+TVo3/v3db2+qlFiY0uvSCxbLgp6Urhr6vJ4nZCZdHcZM/pB/yCeJDwRfRITcjIPSL
         pCCtY2WcF2Zjtnf2AePpPLIRkWl76d7ygu7bM8nWQT/MGRobvIE9y4/oBqD9g5reOx52
         2pdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271959; x=1797876759;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
        b=Z/FpqUfjdIMx6+MSmYhV+BhnEcnoa2JN3Az54bdZrUb04E/kRcxu55MaJxlNcqBno4
         wTujgNf4FbOV3KzcNyCFVptW5mr4A9UvzFsQmKZ5jRsgyMXNrhD4usDzHo+LgknmPive
         6jCx/qxXxPNXI1+PaSbzJzPdTh/oLXXg9CUfD1/jfOCNjYLrqsanJMzuhCPBELGUir0R
         gGtKs97RNy5JbpBw/je623DDiKUrrqnsi/Cywy6w8IPC7ihua+UjKEwmWJlSObvU0X9c
         LDiDADimD6NhVEi826XS0A1iyTFSh7woXTY6X336G8ysLGWY/B2OfppRMloxwaCAx6RA
         xm+A==
X-Forwarded-Encrypted: i=1; AL+hErEP6B9mJ8PKlEbJe69KCVtUhMLmwoFevUZlWquijHiA69+74C0JJ/4/d67drd2J9mNU+i75lBs0tCLh+aA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RG17afHfM6ZjMtQ+mRz2/OPwglw+fREi/TFKysM8UTGL4B08y
	hxC3bzIIEN6sc1pxOGwpFIRhLPbdYWcCLlXdrj7SNLuERxB5cK5rVT/YjK1uTbj23TAiBE0FJQ5
	bVIZ+LoM7yA==
X-Received: from dldz7-n2.prod.google.com ([2002:a05:701b:4187:20b0:1b7:7981:1790])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:458e:10b0:1b2:6eef:3f32
 with SMTP id a92af1059eb24-1b6252ecdecmr4934917c88.37.1797271958604; Mon, 14
 Dec 2026 10:12:38 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:36 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181236.526590-1-irogers@google.com>
Subject: [PATCH] i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()
From: Ian Rogers <irogers@google.com>
To: Khalil Blaiech <kblaiech@nvidia.com>, Asmaa Mnebhi <asmaa@nvidia.com>, 
	Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

mlxbf_i2c_smbus_write_data() rounds `length` up to a 4-byte boundary and
dereferences `*(u32 *)(data + offset)` directly. In
mlxbf_i2c_smbus_start_transaction(), the read path calls:

    mlxbf_i2c_smbus_write_data(priv, (const u8 *)&addr, 1,
                               MLXBF_I2C_MASTER_DATA_DESC_ADDR, true);

where `addr` is a 1-byte stack variable (`u8 addr`). Dereferencing it as
a `u32 *` performs a 3-byte out-of-bounds stack read (and an unaligned
32-bit load) and leaks 3 adjacent stack bytes into the hardware data
descriptor register.

Zero-initialize `data32` and copy `min_t(size_t, sizeof(data32),
length - offset)` bytes per iteration with memcpy() instead, preserving
the exact byte layout passed to iowrite32be() on both little-endian and
big-endian hosts while zero-padding trailing bytes.

Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling mlxbf_i2c_smbus_write_data() with length=1 against a RAM-backed
MMIO buffer: before the patch, KASAN reported a slab-out-of-bounds Read
of size 4 on a 1-byte buffer and the descriptor register received 3
adjacent bytes past the end of the input; after the patch, only the 1
input byte is written zero-padded to 32 bits with zero KASAN/UBSAN
errors.

 drivers/i2c/busses/i2c-mlxbf.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxbf.c
index 432d9588f32d..9ed2a9a876b1 100644
--- a/drivers/i2c/busses/i2c-mlxbf.c
+++ b/drivers/i2c/busses/i2c-mlxbf.c
@@ -571,21 +571,20 @@ static void mlxbf_i2c_smbus_write_data(struct mlxbf_i2c_priv *priv,
 				       const u8 *data, u8 length, u32 addr,
 				       bool is_master)
 {
-	u8 offset, aligned_length;
+	unsigned int offset;
 	u32 data32;
 
-	aligned_length = round_up(length, 4);
-
 	/*
-	 * Copy data bytes from 4-byte aligned source buffer.
 	 * Data copied to the Master GW Data Descriptor MUST be shifted
 	 * left so the data starts at the MSB of the descriptor registers
 	 * as required by the underlying hardware. Enable byte swapping
 	 * when writing data bytes to the 32 * 32-bit HW Data registers
 	 * a.k.a Master GW Data Descriptor.
 	 */
-	for (offset = 0; offset < aligned_length; offset += sizeof(u32)) {
-		data32 = *((u32 *)(data + offset));
+	for (offset = 0; offset < length; offset += sizeof(u32)) {
+		data32 = 0;
+		memcpy(&data32, data + offset,
+		       min_t(size_t, sizeof(data32), length - offset));
 		if (is_master)
 			iowrite32be(data32, priv->mst->io + addr + offset);
 		else
-- 
2.56.1.987.g2ec0ab4260-goog

