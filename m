Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473832;
	b=3avcfg75KWpLGWXMZSYCYvbzmvwNpqYSlDWGN9zbjZGs9wv5bAXRZtTi2N1cdbCeGL7W
	 aJ3YS/T15qsuAccIwE361VUnJSQQ8TIa8K5AD1EHpdAzmn5CJ8fM7a26HiQc+Iq+bUvgH
	 GoSkq98mBXViZOVggxgS41TzHxSeO9HJQ2KIM5LJZ3Rhex/9Rh2vm0c7Cjn9xYqj/Al41
	 88MCKeFRrtrqOmTP8sPtW/Umm+KWmsF//H8U7En3gjz2IbAo9YiDIwlbr7DLyd1r1XfFQ
	 fVuNL2pmp/ZlDaxadQYh2hhmmeX85TT7lOSmTzmOThJSm+dopgLBbQrz+SMPXaZ+nMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=49QKcJ5urSBtG/jGSB17jqL4zNasWEvusvZQbHa+9QQ=;
	b=KxmXKKjKPWqlkzgRnKZyHOd/qR4zzkEsuoBvzfbATiiX4ut8NxhB2HD9XphPHEbvTajG
	 2yuwCKhHV5XfDTu5tIYX+yr/ibCc5zEhoUoEt0lIKKc3p25qAAjx7h8eABXKmXZfp5yKn
	 sh6p9uvCUn+TnB9u0vT0yjIjuMkH/sl1yKDDbJPdfi/AfU8RBQuJm7soCeAPlj4ujakHs
	 n4DtMhsJrpqDHfk7LnhNfk2D0ksAZ9E5O19fRYEcvtRgmYe54eqryrtHvYTh4sv2BLvkD
	 VszRRrhqp/laOxSma2k0cmfcR82GdSo7UTzqzgOwJNd2b80oPrQmco+Bdx1vqQpGUmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp1ckV59;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CF7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp1ckV59
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so2402015ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473831; x=1798078631; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49QKcJ5urSBtG/jGSB17jqL4zNasWEvusvZQbHa+9QQ=;
        b=Hp1ckV59Kd1fG+X6zhFXsxK8WOnndP3c2FBTEAHbvetHjf2sugv7VC6MziGWFlSfai
         YDzslqtasABSBBl1gp/VknQ99FX3W2ITK/8YpeNC+UbyWqSoE/mMxM1d1psV7WwIE0ev
         8aWzierRqRcSYDqm1A8ezQWoEgiihB9YbLOrczzBiqRxJ7s7GP/no8ZCH9fSp2L2UKO5
         6IhojbYGONNPjrjd8Vm/hoJ4b65r3kYO2abeunjS7Tome3ibWRWD4dn+UuMU3JsvsmA1
         w+pBAzMlr7oknwtC+/Qht05xaFvq7cPj27W7YWezIJMxjtt1/mIqF2OJUVtxiuv/OqhG
         IapA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473831; x=1798078631;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49QKcJ5urSBtG/jGSB17jqL4zNasWEvusvZQbHa+9QQ=;
        b=02SlhNKEFJ/MQOdywPrbVGKa5HorR1Yj3aevHMihtoWJVqmpmWAaqMmHnPtShzY7Ay
         lG40cBxr/1L/2EjEbhf9k/B11myIb9mcII0UGm8ZBx3qjhd4OmOBjEGgjA+ilSvufFZT
         ge1ppaOwMtL9uqLnXtPNVPA+2RQXYpob5SUvTBAKLxhZJNOJDfKBlc6HrQOXVt3Drepl
         U7V38tp68ttk64cUzi9Bv9kee12dQWNmb0XLMYd0nqJd8Abd6jopJARUCP9/1GLUlZYF
         imbyhcdI9agzkh+7ZaR7GACt04qaRctaS0hP0eEFHtXhMB+IsnnXtm6xt2po7f9F8m+X
         ru3A==
