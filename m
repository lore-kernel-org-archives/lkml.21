Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324204;
	b=KwsNwYnboAKSUv8P6nfpbJqT9EeplAqZmwA+tJ2L3W+rmY9Tz9BO8VJas0A3mJFJSsHv
	 9e1qnt8RjBKKt9Hr733cWTaA6X7+3RJw7SdjhkVysO6RIIA8NbWuEl806ODS4eCuhUkMV
	 gXc/CaRa1IqVMmWWoIc2rnUVsn8m2c+k96/hph+aJIs9vZ+oT7NJD5AfMtuIXMNHXQ6iB
	 l7J7EyVTEuTjQZSXB5Up/DEoX39LC3DuMlKgU3bEXzzrh7OPEU0rhhOMqAky3ESd78nHi
	 7OQz1OmwxWAhYpWSbeppl/3VAfQ4NSBOzGG4o5TQBYlJA8Tbsmx+vKHK4KN5BrhDyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=dpdJt3eoqRscgE7XzsSnHraUvaVbOGESFyn5xiW7Tz8=;
	b=cyOtR3tYoCSfW0PbVyPIXzDfGep/2VCA9BhAT4Hs/9kItzRgPtMrFqAG38eihsgm/J4R
	 jgiZHigVbY0xca9HCZYHPWnP9+PtqE/ofULSNu1t3oWqIkVMDA+Fj8Bk33pUA59VjLE/G
	 0d4aFdIPHz7/MN+iyHiMnGAQJUmYsSWFNlPxe97r1xIziuty0HVrTY073XT6mruUDnegn
	 CrpFwiNSh4uiI98YFSKPtvOWLYVL/iSahMO2mUlFJxao9H9leyxCbvpZoBy6CQAyYhajT
	 3JIbByp2+lAwUA8e1ePF1L6bxGn+3l4qvYJDATnl85MW0iioftffyVpwQN5rYsSCSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8geHxG8;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA5B606A336
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA5B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8geHxG8
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so194888a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324203; x=1797929003; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpdJt3eoqRscgE7XzsSnHraUvaVbOGESFyn5xiW7Tz8=;
        b=m8geHxG8SGTSyZxBq7ChXhoLWr5CYtp9DydqQTI50of5UC0YQx+uJ6yfiXHscJFn4n
         NYg+Fm4Fcu8kjFcEWCjB7Wl2df0NWDL9HaLQlyKRKGjZhJ2ko1Qu7d5Q2hX69Bk+elDv
         7niExvkFh+523bybJFAMQ3Ax+cWBc37bw76I6tJp3TTOsPMFwkxOjY+/JjeDF6mPjMO/
         2vPC4aX5SeM11xP3MPhcUYc3IDDW6a0mxKn/9AAbYFFaovi8Lxgx6zDmw3AK3MVjKWNP
         2x7QEihFNhZELN4wPSBxWCpJGUvVlrX0ntu5vXGhPzG/hyBkBX5BnnL67LWkB1fLHrLU
         3+gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324203; x=1797929003;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpdJt3eoqRscgE7XzsSnHraUvaVbOGESFyn5xiW7Tz8=;
        b=yX/xmZ7ItiHsljQEvajmbm0caC16hW7/tT3+ylQyLhvAFTAsKqbj7WZmNMOnI3aJBN
         gpeDH1W5WXkMcHwbwa2wo2gZLz/jd5dULXuSxAD8AyvJAmozApagZoGR+c0/FVzcg38Q
         uVSRcs801M4I2DlxPk3tpKD6sSFo0RxZ/c/ks6CHPz1tbhjhLNLjf/kUjWx12/I1KswT
         98wZMr+gyloHSK/MtvAG2I/ab6KGn/IwJfGc25WwJi1mqYAmv7lDuxiZc3qNenb1eSFS
         iSwGI2mt2rMgxI46BUL6bBkX5qIWNEsGIriH6xKIX1dTbYEzA5bRwYTRCVmjkPuLdgig
         bYMg==
X-Forwarded-Encrypted: i=1; AL+hErE6KkatCuqficWLFc0xmQPsZbCfDeS+QgIXPiYEbDPqgjMisM/TutA5VOHlRZ1vZB4HRa7PluipbcDP6QA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2aqZ4ygJIco44dMtkQceL/oXjxaFGlJABijsyxhfPzuIenlen
	YiYk7Xne7CZNH6kdVHfKahiiev/ae0O3P4jyyFXBBV2G5VW+LNg0sbLy