X-Forwarded-Encrypted: i=1; AL+hErEp9IJ2OUcYKmvbW5ZJrj5k3FzQwIwvRJu/phTfv+evobizTKGArpSKZJ1BYDKmJMyyW/7gnXcHLHHZEnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFe0g3Y386d1x8gQGGdkEipkLFlOIkBT9xmieBB47luRnPRmTa
	PDH2gkJZiuaIDAa1N3UYAFqx1Wf8HSCZo7OGz+sjfZpoyvRayeMm0WqG
X-Gm-Gg: AZFdTZexFdvu3JuAimXc9Dy2paZwZVfSmxR70tzfjh3apf+0p8o4lotX5CYX7ny/r+B
	wwB2IN2lHJirrqcwtKr6zNKKNzJ9GpnHjpwdLQfroM2xNdbscW1cuJjoTtllgP7SYnWeljQ0kpO
	RaXwnn7AOmRG0ZZrBfBWqdsjL8v4TPlz4ceEtHnGwQbIbIYgZUmXeP3mX61la0qGANXC71hcT3p
	v8MTr4B9qk7lF7e+ESuMQmbCyKNzVzqSX2mvxvy4hdjfeUku+Xu+Rg7PK1bG+rDm/O201P5SKSp
	5W164Qn8xWjzFRAJu58xj8PO8/WAjRi0PV7eO00XSLt6CBwDSV9ZXdvjFUIKfKHGciYAMKmh692
	Q6AaoHcJ5FPn2PwsSYZQ6Xl03kffQnumoiNeIL6w2hoK8q0dGz7IvvDVEt2iyL9cJF5DYyzY0lO
	iQT9Bta/dWtyJKw09BsLqx627C8EONFx/cfFYSmm3HuNaEGJVklwb5H+N8uh1Q4B8hXdgUGpJnN
	auOL4rPeCj/Jk1RjtuZSlWe4NtBE4eBqvfna8U8tWfoGlCBj4xR/g1YqawRUO+B5r6pcefH/ZDs
	cRjyhD2vuyPCOOoShcj0cWI8YOlQlWfJmRMPtAat2UHFk3PQWhtpvLc=
X-Received: by 2002:a17:902:fc87:b0:2f0:a113:4e46 with SMTP id d9443c01a7336-2f548ed4791mr4091105ad.48.1797473830899;
        Wed, 16 Dec 2026 18:17:10 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm57778745ad.27.2026.12.16.18.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:17:10 -0800 (PST)
Date: Thu, 17 Dec 2026 10:17:04 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 0/4] mtd: spinand: gigadevice: fix GD5F1GM9 continuous
 read support
Message-ID: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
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

This series follows up on commit 49b925421704 ("mtd: spinand:
gigadevice: Add continuous read support") to fix GD5F1GM9 continuous
read support, verified with the mtd-utils cont-read tools (nanddump -C,
flash_speed -C, and nandbiterrs -i -c):

- Patch 1 fixes continuous read ECC status reporting by querying 7Ch
  directly (C0h only reflects the last page) and decoding its 4-bit
  status code according to datasheet Table 18.
- Patch 2 moves the Winbond continuous read cache op macros into
  include/linux/mtd/spinand.h as shared SPINAND_CONT_READ_FROM_CACHE_*_OP
  helpers.
- Patch 3 adds dedicated Continuous Read Mode 1 (NR=0, CRDC=0) cache
  read op variants for GD5F1GM9 using the shared macros and wires them
  via SPINAND_INFO_OP_VARIANTS_WITH_CONT().
- Patch 4 moves the 2-byte devid GD5F1GM9 entries ahead of the 1-byte
  devid GD5F1GM7 entries with an explanatory comment.

Changes in v2:
  - Link to v1: https://lore.kernel.org/linux-mtd/919d62a832ad49a38ebc6bff4fb469e0@gmail.com/
  - Patch 2 (new): Hoist WINBOND_CONT_READ_FROM_CACHE_*_OP macros from
    winbond.c into include/linux/mtd/spinand.h as shared
    SPINAND_CONT_READ_FROM_CACHE_*_OP definitions (Miquel Raynal,
    sashiko-bot).
  - Patch 3: Reuse the shared SPINAND_CONT_READ_FROM_CACHE_*_OP macros,
    drop the redundant uncapped 0x03 variant (keep 0x0b), and avoid
    spurious indentation changes on SPINAND_CONT_READ() lines (Miquel
    Raynal, sashiko-bot). Note on CRDC: on GD5F1GM9, CRDC resides in
    feature register 0x60 bit 2 (not 0xB0, where bit 2 is reserved), so
    it cannot be cleared alongside NR in 0xB0; the unused macro is
    dropped.
  - Patch 4: Add a one-line comment explaining why GD5F1GM9 must precede
    GD5F1GM7 (Miquel Raynal), and point Fixes: to fdfb040d0bc5 ("mtd:
    spinand: gigadevice: Add support for GD5F1GM9 chips") (sashiko-bot).

Hardware test results
=====================
Tested on Allwinner T113-S3 (spi-sun6i @ 100 MHz + DMA) with
GD5F1GM9UE (3.3V, ID C8 91 01) using mtd-utils (cont-read branch) on
both Quad (0xeb) and 1-wire (0x0b) bus widths.
(Note: 1.8V GD5F1GM9RE shares the same logic and was not tested on
hardware.)

1) Quad mode (100 MHz, 0xeb):
  - 1 MiB multi-pattern (all-0x00, all-0x55, all-0xAA, random) &
    multi-page lengths (3, 5, 17, 64 pages): nanddump vs nanddump -C
    all match byte-for-byte
  - 8 MiB read (/dev/mtd0):
      Normal Read     (8 MiB): 1.42s ->  5.63 MiB/s (DMA IRQs: +4096)
      Continuous Read (8 MiB): 0.41s -> 19.51 MiB/s (DMA IRQs: +64, +246.3%)
  - flash_speed -C -c 4 /dev/mtd3:
      page read speed is 5885 KiB/s -> 64 page read speed is 22260 KiB/s
  - nandbiterrs -i /dev/mtd3 (Normal Read 1-page ECC):
      0..8 bit errors/subpage corrected, fails with -EBADMSG at 9
  - nandbiterrs -i -c /dev/mtd3 (Continuous Read 2-page ECC):
      0..8 bit errors/subpage corrected (reported 8..16 across 2 pages),
      fails with -EBADMSG at 9

2) 1-wire mode (100 MHz, 0x0b):
  - 256 KiB random data: nanddump vs nanddump -C match byte-for-byte
  - 8 MiB read (/dev/mtd0):
      Normal Read     (8 MiB): 1.78s ->  4.49 MiB/s (DMA IRQs: +4096)
      Continuous Read (8 MiB): 0.75s -> 10.67 MiB/s (DMA IRQs: +64, +137.3%)
  - flash_speed -C -c 4 /dev/mtd3:
      page read speed is 4697 KiB/s -> 64 page read speed is 11377 KiB/s

Note: GitHub Copilot assisted with analysis and drafting; all changes
were reviewed and tested on GD5F1GM9UE hardware.

Teng Wu (4):
  mtd: spinand: gigadevice: fix GD5F1GM9 ECC status handling
  mtd: spinand: move continuous read op macros to spinand.h
  mtd: spinand: gigadevice: add continuous read op variants for GD5F1GM9
  mtd: spinand: gigadevice: place GD5F1GM9 entries before GD5F1GM7

 drivers/mtd/nand/spi/gigadevice.c | 109 ++++++++++++------
 drivers/mtd/nand/spi/winbond.c    | 176 ++++++------------------------
 include/linux/mtd/spinand.h       | 106 ++++++++++++++++++
 3 files changed, 219 insertions(+), 172 deletions(-)

-- 
2.34.1