X-Gm-Gg: AZFdTZdZlVe2/puN8N8EKYzZMpm4+e6tSL3KoQQUhLpqXcMst3HlkQ1DwnhAKg8Mn7m
	M2PzqF5JxxitshzOBUfm27H/dlmQZH+FyivOPrrncB+TTRzP5xaLeWpfeUi6G4TxhvZjlv2tlWN
	528KJdV7wy5VMasKQ3a5/aGbgipp+iwpbjTd5ulRyU4t23X9Jo8Z9nBnEeJ9i8iXkbqbNmbBf1v
	d6miLwDjIxz1zk3e4wMclbwILiU6Tp9YehlVyy47lmSHLo2gZh3jpcV2m5I9b0J/pPSLAB50SCE
	7SVG5OVNvX7jgWCHPRTHpOMyRSpOo2pWEBIQx/Ywao5DSGOLBkB7rayUTc8eJ/ep0V+shvAcFsh
	NisLdg7NAwPhedQd23fjMMGX6NSYKm2FJdBLjbxSd4pbrNH8IfamvCdj0oULqDIJUFSod9V8b8Q
	h82BLx/29jQ8dlag1MDjxAhjTyQoeN3nQ9yj0jfwrh9R53xd+9rXZhDiY6+uuyNPiq8NLnt4wyZ
	5MU47bWAMqe8lEEliBxKJcUKYJQf/Luh5pGmjqnscWDdO/7e9JqcyQ7tCMGIIlohMK/d5vKVwVl
	9U1BUzHR10+2I0PYa1c09W0LN5o6d1LEUA==
X-Received: by 2002:a17:90b:17d2:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b8ea034b3emr7488891a91.51.1797324202842;
        Tue, 15 Dec 2026 00:43:22 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm2552122a91.15.2026.12.15.00.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:22 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:17 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 0/3] mtd: spinand: gigadevice: fix GD5F1GM9 continuous read
 support
Message-ID: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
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
gigadevice: Add continuous read support"). My earlier testing did not
adequately cover continuous read paths and bitflip injection; while
re-testing GD5F1GM9UE more thoroughly with the mtd-utils cont-read tools
(nanddump -C, flash_speed -C, and nandbiterrs -i -c), I found and fixed
three issues:

- Patch 1 fixes continuous read ECC status reporting by querying 7Ch
  directly (C0h only reflects the last page) and decoding its 4-bit
  status code according to datasheet Table 18.
- Patch 2 adds dedicated Continuous Read Mode 1 (NR=0, CRDC=0) cache
  read op variants via SPINAND_INFO_OP_VARIANTS_WITH_CONT() so the
  dummy cycles match the datasheet and eliminate the 2-byte quad read
  shift.
- Patch 3 moves the 2-byte devid GD5F1GM9 entries ahead of the 1-byte
  devid GD5F1GM7 entries so GD5F1GM9 devices are matched properly.

The patches are ordered so each intermediate commit remains bisect-safe.
Sorry for missing these in the initial submission.

Hardware test results
=====================
Tested on Allwinner T113-S3 (spi-sun6i @ 100 MHz Quad + DMA) with
GD5F1GM9UE (3.3V, ID C8 91 01) using mtd-utils (cont-read branch).
(Note: 1.8V GD5F1GM9RE shares the same logic and was not tested on
hardware.)

1) 256 KiB random data consistency (nanddump vs nanddump -C):
  ebcd54c00c8062f37a945c93d5a40113f3fa7f61a66384790b20e139314ae44b  in.bin
  ebcd54c00c8062f37a945c93d5a40113f3fa7f61a66384790b20e139314ae44b  n.bin
  ebcd54c00c8062f37a945c93d5a40113f3fa7f61a66384790b20e139314ae44b  c.bin
  (byte-for-byte match)

2) 8 MiB read throughput & IRQ delta (/dev/mtd0, nanddump vs nanddump -C):
  Normal Read     (8 MiB): 1.42s ->  5.63 MiB/s (DMA IRQs: +4096)
  Continuous Read (8 MiB): 0.41s -> 19.51 MiB/s (DMA IRQs: +64, +246.3%)

3) flash_speed -C -c 4 /dev/mtd3:
  eraseblock read speed is 21333 KiB/s
  page read speed is 5885 KiB/s
   2 page read speed is  5688 KiB/s
   4 page read speed is  9142 KiB/s
   8 page read speed is 13128 KiB/s
  16 page read speed is 17066 KiB/s
  32 page read speed is 19692 KiB/s
  64 page read speed is 21333 KiB/s

4) nandbiterrs -i -c /dev/mtd3 (2-page continuous read bitflip injection):
  Successfully corrected 0 bit errors per subpage
  1..4 bit errors/subpage -> Read reported 8 corrected bit errors (2 pages)
  5..8 bit errors/subpage -> Read reported 10 / 12 / 14 / 16 corrected errors
  9 bit errors/subpage    -> Failed to recover 1 bitflips (-EBADMSG)

Tool-assisted disclosure
========================
GitHub Copilot assisted with datasheet-to-driver analysis, drafting the
changes in drivers/mtd/nand/spi/gigadevice.c, and test scripting. All
patches were verified with W=1, scripts/checkpatch.pl --strict, and
before/after hardware tests on GD5F1GM9UE.

Teng Wu (3):
  mtd: spinand: gigadevice: fix GD5F1GM9 ECC status handling
  mtd: spinand: gigadevice: add continuous read op variants for GD5F1GM9
  mtd: spinand: gigadevice: place GD5F1GM9 entries before GD5F1GM7

 drivers/mtd/nand/spi/gigadevice.c | 157 ++++++++++++++++++++++++++----
 1 file changed, 126 insertions(+), 31 deletions(-)

-- 
2.34.1

